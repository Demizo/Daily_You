// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/providers/today_provider.dart';
import 'package:daily_you/utils/wall_clock.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../support/test_clock.dart';

class _ReadsClock extends StatefulWidget {
  const _ReadsClock({required this.read, required this.readInInitState});

  final void Function(BuildContext context) read;
  final bool readInInitState;

  @override
  State<_ReadsClock> createState() => _ReadsClockState();
}

class _ReadsClockState extends State<_ReadsClock> {
  @override
  void initState() {
    super.initState();
    if (widget.readInInitState) widget.read(context);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.readInInitState) widget.read(context);
    return const SizedBox();
  }
}

void main() {
  Future<void> pumpReader(
    WidgetTester tester, {
    required void Function(BuildContext context) read,
    required bool readInInitState,
  }) {
    return tester.pumpWidget(
      ChangeNotifierProvider<TodayProvider>.value(
        value: TestClock(DateTime(2026, 3, 4)).provider,
        child: _ReadsClock(read: read, readInInitState: readInInitState),
      ),
    );
  }

  test('reads the clock outside of a frame', () {
    expect(WallClock.now(), isA<DateTime>());
  });

  testWidgets('reads the clock from an event handler', (tester) async {
    DateTime? read;
    await tester.pumpWidget(
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => read = WallClock.now(),
        child: const SizedBox.expand(),
      ),
    );

    await tester.tap(find.byType(GestureDetector));

    expect(read, isNotNull);
  });

  testWidgets('refuses a read while a widget builds', (tester) async {
    await pumpReader(
      tester,
      read: (_) => WallClock.now(),
      readInInitState: false,
    );

    expect(tester.takeException(), isA<AssertionError>());
  });

  testWidgets('refuses a read while a widget initializes', (tester) async {
    await pumpReader(
      tester,
      read: (_) => WallClock.now(),
      readInInitState: true,
    );

    expect(tester.takeException(), isA<AssertionError>());
  });

  testWidgets('context.today is available while a widget builds',
      (tester) async {
    DateTime? read;
    await pumpReader(
      tester,
      read: (context) => read = context.today,
      readInInitState: false,
    );

    expect(tester.takeException(), isNull);
    expect(read, DateTime(2026, 3, 4));
  });

  testWidgets('context.today cannot be read while a widget initializes',
      (tester) async {
    await pumpReader(
      tester,
      read: (context) => context.today,
      readInInitState: true,
    );

    expect(tester.takeException(), isA<FlutterError>());
  });
}
