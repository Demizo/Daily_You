// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:async';

import 'package:flutter/services.dart';

class RecordMoodTap {
  final int? mood;
  final DateTime? date;

  const RecordMoodTap({this.mood, this.date});
}

class RecordMood {
  static final RecordMood instance = RecordMood._internal();
  RecordMood._internal();

  static const _channel = MethodChannel('record_mood');

  late final _controller =
      StreamController<RecordMoodTap>.broadcast(onListen: _start);

  Stream<RecordMoodTap> get taps => _controller.stream;

  Future<void> setGlyphs(Map<int, Uint8List> glyphPngByMood) {
    return _channel.invokeMethod<void>('setGlyphs', {'glyphs': glyphPngByMood});
  }

  Future<void> showReminder({
    required String title,
    required String body,
    required String smallIconName,
    required DateTime date,
  }) {
    return _channel.invokeMethod<void>('showReminder', {
      'title': title,
      'body': body,
      'smallIconName': smallIconName,
      'date': date.toIso8601String(),
    });
  }

  void _start() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'tapped' && _controller.hasListener) {
        await _consume();
      }
    });
    _consume();
  }

  Future<void> _consume() async {
    final result =
        await _channel.invokeMapMethod<String, Object?>('consumeTap');
    if (result != null) {
      _controller.add(RecordMoodTap(
        mood: result['mood'] as int?,
        date: DateTime.tryParse(result['date'] as String? ?? ''),
      ));
    }
  }
}
