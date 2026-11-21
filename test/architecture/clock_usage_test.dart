// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _clockOwners = {
  'lib/utils/wall_clock.dart',
  'lib/providers/today_provider.dart',
};

const _widgetLayers = ['lib/widgets/', 'lib/pages/', 'lib/layouts/'];

final _rawClock = RegExp(r'\b(DateTime|TimeOfDay)\.now\b');
final _todayProvider = RegExp(r'\bTodayProvider\b');

List<String> _violations({
  required RegExp pattern,
  required bool Function(String path) applies,
}) {
  final violations = <String>[];
  for (final entity in Directory('lib').listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    final path = entity.path.replaceAll(r'\', '/');
    if (!applies(path)) continue;
    final lines = entity.readAsLinesSync();
    for (var index = 0; index < lines.length; index++) {
      if (pattern.hasMatch(lines[index])) {
        violations.add('$path:${index + 1}: ${lines[index].trim()}');
      }
    }
  }
  return violations;
}

void main() {
  test('only the clock owners read the raw system clock', () {
    final violations = _violations(
      pattern: _rawClock,
      applies: (path) => !_clockOwners.contains(path),
    );

    expect(
      violations,
      isEmpty,
      reason: 'Read timestamps with WallClock.now(). Read the current day '
          'with context.today in widgets, or take it as a required parameter.',
    );
  });

  test('widget layers reach the current day only through context.today', () {
    final violations = _violations(
      pattern: _todayProvider,
      applies: (path) => _widgetLayers.any(path.startsWith),
    );

    expect(
      violations,
      isEmpty,
      reason: 'Use context.today so the widget rebuilds when the day changes.',
    );
  });
}
