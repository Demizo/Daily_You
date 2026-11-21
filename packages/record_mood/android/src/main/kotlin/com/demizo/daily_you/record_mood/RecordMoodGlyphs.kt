// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you.record_mood

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import java.io.File

internal object RecordMoodGlyphs {
    private const val DIRECTORY = "record_mood"

    fun save(context: Context, glyphsByMood: Map<Int, ByteArray>) {
        val directory = File(context.filesDir, DIRECTORY).also { it.mkdirs() }
        for ((mood, glyph) in glyphsByMood) {
            File(directory, "glyph_$mood.png").writeBytes(glyph)
        }
    }

    fun load(context: Context, mood: Int): Bitmap? =
        BitmapFactory.decodeFile(File(File(context.filesDir, DIRECTORY), "glyph_$mood.png").path)
}
