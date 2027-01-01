// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/plugins/plugin_manifest.dart';
import 'package:daily_you/plugins/plugin_package.dart';
import 'package:daily_you/utils/exports/export_registry.dart';
import 'package:daily_you/utils/imports/import_registry.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class PluginsProvider with ChangeNotifier {
  PluginsProvider({Future<Directory> Function()? directory})
      : _directory = directory ?? _defaultDirectory;

  static final PluginsProvider instance = PluginsProvider();

  static final Logger _logger = Logger('PluginsProvider');
  static const _stagingPrefix = '.installing-';

  final Future<Directory> Function() _directory;

  List<InstalledPlugin> _plugins = const [];
  List<InstalledPlugin> get plugins => _plugins;

  Iterable<InstalledPlugin> get _enabledPlugins =>
      _plugins.where((plugin) => isEnabled(plugin.manifest.id));

  List<ImportOption> get importOptions => [
        for (final plugin in _enabledPlugins)
          if (plugin.importOption case final option?) option
      ];

  List<ExportOption> get exportOptions => [
        for (final plugin in _enabledPlugins)
          if (plugin.exportOption case final option?) option
      ];

  static Future<Directory> _defaultDirectory() async =>
      Directory(join((await getApplicationSupportDirectory()).path, 'plugins'));

  InstalledPlugin? find(String id) =>
      _plugins.where((plugin) => plugin.manifest.id == id).firstOrNull;

  /// Never throws: a broken plugin must not keep the app from starting.
  Future<void> load() async {
    final plugins = <InstalledPlugin>[];
    try {
      final directory = await _directory();
      if (await directory.exists()) {
        await for (final entity in directory.list(followLinks: false)) {
          if (entity is! Directory ||
              basename(entity.path).startsWith(_stagingPrefix)) {
            continue;
          }
          if (await _loadPlugin(entity) case final plugin?) plugins.add(plugin);
        }
      }
    } catch (error, stackTrace) {
      _logger.warning('Loading the plugins failed', error, stackTrace);
    }
    _plugins = List.unmodifiable(plugins
      ..sort((first, second) => first.manifest.name
          .toLowerCase()
          .compareTo(second.manifest.name.toLowerCase())));
    notifyListeners();
  }

  Future<InstalledPlugin?> _loadPlugin(Directory directory) async {
    try {
      final manifest = PluginManifest.parse(
          await File(join(directory.path, pluginManifestFileName))
              .readAsString());
      if (manifest.id != basename(directory.path)) {
        throw StateError('The folder name is not ${manifest.id}');
      }
      return InstalledPlugin(manifest, directory.path);
    } catch (error) {
      _logger.warning('Skipping the plugin in ${directory.path}', error);
      return null;
    }
  }

  /// Installs [package], replacing another version of the same plugin.
  Future<void> install(PluginPackage package) async {
    final directory = await _directory();
    final id = package.manifest.id;
    final staging = Directory(join(directory.path, '$_stagingPrefix$id'));
    final target = Directory(join(directory.path, id));

    try {
      if (await staging.exists()) await staging.delete(recursive: true);
      await staging.create(recursive: true);
      await File(join(staging.path, pluginManifestFileName))
          .writeAsBytes(package.manifestBytes, flush: true);
      await File(join(staging.path, pluginScriptFileName))
          .writeAsBytes(package.scriptBytes, flush: true);
      if (await target.exists()) await target.delete(recursive: true);
      await staging.rename(target.path);
    } finally {
      if (await staging.exists()) await staging.delete(recursive: true);
      await load();
    }
  }

  Future<void> remove(InstalledPlugin plugin) async {
    try {
      await Directory(plugin.directoryPath).delete(recursive: true);
      await setEnabled(plugin.manifest.id, true);
    } finally {
      await load();
    }
  }

  List<String> get _disabledIds => ConfigProvider.instance
      .get(Settings.disabledPluginIds)
      .whereType<String>()
      .toList();

  bool isEnabled(String id) => !_disabledIds.contains(id);

  Future<void> setEnabled(String id, bool enabled) async {
    await ConfigProvider.instance.set(Settings.disabledPluginIds, [
      for (final disabledId in _disabledIds)
        if (disabledId != id) disabledId,
      if (!enabled) id,
    ]);
    notifyListeners();
  }
}
