// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class KeepScreenOn extends StatefulWidget {
  const KeepScreenOn({super.key, required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  State<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends State<KeepScreenOn> {
  final Logger _logger = Logger('KeepScreenOn');
  Future<void> _pendingToggle = Future.value();
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    _setWakelock(widget.enabled);
  }

  @override
  void didUpdateWidget(KeepScreenOn oldWidget) {
    super.didUpdateWidget(oldWidget);
    _setWakelock(widget.enabled);
  }

  @override
  void dispose() {
    _setWakelock(false);
    super.dispose();
  }

  void _setWakelock(bool enabled) {
    if (enabled == _enabled) return;
    _enabled = enabled;
    _pendingToggle = _pendingToggle
        .then((_) => WakelockPlus.toggle(enable: enabled))
        .catchError((Object error, StackTrace stackTrace) => _logger.warning(
            'Changing the screen timeout failed', error, stackTrace));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
