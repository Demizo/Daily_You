// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';
import 'dart:typed_data';

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/models/mood_scale_preset.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:flutter/services.dart' show FontLoader;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

final pixelsToday = DateTime(2026, 10, 28);

List<Entry> pixelEntriesSince(int firstYear) => [
      for (var year = firstYear; year <= pixelsToday.year; year++)
        Entry(
          text: '',
          mood: Mood.pleasant,
          timeCreate: DateTime(year, 3, 1, 9),
          timeModified: DateTime(year, 3, 1, 9),
        ),
    ];

Future<void> pumpPixelsWidget(
  WidgetTester tester,
  Widget home, {
  Locale? locale,
}) async {
  MoodScaleProvider.instance.levels = MoodScalePreset.emoji.levels;
  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: ConfigProvider.instance),
      ChangeNotifierProvider.value(value: MoodScaleProvider.instance),
    ],
    child: MaterialApp(
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...appLocalizationsDelegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      home: home,
    ),
  ));
  await tester.pumpAndSettle();
}

Future<void> pushPixelsPage(
  WidgetTester tester,
  Widget page, {
  Locale? locale,
}) async {
  await pumpPixelsWidget(tester, const Scaffold(), locale: locale);
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .push(MaterialPageRoute<void>(builder: (_) => page));
  await tester.pumpAndSettle();
}

Future<void> loadRobotoFonts() async {
  final loader = FontLoader('Roboto');
  for (final weight in ['Regular', 'Medium', 'Bold']) {
    loader.addFont(Future.value(ByteData.view(
        File('tool/screenshots/fonts/Roboto-$weight.ttf')
            .readAsBytesSync()
            .buffer)));
  }
  await loader.load();
}
