// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/custom_locale_delegates.dart';
import 'package:daily_you/utils/color_utils.dart';
import 'package:daily_you/utils/match_sequence.dart';
import 'package:daily_you/utils/text_highlight.dart';
import 'package:daily_you/widgets/scaled_markdown.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/highlighted_texts.dart';

void main() {
  Future<void> pumpMarkdown(WidgetTester tester, String data, String query) {
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: SingleChildScrollView(
            child: ScaledMarkdown(
                data: data, highlight: TextHighlight(query: query)),
          ),
        ),
      ),
    );
  }

  testWidgets('highlights matches in plain, bold, inline code and code blocks',
      (tester) async {
    await pumpMarkdown(
      tester,
      'a needle\n\n**bold needle**\n\n`code needle`\n\n```\nblock needle\n```',
      'needle',
    );

    expect(highlightedTexts(tester), ['needle', 'needle', 'needle', 'needle']);
  });

  testWidgets('highlights a match split across styled nodes', (tester) async {
    await pumpMarkdown(tester, 'hel**lo** there', 'hello');

    expect(highlightedTexts(tester), ['hel', 'lo']);
  });

  testWidgets('does not highlight without a query', (tester) async {
    await pumpMarkdown(tester, 'a needle', '');

    expect(highlightedTexts(tester), isEmpty);
  });

  testWidgets('does not highlight text hidden in link syntax', (tester) async {
    await pumpMarkdown(tester, '[label](https://needle.example)', 'needle');

    expect(highlightedTexts(tester), isEmpty);
  });

  group('match search', () {
    Future<ScrollController> pumpSearch(
      WidgetTester tester,
      String data,
      String query, {
      MatchFocus? focus,
      ValueChanged<int>? onMatchCountChanged,
    }) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: ScaledMarkdown(
                data: data,
                highlight: TextHighlight(query: query),
                focus: focus,
                onMatchCountChanged: onMatchCountChanged,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return controller;
    }

    final longText = [
      'needle at the top',
      for (var line = 0; line < 60; line++) 'filler line $line',
      '- a list item with a needle inside',
      for (var line = 0; line < 60; line++) 'more filler $line',
      'needle at the bottom',
    ].join('\n\n');

    testWidgets('reports the match count across blocks', (tester) async {
      final counts = <int>[];
      await pumpSearch(tester, longText, 'needle',
          onMatchCountChanged: counts.add);

      expect(counts, [3]);
    });

    testWidgets('reports zero matches without a query', (tester) async {
      final counts = <int>[];
      await pumpSearch(tester, longText, '', onMatchCountChanged: counts.add);

      expect(counts, [0]);
    });

    testWidgets('styles only the focused match in bold', (tester) async {
      await pumpSearch(tester, longText, 'needle', focus: MatchFocus(2));

      final focused = <TextSpan>[];
      for (final richText in tester.widgetList<RichText>(
        find.byType(RichText, skipOffstage: false),
      )) {
        richText.text.visitChildren((span) {
          if (span is TextSpan &&
              span.style?.backgroundColor == focusedHighlightBackgroundColor) {
            focused.add(span);
          }
          return true;
        });
      }

      expect(focused.length, 1);
      expect(focused.single.text, 'needle');
      expect(focused.single.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('scrolls to the focused match', (tester) async {
      final controller =
          await pumpSearch(tester, longText, 'needle', focus: MatchFocus(2));

      expect(controller.offset, greaterThan(0));
      expect(controller.offset, controller.position.maxScrollExtent);
    });

    testWidgets('scrolls to a match inside a list item', (tester) async {
      final controller =
          await pumpSearch(tester, longText, 'needle', focus: MatchFocus(1));

      expect(controller.offset, greaterThan(0));
      expect(controller.offset, lessThan(controller.position.maxScrollExtent));
    });

    testWidgets('scrolls back to a focused match after the user scrolled away',
        (tester) async {
      final controller =
          await pumpSearch(tester, longText, 'needle', focus: MatchFocus(0));
      controller.jumpTo(controller.position.maxScrollExtent);
      await tester.pump();

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: ScaledMarkdown(
                data: longText,
                highlight: const TextHighlight(query: 'needle'),
                focus: MatchFocus(0),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(controller.offset, 0);
    });

    testWidgets('numbers matches in the order they appear', (tester) async {
      const data = '## You heading\n\n'
          'You paragraph\n\n'
          '- You item\n\n'
          '> You quote\n\n'
          '| You head |\n|---|\n| You cell |\n\n'
          '# You title\n\n'
          '```\nYou code\n```\n\n'
          'You end';

      final tops = <double>[];
      for (var index = 0; index < 9; index++) {
        await pumpSearch(tester, data, 'You', focus: MatchFocus(index));
        final focused = find.byWidgetPredicate((widget) {
          if (widget is! RichText) return false;
          var found = false;
          widget.text.visitChildren((span) {
            found |= span is TextSpan &&
                span.style?.backgroundColor == focusedHighlightBackgroundColor;
            return !found;
          });
          return found;
        });
        tops.add(tester.getTopLeft(focused).dy);
      }

      expect(tops, orderedEquals([...tops]..sort()));
      expect(tops.toSet(), hasLength(9));
    });
  });
}
