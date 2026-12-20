// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/pages/year_in_pixels_page.dart';
import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:daily_you/widgets/year_in_pixels_tile.dart';
import 'package:daily_you/widgets/year_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/config_provider_harness.dart';
import '../support/year_in_pixels_harness.dart';

void main() {
  useTemporaryConfig();

  setUpAll(loadRobotoFonts);

  Future<void> pumpTile(WidgetTester tester, {double width = 360}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 800);
    addTearDown(tester.view.reset);
    await pumpPixelsWidget(
      tester,
      Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: YearInPixelsTile(
              entries: pixelEntriesSince(2025),
              today: pixelsToday,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('shows the compact chart for the latest year', (tester) async {
    await pumpTile(tester);

    final chart =
        tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart));
    expect(chart.compact, isTrue);
    expect(chart.year, 2026);
    expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
  });

  testWidgets('centers the title between the year dropdown and the chevron',
      (tester) async {
    await pumpTile(tester);
    final l10n =
        AppLocalizations.of(tester.element(find.byType(YearInPixelsTile)))!;

    final tile = tester.getRect(find.byType(YearInPixelsTile));
    final title = tester.getRect(find.text(l10n.statsYearInPixelsTitle));
    final dropdown = tester.getRect(find.byType(DropdownButton<int>));
    final chevron = tester.getRect(find.byIcon(Icons.chevron_right_rounded));

    expect(find.byType(YearDropdown), findsOneWidget);
    expect(title.center.dx, closeTo(tile.center.dx, 1));
    expect(dropdown.center.dy, closeTo(title.center.dy, 1));
    expect(dropdown.right, lessThan(title.left));
    expect(chevron.left, greaterThan(title.right));
  });

  testWidgets('keeps the title clear of the dropdown on a narrow tile',
      (tester) async {
    await pumpTile(tester, width: 230);
    final l10n =
        AppLocalizations.of(tester.element(find.byType(YearInPixelsTile)))!;

    final title = tester.getRect(find.text(l10n.statsYearInPixelsTitle));
    final dropdown = tester.getRect(find.byType(DropdownButton<int>));
    final chevron = tester.getRect(find.byIcon(Icons.chevron_right_rounded));

    expect(tester.takeException(), isNull);
    expect(dropdown.right, lessThanOrEqualTo(title.left));
    expect(title.right, lessThanOrEqualTo(chevron.left));
  });

  testWidgets('uses the full tile width for a legible grid', (tester) async {
    await pumpTile(tester);

    final grid = tester.getRect(find.byWidgetPredicate((widget) =>
        widget is CustomPaint &&
        widget.painter.runtimeType.toString() == '_PixelsPainter'));
    final tile = tester.getRect(find.byType(YearInPixelsTile));

    expect(grid.width / 31, greaterThan(9.5));
    expect(grid.height / 12, YearInPixelsChart.compactCellHeight);
    expect(tile.right - grid.right, lessThanOrEqualTo(16));
  });

  testWidgets('shows the not enough data message for a sparse year',
      (tester) async {
    await pumpTile(tester);
    final l10n =
        AppLocalizations.of(tester.element(find.byType(YearInPixelsTile)))!;

    expect(find.text(l10n.statisticsNotEnoughData), findsOneWidget);
  });

  testWidgets('changing the year in the dropdown does not open the page',
      (tester) async {
    await pumpTile(tester);

    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2025').last);
    await tester.pumpAndSettle();

    expect(find.byType(YearInPixelsPage), findsNothing);
    expect(
      tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart)).year,
      2025,
    );
  });

  testWidgets('tapping the tile opens the full page on the selected year',
      (tester) async {
    await pumpTile(tester);

    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2025').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(YearInPixelsChart));
    await tester.pumpAndSettle();

    expect(find.byType(YearInPixelsPage), findsOneWidget);
    expect(
      tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart)).year,
      2025,
    );
  });
}
