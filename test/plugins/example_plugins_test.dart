// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/storage/storage_picker.dart';
import 'package:daily_you/utils/exports/export_runner.dart';
import 'package:daily_you/utils/zip_utils.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' show basename, join;

import '../support/export_harness.dart';
import '../support/plugin_packages.dart';

/// Runs the documented examples through the real import and export flows.
void main() {
  final harness = ExportHarness();
  useExportHarness(harness);
  setUpAll(() => initializeDateFormatting('en'));

  Directory plugins() =>
      Directory(join(harness.supportDirectory.path, 'plugins'));

  Future<String> writeInput(String name, String content) async {
    final file = File(join(harness.workDirectory.path, name));
    await file.writeAsString(content);
    return file.path;
  }

  testWidgets('the CSV importer adds entries and tags', (tester) async {
    final context = await harness.pumpContext(tester);
    await tester.runAsync(() async {
      final plugin =
          await installInto(plugins(), examplePackage('csv-importer'));
      final path = await writeInput(
          'my.csv',
          'date,mood,tags,text\r\n'
              '2026-03-04,4,walk; friends,"Sunny, ""at last"""\r\n'
              '2026-03-05,,,Two\n');

      final outcome = await plugin.importOption!.run(context, (_) {},
          pickFile: ({allowedExtensions, mimeTypes}) async {
        expect(allowedExtensions, ['csv']);
        return PickedFile(path);
      });

      expect(outcome.error, isNull);
      expect(outcome.succeeded, isTrue);
      final entries = EntriesProvider.instance.entries;
      expect(entries, hasLength(2));
      final first = entries
          .singleWhere((entry) => entry.timeCreate == DateTime(2026, 3, 4));
      expect(first.text, 'Sunny, "at last"');
      expect(first.mood, 4);
      expect(
          TagsProvider.instance.getEntryTagsForEntry(first.id!), hasLength(2));
      expect(harness.temporaryDirectory.listSync(), isEmpty);
    });
  });

  testWidgets('a failing import saves nothing and names the plugin',
      (tester) async {
    final context = await harness.pumpContext(tester);
    await tester.runAsync(() async {
      final plugin =
          await installInto(plugins(), examplePackage('csv-importer'));
      final path =
          await writeInput('my.csv', 'date,mood\n2026-03-04,4\n2026-03-05,9');

      final outcome = await plugin.importOption!.run(context, (_) {},
          pickFile: ({allowedExtensions, mimeTypes}) async => PickedFile(path));

      expect(outcome.error, isA<PluginException>());
      expect(
          '${outcome.error}',
          allOf(startsWith('Simple CSV 1.0.0: '),
              contains('result.entries[1].mood')));
      expect(EntriesProvider.instance.entries, isEmpty);
    });
  });

  testWidgets('an archive importer reads the extracted files', (tester) async {
    final context = await harness.pumpContext(tester);
    await tester.runAsync(() async {
      final plugin = await installInto(
          plugins(),
          packageOf(
              manifestJson({
                'importer': {'source': 'archive'}
              }),
              'export const importEntries = async ({ files, fileName }) => ({'
              'entries: [{ timeCreate: "2026-03-04", '
              'text: fileName + ":" + files.map((f) => f.path + "=" + '
              'host.readText(f.path)).join() }] })'));
      final path = join(harness.workDirectory.path, 'in.zip');
      await File(path).writeAsBytes(zipOf({
        'b.txt': [66],
        'a/a.txt': [65],
      }));

      final outcome = await plugin.importOption!.run(context, (_) {},
          pickFile: ({allowedExtensions, mimeTypes}) async => PickedFile(path));

      expect(outcome.error, isNull);
      expect(EntriesProvider.instance.entries.single.text,
          'in.zip:a/a.txt=A,b.txt=B');
    });
  });

  testWidgets('the HTML exporter writes a page with attachments',
      (tester) async {
    final context = await harness.pumpContext(tester);
    await tester.runAsync(() async {
      final plugin =
          await installInto(plugins(), examplePackage('html-exporter'));
      final sleep = await harness.addTag('sleep', TagType.tracker);
      await harness
          .addEntry(DateTime(2026, 3, 4), text: 'a <good> day', mood: 4, tags: [
        SeededTag(sleep, value: '7.5')
      ], attachments: const [
        SeededAttachment(AttachmentType.image, 'a.jpg', [1, 2, 3])
      ]);

      Future<File> export(Set<AttachmentType> types) async {
        for (final file in harness.destinationDirectory.listSync()) {
          await file.delete();
        }
        final outcome = await runExport(context, (_) {},
            option: plugin.exportOption!,
            pickInclusion: (_, {required offerDateRange}) async =>
                (attachmentTypes: types, entries: null),
            pickDirectory: () async =>
                PickedDirectory(harness.destinationDirectory.path));
        expect(outcome.error, isNull);
        return harness.destinationDirectory.listSync().single as File;
      }

      final page = await export({});
      expect(
          basename(page.path),
          matches(RegExp(
              r'^daily_you_com\.example\.html-exporter_export_.+\.html$')));
      expect(page.readAsStringSync(),
          allOf(contains('a &lt;good&gt; day'), contains('sleep: 7.5')));

      final zip = await export({AttachmentType.image});
      final extracted = join(harness.workDirectory.path, 'extracted');
      await ZipUtils.extract(zip.path, extracted);
      final source = RegExp('img src="([^"]+)"')
          .firstMatch(File(join(extracted, 'journal.html')).readAsStringSync())!
          .group(1)!;
      expect(File(join(extracted, source)).readAsBytesSync(), [1, 2, 3]);
    });
  });

  testWidgets('the year in review exports highlights of the latest year',
      (tester) async {
    final context = await harness.pumpContext(tester);
    await tester.runAsync(() async {
      final plugin =
          await installInto(plugins(), examplePackage('year-in-review'));
      final tag = await harness.addTag('</script>walk', TagType.label);
      final year = DateTime.now().year - 1;
      await harness.addEntry(DateTime(year - 1, 5, 4), attachments: const [
        SeededAttachment(AttachmentType.image, 'old.jpg', [9])
      ]);
      await harness
          .addEntry(DateTime(year, 3, 4), text: 'secret', mood: 4, tags: [
        SeededTag(tag)
      ], attachments: const [
        SeededAttachment(AttachmentType.image, 'a.jpg', [1, 2, 3]),
        SeededAttachment(AttachmentType.audio, 'b.mp3', [4]),
      ]);

      final outcome = await runExport(context, (_) {},
          option: plugin.exportOption!,
          pickInclusion: (_, {required offerDateRange}) async =>
              (attachmentTypes: AttachmentType.values.toSet(), entries: null),
          pickDirectory: () async =>
              PickedDirectory(harness.destinationDirectory.path));
      expect(outcome.error, isNull);

      final extracted = join(harness.workDirectory.path, 'extracted');
      await ZipUtils.extract(
          harness.destinationDirectory.listSync().single.path, extracted);
      final files = Directory(extracted)
          .listSync(recursive: true)
          .whereType<File>()
          .toList();
      expect(files, hasLength(2));
      final page =
          File(join(extracted, 'year-in-review.html')).readAsStringSync();
      expect(
          page,
          allOf(contains('<title>$year in review</title>'),
              contains(r'\u003c/script>walk'), isNot(contains('secret'))));
      expect('</script>'.allMatches(page), hasLength(1));
      final photo = files.singleWhere((file) => !file.path.endsWith('.html'));
      expect(photo.readAsBytesSync(), [1, 2, 3]);
      expect(page, contains(basename(photo.path)));
    });
  });
}
