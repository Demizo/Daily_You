// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';

import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/utils/imports/import_bundle.dart';
import 'package:daily_you/utils/imports/import_source.dart';
import 'package:daily_you/utils/tag_name_sanitizer.dart';
import 'package:intl/intl.dart';

Future<ImportBundle> parsePixels(ImportSource source) async {
  final root = json.decode(utf8.decode(await source.file.readAsBytes()));
  final moodEntries = [
    for (final entry in root as List<dynamic>)
      if ((entry['type'] as String?)?.toLowerCase() == 'mood')
        entry as Map<String, dynamic>,
  ];

  final categoryNames = <String>{};
  final tagDefinitions = <String, ImportedTagDefinition>{};
  for (final entry in moodEntries) {
    for (final group in _tagGroups(entry)) {
      if (group.categoryName.isNotEmpty) categoryNames.add(group.categoryName);
      for (final name in group.tagNames) {
        tagDefinitions.putIfAbsent(
            name.toLowerCase(),
            () => ImportedTagDefinition(
                  name: name,
                  tagType: TagType.label,
                  categoryName:
                      group.categoryName.isEmpty ? null : group.categoryName,
                ));
      }
    }
  }

  return ImportBundle(
    categories: [
      for (final name in categoryNames) ImportedCategory(name: name),
    ],
    tagDefinitions: tagDefinitions.values.toList(),
    entries: [for (final entry in moodEntries) _parseEntry(entry)],
  );
}

ImportedEntry _parseEntry(Map<String, dynamic> entry) {
  final timeCreate = DateFormat("yyyy-MM-dd").parse(entry['date']);
  final scores = (entry['scores'] as List<dynamic>).cast<int>();
  final averageScore = scores.reduce((a, b) => a + b) ~/ scores.length;

  return ImportedEntry(
    Entry(
      text: entry['notes'] ?? '',
      mood: Mood.fromRating(averageScore),
      timeCreate: timeCreate,
      timeModified: timeCreate,
    ),
    tags: [
      for (final group in _tagGroups(entry))
        for (final name in group.tagNames)
          ImportedEntryTag(name: name, tagType: TagType.label),
    ],
  );
}

Iterable<({String categoryName, List<String> tagNames})> _tagGroups(
    Map<String, dynamic> entry) sync* {
  for (final group in (entry['tags'] as List<dynamic>?) ?? const []) {
    yield (
      categoryName: sanitizeTagName((group['type'] as String?) ?? ''),
      tagNames: [
        for (final name in (group['entries'] as List<dynamic>?) ?? const [])
          if (sanitizeTagName(name as String).isNotEmpty) sanitizeTagName(name),
      ],
    );
  }
}
