// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/plugins/plugin_package.dart';
import 'package:daily_you/plugins/plugins_provider.dart';
import 'package:path/path.dart' show join;

const examplePluginsPath = 'docs/plugins/examples';

Map<String, Object?> manifestJson([Map<String, Object?> changes = const {}]) =>
    {
      'apiVersion': 1,
      'id': 'com.example.test',
      'name': 'Test',
      'version': '1.0',
      'importer': <String, Object?>{},
      ...changes,
    };

Uint8List zipOf(Map<String, List<int>> files) {
  final archive = Archive();
  for (final MapEntry(key: name, value: bytes) in files.entries) {
    archive.addFile(ArchiveFile.bytes(name, bytes));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

PluginPackage packageOf(Map<String, Object?> manifest, String script) =>
    PluginPackage.read(zipOf({
      'manifest.json': utf8.encode(jsonEncode(manifest)),
      'main.js': utf8.encode(script),
    }));

PluginPackage examplePackage(String name) => PluginPackage.read(zipOf({
      for (final file in ['manifest.json', 'main.js'])
        file: File(join(examplePluginsPath, name, file)).readAsBytesSync(),
    }));

Future<InstalledPlugin> installInto(
    Directory directory, PluginPackage package) async {
  final provider = PluginsProvider(directory: () async => directory);
  await provider.install(package);
  return provider.find(package.manifest.id)!;
}
