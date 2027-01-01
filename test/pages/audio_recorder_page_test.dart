// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:async';

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/pages/audio_recorder_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record_platform_interface/record_platform_interface.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:wakelock_plus_platform_interface/wakelock_plus_platform_interface.dart';

import '../support/config_provider_harness.dart';

void main() {
  useTemporaryConfig();

  late _FakeRecordPlatform recorder;
  late _FakeWakelock wakelock;

  setUp(() {
    recorder = _FakeRecordPlatform();
    RecordPlatform.instance = recorder;
    wakelock = _FakeWakelock();
    wakelockPlusPlatformInstance = wakelock;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => '/nonexistent');
  });

  Future<void> startRecording(WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: AudioRecorderPage(),
    ));
    expect(wakelock.held, isFalse);
    await tester.tap(find.byIcon(Icons.mic_rounded).last);
    await tester.pump();
  }

  Future<void> tapIcon(WidgetTester tester, IconData icon) async {
    await tester.tap(find.byIcon(icon));
    await tester.pump();
  }

  testWidgets('keeps the screen on only while recording', (tester) async {
    await startRecording(tester);
    expect(wakelock.held, isTrue);

    await tapIcon(tester, Icons.pause_rounded);
    expect(wakelock.held, isFalse);

    await tapIcon(tester, Icons.play_arrow_rounded);
    expect(wakelock.held, isTrue);
  });

  testWidgets('releases the screen when the app goes to the background',
      (tester) async {
    await startRecording(tester);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();

    expect(wakelock.held, isFalse);
  });

  testWidgets('releases the screen when the recorder is interrupted',
      (tester) async {
    await startRecording(tester);

    recorder.states.add(RecordState.pause);
    await tester.pump();

    expect(wakelock.held, isFalse);
  });

  testWidgets('releases the screen while saving', (tester) async {
    await startRecording(tester);

    await tapIcon(tester, Icons.check_rounded);

    expect(wakelock.held, isFalse);
  });

  testWidgets('releases the screen when a paused recording is discarded',
      (tester) async {
    await startRecording(tester);
    await tapIcon(tester, Icons.pause_rounded);

    await tapIcon(tester, Icons.delete_rounded);

    expect(wakelock.held, isFalse);
  });

  testWidgets('releases the screen when the page is left', (tester) async {
    await startRecording(tester);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();

    expect(wakelock.held, isFalse);
  });
}

class _FakeRecordPlatform extends RecordPlatform {
  final StreamController<RecordState> states = StreamController.broadcast();

  @override
  Future<void> create(String recorderId) async {}

  @override
  Future<bool> hasPermission(String recorderId, {bool request = true}) async =>
      true;

  @override
  Future<void> start(String recorderId, RecordConfig config,
      {required String path}) async {}

  @override
  Future<void> pause(String recorderId) async {}

  @override
  Future<void> resume(String recorderId) async {}

  @override
  Future<String?> stop(String recorderId) async {
    states.add(RecordState.stop);
    return null;
  }

  @override
  Future<void> dispose(String recorderId) async {}

  @override
  Stream<RecordState> onStateChanged(String recorderId) => states.stream;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeWakelock extends WakelockPlusPlatformInterface {
  bool held = false;

  @override
  Future<void> toggle({required bool enable}) async => held = enable;
}
