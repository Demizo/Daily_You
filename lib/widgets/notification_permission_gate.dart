// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:app_settings/app_settings.dart';
import 'package:daily_you/notification_manager.dart';
import 'package:daily_you/widgets/permission_denied_dialog.dart';
import 'package:material_ui/material_ui.dart';

Future<bool> ensureNotificationPermission(
  BuildContext context, {
  required String deniedMessage,
}) async {
  if (await NotificationManager.instance.hasNotificationPermission()) {
    return true;
  }
  if (context.mounted) {
    await showPermissionDeniedDialog(
      context,
      message: deniedMessage,
      openSettings: () =>
          AppSettings.openAppSettings(type: AppSettingsType.notification),
    );
  }
  return false;
}
