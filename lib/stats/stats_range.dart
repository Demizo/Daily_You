// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:math' as math;

import 'package:daily_you/models/entry.dart';

enum StatsRange { month, sixMonths, year, allTime }

DateTime? statsRangeStart(StatsRange range, {required DateTime now}) {
  final monthCount = switch (range) {
    StatsRange.month => 1,
    StatsRange.sixMonths => 6,
    StatsRange.year => 12,
    StatsRange.allTime => 0,
  };
  if (monthCount == 0) return null;

  final firstOfMonth = DateTime(now.year, now.month - monthCount, 1);
  final lastDay = DateTime(firstOfMonth.year, firstOfMonth.month + 1, 0).day;
  return DateTime(
    firstOfMonth.year,
    firstOfMonth.month,
    math.min(now.day, lastDay),
  );
}

List<Entry> entriesInRange(
  List<Entry> entries,
  StatsRange range, {
  required DateTime now,
}) {
  final start = statsRangeStart(range, now: now);
  if (start == null) return entries.toList();
  return entries.where((entry) => !entry.timeCreate.isBefore(start)).toList();
}
