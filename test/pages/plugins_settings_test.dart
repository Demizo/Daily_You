// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/pages/settings/plugins_settings.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/plugins/plugins_provider.dart';
import 'package:daily_you/widgets/failure_dialog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../support/config_provider_harness.dart';
import '../support/plugin_packages.dart';

Widget app(Widget home) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    );

void main() {
  useTemporaryConfig();

  testWidgets('lists plugins and turns them off', (tester) async {
    late PluginsProvider provider;
    await tester.runAsync(() async {
      final directory = await Directory.systemTemp.createTemp('plugins');
      addTearDown(() => directory.delete(recursive: true));
      provider = PluginsProvider(directory: () async => directory);
      await provider.install(examplePackage('csv-importer'));
    });
    await tester.pumpWidget(ChangeNotifierProvider.value(
        value: provider, child: app(const PluginsSettings())));

    expect(find.text('Install Plugin'), findsOneWidget);
    expect(find.text('Simple CSV 1.0.0'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pump(const Duration(seconds: 5));
    expect(provider.isEnabled('com.example.csv-importer'), isFalse);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
  });

  testWidgets('offers to report only failures of the app itself',
      (tester) async {
    await tester.pumpWidget(app(Builder(
        builder: (context) => TextButton(
            onPressed: () => showFailureDialog(context,
                description: 'Failed',
                error: const PluginException(
                    PluginManifest(
                        id: 'com.example.a', name: 'A', version: '1'),
                    'reason')),
            child: const Text('fail')))));
    await tester.tap(find.text('fail'));
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(tester.element(find.text('Failed')))!;
    expect(find.text('A 1: reason'), findsOneWidget);
    expect(find.text(l10n.errorReport), findsNothing);
  });
}
