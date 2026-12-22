// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/utils/surface_colors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final dark = ColorScheme.fromSeed(
      seedColor: const Color(0xff62A0EA), brightness: Brightness.dark);
  final pureBlack = pureBlackScheme(dark);

  test('keeps the surface steps above a black background', () {
    final steps = [
      pureBlack.surface,
      pureBlack.surfaceContainerLow,
      pureBlack.surfaceContainer,
      pureBlack.surfaceContainerHigh,
      pureBlack.surfaceContainerHighest,
    ].map((color) => color.computeLuminance()).toList();

    expect(pureBlack.surface, Colors.black);
    expect(steps, [...steps]..sort());
    expect(steps.toSet(), hasLength(steps.length));
  });

  test('colors the floating toolbar like the docked one', () {
    final surfaces = pureBlackOverrides(ThemeData(colorScheme: pureBlack))
        .extension<SurfaceColors>()!;

    expect(surfaces.toolbarIcon, pureBlack.onSurfaceVariant);
    expect(surfaces.toolbarSelected, pureBlack.secondary);
    expect(surfaces.onToolbarSelected, pureBlack.onSecondary);
  });

  test('leaves the accent colors alone', () {
    expect(pureBlack.primary, dark.primary);
    expect(pureBlack.primaryContainer, dark.primaryContainer);
    expect(pureBlack.secondaryContainer, dark.secondaryContainer);
  });
}
