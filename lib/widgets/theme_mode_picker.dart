// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/theme_mode_provider.dart';
import 'package:daily_you/widgets/connected_button_group.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ThemeModePicker extends StatelessWidget {
  static const _themes = ['system', 'light', 'dark'];
  static const _icons = [
    Icons.brightness_auto_rounded,
    Icons.light_mode_rounded,
    Icons.dark_mode_rounded,
  ];

  const ThemeModePicker({super.key, this.restingColor, this.inRow = false});

  final Color? restingColor;
  final bool inRow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selected =
        _themes.indexOf(context.watch<ConfigProvider>().get(Settings.theme));
    Widget picker = ConnectedButtonGroup(
      labels: [l10n.themeSystem, l10n.themeLight, l10n.themeDark],
      icons: _icons,
      restingColor: restingColor,
      expanded: true,
      dense: inRow,
      selectedIndex: selected < 0 ? 0 : selected,
      onSelectionChanged: (index) =>
          context.read<ThemeModeProvider>().setTheme(_themes[index]),
    );
    if (inRow) {
      picker = ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: picker,
      );
    }
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.settingsTheme,
      child: picker,
    );
  }
}
