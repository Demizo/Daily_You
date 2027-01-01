// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/l10n/generated/app_localizations_en.dart';
import 'package:daily_you/plugins/plugins_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' show join;

import '../support/config_provider_harness.dart';
import '../support/plugin_packages.dart';

void main() {
  useTemporaryConfig();

  late Directory work;
  late Directory directory;
  late PluginsProvider provider;

  setUp(() async {
    work = await Directory.systemTemp.createTemp('plugins');
    directory = Directory(join(work.path, 'plugins'));
    provider = PluginsProvider(directory: () async => directory);
  });
  tearDown(() => work.delete(recursive: true));

  Iterable<String> versions() =>
      provider.plugins.map((plugin) => plugin.manifest.version);

  test('has no plugins before the first is installed', () async {
    await provider.load();
    expect(provider.plugins, isEmpty);
  });

  test('installs, replaces and removes a plugin', () async {
    await provider.install(packageOf(manifestJson(), 'one'));
    await provider.install(packageOf(manifestJson({'version': '2.0'}), 'two'));

    expect(versions(), ['2.0']);
    final path = provider.plugins.single.directoryPath;
    expect(File(join(path, 'main.js')).readAsStringSync(), 'two');
    expect(directory.listSync(), hasLength(1));

    final reloaded = PluginsProvider(directory: () async => directory);
    await reloaded.load();
    expect(reloaded.plugins, hasLength(1));

    await provider.remove(provider.plugins.single);
    expect(provider.plugins, isEmpty);
    expect(directory.listSync(), isEmpty);
  });

  test('offers only what enabled plugins provide', () async {
    await provider.install(packageOf(
        manifestJson({
          'importer': {'name': 'Test import'}
        }),
        ''));
    expect(provider.importOptions.single.name(AppLocalizationsEn()),
        'Test import');
    expect(provider.exportOptions, isEmpty);

    await provider.setEnabled('com.example.test', false);
    expect(provider.importOptions, isEmpty);
    expect(provider.plugins, hasLength(1));

    await provider.setEnabled('com.example.test', true);
    expect(provider.importOptions, hasLength(1));
  });

  test('skips broken plugins and leftovers', () async {
    await provider.install(packageOf(manifestJson(), ''));
    for (final name in ['com.example.broken', '.installing-com.example.x']) {
      await File(join(directory.path, name, 'manifest.json'))
          .create(recursive: true);
    }
    await provider.load();
    expect(provider.plugins, hasLength(1));
  });
}
