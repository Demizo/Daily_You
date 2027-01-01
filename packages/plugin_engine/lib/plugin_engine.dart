// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:ffi';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

part 'src/bindings.dart';

/// Gives a script access to the files it was handed, and nothing else.
abstract interface class PluginFiles {
  /// The content of the file a script calls [path]. Throws a
  /// [PluginFileException] that the script can catch if there is none.
  Uint8List read(String path);
}

class NoPluginFiles implements PluginFiles {
  const NoPluginFiles();

  @override
  Uint8List read(String path) => throw PluginFileException('No file "$path"');
}

class PluginFileException implements Exception {
  const PluginFileException(this.message);

  final String message;

  @override
  String toString() => message;
}

class PluginLimits {
  const PluginLimits({
    this.memoryBytes = 256 * 1024 * 1024,
    this.timeout = const Duration(minutes: 2),
  });

  final int memoryBytes;
  final Duration timeout;

  // Dart's threads have a 1 MB stack, so this has to stay well below it
  static const _stackBytes = 256 * 1024;
}

enum PluginFailure { scriptError, timedOut, outOfMemory }

class PluginRunException implements Exception {
  const PluginRunException(this.failure, this.message, this.logs);

  final PluginFailure failure;
  final String message;
  final List<String> logs;

  @override
  String toString() => [
    switch (failure) {
      PluginFailure.scriptError => message,
      PluginFailure.timedOut => 'The plugin took too long and was stopped',
      PluginFailure.outOfMemory => 'The plugin used too much memory',
    },
    if (logs.isNotEmpty) 'Log:\n${logs.join('\n')}',
  ].join('\n\n');
}

class PluginRunResult {
  const PluginRunResult(this.value, this.logs);

  /// What the function returned, decoded from JSON.
  final Object? value;
  final List<String> logs;
}

abstract final class PluginEngine {
  static const _maximumLogLines = 200;
  static const _maximumLogLineLength = 1000;

  /// Calls the function that [script] exports as [function] with [argument],
  /// which must be encodable as JSON, on a background isolate.
  ///
  /// Throws a [PluginRunException] if the script fails or exceeds [limits].
  static Future<PluginRunResult> run({
    required String script,
    required String function,
    Object? argument,
    PluginFiles files = const NoPluginFiles(),
    PluginLimits limits = const PluginLimits(),
  }) => Isolate.run(
    () => _runSync(script, function, argument, files, limits),
    debugName: 'plugin',
  );

  static PluginRunResult _runSync(
    String script,
    String function,
    Object? argument,
    PluginFiles files,
    PluginLimits limits,
  ) {
    final logs = <String>[];

    void onHostCall(
      int operation,
      Pointer<Uint8> text,
      int length,
      Pointer<_HostResponse> response,
    ) {
      try {
        final argument = utf8.decode(
          text.asTypedList(length),
          allowMalformed: true,
        );
        switch (operation) {
          case _hostLog:
            if (logs.length < _maximumLogLines) {
              logs.add(
                argument.length > _maximumLogLineLength
                    ? '${argument.substring(0, _maximumLogLineLength)}…'
                    : argument,
              );
            }
          case _hostReadText:
            final decoded = utf8.decode(
              files.read(argument),
              allowMalformed: true,
            );
            response.ref.set(utf8.encode(decoded));
          case _hostReadBytes:
            response.ref.set(files.read(argument));
        }
      } catch (error) {
        response.ref
          ..failed = 1
          ..set(
            utf8.encode(
              error is PluginFileException
                  ? error.message
                  : 'The file could not be read',
            ),
          );
      }
    }

    final callback = NativeCallable<_HostCallback>.isolateLocal(onHostCall);
    try {
      return using((arena) {
        final scriptBytes = _toNative(arena, script);
        final argumentBytes = _toNative(arena, jsonEncode(argument));
        final result = arena<_RunResult>();
        _run(
          scriptBytes.pointer,
          scriptBytes.length,
          _toNative(arena, function).pointer,
          argumentBytes.pointer,
          argumentBytes.length,
          limits.memoryBytes,
          PluginLimits._stackBytes,
          limits.timeout.inMilliseconds,
          callback.nativeFunction,
          result,
        );

        final data = result.ref.data;
        final String text;
        try {
          text = data == nullptr
              ? ''
              : utf8.decode(
                  data.asTypedList(result.ref.length),
                  allowMalformed: true,
                );
        } finally {
          _free(data.cast());
        }
        return switch (result.ref.status) {
          0 => PluginRunResult(jsonDecode(text), logs),
          2 => throw PluginRunException(PluginFailure.timedOut, text, logs),
          3 => throw PluginRunException(PluginFailure.outOfMemory, text, logs),
          _ => throw PluginRunException(
            PluginFailure.scriptError,
            text.trimRight(),
            logs,
          ),
        };
      });
    } finally {
      callback.close();
    }
  }

  static ({Pointer<Uint8> pointer, int length}) _toNative(
    Arena arena,
    String text,
  ) {
    final bytes = utf8.encode(text);
    final pointer = arena<Uint8>(bytes.length + 1);
    pointer.asTypedList(bytes.length + 1)
      ..setAll(0, bytes)
      ..[bytes.length] = 0;
    return (pointer: pointer, length: bytes.length);
  }
}
