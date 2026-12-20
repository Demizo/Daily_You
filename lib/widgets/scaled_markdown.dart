// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/markdown/markdown_blocks.dart';
import 'package:daily_you/utils/color_utils.dart';
import 'package:daily_you/utils/match_sequence.dart';
import 'package:daily_you/utils/search_highlight.dart';
import 'package:daily_you/utils/text_highlight.dart';
import 'package:daily_you/widgets/markdown_highlight_syntax.dart';
import 'package:daily_you/widgets/match_scroll_target.dart';
import 'package:material_ui/material_ui.dart';
import 'package:markdown_widget/markdown_widget.dart';

// Fixes duplicate scaling issues with markdown_widget
// See: https://github.com/asjqkkkk/markdown_widget/issues/208
class ScaledMarkdown extends StatelessWidget {
  final String data;
  final int? maxCharacters;
  final double scaleFactor;
  final bool compact;
  final TextHighlight highlight;
  final MatchFocus? focus;
  final ValueChanged<int>? onMatchCountChanged;

  const ScaledMarkdown({
    super.key,
    required this.data,
    this.maxCharacters,
    this.scaleFactor = 1,
    this.compact = false,
    this.highlight = TextHighlight.none,
    this.focus,
    this.onMatchCountChanged,
  });

  Widget _block(InlineSpan span, MatchSequence matches, TextScaler scaler) {
    final block = matches.take(span.toPlainText(includeSemanticsLabels: false));
    final focusedIndex = block.focusedIndex;
    final text = Text.rich(
      highlightSpan(
        span,
        block.ranges,
        highlightBackgroundColor,
        focusedIndex: focusedIndex,
        focusedBackground: focusedHighlightBackgroundColor,
      ),
      textScaler: scaler,
    );
    if (focusedIndex == null) return text;
    return MatchScrollTarget(
      focus: focus!,
      range: block.ranges[focusedIndex],
      child: text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String text = data;

    if (maxCharacters != null && text.length > maxCharacters!) {
      text = "${text.substring(0, maxCharacters)}…";
    }

    // Get the device's current text scaling to respect user settings
    final deviceScaler = MediaQuery.textScalerOf(context);
    // Apply custom scaling to the user's text scale
    final customScaler = TextScaler.linear(deviceScaler.scale(scaleFactor));

    final baseConfig = theme.brightness == Brightness.light
        ? MarkdownConfig.defaultConfig
        : MarkdownConfig.darkConfig;
    final paragraphStyle = baseConfig.p.textStyle;
    final bulletOffset =
        (paragraphStyle.fontSize ?? 16.0) * (paragraphStyle.height ?? 1.2) / 2;
    final config = baseConfig.copy(configs: [
      ListConfig(
        marker: (isOrdered, depth, index) => isOrdered
            ? null
            : getDefaultMarker(false, depth, theme.colorScheme.onSurface, index,
                bulletOffset, baseConfig),
      ),
    ]);

    final matches = MatchSequence(highlight, focusIndex: focus?.index);
    final onMatchCountChanged = this.onMatchCountChanged;
    if (onMatchCountChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => onMatchCountChanged(matches.total),
      );
    }

    return MarkdownBlocks(
      data: text,
      config: config,
      inlineSyntaxes: [HighlightSyntax()],
      generators: [highlightGenerator(highlightBackgroundColor)],
      richTextBuilder: (span) => Builder(
        builder: (_) => _block(span, matches, customScaler),
      ),
      linesMargin:
          compact ? EdgeInsets.zero : const EdgeInsets.only(bottom: 8, top: 2),
    );
  }
}
