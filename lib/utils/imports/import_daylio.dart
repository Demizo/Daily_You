// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:io';

import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/models/tag_icon_type.dart';
import 'package:daily_you/storage/local_file_store.dart';
import 'package:daily_you/utils/generated/tag_icon_registry.dart';
import 'package:daily_you/utils/imports/import_bundle.dart';
import 'package:daily_you/utils/imports/import_source.dart';
import 'package:daily_you/utils/imports/import_text.dart';
import 'package:daily_you/utils/imports/import_time.dart';
import 'package:daily_you/utils/tag_name_sanitizer.dart';
import 'package:html2md/html2md.dart' as html2md;
import 'package:path/path.dart';

const _userAddedMoodNameId = -1;
const _attachmentTypeByAssetType = {
  1: AttachmentType.image,
  2: AttachmentType.audio,
};

typedef _DaylioMood = ({int level, String? tagName});

typedef _DaylioScale = ({
  String name,
  DateTime? timeCreate,
  Map<int, int> positionByValueId,
});

typedef _DaylioCatalog = ({
  Map<int, _DaylioMood> moods,
  Map<int, String> tagNames,
  Map<int, _DaylioScale> scales,
  Map<dynamic, dynamic> assets,
  Map<String, File> assetFiles,
});

Future<ImportBundle> parseDaylio(ImportSource source,
    {required String moodCategoryName}) async {
  final backupName = (await LocalFileStore(source.directoryPath).list())
      .firstWhere((name) => name.endsWith('backup.daylio'),
          orElse: () => throw Exception('backup.daylio not found in archive'));
  final encoded = utf8
      .decode(await File(join(source.directoryPath, backupName)).readAsBytes())
      .replaceAll('\r', '')
      .replaceAll('\n', '');
  final backup = json.decode(utf8.decode(base64.decode(encoded)));

  final groups = _sortedByOrder(backup['tag_groups']);
  final categoryNameByGroupId = <int, String>{};
  final categories = <ImportedCategory>[];
  for (final group in groups) {
    final groupId = group['id'] as int?;
    final name = sanitizeTagName((group['name'] as String?) ?? '');
    if (groupId == null || name.isEmpty) continue;
    categoryNameByGroupId[groupId] = name;
    categories.add(ImportedCategory(name: name));
  }

  final tagNameById = <int, String>{};
  final tagDefinitions = <ImportedTagDefinition>[];
  for (final tag in _sortedByOrder(backup['tags'])) {
    final tagId = tag['id'] as int?;
    final name = sanitizeTagName((tag['name'] as String?) ?? '');
    if (tagId == null || name.isEmpty) continue;
    tagNameById[tagId] = name;
    tagDefinitions.add(ImportedTagDefinition(
      name: name,
      tagType: TagType.label,
      categoryName: categoryNameByGroupId[tag['id_tag_group']],
      timeCreate: _instantOf(tag['createdAt']),
    ));
  }

  final dayEntries = backup['dayEntries'] as List<dynamic>;

  final moods = _parseMoods(backup['customMoods']);
  final activityNames = {
    for (final name in tagNameById.values) name.toLowerCase(),
  };
  final moodTagNames = {
    for (final entry in dayEntries)
      if (moods[entry['mood']]?.tagName case final name?)
        if (!activityNames.contains(name.toLowerCase())) name,
  };
  if (moodTagNames.isNotEmpty) {
    categories.add(ImportedCategory(
      name: moodCategoryName,
      icon: TagIconKey.sentimentVerySatisfied,
      iconType: TagIconType.materialIcon,
    ));
    tagDefinitions.addAll([
      for (final name in moodTagNames)
        ImportedTagDefinition(
          name: name,
          tagType: TagType.label,
          categoryName: moodCategoryName,
        ),
    ]);
  }

  final scales = _parseScales(backup['scales']);
  tagDefinitions.addAll([
    for (final scale in scales.values)
      ImportedTagDefinition(
        name: scale.name,
        tagType: TagType.tracker,
        timeCreate: scale.timeCreate,
      ),
  ]);

  final catalog = (
    moods: moods,
    tagNames: tagNameById,
    scales: scales,
    assets: {
      for (final asset in backup['assets'] as List<dynamic>) asset['id']: asset,
    },
    assetFiles: await _assetFilesByChecksum(source),
  );

  final takenTimes = <DateTime>{};

  return ImportBundle(
    categories: categories,
    tagDefinitions: tagDefinitions,
    entries: [
      for (final entry in dayEntries)
        _parseEntry(entry, _unusedTime(_timeOf(entry), takenTimes), catalog),
    ],
  );
}

