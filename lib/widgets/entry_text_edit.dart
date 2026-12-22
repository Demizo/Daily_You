// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/layouts/window_size_class.dart';
import 'package:daily_you/widgets/editor_action_bar.dart';
import 'package:daily_you/widgets/entry_text_field.dart';
import 'package:daily_you/widgets/markdown_preview_controller.dart';
import 'package:daily_you/utils/surface_colors.dart';
import 'package:material_ui/material_ui.dart';

class EntryTextEditor extends StatefulWidget {
  final String text;
  final FocusNode focusNode;
  final MarkdownPreviewController textEditingController;
  final UndoHistoryController undoHistoryController;
  final VoidCallback? onExpand;

  const EntryTextEditor({
    super.key,
    this.text = '',
    required this.focusNode,
    required this.textEditingController,
    required this.undoHistoryController,
    this.onExpand,
  });

  @override
  State<EntryTextEditor> createState() => _EntryTextEditorState();
}

class _EntryTextEditorState extends State<EntryTextEditor> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // initially places cursor at the end of the entry to give undo history a valid starting state
    widget.textEditingController.value = TextEditingValue(
      text: widget.text,
      selection: TextSelection.collapsed(offset: widget.text.length),
    );
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = WindowSizeClass.of(context).isWide;
    final showExpandButton = isWide && widget.onExpand != null;

    return Stack(
      children: [
        Card.filled(
          color: SurfaceColors.of(context).writing,
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: EntryTextField(
              controller: widget.textEditingController,
              undoController: widget.undoHistoryController,
              focusNode: widget.focusNode,
              scrollController: _scrollController,
              // Add padding so cursor avoids action bar
              scrollPadding: EdgeInsets.only(
                left: 20.0,
                top: 20.0,
                right: 20.0,
                bottom: 20.0 + EditorActionBar.reservedHeight(context),
              ),
            ),
          ),
        ),
        if (showExpandButton)
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              icon: const Icon(Icons.open_in_full_rounded, size: 20),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              onPressed: widget.onExpand,
            ),
          ),
      ],
    );
  }
}
