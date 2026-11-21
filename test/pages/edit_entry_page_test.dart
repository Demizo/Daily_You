// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/mood_scale_preset.dart';
import 'package:daily_you/models/template.dart';
import 'package:daily_you/pages/edit_entry_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/providers/templates_provider.dart';
import 'package:daily_you/widgets/entry_date_time_labels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';

void main() {
  useTemporaryConfig();

  group('default template', () {
    testWidgets('expands date and time in a new entry', (tester) async {
      TemplatesProvider.instance.templates = [
        Template(
          id: 1,
          name: 'Timestamp',
          text: '{{date:yyyy-MM-dd}} - {{time:HH:mm}}:',
          timeCreate: DateTime(2026, 1, 1),
          timeModified: DateTime(2026, 1, 1),
        ),
      ];
      addTearDown(() => TemplatesProvider.instance.templates.clear());
      changeSetting(Settings.defaultTemplate, 1);

      await tester.pumpWidget(ChangeNotifierProvider.value(
        value: MoodScaleProvider.instance,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AddEditEntryPage(createTime: DateTime(2000, 1, 1, 9, 30)),
        ),
      ));
      await tester.pumpAndSettle();

      final text =
          tester.widget<TextField>(find.byType(TextField)).controller!.text;
      await tester.pumpWidget(const SizedBox.shrink());
      // Renderer uses the current time, so check the requested format
      // rather than a fixed timestamp. Unexpanded placeholders fail this check.
      expect(text, matches(RegExp(r'^\d{4}-\d{2}-\d{2} - \d{2}:\d{2}:$')));
      expect(text, isNot(contains('2000-01-01')));
    });
  });

  group('AddEditEntryPage.mergeSharedText', () {
    test('returns the base text unchanged when there is no shared text', () {
      expect(AddEditEntryPage.mergeSharedText('template text', null),
          'template text');
      expect(AddEditEntryPage.mergeSharedText('', null), '');
    });

    test('uses the shared text alone when the base text is empty', () {
      expect(AddEditEntryPage.mergeSharedText('', 'shared'), 'shared');
    });

    test('appends the shared text as a new paragraph after existing text', () {
      expect(AddEditEntryPage.mergeSharedText('template text', 'shared'),
          'template text\n\nshared');
    });
  });

  group('new entry', () {
    testWidgets('opens on the creation time it is given', (tester) async {
      final createTime = DateTime(2026, 3, 4, 9, 30);
      MoodScaleProvider.instance.levels = MoodScalePreset.emoji.levels;
      EntryAttachmentsProvider.instance.isLoaded = true;
      tester.view.physicalSize = const Size(1600, 1600);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: EntriesProvider.instance),
          ChangeNotifierProvider.value(
              value: EntryAttachmentsProvider.instance),
          ChangeNotifierProvider.value(value: TagsProvider.instance),
          ChangeNotifierProvider.value(value: TemplatesProvider.instance),
          ChangeNotifierProvider.value(value: MoodScaleProvider.instance),
          ChangeNotifierProvider.value(value: ConfigProvider.instance),
        ],
        child: MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate,
            ...appLocalizationsDelegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: AddEditEntryPage(createTime: createTime),
        ),
      ));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(
        tester
            .widget<EntryDateTimeLabels>(find.byType(EntryDateTimeLabels))
            .dateTime,
        createTime,
      );
    });
  });
}
