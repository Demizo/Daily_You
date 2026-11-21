// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you.record_mood

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.os.Bundle
import android.widget.RemoteViews

class RecordMoodWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle,
    ) {
        updateAppWidget(context, appWidgetManager, appWidgetId)
    }

    companion object {
        private const val MOOD_PLEASANT = 4

        private const val MIN_WIDTH_FOR_ROW_DP = 230
        private const val MIN_WIDTH_FOR_STAGGERED_DP = 160

        internal fun refreshAll(context: Context) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val component = ComponentName(context, RecordMoodWidgetProvider::class.java)
            for (appWidgetId in appWidgetManager.getAppWidgetIds(component)) {
                updateAppWidget(context, appWidgetManager, appWidgetId)
            }
        }

        private fun updateAppWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int,
        ) {
            val options = appWidgetManager.getAppWidgetOptions(appWidgetId)
            val minWidth = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)

            val views = when {
                !RecordMoodTiles.canRecordMood(context) -> buildCollapsedViews(context)
                minWidth >= MIN_WIDTH_FOR_ROW_DP ->
                    buildMoodViews(context, R.layout.record_mood_widget_row)
                minWidth >= MIN_WIDTH_FOR_STAGGERED_DP ->
                    buildMoodViews(context, R.layout.record_mood_widget_staggered)
                else -> buildCollapsedViews(context)
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        private fun buildMoodViews(context: Context, layoutId: Int): RemoteViews {
            val views = RemoteViews(context.packageName, layoutId)
            RecordMoodTiles.bindButtons(context, views)
            return views
        }

        private fun buildCollapsedViews(context: Context): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.record_mood_widget_collapsed)
            RecordMoodTiles.bindButton(
                context,
                views,
                R.id.mood_slot_collapsed,
                glyphMood = MOOD_PLEASANT,
                tappedMood = null,
            )
            return views
        }
    }
}
