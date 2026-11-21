// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/database/entry_store.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood_scale_preset.dart';
import 'package:daily_you/pages/home_page.dart';
import 'package:daily_you/pages/statistics_page.dart';
import 'package:daily_you/pages/writing_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/providers/stats_layout_provider.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/providers/today_provider.dart';
import 'package:daily_you/widgets/expressive_fab_menu.dart';
import 'package:daily_you/widgets/mood_tile.dart';
import 'package:daily_you/widgets/streak_hero_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';
import '../support/test_clock.dart';

void main() {
  useTemporaryConfig();

  tearDown(() => EntryStore.instance.entries = []);

  Entry entryOn(DateTime day) => Entry(
        id: day.millisecondsSinceEpoch,
        text: 'log',
        mood: 4,
        timeCreate: day,
        timeModified: day,
      );

  Future<TestClock> pumpPage(
    WidgetTester tester,
    Widget page, {
    required DateTime startTime,
    required List<Entry> entries,
  }) async {
    final clock = TestClock(startTime)..attach(tester);
    MoodScaleProvider.instance.levels = MoodScalePreset.emoji.levels;
    EntryAttachmentsProvider.instance.isLoaded = true;
    changeSetting(Settings.statsRange, 'month');
    EntryStore.instance.entries = entries;
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: EntriesProvider.instance),
        ChangeNotifierProvider.value(value: EntryAttachmentsProvider.instance),
        ChangeNotifierProvider.value(value: TagsProvider.instance),
        ChangeNotifierProvider.value(value: MoodScaleProvider.instance),
        ChangeNotifierProvider.value(value: StatsLayoutProvider.instance),
        ChangeNotifierProvider.value(value: ConfigProvider.instance),
        ChangeNotifierProvider<TodayProvider>.value(value: clock.provider),
      ],
      child: MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...appLocalizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: page),
      ),
    ));
    await tester.pumpAndSettle();
    return clock;
  }

  testWidgets('the home page stops offering to edit yesterday as today',
      (tester) async {
    final clock = await pumpPage(
      tester,
      const HomePage(),
      startTime: DateTime(2026, 11, 20, 23, 50),
      entries: [entryOn(DateTime(2026, 11, 20, 12))],
    );
    Object? todayEditIcon() => tester
        .widget<ExpressiveFabMenu>(find.byType(ExpressiveFabMenu))
        .items
        .last
        .secondaryIcon;
    expect(todayEditIcon(), Icons.edit_rounded);

    await clock.sleepUntil(tester, DateTime(2026, 11, 21, 8));

    expect(todayEditIcon(), isNull);
  });

  testWidgets('the mood tile drops entries that age out of the range',
      (tester) async {
    final clock = await pumpPage(
      tester,
      const StatsPage(),
      startTime: DateTime(2026, 11, 20, 23, 50),
      entries: [entryOn(DateTime(2026, 10, 25, 12))],
    );
    int moodCount() =>
        tester.widget<MoodTile>(find.byType(MoodTile)).summary.moodCount;
    expect(moodCount(), 1);

    await clock.sleepUntil(tester, DateTime(2026, 11, 30, 8));

    expect(moodCount(), 0);
  });

  testWidgets('the writing page ends a streak that was not continued',
      (tester) async {
    final clock = await pumpPage(
      tester,
      const WritingPage(),
      startTime: DateTime(2026, 11, 20, 23, 50),
      entries: [entryOn(DateTime(2026, 11, 20, 12))],
    );
    int currentStreak() => tester
        .widget<StreakHeroCard>(find.byType(StreakHeroCard))
        .currentStreak;
    expect(currentStreak(), 1);

    await clock.sleepUntil(tester, DateTime(2026, 11, 23, 8));

    expect(currentStreak(), 0);
  });
}
