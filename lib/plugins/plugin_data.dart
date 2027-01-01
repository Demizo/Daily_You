// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:convert';

/// Something a plugin handed over doesn't match the plugin API.
class PluginDataException implements Exception {
  const PluginDataException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Reads untrusted JSON, naming the exact place of whatever is wrong with it.
class PluginData {
  const PluginData(this.value, this.path);

  final Object? value;
  final String path;

  Never fail(String problem) => throw PluginDataException('$path $problem');

  bool get isMissing => value == null;

  PluginData operator [](String key) => switch (value) {
        final Map<dynamic, dynamic> map => PluginData(map[key], '$path.$key'),
        _ => fail('must be an object'),
      };

  List<PluginData> get items => switch (value) {
        final List<dynamic> list => [
            for (final (index, item) in list.indexed)
              PluginData(item, '$path[$index]')
          ],
        _ => fail('must be an array'),
      };

  List<PluginData> get optionalItems => isMissing ? const [] : items;

  String get string => switch (value) {
        final String text => text,
        _ => fail('must be a string'),
      };

  String? get optionalString => isMissing ? null : string;

  String label({int maximumLength = 100}) {
    final text = string.trim();
    if (text.isEmpty) fail('must not be empty');
    if (text.length > maximumLength) {
      fail('must not be longer than $maximumLength characters');
    }
    return text;
  }

  String? optionalLabel({int maximumLength = 100}) =>
      isMissing ? null : label(maximumLength: maximumLength);

  num get number => switch (value) {
        final num number when number.isFinite => number,
        _ => fail('must be a number'),
      };

  int? optionalInteger({required int minimum, required int maximum}) {
    if (isMissing) return null;
    final number = this.number;
    if (number != number.truncate() || number < minimum || number > maximum) {
      fail('must be a whole number from $minimum to $maximum');
    }
    return number.toInt();
  }

  DateTime get time {
    final parsed = DateTime.tryParse(string);
    if (parsed == null || parsed.year < 1 || parsed.year > 9999) {
      fail('must be an ISO 8601 date, not ${jsonEncode(value)}');
    }
    return parsed.isUtc ? parsed.toLocal() : parsed;
  }

  DateTime? get optionalTime => isMissing ? null : time;

  T choice<T extends Enum>(List<T> choices) =>
      choices.where((choice) => choice.name == value).firstOrNull ??
      fail('must be one of ${[
        for (final choice in choices) '"${choice.name}"'
      ].join(', ')}');

  T? optionalChoice<T extends Enum>(List<T> choices) =>
      isMissing ? null : choice(choices);

  /// A relative path that is valid on every platform the app runs on.
  String get portablePath {
    final path = string;
    if (!path.split('/').every(isPortableFileName)) {
      fail('is not a path that works on every platform: ${jsonEncode(path)}');
    }
    return path;
  }
}

final _forbiddenCharacters = RegExp(r'[\x00-\x1f\\:*?"<>|/]');
final _reservedNames =
    RegExp(r'^(con|prn|aux|nul|com\d|lpt\d)(\.|$)', caseSensitive: false);

bool isPortableFileName(String name) =>
    name.isNotEmpty &&
    utf8.encode(name).length <= 200 &&
    !name.endsWith('.') &&
    !name.endsWith(' ') &&
    !_forbiddenCharacters.hasMatch(name) &&
    !_reservedNames.hasMatch(name);
