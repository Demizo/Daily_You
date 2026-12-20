// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:ui';

import 'package:daily_you/utils/text_highlight.dart';

typedef BlockMatches = ({List<TextRange> ranges, int? focusedIndex});

class MatchFocus {
  MatchFocus(this.index);

  final int index;

  MatchFocus stepped(int delta, int count) =>
      MatchFocus((index + delta) % count);
}

class MatchSequence {
  MatchSequence(this.highlight, {this.focusIndex});

  final TextHighlight highlight;
  final int? focusIndex;

  int _total = 0;

  int get total => _total;

  BlockMatches take(String blockText) {
    final ranges = highlight.findRanges(blockText);
    final firstIndex = _total;
    _total += ranges.length;

    final localIndex = focusIndex == null ? null : focusIndex! - firstIndex;
    final holdsFocus =
        localIndex != null && localIndex >= 0 && localIndex < ranges.length;
    return (ranges: ranges, focusedIndex: holdsFocus ? localIndex : null);
  }
}
