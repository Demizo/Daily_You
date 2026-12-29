// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart' show Typography;

const _fontSignatures = {0x00010000, 0x4F54544F, 0x74727565};

int _loadedFamilyCount = 0;

String? get systemFontFamily => Platform.isAndroid
    ? 'sans-serif'
    : Typography.material2021(platform: defaultTargetPlatform)
        .black
        .bodyLarge
        ?.fontFamily;

bool isFontData(Uint8List bytes) =>
    bytes.length >= 4 &&
    _fontSignatures.contains(ByteData.sublistView(bytes).getUint32(0));

Future<String?> loadFontFamily(List<Uint8List> fonts) async {
  final usableFonts = fonts.where(isFontData).toList();
  if (usableFonts.isEmpty) return null;

  final family = 'loaded-font-${_loadedFamilyCount++}';
  final loader = FontLoader(family);
  for (final font in usableFonts) {
    loader.addFont(Future.value(ByteData.sublistView(font)));
  }
  await loader.load();
  return family;
}
