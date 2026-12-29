// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';
import 'dart:typed_data';

import 'package:daily_you/utils/font_family_loader.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_font.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('accepts TrueType and OpenType files', () {
    expect(isFontData(fakeFont()), isTrue);
    expect(isFontData(fakeFont(signature: 0x4F54544F)), isTrue);
  });

  test('rejects files that are not usable fonts', () {
    expect(isFontData(Uint8List(0)), isFalse);
    expect(isFontData(utf8.encode('this is a plain text file')), isFalse);
  });

  test('loads every font under a new family name each time', () async {
    final first = await loadFontFamily([fakeFont()]);
    final second = await loadFontFamily([fakeFont()]);

    expect(first, isNotNull);
    expect(second, isNot(first));
  });

  test('gives no family when nothing is a font', () async {
    expect(await loadFontFamily([]), isNull);
    expect(await loadFontFamily([Uint8List(64)]), isNull);
  });
}
