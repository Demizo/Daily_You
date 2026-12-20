// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/widgets/content_width_limit.dart';
import 'package:daily_you/widgets/desktop_arrow_button.dart';
import 'package:material_ui/material_ui.dart';

class MatchSearchBar extends StatefulWidget {
  const MatchSearchBar({
    super.key,
    required this.initialQuery,
    required this.matchCount,
    required this.focusedIndex,
    required this.onChanged,
    required this.onPrevious,
    required this.onNext,
    required this.onClose,
  });

  final String initialQuery;
  final int matchCount;
  final int focusedIndex;
  final ValueChanged<String> onChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onClose;

  @override
  State<MatchSearchBar> createState() => MatchSearchBarState();
}

class MatchSearchBarState extends State<MatchSearchBar> {
  static const double _fieldHeight = 48;
  static const double _verticalInset = 4;

  late final TextEditingController _controller =
      TextEditingController(text: widget.initialQuery);

  final FocusNode _focusNode = FocusNode();

  void focusField() {
    final field =
        _focusNode.context?.findAncestorStateOfType<EditableTextState>();
    field?.requestKeyboard();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  Widget _counter(BuildContext context) {
    final position = widget.matchCount == 0 ? 0 : widget.focusedIndex + 1;
    final label = '$position/${widget.matchCount}';
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 4),
      child: Text(label, style: Theme.of(context).textTheme.labelMedium),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final hasMatches = widget.matchCount > 0;

    return SafeArea(
      top: false,
      child: ContentWidthLimit(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: _verticalInset,
          ),
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) => SearchBar(
              controller: _controller,
              focusNode: _focusNode,
              hintText: l10n.searchLogsHint,
              elevation: const WidgetStatePropertyAll(0),
              backgroundColor:
                  WidgetStatePropertyAll(colorScheme.secondaryContainer),
              constraints: const BoxConstraints(minHeight: _fieldHeight),
              padding: const WidgetStatePropertyAll(
                EdgeInsetsDirectional.only(start: 4, end: 4),
              ),
              leading: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(Icons.search_rounded, color: colorScheme.secondary),
              ),
              trailing: [
                if (_controller.text.isNotEmpty) _counter(context),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.keyboard_arrow_up_rounded),
                  onPressed: hasMatches ? widget.onPrevious : null,
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  onPressed: hasMatches ? widget.onNext : null,
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: widget.onClose,
                ),
              ],
              onChanged: widget.onChanged,
              onSubmitted: (_) {
                if (hasMatches) widget.onNext();
                if (isDesktopPlatform) _focusNode.requestFocus();
              },
            ),
          ),
        ),
      ),
    );
  }
}
