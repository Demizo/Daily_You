// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:material_ui/material_ui.dart';

const double _pureBlackDimming = 0.5;

class SurfaceColors extends ThemeExtension<SurfaceColors> {
  const SurfaceColors({
    required this.writing,
    required this.toolbar,
    required this.toolbarIcon,
    required this.toolbarSelected,
    required this.onToolbarSelected,
  });

  SurfaceColors.fromScheme(ColorScheme colorScheme)
      : this(
          writing: colorScheme.surfaceContainer,
          toolbar: colorScheme.primaryContainer,
          toolbarIcon: colorScheme.primary,
          toolbarSelected: colorScheme.primary,
          onToolbarSelected: colorScheme.onPrimary,
        );

  static SurfaceColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<SurfaceColors>() ??
        SurfaceColors.fromScheme(theme.colorScheme);
  }

  final Color writing;
  final Color toolbar;
  final Color toolbarIcon;
  final Color toolbarSelected;
  final Color onToolbarSelected;

  @override
  SurfaceColors copyWith() => this;

  @override
  SurfaceColors lerp(SurfaceColors? other, double t) {
    if (other == null) return this;
    return SurfaceColors(
      writing: Color.lerp(writing, other.writing, t)!,
      toolbar: Color.lerp(toolbar, other.toolbar, t)!,
      toolbarIcon: Color.lerp(toolbarIcon, other.toolbarIcon, t)!,
      toolbarSelected: Color.lerp(toolbarSelected, other.toolbarSelected, t)!,
      onToolbarSelected:
          Color.lerp(onToolbarSelected, other.onToolbarSelected, t)!,
    );
  }
}

ColorScheme pureBlackScheme(ColorScheme colorScheme) {
  Color dim(Color color) => Color.lerp(color, Colors.black, _pureBlackDimming)!;

  return colorScheme.copyWith(
    surface: Colors.black,
    surfaceDim: Colors.black,
    surfaceContainerLowest: Colors.black,
    surfaceContainerLow: dim(colorScheme.surfaceContainerLow),
    surfaceContainer: dim(colorScheme.surfaceContainer),
    surfaceContainerHigh: dim(colorScheme.surfaceContainerHigh),
    surfaceContainerHighest: dim(colorScheme.surfaceContainerHighest),
    surfaceBright: dim(colorScheme.surfaceBright),
  );
}

ThemeData pureBlackOverrides(ThemeData theme) {
  final black = theme.colorScheme.surface;

  return theme.copyWith(
    navigationBarTheme: NavigationBarThemeData(backgroundColor: black),
    searchBarTheme:
        SearchBarThemeData(backgroundColor: WidgetStatePropertyAll(black)),
    extensions: [
      SurfaceColors(
        writing: black,
        toolbar: theme.colorScheme.surfaceContainerHigh,
        toolbarIcon: theme.colorScheme.onSurfaceVariant,
        toolbarSelected: theme.colorScheme.secondary,
        onToolbarSelected: theme.colorScheme.onSecondary,
      ),
    ],
  );
}
