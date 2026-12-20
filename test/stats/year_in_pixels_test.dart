// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/stats/year_in_pixels.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Entry entryAt(DateTime time, {int? mood}) => Entry(
        text: '',
        mood: mood,
        timeCreate: time,
        timeModified: time,
      );

  group('pixelYears', () {
    test('lists only the current year without entries', () {
      expect(
        pixelYears(const [], today: DateTime(2026, 10, 28), isJalali: false),
        [2026],
      );
    });

    test('spans from the earliest entry year to the current year', () {
      final entries = [
        entryAt(DateTime(2023, 5, 1)),
        entryAt(DateTime(2025, 1, 1)),
      ];
      expect(
        pixelYears(entries, today: DateTime(2026, 10, 28), isJalali: false),
        [2023, 2024, 2025, 2026],
      );
    });

    test('extends to a future entry year', () {
      final entries = [entryAt(DateTime(2027, 2, 1))];
      expect(
        pixelYears(entries, today: DateTime(2026, 10, 28), isJalali: false),
        [2026, 2027],
      );
    });

    test('uses Jalali years when requested', () {
      final entries = [entryAt(DateTime(2023, 3, 1))];
      expect(
        pixelYears(entries, today: DateTime(2026, 3, 10), isJalali: true),
        [1401, 1402, 1403, 1404],
      );
    });
  });

  group('yearMonths', () {
    test('has twelve Gregorian months with leap day', () {
      final months = yearMonths(2024, isJalali: false);
      expect(months, hasLength(12));
      expect(months[1], hasLength(29));
      expect(months.first.first, DateTime(2024, 1, 1));
      expect(months.last.last, DateTime(2024, 12, 31));
    });

    test('has twelve Jalali months spanning the Jalali year', () {
      final months = yearMonths(1403, isJalali: true);
      expect(months, hasLength(12));
      expect(months.first.first, DateTime(2024, 3, 20));
      expect(months.last.last, DateTime(2025, 3, 20));
      expect(months.first, hasLength(31));
      expect(months.last, hasLength(30));
    });
  });

  group('Jalali year lengths', () {
    List<int> monthLengths(int year) => [
          for (final month in yearMonths(year, isJalali: true)) month.length,
        ];

    test('has six 31 day months, five 30 day months and a short last month',
        () {
      expect(
          monthLengths(1404), [31, 31, 31, 31, 31, 31, 30, 30, 30, 30, 30, 29]);
    });

    test('gives the last month of a leap year 30 days', () {
      expect(
          monthLengths(1403), [31, 31, 31, 31, 31, 31, 30, 30, 30, 30, 30, 30]);
    });

    test('spans 365 or 366 days with consecutive dates', () {
      for (final year in [1403, 1404, 1405]) {
        final days = [
          for (final month in yearMonths(year, isJalali: true)) ...month,
        ];
        final window = yearWindow(year, isJalali: true);
        expect(days, hasLength(window.dayCount));
        expect(window.dayCount, year == 1403 ? 366 : 365);
        for (var index = 1; index < days.length; index++) {
          expect(days[index],
              DateTime(days[0].year, days[0].month, days[0].day + index));
        }
      }
    });

    test('starts on the Gregorian date of 1 Farvardin', () {
      expect(yearWindow(1404, isJalali: true).start, DateTime(2025, 3, 21));
      expect(yearWindow(1405, isJalali: true).start, DateTime(2026, 3, 21));
    });
  });

  group('Gregorian year lengths', () {
    test('follows the leap year rules', () {
      expect(yearWindow(2024, isJalali: false).dayCount, 366);
      expect(yearWindow(2100, isJalali: false).dayCount, 365);
      expect(yearWindow(2000, isJalali: false).dayCount, 366);
      expect(yearMonths(2100, isJalali: false)[1], hasLength(28));
    });
  });

  group('yearWindow', () {
    test('covers every day of the year', () {
      final window = yearWindow(2024, isJalali: false);
      expect(window.start, DateTime(2024, 1, 1));
      expect(window.end, DateTime(2024, 12, 31));
      expect(window.dayCount, 366);
    });
  });

  group('moodByDay', () {
    final window = yearWindow(2026, isJalali: false);

    test('maps each day to its mood level', () {
      final entries = [
        entryAt(DateTime(2026, 3, 1, 9), mood: Mood.pleasant),
        entryAt(DateTime(2026, 3, 2, 9), mood: Mood.veryUnpleasant),
        entryAt(DateTime(2026, 3, 3, 9)),
      ];
      expect(moodByDay(entries, window), {
        DateTime(2026, 3, 1): Mood.pleasant,
        DateTime(2026, 3, 2): Mood.veryUnpleasant,
      });
    });

    test('ignores days outside the window', () {
      final entries = [
        entryAt(DateTime(2025, 12, 31, 9), mood: Mood.pleasant),
        entryAt(DateTime(2026, 1, 1, 9), mood: Mood.pleasant),
        entryAt(DateTime(2027, 1, 1, 9), mood: Mood.pleasant),
      ];
      expect(moodByDay(entries, window), {DateTime(2026, 1, 1): Mood.pleasant});
    });

    test('rounds the average of several entries on one day', () {
      final entries = [
        entryAt(DateTime(2026, 3, 1, 9), mood: Mood.unpleasant),
        entryAt(DateTime(2026, 3, 1, 18), mood: Mood.pleasant),
        entryAt(DateTime(2026, 3, 1, 21), mood: Mood.pleasant),
      ];
      expect(moodByDay(entries, window), {DateTime(2026, 3, 1): Mood.neutral});
    });
  });
}
