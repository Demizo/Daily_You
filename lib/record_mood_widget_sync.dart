// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:daily_you/models/mood_scale_level.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/widgets/glyph_ink.dart';
import 'package:daily_you/widgets/mood_scale_glyph.dart';
import 'package:flutter/painting.dart';
import 'package:logging/logging.dart';
import 'package:record_mood/record_mood.dart';

class RecordMoodWidgetSync {
  static final Logger _logger = Logger('RecordMoodWidgetSync');

  static const _glyphCanvasSize = 192;
  static const _glyphSize = 100.0;
  static const _fallbackColor = 0xFF607D8B;

  static Future<void> sync() async {
    if (!Platform.isAndroid) return;
    try {
      final glyphPngByMood = {
        for (final level in MoodScaleProvider.instance.levels)
          level.mood: await _renderGlyph(level),
      };
      await RecordMood.instance.setGlyphs(glyphPngByMood);
    } catch (error, stackTrace) {
      _logger.warning(
          'Could not update the record mood widget', error, stackTrace);
    }
  }

  static Future<Uint8List> _renderGlyph(MoodScaleLevel level) async {
    final spec = MoodScaleGlyph.specFor(level, _glyphSize);
    await GlyphInk.measure(spec);

    final recorder = ui.PictureRecorder();
    GlyphPainter(
      textPainter: spec.layout(Color(level.color ?? _fallbackColor)),
      inkOffset: GlyphInk.offsetOf(spec),
    ).paint(Canvas(recorder), Size.square(_glyphCanvasSize.toDouble()));
    final image = await recorder
        .endRecording()
        .toImage(_glyphCanvasSize, _glyphCanvasSize);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data!.buffer.asUint8List();
  }
}
