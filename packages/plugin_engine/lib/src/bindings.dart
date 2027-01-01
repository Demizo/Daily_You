// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

part of '../plugin_engine.dart';

const _hostLog = 0;
const _hostReadText = 1;
const _hostReadBytes = 2;

final class _HostResponse extends Struct {
  @Int32()
  external int failed;
  external Pointer<Uint8> data;
  @Size()
  external int length;

  void set(Uint8List bytes) {
    final buffer = _alloc(bytes.length).cast<Uint8>();
    if (buffer == nullptr) {
      failed = 1;
      return;
    }
    buffer.asTypedList(bytes.length).setAll(0, bytes);
    data = buffer;
    length = bytes.length;
  }
}

final class _RunResult extends Struct {
  @Int32()
  external int status;
  external Pointer<Uint8> data;
  @Size()
  external int length;
}

typedef _HostCallback =
    Void Function(Int32, Pointer<Uint8>, Size, Pointer<_HostResponse>);

@Native<Pointer<Void> Function(Size)>(symbol: 'plugin_engine_alloc')
external Pointer<Void> _alloc(int size);

@Native<Void Function(Pointer<Void>)>(symbol: 'plugin_engine_free')
external void _free(Pointer<Void> pointer);

@Native<
  Void Function(
    Pointer<Uint8>,
    Size,
    Pointer<Uint8>,
    Pointer<Uint8>,
    Size,
    Size,
    Size,
    Int64,
    Pointer<NativeFunction<_HostCallback>>,
    Pointer<_RunResult>,
  )
>(symbol: 'plugin_engine_run')
external void _run(
  Pointer<Uint8> script,
  int scriptLength,
  Pointer<Uint8> functionName,
  Pointer<Uint8> argument,
  int argumentLength,
  int memoryLimit,
  int stackLimit,
  int timeoutMs,
  Pointer<NativeFunction<_HostCallback>> host,
  Pointer<_RunResult> result,
);
