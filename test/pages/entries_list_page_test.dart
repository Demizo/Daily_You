// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/database/entry_store.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/mood_scale_preset.dart';
import 'package:daily_you/pages/entries_list_page.dart';
import 'package:daily_you/pages/entry_view_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/utils/color_utils.dart';
import 'package:daily_you/widgets/match_search_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';
import '../support/highlighted_texts.dart';

void main() {
  useTemporaryConfig();

  setUpAll(() async {
    final font = File('tool/screenshots/fonts/Roboto-Regular.ttf');
    await (FontLoader('Roboto')
          ..addFont(Future.value(ByteData.sublistView(font.readAsBytesSync()))))
        .load();
  });

  tearDown(() => EntryStore.instance.entries = []);

  Entry entry(int id, String text) => Entry(
        id: id,
        text: text,
        timeCreate: DateTime(2026, 1, id),
        timeModified: DateTime(2026, 1, id),
      );

  final entryText = [
    'The first needle sits at the top',
    for (var line = 0; line < 40; line++) 'filler line $line',
    'A second needle in the middle',
    for (var line = 0; line < 40; line++) 'more filler $line',
    'The last needle at the very end',
  ].join('\n\n');

  Future<void> pumpList(
    WidgetTester tester, {
    String initialSearch = '',
    List<String>? texts,
    Size size = const Size(400, 800),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    MoodScaleProvider.instance.levels = MoodScalePreset.emoji.levels;
    EntryAttachmentsProvider.instance.isLoaded = true;
    final entries = [
      for (final (index, text) in (texts ??
              [
                'one needle',
                'two needle needle',
                'three needle needle needle',
              ])
          .indexed)
        entry(index + 1, text),
    ];
    EntryStore.instance.entries = entries;
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: EntriesProvider.instance),
        ChangeNotifierProvider.value(value: EntryAttachmentsProvider.instance),
        ChangeNotifierProvider.value(value: TagsProvider.instance),
        ChangeNotifierProvider.value(value: MoodScaleProvider.instance),
        ChangeNotifierProvider.value(value: ConfigProvider.instance),
      ],
      child: MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...appLocalizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: EntriesListPage(
          index: 0,
          getEntries: () => EntryStore.instance.entries,
          initialSearch: initialSearch,
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  Future<void> swipeTo(WidgetTester tester, double horizontalOffset) async {
    await tester.fling(
        find.byType(PageView), Offset(horizontalOffset, 0), 1000);
    await tester.pumpAndSettle();
  }

  Future<void> swipeToOlder(WidgetTester tester) => swipeTo(tester, 300);

  Future<void> swipeToNewer(WidgetTester tester) => swipeTo(tester, -300);

  Future<void> search(WidgetTester tester, String query) async {
    await tester.tap(find.byIcon(Icons.search_rounded).first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), query);
    await tester.pumpAndSettle();
  }

  testWidgets('keeps the search while swiping between entries', (tester) async {
    await pumpList(tester);
    await search(tester, 'needle');
    expect(find.text('1/1'), findsOneWidget);

    await swipeToOlder(tester);
    await swipeToOlder(tester);
    expect(find.text('1/3'), findsOneWidget);
    expect(find.byType(EntryViewPage, skipOffstage: false), findsOneWidget);

    await swipeToNewer(tester);
    await swipeToNewer(tester);
    expect(find.text('1/1'), findsOneWidget);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.controller.text, 'needle');
  });

  testWidgets('keeps the bar and keyboard in place while swiping',
      (tester) async {
    await pumpList(tester);
    await search(tester, 'needle');
    final top = tester.getTopLeft(find.byType(MatchSearchBar));

    final gesture =
        await tester.startGesture(tester.getCenter(find.byType(PageView)));
    await gesture.moveBy(const Offset(100, 0));
    await tester.pump();
    expect(find.byType(MatchSearchBar), findsOneWidget);
    expect(tester.getTopLeft(find.byType(MatchSearchBar)), top);
    await gesture.up();
    await tester.pumpAndSettle();
    await swipeToOlder(tester);

    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('sits above the keyboard', (tester) async {
    await pumpList(tester);
    await search(tester, 'needle');

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    expect(tester.getBottomLeft(find.byType(MatchSearchBar)).dy, 500);
    expect(tester.getBottomLeft(find.byType(ListView)).dy,
        tester.getTopLeft(find.byType(MatchSearchBar)).dy);
  });

  testWidgets('starts from the first match on each entry', (tester) async {
    await pumpList(tester, initialSearch: 'needle');
    await swipeToOlder(tester);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);

    await swipeToOlder(tester);
    expect(find.text('1/3'), findsOneWidget);
    await swipeToNewer(tester);
    expect(find.text('1/2'), findsOneWidget);
  });

  testWidgets('forgets the search after leaving the entries', (tester) async {
    await pumpList(tester);
    final list = tester.widget<EntriesListPage>(find.byType(EntriesListPage));
    final navigator = Navigator.of(tester.element(find.byType(PageView)));
    Future<void> openEntries() async {
      navigator.push(MaterialPageRoute<void>(
        builder: (_) => EntriesListPage(
          index: list.index,
          getEntries: list.getEntries,
        ),
      ));
      await tester.pumpAndSettle();
    }

    await openEntries();
    await search(tester, 'needle');
    navigator.pop();
    await tester.pumpAndSettle();
    await openEntries();

    expect(find.byType(MatchSearchBar), findsNothing);
  });

  testWidgets('keeps a gallery search closed once it is closed',
      (tester) async {
    await pumpList(tester, initialSearch: 'needle');
    expect(find.text('1/1'), findsOneWidget);

    await swipeToOlder(tester);
    expect(find.text('1/2'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    await swipeToOlder(tester);

    expect(find.byType(MatchSearchBar), findsNothing);
  });

  Future<void> edit(WidgetTester tester, List<Entry> entries, int id) async {
    final page = tester.widget<EntryViewPage>(find.byType(EntryViewPage));
    EntryStore.instance.entries = entries;
    page.onEntryEdited(id);
    await tester.pumpAndSettle();
  }

  testWidgets('recounts after an edit clears the text', (tester) async {
    await pumpList(tester, initialSearch: 'needle');

    await edit(tester, [entry(1, '')], 1);

    expect(find.text('0/0'), findsOneWidget);
  });

  testWidgets('counts the shown entry after an edit drops the last one',
      (tester) async {
    await pumpList(tester, initialSearch: 'needle');
    await swipeToOlder(tester);
    await swipeToOlder(tester);

    await edit(tester, EntryStore.instance.entries.sublist(0, 2), 3);

    expect(find.text('1/2'), findsOneWidget);
  });

  testWidgets('keeps stepping with the enter key on desktop', (tester) async {
    await pumpList(tester, texts: [entryText]);
    await search(tester, 'needle');

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('3/3'), findsOneWidget);
  });

  Finder searchButton() => find.byIcon(Icons.search_rounded).first;

  ScrollPosition scrollPosition(WidgetTester tester) => tester
      .state<ScrollableState>(find
          .descendant(
              of: find.byType(ListView), matching: find.byType(Scrollable))
          .first)
      .position;

  testWidgets('shows a search button and no search bar at first',
      (tester) async {
    await pumpList(tester, texts: [entryText]);

    expect(searchButton(), findsOneWidget);
    expect(find.byType(MatchSearchBar), findsNothing);
  });

  testWidgets('opens a focused search bar from the app bar button',
      (tester) async {
    await pumpList(tester, texts: [entryText]);

    await tester.tap(searchButton());
    await tester.pumpAndSettle();

    expect(find.byType(MatchSearchBar), findsOneWidget);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
  });

  testWidgets('the search button focuses the field again', (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();
    final field = tester.widget<EditableText>(find.byType(EditableText));
    field.focusNode.unfocus();
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isFalse);

    await tester.tap(searchButton());
    await tester.pumpAndSettle();

    expect(field.focusNode.hasFocus, isTrue);
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('the search button brings back a dismissed keyboard',
      (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();
    tester.testTextInput.hide();

    await tester.tap(searchButton());
    await tester.pumpAndSettle();

    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('shows the match count and highlights every match',
      (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), 'needle');
    await tester.pumpAndSettle();

    expect(find.text('1/3'), findsOneWidget);
    expect(highlightedTexts(tester), hasLength(2));
  });

  testWidgets('shows zero of zero when nothing matches', (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), 'zzz');
    await tester.pumpAndSettle();

    expect(find.text('0/0'), findsOneWidget);
  });

  testWidgets('steps to the next and previous match and wraps around',
      (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'needle');
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await tester.pumpAndSettle();
    expect(find.text('2/3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await tester.pumpAndSettle();
    expect(find.text('1/3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await tester.pumpAndSettle();
    expect(find.text('3/3'), findsOneWidget);
  });

  testWidgets('scrolls to the focused match', (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'needle');
    await tester.pumpAndSettle();
    expect(scrollPosition(tester).pixels, 0);

    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await tester.pumpAndSettle();

    expect(
      scrollPosition(tester).pixels,
      greaterThan(scrollPosition(tester).maxScrollExtent - 100),
    );
  });

  testWidgets('closing the search clears the highlights', (tester) async {
    await pumpList(tester, texts: [entryText]);
    await tester.tap(searchButton());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'needle');
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(MatchSearchBar), findsNothing);
    expect(highlightedTexts(tester), isEmpty);
    final focused =
        tester.widgetList<RichText>(find.byType(RichText)).any((richText) {
      var found = false;
      richText.text.visitChildren((span) {
        if (span is TextSpan &&
            span.style?.backgroundColor == focusedHighlightBackgroundColor) {
          found = true;
        }
        return true;
      });
      return found;
    });
    expect(focused, isFalse);
  });

  testWidgets('opens pre-filled with the initial search', (tester) async {
    await pumpList(tester, texts: [entryText], initialSearch: 'needle');

    expect(find.byType(MatchSearchBar), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);
    expect(highlightedTexts(tester), isNotEmpty);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.controller.text, 'needle');
    expect(field.focusNode.hasFocus, isFalse);
  });

  testWidgets('fits a narrow phone width without overflow', (tester) async {
    await pumpList(
      tester,
      texts: [entryText],
      initialSearch: 'needle',
      size: const Size(320, 640),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('fits a wide desktop window', (tester) async {
    await pumpList(
      tester,
      texts: [entryText],
      initialSearch: 'needle',
      size: const Size(1600, 900),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('1/3'), findsOneWidget);
  });
}
