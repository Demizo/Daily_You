// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/attachment.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/models/gallery_filter.dart';
import 'package:daily_you/providers/entries_provider.dart';
import 'package:daily_you/providers/today_provider.dart';
import 'package:daily_you/utils/gallery_date_range.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:daily_you/widgets/attachment_type_presentation.dart';
import 'package:daily_you/widgets/date_selection_label.dart';
import 'package:daily_you/widgets/log_date_range_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

typedef ExportInclusion = ({
  Set<AttachmentType> attachmentTypes,
  List<Entry>? entries,
});

Future<ExportInclusion?> pickExportInclusion(
  BuildContext context, {
  required bool offerDateRange,
}) =>
    showAppDialog<ExportInclusion>(
      context: context,
      builder: (_) => _ExportInclusionDialog(offerDateRange: offerDateRange),
    );

class _ExportInclusionDialog extends StatefulWidget {
  const _ExportInclusionDialog({required this.offerDateRange});

  final bool offerDateRange;

  @override
  State<_ExportInclusionDialog> createState() => _ExportInclusionDialogState();
}

class _ExportInclusionDialogState extends State<_ExportInclusionDialog> {
  final _attachmentTypes = {...AttachmentType.values};
  CustomRangeSelection? _dateRange;

  Future<void> _pickDateRange() async {
    final picked = await showLogDateRangeDialog(
      context,
      entries: context.read<EntriesProvider>().entries,
      initialSelection: _dateRange ?? const NoDateSelection(),
    );
    if (picked == null || !mounted) return;
    setState(() => _dateRange = picked);
  }

  List<Entry> _entriesWithin(
    BuildContext context,
    CustomRangeSelection dateRange,
  ) {
    final dayRange = dayRangeOf(dateRange, context.today)!;
    return [
      for (final entry in context.watch<EntriesProvider>().entries)
        if (dayRange.contains(entry.timeCreate)) entry,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final dateRange = _dateRange;
    final entriesInRange =
        dateRange == null ? null : _entriesWithin(context, dateRange);

    return AlertDialog(
      scrollable: true,
      title: Text(localizations.exportIncludeTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final type in AttachmentType.values)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _attachmentTypes.contains(type),
              title: Text(type.label(localizations)),
              onChanged: (value) => setState(() {
                if (value ?? false) {
                  _attachmentTypes.add(type);
                } else {
                  _attachmentTypes.remove(type);
                }
              }),
            ),
          if (widget.offerDateRange) ...[
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              horizontalTitleGap: 0,
              title: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  dateRange == null
                      ? localizations.statisticsRangeAllTime
                      : dateRange.label(context),
                ),
              ),
              trailing: dateRange == null
                  ? const Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.date_range_rounded),
                    )
                  : IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: localizations.clearFilter,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => setState(() => _dateRange = null),
                    ),
              onTap: _pickDateRange,
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        TextButton(
          onPressed: entriesInRange != null && entriesInRange.isEmpty
              ? null
              : () => Navigator.pop<ExportInclusion>(context, (
                    attachmentTypes: _attachmentTypes,
                    entries: entriesInRange,
                  )),
          child: Text(localizations.settingsExport),
        ),
      ],
    );
  }
}
