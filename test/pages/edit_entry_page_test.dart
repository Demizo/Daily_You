// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/template.dart';
import 'package:daily_you/pages/edit_entry_page.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/providers/templates_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../support/config_provider_harness.dart';

void main() {
  group('default template', () {
    useTemporaryConfig();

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
          home: const AddEditEntryPage(),
        ),
      ));
      await tester.pumpAndSettle();

      final text =
          tester.widget<TextField>(find.byType(TextField)).controller!.text;
      await tester.pumpWidget(const SizedBox.shrink());
      // Renderer uses the current time, so check the requested format
      // rather than a fixed timestamp. Unexpanded placeholders fail this check.
      expect(text, matches(RegExp(r'^\d{4}-\d{2}-\d{2} - \d{2}:\d{2}:$')));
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
}
