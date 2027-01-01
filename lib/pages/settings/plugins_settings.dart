// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/plugins/plugin_data.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/plugins/plugin_package.dart';
import 'package:daily_you/plugins/plugins_provider.dart';
import 'package:daily_you/storage/storage_picker.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:daily_you/widgets/failure_dialog.dart';
import 'package:daily_you/widgets/segmented_group.dart';
import 'package:daily_you/widgets/settings_page_scaffold.dart';
import 'package:daily_you/widgets/settings_rows.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class PluginsSettings extends StatelessWidget {
  const PluginsSettings({super.key});

  Future<void> _install(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final file = await StoragePicker.pickFile(
          allowedExtensions: ['zip'], mimeTypes: ['application/zip']);
      if (file == null) return;
      if ((file.sizeBytes ?? 0) > PluginPackage.maximumBytes) {
        throw const PluginDataException('The plugin is larger than 10 MB');
      }
      final bytes = await file.readBytes();
      if (bytes == null) {
        throw const PluginDataException('The file could not be read');
      }
      final package = PluginPackage.read(bytes);
      if (!context.mounted || !await _confirm(context, package.manifest)) {
        return;
      }
      await PluginsProvider.instance.install(package);
    } catch (error) {
      if (!context.mounted) return;
      await showFailureDialog(context,
          description: l10n.pluginInstallErrorDescription, error: error);
    }
  }

  Future<bool> _confirm(BuildContext context, PluginManifest manifest) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${manifest.name} ${manifest.version}'),
        content: SingleChildScrollView(
          child: Text([
            manifest.id,
            if (manifest.author case final author?) author,
            if (manifest.description case final description?) description,
            l10n.pluginInstallWarning,
          ].join('\n\n')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.pluginInstallConfirm),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _remove(BuildContext context, InstalledPlugin plugin) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteTitle),
        content: Text(l10n.pluginRemoveDescription(plugin.manifest.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(MaterialLocalizations.of(context).deleteButtonTooltip),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await PluginsProvider.instance.remove(plugin);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<PluginsProvider>(context);

    return SettingsPageScaffold(
      title: l10n.settingsPluginsTitle,
      children: [
        SegmentedGroup(children: [
          SettingsActionRow(
            icon: Icons.add_rounded,
            title: l10n.pluginInstall,
            subtitle: l10n.pluginsDescription,
            onTap: () => _install(context),
          ),
        ]),
        for (final plugin in provider.plugins)
          SegmentedGroup(children: [
            SettingsToggleRow(
              icon: Icons.extension_rounded,
              title: '${plugin.manifest.name} ${plugin.manifest.version}',
              subtitle: plugin.manifest.description ?? plugin.manifest.author,
              value: provider.isEnabled(plugin.manifest.id),
              onChanged: (enabled) =>
                  provider.setEnabled(plugin.manifest.id, enabled),
            ),
            SettingsActionRow(
              icon: Icons.delete_rounded,
              title: l10n.deleteTitle,
              destructive: true,
              onTap: () => _remove(context, plugin),
            ),
          ]),
      ],
    );
  }
}
