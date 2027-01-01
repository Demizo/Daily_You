// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

/// Translates between the app's models and the JSON that plugins see. Plugins
/// depend on this format, so within one [pluginApiVersion] it may only gain
/// fields. Keep it in step with docs/plugins/daily-you-plugin.d.ts.
library;

import 'dart:io';

import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/models/tag_icon_type.dart';
import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/utils/exports/export_naming.dart';
import 'package:daily_you/utils/exports/export_snapshot.dart';
import 'package:daily_you/utils/imports/import_bundle.dart';
import 'package:daily_you/utils/tag_name_sanitizer.dart';
import 'package:path/path.dart';

const importFunctionName = 'importEntries';
const exportFunctionName = 'exportEntries';

Map<String, Object?> encodeImportInput({
  required String fileName,
  required Map<String, int> fileSizes,
  required String locale,
}) =>
    {
      'apiVersion': pluginApiVersion,
      'locale': locale,
      'fileName': fileName,
      'files': [
        for (final MapEntry(key: path, value: size) in fileSizes.entries)
          {'path': path, 'size': size}
      ],
    };

/// [filePaths] are the files the plugin could read, relative to
/// [directoryPath].
ImportBundle decodeImportResult(Object? result,
    {required String directoryPath, required Set<String> filePaths}) {
  final root = PluginData(result, 'result');
  return ImportBundle(
    categories: [
      for (final category in root['categories'].optionalItems)
        if (_tagName(category['name']) case final name?)
          ImportedCategory(
            name: name,
            color: _color(category['color']),
            icon: category['icon'].optionalLabel(),
            iconType: _iconType(category['iconType']),
          )
    ],
    tagDefinitions: [
      for (final tag in root['tags'].optionalItems)
        if (_tagName(tag['name']) case final name?)
          ImportedTagDefinition(
            name: name,
            tagType:
                tag['type'].optionalChoice(TagType.values) ?? TagType.label,
            categoryName:
                tag['category'].isMissing ? null : _tagName(tag['category']),
            color: _color(tag['color']),
            icon: tag['icon'].optionalLabel(),
            iconType: _iconType(tag['iconType']),
          )
    ],
    entries: [
      for (final entry in root['entries'].items)
        _decodeEntry(entry, directoryPath, filePaths)
    ],
  );
}

ImportedEntry _decodeEntry(
    PluginData data, String directoryPath, Set<String> filePaths) {
  final timeCreate = data['timeCreate'].time;
  final attachments = data['attachments'].optionalItems;
  return ImportedEntry(
    Entry(
      text: data['text'].optionalString ?? '',
      mood: data['mood'].optionalInteger(
          minimum: Mood.veryUnpleasant, maximum: Mood.veryPleasant),
      timeCreate: timeCreate,
      timeModified: data['timeModified'].optionalTime ?? timeCreate,
    ),
    tags: [
      for (final tag in data['tags'].optionalItems)
        if (_decodeEntryTag(tag) case final decoded?) decoded
    ],
    attachments: [
      for (final (index, attachment) in attachments.indexed)
        ImportedAttachment(
          type: attachment['type'].choice(AttachmentType.values),
          // The app shows the highest rank first
          rank: attachments.length - 1 - index,
          timeCreate: attachment['timeCreate'].optionalTime ?? timeCreate,
          media: FileMedia(File(
              join(directoryPath, _knownFile(attachment['path'], filePaths)))),
        )
    ],
  );
}

ImportedEntryTag? _decodeEntryTag(PluginData data) {
  final name = _tagName(data['name']);
  final type = data['type'].optionalChoice(TagType.values) ?? TagType.label;
  final value = type == TagType.label ? null : '${data['value'].number}';
  return name == null
      ? null
      : ImportedEntryTag(name: name, tagType: type, value: value);
}

String _knownFile(PluginData data, Set<String> filePaths) =>
    filePaths.contains(data.string)
        ? data.string
        : data.fail('is not one of the files in the input: "${data.value}"');

String? _tagName(PluginData data) {
  final name = sanitizeTagName(data.string);
  return name.isEmpty ? null : name;
}

int? _color(PluginData data) =>
    data.optionalInteger(minimum: 0, maximum: 0xFFFFFFFF);

