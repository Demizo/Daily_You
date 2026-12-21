// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/widgets/tag_attachment_source.dart';
import 'package:daily_you/widgets/tag_chip.dart';
import 'package:daily_you/widgets/tag_picker_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';

void main() {
  useTemporaryConfig();

  Tag tag(int id, String name) => Tag(
      id: id,
      name: name,
      tagType: TagType.label,
      timeCreate: DateTime(2026),
      timeModified: DateTime(2026));

  setUp(
      () => TagsProvider.instance.tags = [tag(1, 'Walk'), tag(2, 'Run club')]);
  tearDown(() => TagsProvider.instance.tags = []);

  Future<void> pumpAttachPicker(WidgetTester tester) =>
      tester.pumpWidget(ChangeNotifierProvider.value(
        value: TagsProvider.instance,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TagPickerDialog(
              mode: TagPickerMode.attach, source: TagAttachmentSource()),
        ),
      ));

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(SearchBar), text);
    await tester.pumpAndSettle();
  }

  final addButton = find.byKey(const ValueKey('addButton'));

  group('search', () {
    testWidgets('lists a match typed with a trailing space', (tester) async {
      await pumpAttachPicker(tester);

      await search(tester, 'Walk ');

      expect(find.widgetWithText(TagChip, 'Walk'), findsOneWidget);
    });

    testWidgets('does not offer to create a name that is taken',
        (tester) async {
      await pumpAttachPicker(tester);

      await search(tester, 'Walk ');

      expect(addButton, findsNothing);
    });

    testWidgets('offers to create a new name typed with a trailing space',
        (tester) async {
      await pumpAttachPicker(tester);

      await search(tester, 'Swim ');

      expect(addButton, findsOneWidget);
    });
  });
}
