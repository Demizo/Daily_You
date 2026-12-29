// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:daily_you/config_provider.dart';
import 'package:daily_you/storage/font_storage.dart';
import 'package:daily_you/storage/storage_picker.dart';
import 'package:daily_you/utils/font_family_loader.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart';
import 'package:system_theme/system_theme.dart';

class ThemeModeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  Color _accentColor = const Color(0xff62A0EA);
  Color get accentColor => _accentColor;
  bool get usingSystemColor =>
      ConfigProvider.instance.get(Settings.followSystemColor);

  final Map<String, String> _fontFamilies = {};
  String? familyOf(String name) => _fontFamilies[name];
  String? get fontFamily =>
      familyOf(ConfigProvider.instance.get(Settings.customFont));
  String? get customFontName => fontFamily == null
      ? null
      : ConfigProvider.instance.get(Settings.customFont);

  List<String> _customFonts = const [];
  List<String> get customFonts => _customFonts;

  Future<void> initializeFonts() async {
    _customFonts = await FontStorage.list();
    await _loadStoredFont(ConfigProvider.instance.get(Settings.customFont));
    notifyListeners();
  }

  Future<void> loadCustomFonts() async {
    await Future.wait(_customFonts.map(_loadStoredFont));
    notifyListeners();
  }

  Future<String?> _loadStoredFont(String name) async {
    if (name.isEmpty || familyOf(name) != null) return familyOf(name);
    try {
      final family = await loadFontFamily([await FontStorage.read(name)]);
      if (family != null) _fontFamilies[name] = family;
      return family;
    } catch (error, stackTrace) {
      Logger('ThemeModeProvider')
          .warning('Could not load the font $name', error, stackTrace);
      return null;
    }
  }

  Future<bool> addCustomFont(PickedFile file) async {
    final bytes = await file.readBytes();
    if (bytes == null) return false;
    final family = await loadFontFamily([bytes]);
    if (family == null) return false;

    final name = basename(file.name);
    await FontStorage.write(name, bytes);
    _customFonts = await FontStorage.list();
    _fontFamilies[name] = family;
    await _useFont(name);
    return true;
  }

  Future<bool> selectCustomFont(String name) async {
    if (await _loadStoredFont(name) == null) return false;
    await _useFont(name);
    return true;
  }

  Future<void> useSystemFont() => _useFont('');

  Future<void> removeCustomFont(String name) async {
    if (name == customFontName) await useSystemFont();
    await FontStorage.delete(name);
    _fontFamilies.remove(name);
    _customFonts = await FontStorage.list();
    notifyListeners();
  }

  Future<void> _useFont(String name) async {
    await ConfigProvider.instance.set(Settings.customFont, name);
    notifyListeners();
  }

  set themeMode(ThemeMode value) {
    _themeMode = value;
    notifyListeners();
  }

  static ThemeMode modeFor(String theme) => switch (theme) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  Future<void> setTheme(String theme) {
    themeMode = modeFor(theme);
    return ConfigProvider.instance.set(Settings.theme, theme);
  }

  set accentColor(Color color) {
    ConfigProvider.instance.set(Settings.accentColor, color.toARGB32());
    _accentColor = color;
  }

  void updateAccentColor() {
    if (ConfigProvider.instance.get(Settings.followSystemColor)) {
      _accentColor = SystemTheme.accentColor.accent;
    } else {
      _accentColor = Color(ConfigProvider.instance.get(Settings.accentColor));
    }
    notifyListeners();
  }

  Future<void> initializeThemeFromConfig() async {
    await SystemTheme.accentColor.load();
    SystemTheme.fallbackColor = _accentColor;
    if (ConfigProvider.instance.get(Settings.followSystemColor)) {
      _accentColor = SystemTheme.accentColor.accent;
    } else {
      _accentColor = Color(ConfigProvider.instance.get(Settings.accentColor));
    }

    _themeMode = modeFor(ConfigProvider.instance.get(Settings.theme));
    await initializeFonts();
  }

  ThemeMode get currentThemeMode {
    return _themeMode;
  }
}
