// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:math' as math;

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/models/mood.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/stats/year_in_pixels.dart';
import 'package:daily_you/time_manager.dart';
import 'package:daily_you/utils/count_format.dart';
import 'package:daily_you/utils/mood_scale_visuals.dart';
import 'package:daily_you/widgets/date_selection_label.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

enum YearPixelsOrientation { vertical, horizontal }

class YearInPixelsChart extends StatelessWidget {
  const YearInPixelsChart({
    super.key,
    required this.year,
    required this.dayColors,
    this.orientation = YearPixelsOrientation.vertical,
  }) : compact = false;

  const YearInPixelsChart.compact({
    super.key,
    required this.year,
    required this.dayColors,
  })  : orientation = YearPixelsOrientation.horizontal,
        compact = true;

  static const double cellAspectRatio = 1.4;
  static const double compactCellHeight = 14;
  static const double _fullCellWidth = 25;
  static const double _padding = 16;
  static const double _logoWidth = 44;

  final int year;
  final Map<DateTime, Color> dayColors;
  final YearPixelsOrientation orientation;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final labels = _GridLabels.of(
      context,
      year: year,
      orientation: orientation,
      compact: compact,
    );

    if (compact) {
      return MediaQuery.withNoTextScaling(
        child: LayoutBuilder(
          builder: (context, constraints) => _PixelsGrid(
            labels: labels,
            dayColors: dayColors,
            orientation: orientation,
            cellWidth: (constraints.maxWidth - labels.startWidth) /
                _PixelsGrid.columnCountOf(orientation),
            cellHeight: compactCellHeight,
          ),
        ),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;
    final gridWidth = labels.startWidth +
        _PixelsGrid.columnCountOf(orientation) * _fullCellWidth;

    return MediaQuery.withNoTextScaling(
      child: ColoredBox(
        color: colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(_padding),
          child: SizedBox(
            width: gridWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(context),
                const SizedBox(height: 16),
                _PixelsGrid(
                  labels: labels,
                  dayColors: dayColors,
                  orientation: orientation,
                  cellWidth: _fullCellWidth,
                  cellHeight: _fullCellWidth / cellAspectRatio,
                ),
                const SizedBox(height: 16),
                _legend(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const titleStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    return Row(
      children: [
        SvgPicture.asset(
          'assets/logo_mark.svg',
          width: _logoWidth,
          colorFilter: ColorFilter.mode(colorScheme.primary, BlendMode.srcIn),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            AppLocalizations.of(context)!.appTitle,
            style: titleStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          calendarYearLabel(
            context,
            year,
            isJalali: TimeManager.isJalaliCalendar(context),
          ),
          style: titleStyle.copyWith(color: colorScheme.primary),
        ),
      ],
    );
  }

  Widget _legend(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final moodScale = context.watch<MoodScaleProvider>();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 14,
      runSpacing: 6,
      children: [
        for (final level in Mood.levels.map(moodScale.levelOf).nonNulls)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: level.resolvedColor(context),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                level.displayLabel(l10n),
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
      ],
    );
  }
}

class _GridLabels {
  const _GridLabels({
    required this.months,
    required this.monthLabels,
    required this.dayLabels,
    required this.style,
    required this.startWidth,
  });

  static const double _labelGap = 4;

  factory _GridLabels.of(
    BuildContext context, {
    required int year,
    required YearPixelsOrientation orientation,
    required bool compact,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final locale = AppLocalizations.of(context)!.localeName;
    final months = yearMonths(
      year,
      isJalali: TimeManager.isJalaliCalendar(context),
    );
    final style = TextStyle(
      fontFamily: DefaultTextStyle.of(context).style.fontFamily,
      fontSize: compact ? 11 : 10,
      color: colorScheme.onSurfaceVariant,
    );
    final monthLabels = [
      for (final month in months)
        compact
            ? TimeManager.formatNarrowMonthName(month.first, context)
            : TimeManager.formatShortMonthName(month.first, context),
    ];
    final dayLabels = compact
        ? null
        : [
            for (var day = 1; day <= _PixelsGrid.maxDaysInMonth; day++)
              formatCount(day, locale),
          ];
    final startLabels =
        orientation == YearPixelsOrientation.vertical ? dayLabels : monthLabels;
    final textDirection = Directionality.of(context);
    var widestLabel = 0.0;
    for (final label in startLabels ?? const <String>[]) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: textDirection,
      )..layout();
      widestLabel = math.max(widestLabel, painter.width);
      painter.dispose();
    }
    return _GridLabels(
      months: months,
      monthLabels: monthLabels,
      dayLabels: dayLabels,
      style: style,
      startWidth: startLabels == null ? 0 : widestLabel + _labelGap,
    );
  }

  final List<List<DateTime>> months;
  final List<String> monthLabels;
  final List<String>? dayLabels;
  final TextStyle style;
  final double startWidth;
}

class _PixelsGrid extends StatelessWidget {
  const _PixelsGrid({
    required this.labels,
    required this.dayColors,
    required this.orientation,
    required this.cellWidth,
    required this.cellHeight,
  });

  static const int maxDaysInMonth = 31;
  static const int monthCount = 12;
  static const double _axisLabelHeight = 16;

  static int columnCountOf(YearPixelsOrientation orientation) =>
      orientation == YearPixelsOrientation.vertical
          ? monthCount
          : maxDaysInMonth;

  final _GridLabels labels;
  final Map<DateTime, Color> dayColors;
  final YearPixelsOrientation orientation;
  final double cellWidth;
  final double cellHeight;

  @override
  Widget build(BuildContext context) {
    final isVertical = orientation == YearPixelsOrientation.vertical;
    final topLabels = isVertical ? labels.monthLabels : labels.dayLabels;
    final startLabels = isVertical ? labels.dayLabels : labels.monthLabels;
    final columnCount = columnCountOf(orientation);
    final rowCount = isVertical ? maxDaysInMonth : monthCount;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (topLabels != null)
          Row(
            children: [
              SizedBox(width: labels.startWidth),
              for (final label in topLabels)
                _AxisLabel(
                  text: label,
                  width: cellWidth,
                  height: _axisLabelHeight,
                  style: labels.style,
                ),
            ],
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (startLabels != null)
              Column(
                children: [
                  for (final label in startLabels)
                    _AxisLabel(
                      text: label,
                      width: labels.startWidth,
                      height: cellHeight,
                      style: labels.style,
                    ),
                ],
              ),
            CustomPaint(
              size: Size(columnCount * cellWidth, rowCount * cellHeight),
              painter: _PixelsPainter(
                months: labels.months,
                dayColors: dayColors,
                emptyColor:
                    Theme.of(context).colorScheme.surfaceContainerHighest,
                orientation: orientation,
                columnCount: columnCount,
                cellWidth: cellWidth,
                cellHeight: cellHeight,
                isRtl: Directionality.of(context) == TextDirection.rtl,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AxisLabel extends StatelessWidget {
  const _AxisLabel({
    required this.text,
    required this.width,
    required this.height,
    required this.style,
  });

  final String text;
  final double width;
  final double height;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        height: height,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(text, style: style),
          ),
        ),
      );
}

class _PixelsPainter extends CustomPainter {
  _PixelsPainter({
    required this.months,
    required this.dayColors,
    required this.emptyColor,
    required this.orientation,
    required this.columnCount,
    required this.cellWidth,
    required this.cellHeight,
    required this.isRtl,
  });

  final List<List<DateTime>> months;
  final Map<DateTime, Color> dayColors;
  final Color emptyColor;
  final YearPixelsOrientation orientation;
  final int columnCount;
  final double cellWidth;
  final double cellHeight;
  final bool isRtl;

  @override
  void paint(Canvas canvas, Size size) {
    final inset = math.min(cellWidth, cellHeight) * 0.08;
    final radius = Radius.circular(math.min(cellWidth, cellHeight) / 4);
    final paint = Paint();
    for (final (monthIndex, days) in months.indexed) {
      for (final (dayIndex, day) in days.indexed) {
        final (column, row) = orientation == YearPixelsOrientation.vertical
            ? (monthIndex, dayIndex)
            : (dayIndex, monthIndex);
        final left = (isRtl ? columnCount - 1 - column : column) * cellWidth;
        paint.color = dayColors[day] ?? emptyColor;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              left + inset,
              row * cellHeight + inset,
              cellWidth - 2 * inset,
              cellHeight - 2 * inset,
            ),
            radius,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_PixelsPainter oldPainter) => true;
}
