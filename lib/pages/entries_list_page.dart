// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:math';

import 'package:daily_you/layouts/fast_page_view_scroll_physics.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/pages/entry_view_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/utils/match_sequence.dart';
import 'package:daily_you/widgets/desktop_arrow_button.dart';
import 'package:daily_you/widgets/edge_navigation_arrows.dart';
import 'package:daily_you/widgets/match_search_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EntriesListPage extends StatefulWidget {
  final int index;
  final List<Entry> Function() getEntries;
  final String initialSearch;

  const EntriesListPage({
    super.key,
    required this.index,
    required this.getEntries,
    this.initialSearch = '',
  });

  @override
  State<EntriesListPage> createState() => _EntriesListPageState();
}

class _EntriesListPageState extends State<EntriesListPage> {
  late PageController _pageController;
  late String? _searchQuery =
      widget.initialSearch.isEmpty ? null : widget.initialSearch;
  final GlobalKey<MatchSearchBarState> _searchBarKey = GlobalKey();
  late int _currentPage = widget.index;
  MatchFocus _focus = MatchFocus(0);
  int _matchCount = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openSearch() {
    setState(() => _searchQuery ??= '');
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _searchBarKey.currentState?.focusField(),
    );
  }

  void _setSearchQuery(String? query) => setState(() {
        _searchQuery = query;
        _focus = MatchFocus(0);
      });

  void _showPage(int page) => setState(() {
        _currentPage = page;
        _focus = MatchFocus(0);
        _matchCount = 0;
      });

  void _stepSearch(int delta) =>
      setState(() => _focus = _focus.stepped(delta, _matchCount));

  void _updateMatchCount(int count) {
    if (!mounted || count == _matchCount) return;
    setState(() {
      _matchCount = count;
      if (_focus.index >= count) _focus = MatchFocus(0);
    });
  }

  void _showEditedEntry(int entryId) {
    if (!mounted) return;
    final entries = widget.getEntries();
    final newIndex = entries.indexWhere((e) => e.id == entryId);
    if (newIndex != -1) _pageController.jumpToPage(newIndex);
    _showPage(
        newIndex != -1 ? newIndex : min(_currentPage, entries.length - 1));
  }

  Widget _buildPages(List<Entry> entries) {
    // SelectionArea for entry text sits above the page so it loses to swipe gestures.
    return SelectionArea(
      child: PageView.builder(
          hitTestBehavior: HitTestBehavior.translucent,
          controller: _pageController,
          physics: FastPageViewScrollPhysics(),
          reverse: true,
          itemCount: entries.length,
          onPageChanged: _showPage,
          itemBuilder: (context, index) {
            final isCurrent = index == _currentPage;
            return EntryViewPage(
              entryId: entries[index].id!,
              searchQuery: _searchQuery,
              searchFocus: isCurrent ? _focus : null,
              onMatchCountChanged: isCurrent ? _updateMatchCount : null,
              onSearch: _openSearch,
              onEntryEdited: _showEditedEntry,
            );
          }),
    );
  }

  Widget _withSearchBar(Widget pages) {
    final query = _searchQuery;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Builder(
              builder: (context) => MediaQuery.removePadding(
                context: context,
                removeBottom: query != null,
                child: pages,
              ),
            ),
          ),
          if (query != null)
            MatchSearchBar(
              key: _searchBarKey,
              initialQuery: query,
              matchCount: _matchCount,
              focusedIndex: _focus.index,
              onChanged: _setSearchQuery,
              onPrevious: () => _stepSearch(-1),
              onNext: () => _stepSearch(1),
              onClose: () => _setSearchQuery(null),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<EntriesProvider>(context);
    final entries = widget.getEntries();
    final pages = _buildPages(entries);
    if (!isDesktopPlatform) return _withSearchBar(pages);

    return _withSearchBar(ListenableBuilder(
      listenable: _pageController,
      child: pages,
      builder: (context, pages) {
        final current = _pageController.hasClients
            ? _pageController.page?.round() ?? widget.index
            : widget.index;
        return EdgeNavigationArrows(
          topInset: kToolbarHeight + MediaQuery.paddingOf(context).top,
          onBackward: current < entries.length - 1
              ? () => stepToPage(_pageController, current + 1)
              : null,
          onForward: current > 0
              ? () => stepToPage(_pageController, current - 1)
              : null,
          child: pages!,
        );
      },
    ));
  }
}
