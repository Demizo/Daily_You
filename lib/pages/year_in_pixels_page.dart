// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';
import 'dart:typed_data';

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/stats/year_in_pixels.dart';
import 'package:daily_you/time_manager.dart';
import 'package:daily_you/utils/boundary_png.dart';
import 'package:daily_you/utils/backup_restore_utils.dart';
import 'package:daily_you/utils/mood_day_colors.dart';
import 'package:daily_you/utils/templates_tags_transfer.dart';
import 'package:daily_you/widgets/content_width_limit.dart';
import 'package:daily_you/widgets/failure_dialog.dart';
import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:daily_you/widgets/year_selector.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

class YearInPixelsPage extends StatefulWidget {
  static const double exportLongerSidePixels = 3840;

  const YearInPixelsPage({
    super.key,
    required this.entries,
    required this.today,
    required this.initialYear,
  });

  final List<Entry> entries;
  final DateTime today;
  final int initialYear;

  @override
  State<YearInPixelsPage> createState() => _YearInPixelsPageState();
}

class _YearInPixelsPageState extends State<YearInPixelsPage> {
  static const double _maxZoom = 8;
  static const String _imageMimeType = 'image/png';

  final GlobalKey _chartKey = GlobalKey();
  late int _year = widget.initialYear;
  YearPixelsOrientation _orientation = YearPixelsOrientation.vertical;

  String get _fileName => 'daily_you_year_in_pixels_$_year.png';

  Future<Uint8List> _renderChart() => renderBoundaryPng(
        _chartKey.currentContext!.findRenderObject() as RenderRepaintBoundary,
        longerSidePixels: YearInPixelsPage.exportLongerSidePixels,
      );

  Future<void> _showExportFailure(Object? error) async {
    if (!mounted) return;
    await showFailureDialog(context,
        description: AppLocalizations.of(context)!.exportErrorDescription,
        error: error);
  }

  Future<void> _save() async {
    try {
      final bytes = await _renderChart();
      if (!mounted) return;
      final outcome = await BackupRestoreUtils.runWithLoadingStatus(
          context,
          (updateStatus) => TemplatesTagsTransfer.saveBytesToFile(
              bytes, _fileName, updateStatus));
      if (outcome.failed) await _showExportFailure(outcome.error);
    } catch (error) {
      await _showExportFailure(error);
    }
  }

  Future<void> _share() async {
    try {
      final bytes = await _renderChart();
      await TemplatesTagsTransfer.shareBytes(bytes, _fileName,
          mimeType: _imageMimeType);
    } catch (error) {
      await _showExportFailure(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isVertical = _orientation == YearPixelsOrientation.vertical;
    final isJalali = TimeManager.isJalaliCalendar(context);
    final years = pixelYears(
      widget.entries,
      today: widget.today,
      isJalali: isJalali,
    );
    final moods = moodByDay(
      widget.entries,
      yearWindow(_year, isJalali: isJalali),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: YearSelector(
          years: years,
          selectedYear: _year,
          onYearSelected: (year) => setState(() => _year = year),
        ),
        actions: [
          SizedBox(
            width: kToolbarHeight,
            child: IconButton(
              icon: Icon(isVertical
                  ? Icons.table_rows_rounded
                  : Icons.view_week_rounded),
              onPressed: () => setState(() => _orientation = isVertical
                  ? YearPixelsOrientation.horizontal
                  : YearPixelsOrientation.vertical),
            ),
          ),
        ],
      ),
      body: InteractiveViewer(
        maxScale: _maxZoom,
        child: Center(
          child: FittedBox(
            child: RepaintBoundary(
              key: _chartKey,
              child: YearInPixelsChart(
                year: _year,
                orientation: _orientation,
                dayColors: moodDayColors(context, moods),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Material(
        color: colorScheme.surface,
        child: SafeArea(
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: contentMaxWidth),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.save_alt_rounded),
                        label: Text(
                            MaterialLocalizations.of(context).saveButtonLabel),
                        onPressed: _save,
                      ),
                    ),
                    if (Platform.isAndroid) const SizedBox(width: 12),
                    if (Platform.isAndroid)
                      Expanded(
                        child: FilledButton.icon(
                          icon: const Icon(Icons.share_rounded),
                          label: Text(l10n.shareButtonLabel),
                          onPressed: _share,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
