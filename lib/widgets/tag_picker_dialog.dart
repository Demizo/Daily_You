// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/models/gallery_filter.dart';
import 'package:daily_you/models/tag.dart';
import 'package:daily_you/pages/settings/tags_settings.dart';
import 'package:daily_you/providers/tags_provider.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:daily_you/widgets/confirm_dialog.dart';
import 'package:daily_you/widgets/edit_tag.dart';
import 'package:daily_you/widgets/none_filter_toggle.dart';
import 'package:daily_you/widgets/show_logs_button.dart';
import 'package:daily_you/widgets/tag_attachment_source.dart';
import 'package:daily_you/widgets/tag_chip.dart';
import 'package:daily_you/widgets/tag_grouped_chip_list.dart';
import 'package:daily_you/widgets/tracker_value_dialog.dart';
import 'package:daily_you/utils/bulk_tag_editor.dart';
import 'package:daily_you/utils/tag_name_sanitizer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

enum TagPickerMode { attach, selectSingle, filter, bulkEdit }

class TagPickerDialog extends StatefulWidget {
  final TagPickerMode mode;

  // attach
  final TagAttachmentSource? source;
  final BulkTagEditor? editor;

  // filter
  final List<int> initialSelectedTagIds;
  final TagFilterMode initialFilterMode;
  final bool initialNoTagsOnly;
  final void Function(List<int>, TagFilterMode, bool)? onFilterChanged;

  final List<int> excludedTagIds;

  final TagType? tagTypeFilter;

  const TagPickerDialog({
    super.key,
    required this.mode,
    this.source,
    this.editor,
    this.initialSelectedTagIds = const [],
    this.initialFilterMode = TagFilterMode.any,
    this.initialNoTagsOnly = false,
    this.onFilterChanged,
    this.excludedTagIds = const [],
    this.tagTypeFilter,
  });

  @override
  State<TagPickerDialog> createState() => _TagPickerDialogState();
}

class _TagPickerDialogState extends State<TagPickerDialog> {
  final TagNameEditingController _searchController = TagNameEditingController();
  String _searchText = '';
  late String _sortMode;

  // filter mode state
  late List<int> _selectedTagIds;
  late TagFilterMode _filterMode;
  late bool _noTagsOnly;

