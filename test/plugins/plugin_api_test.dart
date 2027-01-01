// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/plugins/plugin_api.dart';
import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/utils/exports/export_snapshot.dart';
import 'package:daily_you/utils/imports/import_bundle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' show join;

import '../support/export_snapshots.dart';

Matcher failsWith(String message) => throwsA(isA<PluginDataException>()
    .having((error) => error.message, 'message', contains(message)));

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  ImportBundle decode(Object? result) => decodeImportResult(result,
      directoryPath: 'staged', filePaths: {'a.jpg', 'sub/b.mp4'});

  ImportBundle decodeEntry(Map<String, Object?> entry) => decode({
        'entries': [
          {'timeCreate': '2026-03-04', ...entry}
        ]
      });

  group('import result', () {
    test('fills in defaults', () {
      final entry = decodeEntry({}).entries.single;
      expect(entry.entry.text, '');
      expect(entry.entry.mood, isNull);
      expect(entry.entry.timeCreate, DateTime(2026, 3, 4));
      expect(entry.entry.timeModified, DateTime(2026, 3, 4));
    });

    test('converts times with an offset to local time', () {
      final entry =
          decodeEntry({'timeCreate': '2026-03-04T10:00:00Z'}).entries.single;
      expect(entry.entry.timeCreate, DateTime.utc(2026, 3, 4, 10).toLocal());
      expect(entry.entry.timeCreate.isUtc, isFalse);
    });

    test('reads tags and ranks the first attachment highest', () {
      final bundle = decode({
        'categories': [
          {'name': 'Health', 'color': 0xFF00FF00}
        ],
        'tags': [
          {'name': 'sleep', 'type': 'tracker', 'category': 'Health'}
        ],
        'entries': [
          {
            'timeCreate': '2026-03-04',
            'tags': [
              {'name': '#walk'},
              {'name': '#'},
              {'name': 'sleep', 'type': 'tracker', 'value': 7.5},
            ],
            'attachments': [
              {'type': 'image', 'path': 'a.jpg'},
              {'type': 'video', 'path': 'sub/b.mp4'},
            ],
          }
        ],
      });

      expect(bundle.categories.single.color, 0xFF00FF00);
      expect(bundle.tagDefinitions.single.categoryName, 'Health');
      final entry = bundle.entries.single;
      expect(entry.tags.map((tag) => (tag.name, tag.tagType, tag.value)), [
        ('walk', TagType.label, null),
        ('sleep', TagType.tracker, '7.5'),
      ]);
      expect(entry.attachments.map((attachment) => attachment.rank), [1, 0]);
      expect((entry.attachments.last.media as FileMedia).file.path,
          join('staged', 'sub/b.mp4'));
    });

    for (final (entry, message) in [
      ({'timeCreate': null}, 'result.entries[0].timeCreate must be a string'),
      ({'timeCreate': 'yesterday'}, 'ISO 8601'),
      ({'mood': 6}, 'result.entries[0].mood must be a whole number'),
      ({'mood': 2.5}, 'whole number'),
      ({'text': 5}, 'text must be a string'),
      ({'tags': 'walk'}, 'tags must be an array'),
      (
        {
          'tags': [
            {'name': 'sleep', 'type': 'tracker'}
          ]
        },
        'tags[0].value must be a number'
      ),
      (
        {
          'attachments': [
            {'type': 'image', 'path': '../../secret'}
          ]
        },
        'not one of the files'
      ),
    ]) {
      test('rejects the entry $entry',
          () => expect(() => decodeEntry(entry), failsWith(message)));
    }

    test('rejects something else entirely', () {
      expect(() => decode(null), failsWith('result must be an object'));
      expect(() => decode({}), failsWith('result.entries must be an array'));
    });
  });

  test('export input does not reveal where attachments are stored', () {
    final input = encodeExportInput(snapshotOf([
      exportEntry(DateTime(2026, 3, 4), attachments: [
        ExportAttachment(
            type: AttachmentType.image,
            rank: 0,
            timeCreate: DateTime(2026, 3, 4),
            sourcePath: '/home/someone/secret.jpg')
      ])
    ]));

    expect(input.json.toString(), isNot(contains('someone')));
    expect(input.sourcePathById, {'attachment-1': '/home/someone/secret.jpg'});
  });

  group('export result', () {
    PluginExportResult decode(List<String> paths,
            {List<Object> attachments = const [], PluginDocument? document}) =>
        decodeExportResult({
          'files': [
            for (final path in paths) {'path': path, 'text': ''}
          ],
          'attachments': attachments,
        }, {
          'attachment-1': '/real.jpg'
        }, document: document);

    test('maps attachments to their real files', () {
      final result = decode([
        'a/b.txt'
      ], attachments: [
        {'id': 'attachment-1', 'path': 'a/c.jpg'}
      ]);
      expect(result.textByPath.keys, ['a/b.txt']);
      expect(result.attachmentSources, {'a/c.jpg': '/real.jpg'});
    });

    for (final path in [
      '',
      '/etc/passwd',
      '../up',
      'a/../../up',
      r'a\b',
      'C:x',
      'a//b',
      './a',
      'nul.txt',
      'a. ',
      'a.',
      'line\nbreak',
    ]) {
      test('rejects the path "$path"',
          () => expect(() => decode([path]), failsWith('path')));
    }

    test('rejects clashing paths, unknown ids and missing files', () {
      expect(() => decode(['a.txt', 'A.txt']), failsWith('used twice'));
      expect(() => decode(['a', 'a/b']), failsWith('both as a file'));
      expect(() => decode([]), failsWith('has no files'));
      expect(
          () => decode([
                'a'
              ], attachments: [
                {'id': '/etc/passwd', 'path': 'b'}
              ]),
          failsWith('not the id'));
      expect(
          () => decode(['b.txt'],
              document: const PluginDocument('a.txt', 'text/plain')),
          failsWith('only "a.txt"'));
    });
  });
}
