// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_test/flutter_test.dart';

import '../support/test_clock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TestClock clock;
  late int notifications;

  setUp(() {
    clock = TestClock(DateTime(2026, 11, 20, 23, 50));
    notifications = 0;
    clock.provider.addListener(() => notifications++);
  });

  tearDown(() => clock.provider.dispose());

  void resume() => clock.provider.didChangeAppLifecycleState(
        AppLifecycleState.resumed,
      );

  test('starts on the start of the current day', () {
    expect(clock.provider.today, DateTime(2026, 11, 20));
  });

  test('notifies when the day changes on resume', () {
    clock.time = DateTime(2026, 11, 21, 8);
    resume();

    expect(clock.provider.today, DateTime(2026, 11, 21));
    expect(notifications, 1);
  });

  test('stays quiet when the day is unchanged', () {
    clock.time = DateTime(2026, 11, 20, 23, 59);
    resume();

    expect(notifications, 0);
  });

  test('ignores lifecycle states other than resumed', () {
    clock.time = DateTime(2026, 11, 21, 8);
    clock.provider.didChangeAppLifecycleState(AppLifecycleState.paused);

    expect(clock.provider.today, DateTime(2026, 11, 20));
    expect(notifications, 0);
  });

  test('replacing the clock refreshes the day', () {
    clock.provider.clock = () => DateTime(2026, 12, 1, 8);

    expect(clock.provider.today, DateTime(2026, 12, 1));
    expect(notifications, 1);
  });
}