  @override
  void initState() {
    super.initState();
    _selectedTagIds = List.from(widget.initialSelectedTagIds);
    _filterMode = widget.initialFilterMode;
    _noTagsOnly = widget.initialNoTagsOnly;
    _sortMode = ConfigProvider.instance.get(Settings.tagPickerSortMode);
    _searchController.addListener(() {
      setState(() =>
          _searchText = sanitizeTagName(_searchController.text).toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSortMode() {
    final newMode = _sortMode == 'manual' ? 'usage' : 'manual';
    setState(() => _sortMode = newMode);
    ConfigProvider.instance.set(Settings.tagPickerSortMode, newMode);
  }

  bool get _canCreateTags => switch (widget.mode) {
        TagPickerMode.attach => true,
        TagPickerMode.bulkEdit => widget.editor!.change == TagChange.add,
        TagPickerMode.selectSingle || TagPickerMode.filter => false,
      };

  // attach mode helpers

  Future<void> _createAndAddTagWithName(
      TagsProvider provider, String name) async {
    final tagsBefore = List<Tag>.from(provider.tags);
    await showAppDialog(
      context: context,
      builder: (_) => EditTag(tag: null, initialName: name),
    );
    final newTag = provider.tags
        .where((tag) =>
            tagsBefore.every((existingTag) => existingTag.id != tag.id))
        .firstOrNull;
    if (newTag == null) return;

    _searchController.clear();

    if (widget.mode == TagPickerMode.attach) {
      final source = widget.source!;
      if (source.contains(newTag.id!)) return;
      if (mounted) await source.attach(context, newTag);
    } else if (widget.mode == TagPickerMode.bulkEdit) {
      if (mounted) await _toggleBulkEditTag(newTag);
    }
  }

  // filter mode helpers

  void _notifyFilter() {
    widget.onFilterChanged?.call(_selectedTagIds, _filterMode, _noTagsOnly);
  }

  void _addFilterTag(int tagId) {
    setState(() => _selectedTagIds.add(tagId));
    _notifyFilter();
  }

  void _removeFilterTag(int tagId) {
    setState(() => _selectedTagIds.remove(tagId));
    _notifyFilter();
  }

  void _setNoTagsOnly(bool value) {
    setState(() {
      _noTagsOnly = value;
      if (value) {
        _selectedTagIds = [];
        _filterMode = TagFilterMode.any;
      }
    });
    _notifyFilter();
  }

  void _clearAllFilters() {
    setState(() {
      _selectedTagIds = [];
      _filterMode = TagFilterMode.any;
      _noTagsOnly = false;
    });
    _notifyFilter();
    Navigator.of(context).pop();
  }

  Future<void> _toggleBulkEditTag(Tag tag) async {
    final editor = widget.editor!;
    String? value;
    if (!editor.isChosen(tag.id!) &&
        editor.change == TagChange.add &&
        tag.tagType == TagType.tracker) {
      value = await showTrackerValueDialog(context, tag);
      if (value == null) return;
    }
    editor.toggle(tag.id!, value: value);
  }

  Future<void> _confirmBulkEdit(
    BuildContext context,
    TagsProvider provider,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final editor = widget.editor!;
    final isAdd = editor.change == TagChange.add;
    final confirmed = await showConfirmDialog(
      context,
      title: isAdd ? l10n.addTagsTitle : l10n.removeTagsTitle,
      message: isAdd
          ? l10n.addTagsConfirmMessage(editor.entryCount)
          : l10n.removeTagsConfirmMessage(editor.entryCount),
      confirmLabel: l10n.applyButtonLabel,
      details: _buildBulkEditChosenChips(provider, removable: false),
    );
    if (confirmed && context.mounted) Navigator.of(context).pop(true);
  }

  // builders

  Widget _buildBulkEditChosenChips(
    TagsProvider provider, {
    bool removable = true,
  }) {
    final editor = widget.editor!;
    final chosenIds = editor.chosenTagIds.toSet();
    if (chosenIds.isEmpty) return const SizedBox.shrink();
    final chosenTags =
        provider.tags.where((tag) => chosenIds.contains(tag.id)).toList();
    return Padding(
      padding: EdgeInsets.only(bottom: removable ? 8 : 0),
      child: TagGroupedChipList(
        sections: provider.buildSections('', tagPool: chosenTags),
        chipBuilder: (tag) => TagChip(
          tag: tag,
          value: editor.valueOf(tag.id!),
          onRemove: removable ? () => editor.toggle(tag.id!) : null,
        ),
      ),
    );
  }

  Widget _buildAttachedChips(TagsProvider provider) {
    final source = widget.source!;
    final attachedIds = source.attachedTagIds;
    if (attachedIds.isEmpty) return const SizedBox.shrink();
    final attachedSet = attachedIds.toSet();
    final tagPool =
        provider.tags.where((tag) => attachedSet.contains(tag.id)).toList();
    final sections = provider.buildSections('', tagPool: tagPool);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TagGroupedChipList(
        sections: sections,
        chipBuilder: (tag) => TagChip(
          tag: tag,
          value: source.valueFor(tag.id!),
          onTap: (source.supportsValues && tag.tagType == TagType.tracker)
              ? () => source.editValue(context, tag)
              : null,
          onRemove: () => source.detach(tag.id!),
        ),
      ),
    );
  }

  Widget _buildFilterSelectedChips(TagsProvider provider) {
    if (_selectedTagIds.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: _selectedTagIds.map((tagId) {
          final tag = provider.tags
              .where((candidate) => candidate.id == tagId)
              .firstOrNull;
          if (tag == null) return const SizedBox.shrink();
          return TagChip(tag: tag, onRemove: () => _removeFilterTag(tagId));
        }).toList(),
      ),
    );
  }

  Widget _buildFilterModeToggle(BuildContext context) {
    if (_selectedTagIds.length < 2) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SegmentedButton<TagFilterMode>(
        segments: [
          ButtonSegment(
            value: TagFilterMode.any,
            label: Text(l10n.tagFilterModeAny),
          ),
          ButtonSegment(
            value: TagFilterMode.all,
            label: Text(l10n.tagFilterModeAll),
          ),
        ],
        selected: {_filterMode},
        onSelectionChanged: (selected) {
          setState(() => _filterMode = selected.first);
          _notifyFilter();
        },
      ),
    );
  }

  Widget _buildNoTagsToggle(AppLocalizations l10n) {
    return NoneFilterToggle(
      label: l10n.noTagsFilterLabel,
      value: _noTagsOnly,
      onChanged: _setNoTagsOnly,
    );
  }

  Widget _buildSearchField(AppLocalizations l10n, TagsProvider provider) {
    final showAdd = _searchText.isNotEmpty &&
        _canCreateTags &&
        !provider.tags
            .any((tag) => tag.name.toLowerCase() == _searchText.toLowerCase());

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SearchBar(
        controller: _searchController,
        hintText: l10n.addTagsSearchHint,
        elevation: const WidgetStatePropertyAll(0),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.only(left: 4, right: 4),
        ),
        backgroundColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.secondaryContainer,
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(
            Icons.search_rounded,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        trailing: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) {
              final scale = TweenSequence([
                TweenSequenceItem(
                  tween: Tween<double>(begin: 0.0, end: 1.1)
                      .chain(CurveTween(curve: Curves.easeOut)),
                  weight: 60,
                ),
                TweenSequenceItem(
                  tween: Tween<double>(begin: 1.1, end: 1.0)
                      .chain(CurveTween(curve: Curves.easeIn)),
                  weight: 40,
                ),
              ]).animate(animation);
              return ScaleTransition(scale: scale, child: child);
            },
            child: showAdd
                ? IconButton(
                    key: const ValueKey('addButton'),
                    icon: const Icon(Icons.add_rounded),
                    onPressed: () => _createAndAddTagWithName(
                        provider, sanitizeTagName(_searchController.text)),
                  )
                : const SizedBox.shrink(key: ValueKey('empty')),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort_rounded),
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onSelected: (value) {
              if (value != _sortMode) _toggleSortMode();
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'manual',
                child: Row(children: [
                  Icon(Icons.check_rounded,
                      size: 18,
                      color: _sortMode == 'manual'
                          ? Theme.of(context).colorScheme.primary
                          : Colors.transparent),
                  const SizedBox(width: 8),
                  Text(l10n.tagPickerSortManualLabel),
                ]),
              ),
              PopupMenuItem<String>(
                value: 'usage',
                child: Row(children: [
                  Icon(Icons.check_rounded,
                      size: 18,
                      color: _sortMode == 'usage'
                          ? Theme.of(context).colorScheme.primary
                          : Colors.transparent),
                  const SizedBox(width: 8),
                  Text(l10n.tagPickerSortUsageLabel),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listenable = widget.source ?? widget.editor;
    if (listenable != null) {
      return ListenableBuilder(
        listenable: listenable,
        builder: (context, _) => _buildDialog(context),
      );
    }
    return _buildDialog(context);
  }

  Widget _buildDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<TagsProvider>(
      builder: (context, provider, _) {
        final excludedIds = switch (widget.mode) {
          TagPickerMode.attach => widget.source!.attachedTagIds,
          TagPickerMode.filter => _selectedTagIds,
          TagPickerMode.bulkEdit => [
              for (final tag in provider.tags)
                if (!widget.editor!.isApplicable(tag.id!) ||
                    widget.editor!.isChosen(tag.id!))
                  tag.id!
            ],
          TagPickerMode.selectSingle => widget.excludedTagIds,
        };

        List<Tag> pool;
        bool typeMatch(Tag tag) =>
            widget.tagTypeFilter == null || tag.tagType == widget.tagTypeFilter;

        if (_sortMode == 'usage') {
          pool = provider.tags
              .where((tag) => !excludedIds.contains(tag.id) && typeMatch(tag))
              .toList()
            ..sort((a, b) {
              final countA = provider.entryTags
                  .where((entryTag) => entryTag.tagId == a.id)
                  .length;
              final countB = provider.entryTags
                  .where((entryTag) => entryTag.tagId == b.id)
                  .length;
              return countB.compareTo(countA);
            });
        } else {
          pool = provider.tags
              .where((tag) => !excludedIds.contains(tag.id) && typeMatch(tag))
              .toList();
        }

        final sections = provider.buildSections(_searchText, tagPool: pool);

        final String title;
        switch (widget.mode) {
          case TagPickerMode.attach:
            title = l10n.addTagsTitle;
          case TagPickerMode.selectSingle:
            title = l10n.selectTagTitle;
          case TagPickerMode.filter:
            title = l10n.settingsTagsTitle;
          case TagPickerMode.bulkEdit:
            title = widget.editor!.change == TagChange.add
                ? l10n.addTagsTitle
                : l10n.removeTagsTitle;
        }

        final titleWidget = widget.mode == TagPickerMode.filter
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: Text(title, overflow: TextOverflow.ellipsis)),
                  _buildNoTagsToggle(l10n),
                ],
              )
            : Text(title);

        return AlertDialog(
          title: titleWidget,
          contentPadding: widget.mode == TagPickerMode.selectSingle
              ? const EdgeInsets.fromLTRB(24, 16, 24, 0)
              : null,
          content: SizedBox(
            width: double.maxFinite,
            child: _buildContent(context, l10n, provider, sections),
          ),
          actions: _buildActions(context, l10n, provider),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    TagsProvider provider,
    List<TagSection> sections,
  ) {
    if (widget.mode == TagPickerMode.selectSingle) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSearchField(l10n, provider),
          const SizedBox(height: 8),
          if (sections.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(l10n.noResults),
            )
          else
            Flexible(
              child: SingleChildScrollView(
                child: TagGroupedChipList(
                  sections: sections,
                  chipBuilder: (tag) => TagChip(
                    tag: tag,
                    onTap: () => Navigator.of(context).pop(tag),
                  ),
                ),
              ),
            ),
        ],
      );
    }

