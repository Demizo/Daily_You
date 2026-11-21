// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/database/entry_store.dart';
import 'package:daily_you/device_info_service.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/launch_intent.dart';
import 'package:daily_you/models/mood_scale_preset.dart';
import 'package:daily_you/pages/edit_entry_page.dart';
import 'package:daily_you/pages/home_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/providers/today_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';
import '../support/test_clock.dart';

void main() {
  useTemporaryConfig();

  setUp(() {
    EntryStore.instance.entries = [];
    DeviceInfoService().launchIntent.value = null;
  });
  tearDown(() => DeviceInfoService().launchIntent.value = null);

  Future<void> pumpHome(WidgetTester tester) async {
    final clock = TestClock(DateTime(2026, 11, 20, 12))..attach(tester);
    MoodScaleProvider.instance.levels = MoodScalePreset.emoji.levels;
    EntryAttachmentsProvider.instance.isLoaded = true;
    tester.view.physicalSize = const Size(1400, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: EntriesProvider.instance),
        ChangeNotifierProvider.value(value: EntryAttachmentsProvider.instance),
        ChangeNotifierProvider.value(value: TagsProvider.instance),
        ChangeNotifierProvider.value(value: MoodScaleProvider.instance),
        ChangeNotifierProvider.value(value: ConfigProvider.instance),
        ChangeNotifierProvider<TodayProvider>.value(value: clock.provider),
      ],
      child: MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...appLocalizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: HomePage()),
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('a shortcut that launched the app opens the editor',
      (tester) async {
    DeviceInfoService().launchIntent.value = LaunchIntent.logToday();

    await pumpHome(tester);

    expect(find.byType(AddEditEntryPage), findsOneWidget);
  });

  testWidgets('a shortcut tapped while the app is open opens the editor',
      (tester) async {
    await pumpHome(tester);
    expect(find.byType(AddEditEntryPage), findsNothing);

    DeviceInfoService().launchIntent.value = LaunchIntent.logToday();
    await tester.pumpAndSettle();

    expect(find.byType(AddEditEntryPage), findsOneWidget);
  });

  testWidgets('a shortcut tapped over another page replaces that page',
      (tester) async {
    await pumpHome(tester);
    Navigator.of(tester.element(find.byType(HomePage))).push(
      MaterialPageRoute(builder: (context) => const Text('other page')),
    );
    await tester.pumpAndSettle();
    expect(find.text('other page'), findsOneWidget);

    DeviceInfoService().launchIntent.value = LaunchIntent.logToday();
    await tester.pumpAndSettle();

    expect(find.text('other page'), findsNothing);
    expect(find.byType(AddEditEntryPage), findsOneWidget);
  });
}
