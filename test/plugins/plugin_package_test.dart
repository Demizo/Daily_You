// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';

import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/plugins/plugin_package.dart';
import 'package:daily_you/utils/imports/import_source.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/plugin_packages.dart';

Matcher failsWith(String message) => throwsA(isA<PluginDataException>()
    .having((error) => error.message, 'message', contains(message)));

void main() {
  PluginManifest parse(Map<String, Object?> changes) =>
      PluginManifest.parse(jsonEncode(manifestJson(changes)));

  test('reads a full manifest', () {
    final manifest = parse({
      'author': 'Me',
      'importer': {
        'name': 'From zip',
        'source': 'archive',
        'extensions': ['zip'],
        'mimeTypes': ['application/zip'],
      },
      'exporter': {
        'document': {'name': 'a.html', 'mimeType': 'text/html'}
      },
      'somethingNew': true,
    });

    expect(manifest.id, 'com.example.test');
    expect(manifest.author, 'Me');
    expect(manifest.importer!.source, ImportSourceKind.archive);
    expect(manifest.importer!.extensions, ['zip']);
    expect(manifest.exporter!.document!.name, 'a.html');
  });

  test('uses the defaults for an empty importer', () {
    final importer = parse({}).importer!;
    expect(importer.source, ImportSourceKind.file);
    expect(importer.extensions, isNull);
  });

  for (final (changes, message) in [
    ({'apiVersion': null}, 'apiVersion is missing'),
    ({'apiVersion': 2, 'id': 5}, 'needs plugin API 2'),
    (
      {
        'permissions': ['network']
      },
      'permissions'
    ),
    ({'id': '../../evil'}, 'manifest.id'),
    ({'id': 'single'}, 'manifest.id'),
    ({'id': 'con.example'}, 'manifest.id'),
    ({'name': ' '}, 'manifest.name must not be empty'),
    ({'name': 'x' * 61}, 'manifest.name'),
    ({'version': 1}, 'manifest.version must be a string'),
    ({'importer': null}, 'importer or an exporter'),
    ({'importer': 'yes'}, 'manifest.importer must be an object'),
    (
      {
        'importer': {'source': 'url'}
      },
      '"file", "archive"'
    ),
    (
      {
        'importer': {
          'extensions': ['.csv']
        }
      },
      'extensions[0]'
    ),
    (
      {
        'exporter': {
          'document': {'name': '../a.html', 'mimeType': 'text/html'}
        }
      },
      'document.name'
    ),
    (
      {
        'exporter': {
          'document': {'name': 'a.html', 'mimeType': 'html'}
        }
      },
      'document.mimeType'
    ),
  ]) {
    test('rejects $changes',
        () => expect(() => parse(changes), failsWith(message)));
  }

  test('rejects files that are not a plugin', () {
    final manifest = utf8.encode(jsonEncode(manifestJson()));
    expect(() => PluginPackage.read(utf8.encode('hello')), failsWith(''));
    expect(() => PluginPackage.read(zipOf({'manifest.json': manifest})),
        failsWith('no main.js'));
    expect(
        () => PluginPackage.read(
            zipOf({'folder/manifest.json': manifest, 'folder/main.js': []})),
        failsWith('no manifest.json'));
    expect(
        () => PluginPackage.read(
            zipOf({'manifest.json': utf8.encode('{'), 'main.js': []})),
        failsWith('not valid JSON'));
    expect(
        () => PluginPackage.read(zipOf({
              'manifest.json': manifest,
              'main.js': List.filled(PluginPackage.maximumBytes + 1, 32)
            })),
        failsWith('larger than'));
  });
}
