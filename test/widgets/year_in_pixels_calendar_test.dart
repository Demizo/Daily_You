// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/pages/year_in_pixels_page.dart';
import 'package:daily_you/utils/count_format.dart';
import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:daily_you/widgets/year_in_pixels_tile.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/config_provider_harness.dart';
import '../support/year_in_pixels_harness.dart';

class _Pixels {
  _Pixels(this.data, this.width, this.origin);

  final ByteData data;
  final int width;
  final Offset origin;

  Color colorAt(double x, double y) {
    final offset =
        ((y - origin.dy).floor() * width + (x - origin.dx).floor()) * 4;
    return Color.fromARGB(
      data.getUint8(offset + 3),
      data.getUint8(offset),
      data.getUint8(offset + 1),
      data.getUint8(offset + 2),
    );
  }
}

void main() {
  useTemporaryConfig();

  setUpAll(loadRobotoFonts);

  const persian = Locale('fa');
  const red = Color(0xFFFF0000);

  final entries = [
    Entry(
      text: '',
      mood: Mood.veryUnpleasant,
      timeCreate: DateTime(2026, 3, 1, 9),
      timeModified: DateTime(2026, 3, 1, 9),
    ),
    Entry(
      text: '',
      mood: Mood.veryUnpleasant,
      timeCreate: DateTime(2026, 3, 21, 9),
      timeModified: DateTime(2026, 3, 21, 9),
    ),
  ];

  void useJalali() => changeSetting(Settings.calendarSystem, 'jalali');

  void useMobileWidth(WidgetTester tester) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.reset);
  }

  Rect gridRect(WidgetTester tester) =>
      tester.getRect(find.byWidgetPredicate((widget) =>
          widget is CustomPaint &&
          widget.painter.runtimeType.toString() == '_PixelsPainter'));

  Future<_Pixels> capture(WidgetTester tester, GlobalKey key) async {
    final boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = (await tester.runAsync(() => boundary.toImage()))!;
    final data = (await tester
        .runAsync(() => image.toByteData(format: ui.ImageByteFormat.rawRgba)))!;
    final pixels =
        _Pixels(data, image.width, tester.getTopLeft(find.byKey(key)));
    image.dispose();
    return pixels;
  }

  Future<GlobalKey> pumpCompactChart(
    WidgetTester tester, {
    required int year,
    Map<DateTime, Color> dayColors = const {},
    Locale? locale,
  }) async {
    useMobileWidth(tester);
    final key = GlobalKey();
    await pumpPixelsWidget(
      tester,
      Scaffold(
        body: Align(
          alignment: Alignment.topCenter,
          child: RepaintBoundary(
            key: key,
            child: SizedBox(
              width: 340,
              child: YearInPixelsChart.compact(
                year: year,
                dayColors: dayColors,
              ),
            ),
          ),
        ),
      ),
      locale: locale,
    );
    return key;
  }

  group('Jalali calendar', () {
    setUp(useJalali);

    testWidgets(
        'lists Jalali years in the tile dropdown and opens the page on the '
        'selected one', (tester) async {
      useMobileWidth(tester);
      await pumpPixelsWidget(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: YearInPixelsTile(entries: entries, today: pixelsToday),
          ),
        ),
      );

      expect(find.text('1405'), findsOneWidget);
      expect(
        tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart)).year,
        1405,
      );

      await tester.tap(find.byType(DropdownButton<int>));
      await tester.pumpAndSettle();
      expect(find.text('2026'), findsNothing);
      await tester.tap(find.text('1404').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(YearInPixelsChart));
      await tester.pumpAndSettle();

      expect(find.byType(YearInPixelsPage), findsOneWidget);
      expect(
        tester.widget<YearInPixelsChart>(find.byType(YearInPixelsChart)).year,
        1404,
      );
      expect(find.text('1404'), findsWidgets);
    });

    testWidgets('draws no cell for days that do not exist in a month',
        (tester) async {
      final key = await pumpCompactChart(tester, year: 1404);

      final grid = gridRect(tester);
      final cellWidth = grid.width / 31;
      final pixels = await capture(tester, key);
      Color pixelAt(int month, int day) => pixels.colorAt(
            grid.left + (day - 0.5) * cellWidth,
            grid.top + (month - 0.5) * YearInPixelsChart.compactCellHeight,
          );

      expect(pixelAt(1, 31), pixelAt(1, 1));
      expect(pixelAt(7, 30), pixelAt(1, 1));
      expect(pixelAt(7, 31), isNot(pixelAt(1, 1)));
      expect(pixelAt(12, 29), pixelAt(1, 1));
      expect(pixelAt(12, 30), isNot(pixelAt(1, 1)));
    });

    testWidgets('draws the leap day of the last month only in leap years',
        (tester) async {
      final leapKey = await pumpCompactChart(tester, year: 1403);
      var grid = gridRect(tester);
      var pixels = await capture(tester, leapKey);
      final leapCell = pixels.colorAt(
        grid.left + 29.5 * grid.width / 31,
        grid.top + 11.5 * YearInPixelsChart.compactCellHeight,
      );

      final commonKey = await pumpCompactChart(tester, year: 1404);
      grid = gridRect(tester);
      pixels = await capture(tester, commonKey);
      final commonCell = pixels.colorAt(
        grid.left + 29.5 * grid.width / 31,
        grid.top + 11.5 * YearInPixelsChart.compactCellHeight,
      );

      expect(leapCell, isNot(commonCell));
    });

    testWidgets('mirrors the compact tile in right to left', (tester) async {
      final key = await pumpCompactChart(
        tester,
        year: 1405,
        dayColors: {DateTime(2026, 3, 21): red},
        locale: persian,
      );

      final grid = gridRect(tester);
      final cellWidth = grid.width / 31;
      expect(
        tester.getRect(find.text('ف')).left,
        greaterThanOrEqualTo(grid.right),
      );

      final pixels = await capture(tester, key);
      final firstRowY = grid.top + YearInPixelsChart.compactCellHeight / 2;
      expect(pixels.colorAt(grid.right - cellWidth / 2, firstRowY), red);
      expect(
        pixels.colorAt(grid.left + cellWidth / 2, firstRowY),
        isNot(red),
      );
    });

    for (final orientation in YearPixelsOrientation.values) {
      testWidgets('renders the ${orientation.name} page in right to left',
          (tester) async {
        useMobileWidth(tester);
        await pushPixelsPage(
          tester,
          YearInPixelsPage(
            entries: entries,
            today: pixelsToday,
            initialYear: 1405,
          ),
          locale: persian,
        );
        if (orientation == YearPixelsOrientation.horizontal) {
          await tester.tap(find.byIcon(Icons.table_rows_rounded));
          await tester.pumpAndSettle();
        }

        expect(tester.takeException(), isNull);
        expect(find.text('1405'), findsWidgets);
        final grid = gridRect(tester);
        final label = orientation == YearPixelsOrientation.vertical
            ? find.text(formatCount(1, 'fa'))
            : find.text('فرو');
        expect(tester.getRect(label).left, greaterThanOrEqualTo(grid.right));
      });
    }
  });

  testWidgets('keeps two digit month labels inside their column in zh',
      (tester) async {
    changeSetting(Settings.calendarSystem, 'gregorian');
    await pumpCompactChart(tester, year: 2026, locale: const Locale('zh'));

    expect(tester.takeException(), isNull);
    final label = find.text('11');
    final labelCell =
        find.ancestor(of: label, matching: find.byType(SizedBox)).first;
    expect(tester.getSize(labelCell).width,
        greaterThanOrEqualTo(tester.getSize(label).width));
    expect(gridRect(tester).width / 31, greaterThan(9));
  });
}
