// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/stats/stats_analysis.dart';
import 'package:daily_you/time_manager.dart';
import 'package:shamsi_date/shamsi_date.dart';

List<int> pixelYears(
  List<Entry> entries, {
  required DateTime today,
  required bool isJalali,
}) {
  final years = [
    TimeManager.calendarYearOf(today, isJalali),
    for (final entry in entries)
      TimeManager.calendarYearOf(entry.timeCreate, isJalali),
  ];
  final first = years.reduce((a, b) => a < b ? a : b);
  final last = years.reduce((a, b) => a > b ? a : b);
  return [for (var year = first; year <= last; year++) year];
}

List<List<DateTime>> yearMonths(int year, {required bool isJalali}) => [
      for (var month = 1; month <= 12; month++)
        isJalali ? _jalaliMonth(year, month) : _gregorianMonth(year, month),
    ];

StatsWindow yearWindow(int year, {required bool isJalali}) {
  final months = yearMonths(year, isJalali: isJalali);
  return (
    start: months.first.first,
    end: months.last.last,
    dayCount: months.fold(0, (total, days) => total + days.length),
  );
}

Map<DateTime, int> moodByDay(List<Entry> entries, StatsWindow window) => {
      for (final day in statsDays(entries, const [], const []))
        if (day.mood != null &&
            !day.date.isBefore(window.start) &&
            !day.date.isAfter(window.end))
          day.date: Mood.fromPosition(day.mood!.round()),
    };

List<DateTime> _gregorianMonth(int year, int month) => [
      for (var day = 1; day <= DateTime(year, month + 1, 0).day; day++)
        DateTime(year, month, day),
    ];

List<DateTime> _jalaliMonth(int year, int month) => [
      for (var day = 1; day <= Jalali(year, month).monthLength; day++)
        Jalali(year, month, day).toDateTime(),
    ];
