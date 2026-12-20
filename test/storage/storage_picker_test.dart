// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/storage/storage_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('daily_you/media_picker');
  late List<MethodCall> calls;

  void answerWith(Future<Object?> Function() answer) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) {
      calls.add(call);
      return answer();
    });
  }

  setUp(() {
    calls = [];
    addTearDown(() => TestDefaultBinaryMessengerBinding
        .instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null));
  });

  test('maps each picked row and sends the mime pattern', () async {
    answerWith(() async => [
          {
            'uri': 'content://provider/media/7',
            'name': 'beach.jpg',
            'size': 42
          },
          {
            'uri': 'content://provider/media/8',
            'name': 'city.jpg',
            'size': null
          },
        ]);

    final picked = await StoragePicker.pickMedia('image/*');

    expect(calls.single.method, 'pick');
    expect(calls.single.arguments, {'mimeType': 'image/*'});
    expect(picked.map((file) => file.uri),
        ['content://provider/media/7', 'content://provider/media/8']);
    expect(picked.map((file) => file.name), ['beach.jpg', 'city.jpg']);
    expect(picked.map((file) => file.sizeBytes), [42, null]);
  });

  test('falls back to the uri name when the provider gave none', () async {
    answerWith(() async => [
          {'uri': 'content://provider/media/16', 'name': null, 'size': null},
        ]);

    final picked = await StoragePicker.pickMedia('image/*');

    expect(picked.single.name, '16');
  });

  test('returns nothing when the picker was cancelled', () async {
    answerWith(() async => <Object?>[]);

    expect(await StoragePicker.pickMedia('video/*'), isEmpty);
  });

  test('returns nothing when the channel replies with null', () async {
    answerWith(() async => null);

    expect(await StoragePicker.pickMedia('video/*'), isEmpty);
  });

  test('surfaces a launch failure to the caller', () async {
    answerWith(() async => throw PlatformException(code: 'no_picker'));

    expect(
        StoragePicker.pickMedia('image/*'),
        throwsA(isA<PlatformException>()
            .having((error) => error.code, 'code', 'no_picker')));
  });
}
