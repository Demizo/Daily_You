// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/utils/match_sequence.dart';
import 'package:daily_you/utils/text_highlight.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MatchSequence', () {
    test('finds no matches without a query', () {
      final sequence = MatchSequence(TextHighlight.none);

      expect(sequence.take('anything').ranges, isEmpty);
      expect(sequence.total, 0);
    });

    test('matches ignoring case', () {
      final sequence = MatchSequence(const TextHighlight(query: 'sun'));

      final block = sequence.take('Sun and SUN and sun');

      expect(block.ranges.length, 3);
      expect(sequence.total, 3);
    });

    test('counts matches across blocks', () {
      final sequence = MatchSequence(const TextHighlight(query: 'cat'));

      sequence.take('cat and cat');
      sequence.take('no match here');
      sequence.take('a cat');

      expect(sequence.total, 3);
    });

    test('reports the focused match inside the block that holds it', () {
      final sequence =
          MatchSequence(const TextHighlight(query: 'cat'), focusIndex: 2);

      final first = sequence.take('cat and cat');
      final second = sequence.take('a cat and a cat');

      expect(first.focusedIndex, isNull);
      expect(second.focusedIndex, 0);
    });

    test('reports no focused match when the index is past the last match', () {
      final sequence =
          MatchSequence(const TextHighlight(query: 'cat'), focusIndex: 5);

      expect(sequence.take('cat cat').focusedIndex, isNull);
    });

    test('reports no focused match without a focus index', () {
      final sequence = MatchSequence(const TextHighlight(query: 'cat'));

      expect(sequence.take('cat').focusedIndex, isNull);
    });
  });

  group('MatchFocus', () {
    test('steps forward and wraps past the last match', () {
      expect(MatchFocus(1).stepped(1, 3).index, 2);
      expect(MatchFocus(2).stepped(1, 3).index, 0);
    });

    test('steps backward and wraps before the first match', () {
      expect(MatchFocus(1).stepped(-1, 3).index, 0);
      expect(MatchFocus(0).stepped(-1, 3).index, 2);
    });

    test('creates a distinct focus on every step', () {
      final focus = MatchFocus(0);

      expect(identical(focus.stepped(1, 1), focus), isFalse);
    });
  });
}
