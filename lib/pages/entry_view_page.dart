// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/pages/edit_entry_page.dart';
import 'package:daily_you/pages/attachment_view_page.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/entry_attachments_provider.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/time_manager.dart';
import 'package:daily_you/utils/entry_share.dart';
import 'package:daily_you/utils/match_sequence.dart';
import 'package:daily_you/utils/text_highlight.dart';
import 'package:daily_you/widgets/attachment_tile_background.dart';
import 'package:daily_you/widgets/content_width_limit.dart';
import 'package:daily_you/widgets/entry_date_time_labels.dart';
import 'package:daily_you/widgets/expressive_carousel.dart';
import 'package:daily_you/widgets/mood_icon.dart';
import 'package:daily_you/widgets/scaled_markdown.dart';
import 'package:daily_you/widgets/entry_tag_chips.dart';
import 'package:daily_you/widgets/tag_chip.dart';
import 'package:daily_you/utils/surface_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EntryViewPage extends StatefulWidget {
  const EntryViewPage({
    super.key,
    required this.entryId,
    required this.onEntryEdited,
    required this.searchQuery,
    required this.searchFocus,
    required this.onMatchCountChanged,
    required this.onSearch,
  });

  final int entryId;
  final Function(int entryId) onEntryEdited;
  final String? searchQuery;
  final MatchFocus? searchFocus;
  final ValueChanged<int>? onMatchCountChanged;
  final VoidCallback onSearch;

  @override
  State<EntryViewPage> createState() => _EntryViewPageState();
}

class _EntryViewPageState extends State<EntryViewPage> {
  static const double _moodInset = 4;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entriesProvider = Provider.of<EntriesProvider>(context);
    final entryAttachmentsProvider =
        Provider.of<EntryAttachmentsProvider>(context);

    final entry = entriesProvider.entries
        .where((e) => e.id == widget.entryId)
        .firstOrNull;
    if (entry == null) return const Scaffold();

    final attachments = entryAttachmentsProvider.getForEntry(entry);
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: widget.onSearch,
          ),
          _shareButton(context, entry, attachments),
          _editButton(context, entry, attachments),
        ],
      ),
      body: ListView(
        children: [
          ContentWidthLimit(
            child: Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (attachments.isNotEmpty && attachments.length > 1)
                    _attachmentsList(context, attachments),
                  if (attachments.isNotEmpty && attachments.length == 1)
                    GestureDetector(
                      child: Center(
                        child: SizedBox(
                          height: 220,
                          width: 220,
                          child: Card.filled(
                              clipBehavior: Clip.antiAlias,
                              child: AttachmentTileBackground(
                                  attachment: attachments.first)),
                        ),
                      ),
                      onTap: () async {
                        await Navigator.of(context).push(
                            AttachmentViewPage.route(
                                attachments: attachments, index: 0));
                      },
                    ),
                  Card.filled(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            alignment: WrapAlignment.spaceBetween,
                            children: [
                              EntryDateTimeLabels(
                                dateTime: entry.timeCreate,
                                timeColor: theme.dividerColor,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(_moodInset),
                                child: MoodIcon(
                                  moodValue: entry.mood,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        EntryTagChips(
                          entryId: entry.id!,
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
                          chipBuilder: (tag, entryTag) =>
                              TagChip(tag: tag, value: entryTag.value),
                        ),
                      ],
                    ),
                  ),
                  if (entry.text.isNotEmpty)
                    Card.filled(
                        color: SurfaceColors.of(context).writing,
                        child: Padding(
                            padding: const EdgeInsets.only(
                                left: 8, top: 4, bottom: 4, right: 8),
                            child: ScaledMarkdown(
                              data: entry.text,
                              highlight: TextHighlight(
                                  query: widget.searchQuery ?? ''),
                              focus: widget.searchFocus,
                              onMatchCountChanged: widget.onMatchCountChanged,
                            ))),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 8, top: 4, bottom: 18, right: 8),
                    child: Text(
                      "${AppLocalizations.of(context)!.lastModified}: ${TimeManager.formatDateWithWeekday(entry.timeModified, context)} ${TimeManager.localizedTimeFormat(context, TimeManager.currentLocale(context)).format(entry.timeModified)}",
                      style:
                          TextStyle(fontSize: 12, color: theme.disabledColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _editButton(
      BuildContext context, entry, List<EntryAttachment> attachments) {
    return IconButton(
        icon: const Icon(Icons.edit_rounded),
        onPressed: () async {
          await Navigator.of(context).push(PageRouteBuilder(
            allowSnapshotting: false,
            fullscreenDialog: true,
            pageBuilder: (context, _, __) =>
                AddEditEntryPage(entry: entry, attachments: attachments),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 200),
          ));

          widget.onEntryEdited(entry.id);
        });
  }

  Widget _shareButton(
      BuildContext context, entry, List<EntryAttachment> attachments) {
    if (Platform.isAndroid &&
        (attachments.isNotEmpty || entry.text.isNotEmpty)) {
      return IconButton(
          icon: const Icon(Icons.share_rounded),
          onPressed: () async {
            final moodPrefix = MoodScaleProvider.instance
                .moodPrefixOf(entry.mood, AppLocalizations.of(context)!);
            final sharedText =
                "$moodPrefix${TimeManager.formatDateWithWeekday(entry.timeCreate, context)}\n${entry.text}";

            await shareEntry(text: sharedText, attachments: attachments);
          });
    }
    return Container();
  }

  Widget _attachmentsList(
      BuildContext context, List<EntryAttachment> attachments) {
    return ExpressiveCarousel(
      heightForItemWidth: (itemWidth) => itemWidth,
      itemCount: attachments.length,
      itemMinWidth: attachmentTileSize,
      itemMaxWidth: attachmentTileSize,
      onTap: (index) async {
        await Navigator.of(context).push(
            AttachmentViewPage.route(attachments: attachments, index: index));
      },
      itemBuilder: (context, index) =>
          AttachmentTileBackground(attachment: attachments[index]),
    );
  }
}
