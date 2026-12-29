// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/storage/storage_picker.dart';
import 'package:daily_you/theme_mode_provider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';

import '../support/config_provider_harness.dart';
import '../support/fake_font.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  useTemporaryConfig();

  late Directory support;
  late Directory picked;

  setUp(() async {
    support = await Directory.systemTemp.createTemp('daily_you_support');
    picked = await Directory.systemTemp.createTemp('daily_you_picked');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => support.path);
  });

  tearDown(() async {
    await support.delete(recursive: true);
    await picked.delete(recursive: true);
  });

  Future<PickedFile> pickedFile(String name, List<int> bytes) async {
    final file = File(join(picked.path, name));
    await file.writeAsBytes(bytes);
    return PickedFile(file.path);
  }

  test('a picked font is used and survives a restart', () async {
    final provider = ThemeModeProvider();

    expect(await provider.addCustomFont(await pickedFile('a.ttf', fakeFont())),
        isTrue);
    expect(provider.fontFamily, isNotNull);
    expect(provider.customFontName, 'a.ttf');

    await File(join(picked.path, 'a.ttf')).delete();
    final restarted = ThemeModeProvider();
    await restarted.initializeFonts();

    expect(restarted.fontFamily, isNotNull);
    expect(restarted.customFontName, 'a.ttf');
  });

  test('an invalid file is refused and the current font stays', () async {
    final provider = ThemeModeProvider();
    await provider.addCustomFont(await pickedFile('a.ttf', fakeFont()));
    final family = provider.fontFamily;

    expect(
        await provider
            .addCustomFont(await pickedFile('b.ttf', [1, 2, 3, 4, 5])),
        isFalse);

    expect(provider.fontFamily, family);
    expect(provider.customFontName, 'a.ttf');
  });

  List<String> storedFonts() => [
        for (final file in Directory(join(support.path, 'fonts')).listSync())
          basename(file.path)
      ]..sort();

  test('added fonts are all kept and can be switched between', () async {
    final provider = ThemeModeProvider();
    await provider.addCustomFont(await pickedFile('b.ttf', fakeFont()));
    await provider.addCustomFont(await pickedFile('a.ttf', fakeFont()));

    expect(await provider.selectCustomFont('b.ttf'), isTrue);
    expect(provider.customFontName, 'b.ttf');
    await provider.useSystemFont();

    expect(provider.fontFamily, isNull);
    expect(provider.customFonts, ['a.ttf', 'b.ttf']);
    expect(storedFonts(), ['a.ttf', 'b.ttf']);

    final restarted = ThemeModeProvider();
    await restarted.initializeFonts();

    expect(restarted.customFontName, isNull);
    expect(restarted.customFonts, ['a.ttf', 'b.ttf']);
  });

  test('a missing font file falls back to the system font', () async {
    await ConfigProvider.instance.set(Settings.customFont, 'gone.ttf');
    final provider = ThemeModeProvider();

    await provider.initializeFonts();

    expect(provider.fontFamily, isNull);
    expect(provider.customFontName, isNull);
  });

  test('every stored font can be previewed without selecting it', () async {
    final provider = ThemeModeProvider();
    await provider.addCustomFont(await pickedFile('a.ttf', fakeFont()));
    await provider.addCustomFont(await pickedFile('b.ttf', fakeFont()));

    final restarted = ThemeModeProvider();
    await restarted.initializeFonts();
    expect(restarted.familyOf('a.ttf'), isNull);

    await restarted.loadCustomFonts();

    expect(restarted.familyOf('a.ttf'), isNotNull);
    expect(restarted.familyOf('a.ttf'), isNot(restarted.familyOf('b.ttf')));
    expect(restarted.customFontName, 'b.ttf');
  });

  test('removing the font in use returns to the system font', () async {
    final provider = ThemeModeProvider();
    await provider.addCustomFont(await pickedFile('a.ttf', fakeFont()));

    await provider.removeCustomFont('a.ttf');

    expect(provider.fontFamily, isNull);
    expect(provider.customFonts, isEmpty);
    expect(ConfigProvider.instance.get(Settings.customFont), '');
    expect(storedFonts(), isEmpty);
  });

  test('removing another font keeps the one in use', () async {
    final provider = ThemeModeProvider();
    await provider.addCustomFont(await pickedFile('a.ttf', fakeFont()));
    await provider.addCustomFont(await pickedFile('b.ttf', fakeFont()));

    await provider.removeCustomFont('a.ttf');

    expect(provider.customFontName, 'b.ttf');
    expect(storedFonts(), ['b.ttf']);
  });
}
