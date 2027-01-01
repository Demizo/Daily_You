// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:daily_you/plugins/plugin_api.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/plugins/plugin_package.dart';
import 'package:daily_you/storage/file_store.dart';
import 'package:daily_you/utils/exports/export_registry.dart';
import 'package:daily_you/utils/exports/export_snapshot.dart';
import 'package:daily_you/utils/imports/import_bundle.dart';
import 'package:daily_you/utils/imports/import_registry.dart';
import 'package:daily_you/utils/imports/import_source.dart';
import 'package:path/path.dart';
import 'package:plugin_engine/plugin_engine.dart';

/// A plugin, rather than the app, is to blame for a failure.
class PluginException implements Exception {
  const PluginException(this.manifest, this.cause);

  final PluginManifest manifest;
  final Object cause;

  @override
  String toString() => '${manifest.name} ${manifest.version}: $cause';
}

class InstalledPlugin {
  const InstalledPlugin(this.manifest, this.directoryPath,
      {this.limits = const PluginLimits()});

  final PluginManifest manifest;
  final String directoryPath;
  final PluginLimits limits;

  ImportOption? get importOption {
    final importer = manifest.importer;
    if (importer == null) return null;
    return ImportOption(
      (_) => importer.name ?? manifest.name,
      (source, localizations) =>
          _blamePlugin(() => _import(source, localizations.localeName)),
      kind: importer.source,
      pickerExtensions: importer.extensions,
      pickerMimeTypes: importer.mimeTypes,
    );
  }

  ExportOption? get exportOption {
    final exporter = manifest.exporter;
    if (exporter == null) return null;
    return ExportOption(
      manifest.id,
      (_) => exporter.name ?? manifest.name,
      (snapshot, store) => _blamePlugin(() => _export(snapshot, store)),
      documentName: exporter.document?.name,
      documentMimeType: exporter.document?.mimeType,
    );
  }

  Future<T> _blamePlugin<T>(Future<T> Function() run) async {
    try {
      return await run();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(PluginException(manifest, error), stackTrace);
    }
  }

  Future<ImportBundle> _import(ImportSource source, String locale) async {
    final fileSizes = switch (manifest.importer!.source) {
      ImportSourceKind.file => {source.fileName: await source.file.length()},
      ImportSourceKind.archive => await _fileSizesIn(source.directoryPath),
    };
    final paths = fileSizes.keys.toSet();
    final result = await _run(
      importFunctionName,
      encodeImportInput(
          fileName: source.fileName, fileSizes: fileSizes, locale: locale),
      files: DirectoryPluginFiles(source.directoryPath, paths),
    );
    return decodeImportResult(result,
        directoryPath: source.directoryPath, filePaths: paths);
  }

  Future<Map<String, String>> _export(
      ExportSnapshot snapshot, FileStore store) async {
    final input = encodeExportInput(snapshot);
    final result = decodeExportResult(
        await _run(exportFunctionName, input.json), input.sourcePathById,
        document: manifest.exporter!.document);

    for (final MapEntry(key: path, value: text) in result.textByPath.entries) {
      await store.write(path, utf8.encode(text));
    }
    return result.attachmentSources;
  }

  Future<Object?> _run(String function, Object argument,
      {PluginFiles files = const NoPluginFiles()}) async {
    final script =
        await File(join(directoryPath, pluginScriptFileName)).readAsBytes();
    final result = await PluginEngine.run(
        script: utf8.decode(script, allowMalformed: true),
        function: function,
        argument: argument,
        files: files,
        limits: limits);
    return result.value;
  }

  static Future<Map<String, int>> _fileSizesIn(String directoryPath) async {
    final sizes = <String, int>{};
    final entities =
        Directory(directoryPath).list(recursive: true, followLinks: false);
    await for (final entity in entities) {
      if (entity is! File) continue;
      final path =
          posix.joinAll(split(relative(entity.path, from: directoryPath)));
      sizes[path] = await entity.length();
    }
    return {for (final path in sizes.keys.toList()..sort()) path: sizes[path]!};
  }
}

class DirectoryPluginFiles implements PluginFiles {
  const DirectoryPluginFiles(this.directoryPath, this.paths);

  static const maximumBytes = 64 * 1024 * 1024;

  final String directoryPath;
  final Set<String> paths;

  @override
  Uint8List read(String path) {
    if (!paths.contains(path)) {
      throw PluginFileException('No file "$path" in the input');
    }
    final file = File(join(directoryPath, path));
    if (file.lengthSync() > maximumBytes) {
      throw PluginFileException('"$path" is larger than 64 MB');
    }
    return file.readAsBytesSync();
  }
}