    return SingleChildScrollView(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _noTagsOnly ? 0.3 : 1.0,
        child: IgnorePointer(
          ignoring: _noTagsOnly,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.mode == TagPickerMode.attach)
                _buildAttachedChips(provider),
              if (widget.mode == TagPickerMode.bulkEdit)
                _buildBulkEditChosenChips(provider),
              if (widget.mode == TagPickerMode.filter) ...[
                _buildFilterSelectedChips(provider),
                _buildFilterModeToggle(context),
              ],
              _buildSearchField(l10n, provider),
              const SizedBox(height: 8),
              TagGroupedChipList(
                sections: sections,
                chipBuilder: (tag) => TagChip(
                  tag: tag,
                  onTap: () async {
                    switch (widget.mode) {
                      case TagPickerMode.attach:
                        await widget.source!.attach(context, tag);
                      case TagPickerMode.bulkEdit:
                        await _toggleBulkEditTag(tag);
                      case TagPickerMode.filter || TagPickerMode.selectSingle:
                        _addFilterTag(tag.id!);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildActions(
      BuildContext context, AppLocalizations l10n, TagsProvider provider) {
    final close = TextButton(
      onPressed: () => Navigator.of(context).pop(),
      child: Text(MaterialLocalizations.of(context).closeButtonLabel),
    );

    final manageTags = TextButton(
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const TagsSettings()),
      ),
      child: Text(l10n.manageTags),
    );

    switch (widget.mode) {
      case TagPickerMode.attach:
        return [manageTags, close];
      case TagPickerMode.selectSingle:
        return [close];
      case TagPickerMode.bulkEdit:
        return [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          TextButton(
            onPressed: widget.editor!.hasChanges
                ? () => _confirmBulkEdit(context, provider)
                : null,
            child: Text(l10n.applyButtonLabel),
          ),
        ];
      case TagPickerMode.filter:
        return [
          TextButton(
            onPressed: _selectedTagIds.isEmpty && !_noTagsOnly
                ? null
                : _clearAllFilters,
            child: Text(l10n.clearFilter),
          ),
          const ShowLogsButton(),
        ];
    }
  }
}
