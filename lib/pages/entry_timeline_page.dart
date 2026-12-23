// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/entry_sort.dart';
import 'package:daily_you/pages/entries_list_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/time_manager.dart';
import 'package:daily_you/widgets/content_width_limit.dart';
import 'package:daily_you/widgets/large_entry_card_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EntryTimelinePage extends StatefulWidget {
  const EntryTimelinePage({
    super.key,
    required this.header,
    required this.getEntries,
    required this.labelBuilder,
  });

  final String header;
  final List<Entry> Function() getEntries;
  final String Function(BuildContext, Entry) labelBuilder;

  /// Pushes a timeline listing every entry created on [date], with each
  /// entry labeled by its time of day.
  static Future<void> pushForDay(BuildContext context, DateTime date) {
    final title = TimeManager.formatDate(date, context);
    return Navigator.of(context).push(MaterialPageRoute(
      allowSnapshotting: false,
      builder: (context) => EntryTimelinePage(
        header: title,
        getEntries: () => EntriesProvider.instance.entries
            .where((entry) => TimeManager.isSameDay(entry.timeCreate, date))
            .toList(),
        labelBuilder: (context, entry) => TimeManager.localizedTimeFormat(
                context, TimeManager.currentLocale(context))
            .format(entry.timeCreate),
      ),
    ));
  }

  @override
  State<EntryTimelinePage> createState() => _EntryTimelinePageState();
}

class _EntryTimelinePageState extends State<EntryTimelinePage> {
  @override
  Widget build(BuildContext context) {
    Provider.of<EntriesProvider>(context);
    final entryAttachmentsProvider =
        Provider.of<EntryAttachmentsProvider>(context);
    final configProvider = Provider.of<ConfigProvider>(context);

    final sortOrder = SortOrder.values
            .asNameMap()[configProvider.get(Settings.timelineSortOrder)] ??
        SortOrder.descending;
    final entries = widget.getEntries()
      ..sort((a, b) => sortOrder == SortOrder.ascending
          ? a.timeCreate.compareTo(b.timeCreate)
          : b.timeCreate.compareTo(a.timeCreate));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (entries.isEmpty && mounted) {
        Navigator.of(context).pop();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.header),
        actions: [_sortButton(context, sortOrder)],
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(
            top: 8, bottom: 16 + MediaQuery.paddingOf(context).bottom),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          final entryAttachments = entryAttachmentsProvider
              .getForEntry(entry)
              .where((attachment) => attachment.type.isVisual)
              .toList();
          final label = widget.labelBuilder(context, entry);
          return ContentWidthLimit(
              child: AspectRatio(
            aspectRatio: 2.2,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 36,
                  child: Column(
                    children: [
                      Container(
                        width: 3,
                        height: 12,
                        color: index == 0
                            ? Colors.transparent
                            : Theme.of(context).colorScheme.outlineVariant,
                      ),
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: 3,
                          color: index == entries.length - 1
                              ? Colors.transparent
                              : Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8, bottom: 8),
                    child: GestureDetector(
                      onTap: () {
                        final id = entry.id;
                        if (id == null) return;
                        Navigator.of(context).push(MaterialPageRoute(
                          allowSnapshotting: false,
                          builder: (context) => EntriesListPage(
                            index: EntriesProvider.instance.getIndexOfEntry(id),
                            getEntries: () => EntriesProvider.instance.entries,
                          ),
                        ));
                      },
                      child: LargeEntryCardWidget(
                        title: label,
                        entry: entry,
                        attachments: entryAttachments,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
        },
      ),
    );
  }

  Widget _sortButton(BuildContext context, SortOrder sortOrder) {
    final l10n = AppLocalizations.of(context)!;
    final labels = {
      SortOrder.ascending: l10n.sortOrderAscendingTitle,
      SortOrder.descending: l10n.sortOrderDescendingTitle,
    };
    return PopupMenuButton<SortOrder>(
      icon: const Icon(Icons.sort_rounded),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onSelected: (value) =>
          ConfigProvider.instance.set(Settings.timelineSortOrder, value.name),
      itemBuilder: (context) => [
        for (final order in SortOrder.values)
          PopupMenuItem<SortOrder>(
            value: order,
            child: Row(children: [
              Icon(Icons.check_rounded,
                  size: 18,
                  color: order == sortOrder
                      ? Theme.of(context).colorScheme.primary
                      : Colors.transparent),
              const SizedBox(width: 8),
              Text(labels[order]!),
            ]),
          ),
      ],
    );
  }
}
