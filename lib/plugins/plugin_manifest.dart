// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';

import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/utils/imports/import_source.dart';

/// The plugin API this app implements, documented in docs/plugins/README.md.
const pluginApiVersion = 1;

class PluginImporter {
  const PluginImporter(
      {this.name, required this.source, this.extensions, this.mimeTypes});

  final String? name;
  final ImportSourceKind source;
  final List<String>? extensions;
  final List<String>? mimeTypes;
}

class PluginDocument {
  const PluginDocument(this.name, this.mimeType);

  final String name;
  final String mimeType;
}

class PluginExporter {
  const PluginExporter({this.name, this.document});

  final String? name;
  final PluginDocument? document;
}

class PluginManifest {
  const PluginManifest({
    required this.id,
    required this.name,
    required this.version,
    this.author,
    this.description,
    this.importer,
    this.exporter,
  });

  static final _idPattern = RegExp(r'^[a-z0-9]+([._-][a-z0-9]+)+$');
  static final _extensionPattern = RegExp(r'^[a-z0-9]{1,16}$');
  static final _mimeTypePattern = RegExp(r'^[a-z]+/([a-z0-9.+-]+|\*)$');

  final String id;
  final String name;
  final String version;
  final String? author;
  final String? description;
  final PluginImporter? importer;
  final PluginExporter? exporter;

  static PluginManifest parse(String text) {
    final Object? json;
    try {
      json = jsonDecode(text);
    } on FormatException catch (error) {
      throw PluginDataException(
          'manifest.json is not valid JSON: ${error.message}');
    }

    final root = PluginData(json, 'manifest');
    // Comes first: the other rules may differ in a later version
    final apiVersion =
        root['apiVersion'].optionalInteger(minimum: 1, maximum: 1000000) ??
            root['apiVersion'].fail('is missing');
    if (apiVersion > pluginApiVersion) {
      throw PluginDataException('The plugin needs plugin API $apiVersion, but '
          'this version of the app only supports $pluginApiVersion');
    }
    if (root['permissions'].optionalItems.isNotEmpty) {
      root['permissions'].fail('asks for something this app does not offer');
    }

    final id = root['id'].label();
    if (!_idPattern.hasMatch(id) || !isPortableFileName(id)) {
      root['id'].fail('must look like "com.example.my-plugin"');
    }
    final importer = root['importer'];
    final exporter = root['exporter'];
    if (importer.isMissing && exporter.isMissing) {
      root.fail('must have an importer or an exporter');
    }

    return PluginManifest(
      id: id,
      name: root['name'].label(maximumLength: 60),
      version: root['version'].label(maximumLength: 30),
      author: root['author'].optionalLabel(),
      description: root['description'].optionalLabel(maximumLength: 500),
      importer: importer.isMissing ? null : _parseImporter(importer),
      exporter: exporter.isMissing ? null : _parseExporter(exporter),
    );
  }

  static PluginImporter _parseImporter(PluginData data) => PluginImporter(
        name: data['name'].optionalLabel(maximumLength: 60),
        source: data['source'].optionalChoice(ImportSourceKind.values) ??
            ImportSourceKind.file,
        extensions: _parseList(data['extensions'], _extensionPattern),
        mimeTypes: _parseList(data['mimeTypes'], _mimeTypePattern),
      );

  static List<String>? _parseList(PluginData data, RegExp pattern) {
    final items = data.optionalItems;
    if (items.isEmpty) return null;
    return [
      for (final item in items)
        if (pattern.hasMatch(item.string))
          item.string
        else
          item.fail('has an unexpected format: ${jsonEncode(item.value)}')
    ];
  }

  static PluginExporter _parseExporter(PluginData data) {
    final document = data['document'];
    if (document.isMissing) {
      return PluginExporter(
          name: data['name'].optionalLabel(maximumLength: 60));
    }

    final fileName = document['name'].label();
    if (!isPortableFileName(fileName) ||
        !RegExp(r'.\.[A-Za-z0-9]+$').hasMatch(fileName)) {
      document['name'].fail('must be a file name with an extension');
    }
    final mimeType = document['mimeType'].string;
    if (!_mimeTypePattern.hasMatch(mimeType) || mimeType.endsWith('*')) {
      document['mimeType'].fail('must be a MIME type such as "text/html"');
    }
    return PluginExporter(
      name: data['name'].optionalLabel(maximumLength: 60),
      document: PluginDocument(fileName, mimeType),
    );
  }
}
