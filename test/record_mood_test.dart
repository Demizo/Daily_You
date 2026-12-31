// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:record_mood/record_mood.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('record_mood');
  final calls = <MethodCall>[];
  Map<String, Object?>? pendingTap;

  setUp(() {
    calls.clear();
    pendingTap = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (call.method == 'consumeTap') {
        final tap = pendingTap;
        pendingTap = null;
        return tap;
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('setGlyphs sends the glyph bytes of every mood', () async {
    await RecordMood.instance.setGlyphs({
      2: Uint8List.fromList([1, 2, 3]),
      4: Uint8List.fromList([4, 5]),
    });

    expect(calls.single.method, 'setGlyphs');
    expect((calls.single.arguments as Map)['glyphs'], {
      2: Uint8List.fromList([1, 2, 3]),
      4: Uint8List.fromList([4, 5]),
    });
  });

  test('showReminder sends the text, the icon name and the date', () async {
    await RecordMood.instance.showReminder(
      title: 'Log Today!',
      body: 'How was your day?',
      smallIconName: 'ic_notification',
      date: DateTime(2026, 3, 14, 21, 30),
    );

    expect(calls.single.method, 'showReminder');
    expect(calls.single.arguments, {
      'title': 'Log Today!',
      'body': 'How was your day?',
      'smallIconName': 'ic_notification',
      'date': '2026-03-14T21:30:00.000',
    });
  });

  test('taps emits the tap that launched the app', () async {
    pendingTap = {'mood': 4};

    final tap = await RecordMood.instance.taps.first;

    expect(tap.mood, 4);
  });

  test('taps emits a tap without a mood', () async {
    pendingTap = {'mood': null};

    final tap = await RecordMood.instance.taps.first;

    expect(tap.mood, isNull);
    expect(tap.date, isNull);
  });

  test('taps emits the date of a tapped reminder', () async {
    pendingTap = {'mood': null, 'date': '2026-03-14T21:30:00.000'};

    final tap = await RecordMood.instance.taps.first;

    expect(tap.date, DateTime(2026, 3, 14, 21, 30));
  });
}
