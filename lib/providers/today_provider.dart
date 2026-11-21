// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/time_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TodayProvider with ChangeNotifier, WidgetsBindingObserver {
  static final TodayProvider instance = TodayProvider();

  TodayProvider() : _today = TimeManager.startOfDay(DateTime.now());

  DateTime Function() _now = DateTime.now;
  DateTime _today;

  DateTime get today => _today;

  @visibleForTesting
  set clock(DateTime Function() now) {
    _now = now;
    refresh();
  }

  void refresh() {
    final current = TimeManager.startOfDay(_now());
    if (current == _today) return;
    _today = current;
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refresh();
  }
}

extension TodayContext on BuildContext {
  DateTime get today => watch<TodayProvider>()._today;
}
