// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/widgets/connected_button_group.dart';
import 'package:daily_you/widgets/year_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/config_provider_harness.dart';
import '../support/year_in_pixels_harness.dart';

void main() {
  useTemporaryConfig();

  testWidgets('shows segmented buttons when the years fit', (tester) async {
    await pumpPixelsWidget(
      tester,
      Scaffold(
        body: YearSelector(
          years: const [2024, 2025, 2026],
          selectedYear: 2026,
          onYearSelected: (_) {},
        ),
      ),
    );

    expect(find.byType(ConnectedButtonGroup), findsOneWidget);
    expect(find.byType(DropdownButton<int>), findsNothing);
  });

  testWidgets('falls back to a dropdown listing every year', (tester) async {
    int? selected;
    await pumpPixelsWidget(
      tester,
      Scaffold(
        body: YearSelector(
          years: [for (var year = 2010; year <= 2026; year++) year],
          selectedYear: 2026,
          onYearSelected: (year) => selected = year,
        ),
      ),
    );

    expect(find.byType(ConnectedButtonGroup), findsNothing);
    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();
    await tester.drag(find.text('2020').last, const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2010').last);
    await tester.pumpAndSettle();

    expect(selected, 2010);
  });
}
