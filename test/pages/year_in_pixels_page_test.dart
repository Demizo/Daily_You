// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/pages/year_in_pixels_page.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/utils/boundary_png.dart';
import 'package:daily_you/utils/mood_scale_visuals.dart';
import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/config_provider_harness.dart';
import '../support/year_in_pixels_harness.dart';

void main() {
  useTemporaryConfig();

  Future<void> pumpPage(WidgetTester tester, {int firstYear = 2025}) =>
      pushPixelsPage(
        tester,
        YearInPixelsPage(
          entries: pixelEntriesSince(firstYear),
          today: pixelsToday,
          initialYear: 2026,
        ),
      );

  YearPixelsOrientation shownOrientation(WidgetTester tester) => tester
      .widget<YearInPixelsChart>(find.byType(YearInPixelsChart))
      .orientation;

  final toggleIcon = find.byWidgetPredicate((widget) =>
      widget is Icon &&
      (widget.icon == Icons.table_rows_rounded ||
          widget.icon == Icons.view_week_rounded));

  Future<void> toggleOrientation(WidgetTester tester) async {
    await tester.tap(toggleIcon);
    await tester.pumpAndSettle();
  }

  Future<ui.Image> exportedImage(WidgetTester tester) async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(find
        .ancestor(
          of: find.byType(YearInPixelsChart),
          matching: find.byType(RepaintBoundary),
        )
        .first);
    final bytes = (await tester.runAsync(() => renderBoundaryPng(
          boundary,
          longerSidePixels: YearInPixelsPage.exportLongerSidePixels,
        )))!;
    final codec =
        (await tester.runAsync(() => ui.instantiateImageCodec(bytes)))!;
    return (await tester.runAsync(codec.getNextFrame))!.image;
  }

  testWidgets('shows the chart, legend and actions', (tester) async {
    await pumpPage(tester);

    final l10n =
        AppLocalizations.of(tester.element(find.byType(YearInPixelsChart)))!;
    expect(find.text(l10n.appTitle), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    for (final level in MoodScaleProvider.instance.levels) {
      expect(find.text(level.displayLabel(l10n)), findsOneWidget);
    }
  });

  Future<void> useMobileWidth(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.reset);
  }

  testWidgets('centers the segmented year chooser between back and toggle',
      (tester) async {
    await useMobileWidth(tester);
    await pumpPage(tester);

    final barCenter = tester.getCenter(find.byType(AppBar)).dx;
    final firstYear = tester.getRect(
        find.descendant(of: find.byType(AppBar), matching: find.text('2025')));
    final lastYear = tester.getRect(
        find.descendant(of: find.byType(AppBar), matching: find.text('2026')));

    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byType(DropdownButton<int>), findsNothing);
    expect((firstYear.left + lastYear.right) / 2, closeTo(barCenter, 1));
    expect(tester.getRect(find.byType(BackButton)).right,
        lessThan(firstYear.left));
    expect(tester.getRect(toggleIcon).left, greaterThan(lastYear.right));
  });

  testWidgets('centers the year dropdown when the years do not fit',
      (tester) async {
    await useMobileWidth(tester);
    await pumpPage(tester, firstYear: 2015);

    expect(find.byType(DropdownButton<int>), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
    expect(tester.getCenter(find.byType(DropdownButton<int>)).dx,
        closeTo(tester.getCenter(find.byType(AppBar)).dx, 1));
  });

  testWidgets('changes the chart year from the app bar', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.descendant(
      of: find.byType(AppBar),
      matching: find.text('2025'),
    ));
    await tester.pumpAndSettle();

    expect(
      tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart)).year,
      2025,
    );
  });

  testWidgets('toggles between vertical and horizontal charts', (tester) async {
    await pumpPage(tester);
    final l10n =
        AppLocalizations.of(tester.element(find.byType(YearInPixelsChart)))!;

    expect(shownOrientation(tester), YearPixelsOrientation.vertical);

    await toggleOrientation(tester);

    expect(shownOrientation(tester), YearPixelsOrientation.horizontal);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.text(l10n.appTitle), findsOneWidget);
  });

  for (final devicePixelRatio in [1.0, 3.0]) {
    for (final orientation in YearPixelsOrientation.values) {
      testWidgets(
          'exports the ${orientation.name} chart at a fixed size on a '
          '${devicePixelRatio}x display', (tester) async {
        tester.view.devicePixelRatio = devicePixelRatio;
        addTearDown(tester.view.resetDevicePixelRatio);
        await pumpPage(tester);
        if (orientation == YearPixelsOrientation.horizontal) {
          await toggleOrientation(tester);
        }

        final image = await exportedImage(tester);
        final chartSize = tester.getSize(find
            .ancestor(
              of: find.byType(YearInPixelsChart),
              matching: find.byType(RepaintBoundary),
            )
            .first);

        expect(
          math.max(image.width, image.height),
          closeTo(YearInPixelsPage.exportLongerSidePixels, 1),
        );
        expect(
          image.width / image.height,
          closeTo(chartSize.width / chartSize.height, 0.01),
        );
        image.dispose();
      });
    }
  }
}
