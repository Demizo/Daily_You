// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/storage/storage_picker.dart';
import 'package:daily_you/theme_mode_provider.dart';
import 'package:daily_you/utils/font_family_loader.dart';
import 'package:daily_you/widgets/failure_dialog.dart';
import 'package:daily_you/widgets/settings_dialog.dart';
import 'package:daily_you/widgets/settings_rows.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' show basenameWithoutExtension;
import 'package:provider/provider.dart';

class FontSetting extends StatelessWidget {
  const FontSetting({super.key});

  Future<void> _addFont(BuildContext context) async {
    final themeProvider = context.read<ThemeModeProvider>();
    final description = AppLocalizations.of(context)!.settingsFontInvalid;
    try {
      final file = await StoragePicker.pickFile(
        allowedExtensions: ['ttf', 'otf'],
        mimeTypes: [
          'font/*',
          'application/x-font-ttf',
          'application/x-font-otf',
          'application/vnd.ms-opentype',
        ],
      );
      if (file == null || await themeProvider.addCustomFont(file)) return;
      if (context.mounted) {
        await showFailureDialog(context, description: description);
      }
    } catch (error) {
      if (context.mounted) {
        await showFailureDialog(context,
            description: description, error: error);
      }
    }
  }

  Future<void> _selectFont(BuildContext context, String? name) async {
    final themeProvider = context.read<ThemeModeProvider>();
    final description = AppLocalizations.of(context)!.settingsFontInvalid;
    if (name == null) {
      Navigator.of(context).pop();
      await themeProvider.useSystemFont();
    } else if (await themeProvider.selectCustomFont(name)) {
      if (context.mounted) Navigator.of(context).pop();
    } else if (context.mounted) {
      await showFailureDialog(context, description: description);
    }
  }

  List<Widget> _rows(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = context.watch<ThemeModeProvider>();
    return [
      RadioGroup<String?>(
        groupValue: themeProvider.customFontName,
        onChanged: (name) => _selectFont(context, name),
        child: Column(children: [
          SettingsRadioRow<String?>(
            value: null,
            title: Text(l10n.themeSystem,
                style: TextStyle(fontFamily: systemFontFamily)),
            onTap: () => _selectFont(context, null),
          ),
          for (final name in themeProvider.customFonts)
            SettingsRadioRow<String?>(
              key: ValueKey(name),
              value: name,
              title: Text(basenameWithoutExtension(name),
                  style: TextStyle(fontFamily: themeProvider.familyOf(name))),
              onTap: () => _selectFont(context, name),
              trailing: IconButton(
                icon: const Icon(Icons.close_rounded),
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                onPressed: () => themeProvider.removeCustomFont(name),
              ),
            ),
        ]),
      ),
      SettingsActionRow(
        icon: Icons.add_rounded,
        title: l10n.settingsAddFont,
        onTap: () => _addFont(context),
      ),
    ];
  }

  Future<void> _showFonts(BuildContext context) async {
    await context.read<ThemeModeProvider>().loadCustomFonts();
    if (!context.mounted) return;
    await showSettingsDialog(
      context: context,
      isSelection: true,
      builder: _rows,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = context.watch<ThemeModeProvider>();
    final fontName = themeProvider.customFontName;
    return ListTile(
      leading: const Icon(Icons.font_download_rounded),
      title: Text(l10n.settingsFont),
      subtitle: Text(fontName == null
          ? l10n.themeSystem
          : basenameWithoutExtension(fontName)),
      onTap: () => _showFonts(context),
    );
  }
}
