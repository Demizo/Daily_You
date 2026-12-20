// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/utils/mood_scale_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

Map<DateTime, Color> moodDayColors(
  BuildContext context,
  Map<DateTime, int> moodByDay,
) {
  final moodScale = context.watch<MoodScaleProvider>();
  final fallbackColor = Theme.of(context).colorScheme.primary;
  return {
    for (final MapEntry(key: day, value: mood) in moodByDay.entries)
      day: moodScale.levelOf(mood)?.resolvedColor(context) ?? fallbackColor,
  };
}
