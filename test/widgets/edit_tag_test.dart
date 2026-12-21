// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/widgets/edit_tag.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/export_harness.dart';

void main() {
  final harness = ExportHarness();
  useExportHarness(harness);

  final provider = TagsProvider.instance;

  Future<Tag> addTag(WidgetTester tester, {int sortOrder = 0}) async =>
      (await tester.runAsync(
          () => harness.addTag('Walk', TagType.label, sortOrder: sortOrder)))!;

  Future<void> openEditor(WidgetTester tester, Tag? tag) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              showDialog(context: context, builder: (_) => EditTag(tag: tag)),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> confirm(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.tap(find.text('OK'));
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();
  }

  Future<Tag> storedTag(WidgetTester tester) async {
    await tester.runAsync(harness.reloadProviders);
    return provider.tags.single;
  }

  testWidgets('keeps the place of an edited tag', (tester) async {
    final walk = await addTag(tester, sortOrder: 4);
    await openEditor(tester, walk);

    await tester.enterText(find.byType(TextField), 'Stroll');
    await tester.pump();
    await confirm(tester);

    final stored = await storedTag(tester);
    expect(stored.name, 'Stroll');
    expect(stored.sortOrder, 4);
  });
}
