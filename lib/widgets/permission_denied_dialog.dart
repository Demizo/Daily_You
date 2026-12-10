// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> showPermissionDeniedDialog(
  BuildContext context, {
  required String message,
  Future<void> Function()? openSettings,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final shouldOpenSettings = await showAppDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.permissionDeniedTitle),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.pageSettingsTitle),
        ),
      ],
    ),
  );
  if (shouldOpenSettings == true) await (openSettings ?? openAppSettings)();
}
