// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/providers/today_provider.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_test/flutter_test.dart';

class TestClock {
  TestClock(this.time) {
    provider = TodayProvider()..clock = () => time;
  }

  DateTime time;
  late final TodayProvider provider;

  void attach(WidgetTester tester) {
    tester.binding.addObserver(provider);
    addTearDown(() {
      tester.binding.removeObserver(provider);
      provider.dispose();
    });
  }

  Future<void> sleepUntil(WidgetTester tester, DateTime wakeTime) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    time = wakeTime;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  }
}
