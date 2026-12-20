// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/utils/match_sequence.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

class MatchScrollTarget extends StatefulWidget {
  const MatchScrollTarget({
    super.key,
    required this.focus,
    required this.range,
    required this.child,
  });

  final MatchFocus focus;
  final TextRange range;
  final Widget child;

  @override
  State<MatchScrollTarget> createState() => _MatchScrollTargetState();
}

class _MatchScrollTargetState extends State<MatchScrollTarget> {
  static const Duration _scrollDuration = Duration(milliseconds: 250);
  static const double _contextLines = 3;

  @override
  void initState() {
    super.initState();
    _revealAfterLayout();
  }

  @override
  void didUpdateWidget(MatchScrollTarget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.focus, widget.focus) ||
        oldWidget.range != widget.range) {
      _revealAfterLayout();
    }
  }

  void _revealAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
  }

  void _reveal() {
    if (!mounted) return;
    final paragraph = _firstParagraph(context.findRenderObject());
    if (paragraph == null || !paragraph.hasSize) return;
    final boxes = paragraph.getBoxesForSelection(
      TextSelection(
        baseOffset: widget.range.start,
        extentOffset: widget.range.end,
      ),
    );
    if (boxes.isEmpty) return;
    final matchRect = boxes.first.toRect();
    final position = Scrollable.of(context, axis: Axis.vertical).position;
    RenderViewportBase.showInViewport(
      descendant: paragraph,
      rect: matchRect.inflate(matchRect.height * _contextLines),
      viewport: RenderAbstractViewport.of(paragraph),
      offset: position,
      duration: _scrollDuration,
      curve: Curves.easeInOut,
    );
  }

  RenderParagraph? _firstParagraph(RenderObject? root) {
    if (root is RenderParagraph) return root;
    RenderParagraph? found;
    root?.visitChildren((child) => found ??= _firstParagraph(child));
    return found;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
