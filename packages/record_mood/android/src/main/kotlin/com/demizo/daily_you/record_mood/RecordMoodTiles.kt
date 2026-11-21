// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you.record_mood

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews

internal object RecordMoodTiles {
    private const val OPEN_REQUEST_CODE = 100

    private val slotIds = mapOf(
        1 to R.id.mood_slot_1,
        2 to R.id.mood_slot_2,
        3 to R.id.mood_slot_3,
        4 to R.id.mood_slot_4,
        5 to R.id.mood_slot_5,
    )

    fun bindButtons(context: Context, views: RemoteViews) {
        for ((mood, slotId) in slotIds) {
            bindButton(context, views, slotId, glyphMood = mood, tappedMood = mood)
        }
    }

    fun bindButton(context: Context, views: RemoteViews, slotId: Int, glyphMood: Int, tappedMood: Int?) {
        val button = RemoteViews(context.packageName, R.layout.record_mood_button)
        button.setImageViewBitmap(R.id.mood_glyph, RecordMoodGlyphs.load(context, glyphMood))
        pendingIntent(context, tappedMood)?.let { button.setOnClickPendingIntent(R.id.mood_button, it) }
        views.removeAllViews(slotId)
        views.addView(slotId, button)
    }

    fun canRecordMood(context: Context): Boolean =
        launchIntent(context) != null && slotIds.keys.all { RecordMoodGlyphs.load(context, it) != null }

    fun pendingIntent(context: Context, mood: Int?): PendingIntent? {
        val intent = launchIntent(context)?.apply {
            action = RecordMoodPlugin.ACTION_RECORD_MOOD
            if (mood != null) putExtra(RecordMoodPlugin.EXTRA_MOOD, mood)
        } ?: return null
        return PendingIntent.getActivity(
            context,
            mood ?: OPEN_REQUEST_CODE,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun launchIntent(context: Context): Intent? =
        context.packageManager.getLaunchIntentForPackage(context.packageName)
}