List<dynamic> _sortedByOrder(Object? items) =>
    List<dynamic>.from((items as List?) ?? const [])
      ..sort((a, b) =>
          ((a['order'] as int?) ?? 0).compareTo((b['order'] as int?) ?? 0));

DateTime? _instantOf(Object? millisecondsSinceEpoch) =>
    millisecondsSinceEpoch is int
        ? DateTime.fromMillisecondsSinceEpoch(millisecondsSinceEpoch)
        : null;

Map<int, _DaylioMood> _parseMoods(Object? moods) {
  final parsed = <int, _DaylioMood>{};
  for (final mood in (moods as List?) ?? const []) {
    final name = sanitizeTagName((mood['custom_name'] as String?) ?? '');
    final addedByUser = mood['predefined_name_id'] == _userAddedMoodNameId;
    parsed[mood['id'] as int] = (
      level: Mood.fromRating(mood['mood_group_id'] as int, bestFirst: true),
      tagName: addedByUser && name.isNotEmpty ? name : null,
    );
  }
  return parsed;
}

Map<int, _DaylioScale> _parseScales(Object? scales) {
  final parsed = <int, _DaylioScale>{};
  for (final scale in _sortedByOrder(scales)) {
    final name = sanitizeTagName((scale['name'] as String?) ?? '');
    if (name.isEmpty) continue;
    final values = _sortedByOrder(scale['text_scale']?['values']);
    parsed[scale['id'] as int] = (
      name: name,
      timeCreate: _instantOf(scale['created_at']),
      positionByValueId: {
        for (final (index, value) in values.indexed)
          value['id'] as int: index + 1,
      },
    );
  }
  return parsed;
}

Future<Map<String, File>> _assetFilesByChecksum(ImportSource source) async {
  final assetsFolder = Directory(join(source.directoryPath, 'assets'));
  if (!await assetsFolder.exists()) return {};

  return {
    for (final file in await assetsFolder.list(recursive: true).toList())
      if (file is File) basenameWithoutExtension(file.path): file,
  };
}

DateTime _timeOf(Map<String, dynamic> entry) => wallClockOf(
    DateTime.fromMillisecondsSinceEpoch(entry['datetime'], isUtc: true)
        .add(Duration(milliseconds: entry['timeZoneOffset'] ?? 0)));

DateTime _unusedTime(DateTime time, Set<DateTime> takenTimes) {
  while (!takenTimes.add(time)) {
    time = time.add(const Duration(seconds: 1));
  }
  return time;
}

String? _scaleValueOf(Map<String, dynamic> scaleValue, _DaylioScale scale) {
  final number = scaleValue['number_value'] as num?;
  if (number == null) {
    return scale.positionByValueId[scaleValue['id_text_scale_value']]
        ?.toString();
  }
  return number == number.truncate() ? '${number.truncate()}' : '$number';
}

ImportedEntry _parseEntry(
    Map<String, dynamic> entry, DateTime timeCreate, _DaylioCatalog catalog) {
  final note = entry['note'] as String? ?? '';
  final mood = catalog.moods[entry['mood']];

  final media = <(AttachmentType, File)>[];
  for (final assetId in (entry['assets'] as List?)?.cast<int>() ?? <int>[]) {
    final asset = catalog.assets[assetId];
    if (asset == null) continue;
    final type = _attachmentTypeByAssetType[asset['type']];
    final file = catalog.assetFiles[asset['checksum']];
    if (type != null && file != null) media.add((type, file));
  }

  return ImportedEntry(
    Entry(
      text: titledText(
          entry['note_title'], note.isEmpty ? null : html2md.convert(note)),
      mood: mood?.level,
      timeCreate: timeCreate,
      timeModified: timeCreate,
    ),
    tags: [
      for (final tagId in (entry['tags'] as List?)?.cast<int>() ?? <int>[])
        if (catalog.tagNames[tagId] case final name?)
          ImportedEntryTag(name: name, tagType: TagType.label),
      if (mood?.tagName case final name?)
        ImportedEntryTag(name: name, tagType: TagType.label),
      for (final scaleValue in (entry['scaleValues'] as List?) ?? const [])
        if (catalog.scales[scaleValue['id_scale']] case final scale?)
          if (_scaleValueOf(scaleValue, scale) case final value?)
            ImportedEntryTag(
                name: scale.name, tagType: TagType.tracker, value: value),
    ],
    attachments: [
      for (final (index, (type, file)) in media.indexed)
        ImportedAttachment(
          type: type,
          rank: media.length - 1 - index,
          timeCreate: timeCreate,
          media: FileMedia(file),
        ),
    ],
  );
}
