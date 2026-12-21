// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/gallery_filter.dart';
import 'package:daily_you/utils/wall_clock.dart';
import 'package:daily_you/widgets/date_range_dialog.dart';
import 'package:material_ui/material_ui.dart';

Future<CustomRangeSelection?> showLogDateRangeDialog(
  BuildContext context, {
  required List<Entry> entries,
  DateSelection initialSelection = const NoDateSelection(),
}) async {
  final today = WallClock.now();
  final initialRange = initialSelection is CustomRangeSelection
      ? DateTimeRange(start: initialSelection.start, end: initialSelection.end)
      : null;
  final dates = [
    for (final entry in entries) entry.timeCreate,
    if (initialRange != null) ...[initialRange.start, initialRange.end],
  ];
  final picked = await showDateRangeDialog(
    context,
    initialRange: initialRange,
    firstDate:
        dates.isEmpty ? today : dates.reduce((a, b) => a.isBefore(b) ? a : b),
    lastDate: dates.fold(today, (a, b) => a.isAfter(b) ? a : b),
  );
  return picked == null ? null : CustomRangeSelection(picked.start, picked.end);
}
