// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/entry.dart';
import 'package:daily_you/pages/year_in_pixels_page.dart';
import 'package:daily_you/stats/stats_analysis.dart';
import 'package:daily_you/stats/year_in_pixels.dart';
import 'package:daily_you/time_manager.dart';
import 'package:daily_you/utils/mood_day_colors.dart';
import 'package:daily_you/widgets/no_data_overlay.dart';
import 'package:daily_you/widgets/year_in_pixels_chart.dart';
import 'package:daily_you/widgets/year_selector.dart';
import 'package:material_ui/material_ui.dart';

class YearInPixelsTile extends StatefulWidget {
  const YearInPixelsTile({
    super.key,
    required this.entries,
    required this.today,
  });

  final List<Entry> entries;
  final DateTime today;

  @override
  State<YearInPixelsTile> createState() => _YearInPixelsTileState();
}

class _YearInPixelsTileState extends State<YearInPixelsTile> {
  int? _selectedYear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isJalali = TimeManager.isJalaliCalendar(context);
    final years = pixelYears(
      widget.entries,
      today: widget.today,
      isJalali: isJalali,
    );
    final year = years.contains(_selectedYear) ? _selectedYear! : years.last;
    final moods =
        moodByDay(widget.entries, yearWindow(year, isJalali: isJalali));

    return Card.filled(
      color: colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => YearInPixelsPage(
              entries: widget.entries,
              today: widget.today,
              initialYear: year,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: kMinInteractiveDimension,
                child: NavigationToolbar(
                  leading: Center(
                    widthFactor: 1,
                    child: YearDropdown(
                      years: years,
                      selectedYear: year,
                      color: colorScheme.surfaceContainerHigh,
                      onYearSelected: (selected) =>
                          setState(() => _selectedYear = selected),
                    ),
                  ),
                  middle: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.statsYearInPixelsTitle,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  trailing: Icon(Icons.chevron_right_rounded,
                      color: colorScheme.onSurfaceVariant),
                  middleSpacing: 8,
                ),
              ),
              const SizedBox(height: 8),
              NoDataOverlay(
                hasData: hasEnoughChartData(moods.length),
                child: YearInPixelsChart.compact(
                  year: year,
                  dayColors: moodDayColors(context, moods),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
