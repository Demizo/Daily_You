// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

abstract final class WallClock {
  static bool get isBuildingFrame =>
      BindingBase.debugBindingType() != null &&
      SchedulerBinding.instance.schedulerPhase ==
          SchedulerPhase.persistentCallbacks;

  static DateTime now() {
    assert(
      !isBuildingFrame,
      'The wall clock cannot be read while a frame is building. '
      'Read the current day with context.today so the widget rebuilds when it changes.',
    );
    return DateTime.now();
  }
}
