// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you.record_mood

import android.app.Notification
import android.content.Context
import android.widget.RemoteViews
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat

internal object ReminderNotification {
    private const val CHANNEL_ID = "daily_you_reminder"
    private const val NOTIFICATION_ID = 0

    fun show(context: Context, title: String, body: String, smallIconName: String, date: String) {
        val manager = NotificationManagerCompat.from(context)
        if (!manager.areNotificationsEnabled()) return

        manager.createNotificationChannel(
            NotificationChannelCompat.Builder(CHANNEL_ID, NotificationManagerCompat.IMPORTANCE_DEFAULT)
                .setName(title)
                .build(),
        )

        val smallIcon = context.resources.getIdentifier(smallIconName, "drawable", context.packageName)
        val withButtons = RecordMoodTiles.canRecordMood(context)
        try {
            manager.notify(NOTIFICATION_ID, build(context, title, body, smallIcon, date, withButtons))
        } catch (exception: RuntimeException) {
            if (!withButtons) throw exception
            manager.notify(NOTIFICATION_ID, build(context, title, body, smallIcon, date, withButtons = false))
        }
    }

    fun cancel(context: Context) {
        NotificationManagerCompat.from(context).cancel(NOTIFICATION_ID)
    }

    private fun build(
        context: Context,
        title: String,
        body: String,
        smallIcon: Int,
        date: String,
        withButtons: Boolean,
    ): Notification {
        val builder = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(smallIcon)
            .setContentTitle(title)
            .setContentText(body)
            .setContentIntent(RecordMoodTiles.pendingIntent(context, mood = null, date))
            .setAutoCancel(true)

        if (withButtons) {
            val expandedView = RemoteViews(context.packageName, R.layout.record_mood_notification)
            expandedView.setTextViewText(R.id.reminder_title, title)
            expandedView.setTextViewText(R.id.reminder_body, body)
            RecordMoodTiles.bindButtons(context, expandedView, date)
            builder
                .setStyle(NotificationCompat.DecoratedCustomViewStyle())
                .setCustomBigContentView(expandedView)
        }

        return builder.build()
    }
}
