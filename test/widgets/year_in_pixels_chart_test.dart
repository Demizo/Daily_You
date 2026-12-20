// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/config_provider_harness.dart';
import '../support/year_in_pixels_harness.dart';

void main() {
  useTemporaryConfig();

  Size gridSize(WidgetTester tester) => tester
      .widget<CustomPaint>(find.descendant(
        of: find.byType(YearInPixelsChart),
        matching: find.byWidgetPredicate((widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_PixelsPainter'),
      ))
      .size;

  testWidgets('vertical chart has months as columns and days as rows',
      (tester) async {
    await pumpPixelsWidget(
      tester,
      const Scaffold(
        body: SingleChildScrollView(
          child: YearInPixelsChart(year: 2026, dayColors: {}),
        ),
      ),
    );

    final size = gridSize(tester);
    expect(size.height, greaterThan(size.width));
    expect((size.width / 12) / (size.height / 31),
        closeTo(YearInPixelsChart.cellAspectRatio, 0.001));
  });

  testWidgets('horizontal chart has months as rows and days as columns',
      (tester) async {
    await pumpPixelsWidget(
      tester,
      const Scaffold(
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: YearInPixelsChart(
            year: 2026,
            dayColors: {},
            orientation: YearPixelsOrientation.horizontal,
          ),
        ),
      ),
    );

    final size = gridSize(tester);
    expect(size.width, greaterThan(size.height));
    expect((size.width / 31) / (size.height / 12),
        closeTo(YearInPixelsChart.cellAspectRatio, 0.001));
  });

  testWidgets('compact chart fills its width with single letter month labels',
      (tester) async {
    await pumpPixelsWidget(
      tester,
      const Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 340,
            child: YearInPixelsChart.compact(year: 2026, dayColors: {}),
          ),
        ),
      ),
    );

    final size = gridSize(tester);
    expect(size.height, 12 * YearInPixelsChart.compactCellHeight);
    expect(size.width / 31, greaterThan(9.5));
    expect(tester.getSize(find.byType(YearInPixelsChart)).width,
        closeTo(340, 0.01));
    expect(
      tester.getRect(find.text('J').first).left,
      lessThan(tester.getTopLeft(find.byType(CustomPaint).last).dx),
    );
    expect(find.text('J'), findsNWidgets(3));
    expect(find.text('F'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);
    expect(find.text('Jan'), findsNothing);
  });
}
