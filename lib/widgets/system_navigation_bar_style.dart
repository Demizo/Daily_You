// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/device_info_service.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SystemNavigationBarStyle extends StatelessWidget {
  const SystemNavigationBarStyle({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if ((DeviceInfoService().androidSdk ?? 0) < 35) return child;

    final iconBrightness = Theme.of(context).brightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarIconBrightness: iconBrightness,
        systemNavigationBarIconBrightness: iconBrightness,
        systemNavigationBarContrastEnforced: false,
      ),
      child: child,
    );
  }
}
