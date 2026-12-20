// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/models/gallery_filter.dart';
import 'package:daily_you/pages/entry_view_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/widgets/entry_card_widget.dart';
import 'package:daily_you/widgets/gallery_invite.dart';
import 'package:daily_you/widgets/large_entry_card_widget.dart';
import 'package:daily_you/widgets/match_search_bar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/config_provider_harness.dart';
import '../support/gallery_page_harness.dart';

void main() {
  useTemporaryConfig();

  tearDown(resetGalleryPageState);

  testWidgets('invites writing a log while the gallery is mostly empty',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpGalleryPage(tester);

    expect(find.byType(GalleryInvite), findsOneWidget);
  });

  testWidgets('drops the invite once logs fill the screen', (tester) async {
    await pumpGalleryPage(tester, entryCount: 30);

    expect(find.byType(GalleryInvite), findsNothing);
  });

  testWidgets('opens a tapped log with the gallery search text in its search',
      (tester) async {
    await pumpGalleryPage(tester);
    EntriesProvider.instance.filter = const GalleryFilter(searchText: 'log 1');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(LargeEntryCardWidget).first);
    await tester.pumpAndSettle();

    expect(find.byType(MatchSearchBar), findsOneWidget);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.controller.text, 'log 1');
  });

  testWidgets('opens a tapped log without a search when the gallery has none',
      (tester) async {
    await pumpGalleryPage(tester);

    await tester.tap(find.byType(EntryCardWidget).first);
    await tester.pumpAndSettle();

    expect(find.byType(EntryViewPage), findsOneWidget);
    expect(find.byType(MatchSearchBar), findsNothing);
  });
}
