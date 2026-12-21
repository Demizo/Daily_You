// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/utils/exports/export_inclusion_picker.dart';
import 'package:daily_you/widgets/date_range_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../support/export_harness.dart';
import '../../support/test_clock.dart';

void main() {
  final harness = ExportHarness();
  useExportHarness(harness);

  ExportInclusion? inclusion;

  Future<void> openDialog(
    WidgetTester tester, {
    bool offerDateRange = true,
  }) async {
    inclusion = null;
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(
          value: TestClock(DateTime(2026, 3, 4)).provider,
        ),
        ChangeNotifierProvider.value(value: EntriesProvider.instance),
      ],
      child: MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...appLocalizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => inclusion = await pickExportInclusion(
              context,
              offerDateRange: offerDateRange,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> seedLogs(WidgetTester tester, List<DateTime> times) async {
    await tester.runAsync(() async {
      for (final time in times) {
        await harness.addEntry(time);
      }
    });
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder day(String label) => find.descendant(
        of: find.byType(DateRangeDialog),
        matching: find.text(label),
      );

  Future<void> chooseDays(WidgetTester tester, String start, String end) async {
    await tester.tap(day(start));
    await tester.tap(day(end));
    await tester.pump();
    await tap(tester, find.text('OK'));
  }

  Future<void> export(WidgetTester tester) =>
      tap(tester, find.widgetWithText(TextButton, 'Export'));

  List<DateTime> chosenTimes() =>
      [for (final entry in inclusion!.entries!) entry.timeCreate]..sort();

  testWidgets('offers no date range for preselected logs', (tester) async {
    await openDialog(tester, offerDateRange: false);

    expect(find.text('All Time'), findsNothing);
    await export(tester);

    expect(inclusion!.attachmentTypes, {...AttachmentType.values});
    expect(inclusion!.entries, isNull);
  });

  testWidgets('includes all time unless a range is chosen', (tester) async {
    await openDialog(tester);

    expect(find.text('All Time'), findsOneWidget);
    await export(tester);

    expect(inclusion!.entries, isNull);
  });

  testWidgets('includes the logs from both end days of the chosen range',
      (tester) async {
    await seedLogs(tester, [
      DateTime(2100, 3, 4, 23, 59),
      DateTime(2100, 3, 5),
      DateTime(2100, 3, 12, 23, 59),
      DateTime(2100, 3, 13),
    ]);
    await openDialog(tester);

    await tap(tester, find.text('All Time'));
    await chooseDays(tester, '5', '12');

    expect(find.text('Mar 5, 2100 – Mar 12, 2100'), findsOneWidget);
    expect(find.text('All Time'), findsNothing);
    await export(tester);

    expect(
        chosenTimes(), [DateTime(2100, 3, 5), DateTime(2100, 3, 12, 23, 59)]);
  });

  testWidgets('keeps the chosen range on one line on a narrow screen',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await seedLogs(tester, [DateTime(2100, 3, 5), DateTime(2100, 3, 12)]);
    await openDialog(tester);
    final allTimeHeight = tester.getSize(find.text('All Time')).height;

    await tap(tester, find.text('All Time'));
    await chooseDays(tester, '5', '12');

    final range = find.text('Mar 5, 2100 – Mar 12, 2100');
    expect(tester.getSize(range).height, lessThanOrEqualTo(allTimeHeight));
    expect(
      tester.getRect(range).right,
      lessThanOrEqualTo(tester.getRect(find.byType(AlertDialog)).right),
    );
  });

  testWidgets('returns to all time when the range is cleared', (tester) async {
    await seedLogs(tester, [DateTime(2100, 3, 5), DateTime(2100, 3, 20)]);
    await openDialog(tester);
    await tap(tester, find.text('All Time'));
    await chooseDays(tester, '5', '12');

    await tester.ensureVisible(find.byTooltip('Clear'));
    await tap(tester, find.byTooltip('Clear'));

    expect(find.text('All Time'), findsOneWidget);
    await export(tester);

    expect(inclusion!.entries, isNull);
  });

  testWidgets('keeps the range up to date with the logs', (tester) async {
    await seedLogs(tester, [DateTime(2100, 3, 5), DateTime(2100, 3, 20)]);
    await openDialog(tester);
    await tap(tester, find.text('All Time'));
    await chooseDays(tester, '5', '12');

    await seedLogs(tester, [DateTime(2100, 3, 6)]);
    await tester.pumpAndSettle();

    await export(tester);

    expect(chosenTimes(), [DateTime(2100, 3, 5), DateTime(2100, 3, 6)]);
  });

  testWidgets('cannot export a range without logs', (tester) async {
    await seedLogs(tester, [DateTime(2100, 3, 5), DateTime(2100, 3, 20)]);
    await openDialog(tester);
    await tap(tester, find.text('All Time'));
    await chooseDays(tester, '7', '9');

    expect(find.text('Mar 7, 2100 – Mar 9, 2100'), findsOneWidget);
    await export(tester);

    expect(
        tester
            .widget<TextButton>(find.widgetWithText(TextButton, 'Export'))
            .onPressed,
        isNull);
    expect(inclusion, isNull);
  });
}