TagIconType _iconType(PluginData data) =>
    data.optionalChoice(TagIconType.values) ?? TagIconType.character;

/// An export as a plugin sees it, and where the attachments in it really are.
class PluginExportInput {
  const PluginExportInput(this.json, this.sourcePathById);

  final Map<String, Object?> json;
  final Map<String, String> sourcePathById;
}

PluginExportInput encodeExportInput(ExportSnapshot snapshot) {
  final sourcePathById = <String, String>{};

  Map<String, Object?> encodeAttachment(NamedExportAttachment named) {
    final id = 'attachment-${sourcePathById.length + 1}';
    sourcePathById[id] = named.attachment.sourcePath;
    return {
      'id': id,
      'type': named.attachment.type.name,
      'suggestedPath': named.path,
      'timeCreate': named.attachment.timeCreate.toIso8601String(),
    };
  }

  final json = {
    'apiVersion': pluginApiVersion,
    'locale': snapshot.locale,
    'exportedAt': snapshot.exportedAt.toIso8601String(),
    'moods': [
      for (final mood in Mood.levels)
        {
          'mood': mood,
          'label': snapshot.moodLabelOf(mood),
          'icon': snapshot.levelOf(mood)?.icon,
          'iconType': snapshot.levelOf(mood)?.iconType.name,
          'color': snapshot.levelOf(mood)?.color,
        }
    ],
    'categories': [
      for (final category in snapshot.categories)
        {
          'name': category.name,
          'icon': category.icon,
          'iconType': category.iconType.name,
          'color': category.color,
        }
    ],
    'tags': [
      for (final tag in snapshot.tagDefinitions)
        {
          'name': tag.name,
          'type': tag.tagType.name,
          'category': tag.categoryName,
          'icon': tag.icon,
          'iconType': tag.iconType.name,
          'color': tag.color,
        }
    ],
    'entries': [
      for (final named in nameExportEntries(snapshot))
        {
          'text': named.exported.entry.text,
          'mood': named.exported.entry.mood,
          'timeCreate': named.exported.entry.timeCreate.toIso8601String(),
          'timeModified': named.exported.entry.timeModified.toIso8601String(),
          'tags': [
            for (final tag in named.exported.tags)
              {
                'name': tag.name,
                'type': tag.tagType.name,
                'category': tag.categoryName,
                'value': tag.value,
              }
          ],
          'attachments': [
            for (final attachment in named.attachments)
              encodeAttachment(attachment)
          ],
        }
    ],
  };
  return PluginExportInput(json, sourcePathById);
}

class PluginExportResult {
  const PluginExportResult(this.textByPath, this.attachmentSources);

  final Map<String, String> textByPath;

  /// Real file paths by the path they get in the export.
  final Map<String, String> attachmentSources;
}

PluginExportResult decodeExportResult(
    Object? result, Map<String, String> sourcePathById,
    {PluginDocument? document}) {
  final root = PluginData(result, 'result');
  final usedPaths = <String>{};

  String newPath(PluginData data) {
    final path = data.portablePath;
    return usedPaths.add(path.toLowerCase())
        ? path
        : data.fail('is used twice: "$path"');
  }

  final textByPath = {
    for (final file in root['files'].items)
      newPath(file['path']): file['text'].string
  };
  final attachmentSources = {
    for (final attachment in root['attachments'].optionalItems)
      newPath(attachment['path']): sourcePathById[attachment['id'].string] ??
          attachment['id'].fail('is not the id of an attachment in the '
              'input')
  };

  for (final path in usedPaths) {
    for (var parent = posix.dirname(path);
        parent != '.';
        parent = posix.dirname(parent)) {
      if (usedPaths.contains(parent)) {
        root.fail('uses "$parent" both as a file and as a folder');
      }
    }
  }

  if (textByPath.isEmpty && attachmentSources.isEmpty) {
    root.fail('has no files');
  }
  if (document != null &&
      (textByPath.length != 1 || !textByPath.containsKey(document.name))) {
    root['files'].fail('must contain only "${document.name}", the document '
        'that the manifest promises');
  }
  return PluginExportResult(textByPath, attachmentSources);
}
