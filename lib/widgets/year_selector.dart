// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/time_manager.dart';
import 'package:daily_you/widgets/connected_button_group.dart';
import 'package:daily_you/widgets/date_selection_label.dart';
import 'package:material_ui/material_ui.dart';

List<String> _yearLabels(BuildContext context, List<int> years) {
  final isJalali = TimeManager.isJalaliCalendar(context);
  return [
    for (final year in years)
      calendarYearLabel(context, year, isJalali: isJalali),
  ];
}

class YearSelector extends StatelessWidget {
  const YearSelector({
    super.key,
    required this.years,
    required this.selectedYear,
    required this.onYearSelected,
  });

  final List<int> years;
  final int selectedYear;
  final ValueChanged<int> onYearSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _yearLabels(context, years);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (ConnectedButtonGroup.widthOf(context, labels) <=
            constraints.maxWidth) {
          return ConnectedButtonGroup(
            labels: labels,
            selectedIndex: years.indexOf(selectedYear),
            onSelectionChanged: (index) => onYearSelected(years[index]),
          );
        }
        return Center(
          child: YearDropdown(
            years: years,
            selectedYear: selectedYear,
            onYearSelected: onYearSelected,
          ),
        );
      },
    );
  }
}

class YearDropdown extends StatelessWidget {
  const YearDropdown({
    super.key,
    required this.years,
    required this.selectedYear,
    required this.onYearSelected,
    this.color,
  });

  final List<int> years;
  final int selectedYear;
  final ValueChanged<int> onYearSelected;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final labels = _yearLabels(context, years);
    final theme = Theme.of(context);
    final foreground = theme.colorScheme.onSurfaceVariant;

    return Material(
      color: color ?? theme.colorScheme.surfaceContainer,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: selectedYear,
          isDense: true,
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
          borderRadius: BorderRadius.circular(16),
          style: theme.textTheme.labelLarge?.copyWith(color: foreground),
          iconSize: 18,
          iconEnabledColor: foreground,
          items: [
            for (final (index, year) in years.indexed.toList().reversed)
              DropdownMenuItem(value: year, child: Text(labels[index])),
          ],
          onChanged: (year) {
            if (year != null) onYearSelected(year);
          },
        ),
      ),
    );
  }
}
