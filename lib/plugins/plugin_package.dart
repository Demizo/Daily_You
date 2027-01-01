// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';

const pluginManifestFileName = 'manifest.json';
const pluginScriptFileName = 'main.js';

/// The content of a plugin's zip file, checked but not installed.
class PluginPackage {
  const PluginPackage(this.manifest, this.manifestBytes, this.scriptBytes);

  static const maximumBytes = 10 * 1024 * 1024;

  final PluginManifest manifest;
  final Uint8List manifestBytes;
  final Uint8List scriptBytes;

  static PluginPackage read(Uint8List bytes) {
    if (bytes.length > maximumBytes) _failSize();

    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } catch (_) {
      throw const PluginDataException('The file is not a zip file');
    }
    final manifestBytes = _readFile(archive, pluginManifestFileName);
    final scriptBytes = _readFile(archive, pluginScriptFileName);

    return PluginPackage(
        PluginManifest.parse(utf8.decode(manifestBytes, allowMalformed: true)),
        manifestBytes,
        scriptBytes);
  }

  static Uint8List _readFile(Archive archive, String name) {
    final file = archive.findFile(name);
    if (file == null || !file.isFile) {
      throw PluginDataException('The zip file has no $name at its top level');
    }
    if (file.size > maximumBytes) _failSize();
    return file.readBytes() ??
        (throw PluginDataException('$name could not be read'));
  }

  static Never _failSize() =>
      throw const PluginDataException('The plugin is larger than 10 MB');
}
