// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you.record_mood

import android.content.Context
import android.content.Intent
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.PluginRegistry.NewIntentListener

class RecordMoodPlugin : FlutterPlugin, ActivityAware, NewIntentListener, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context
    private var activityBinding: ActivityPluginBinding? = null
    private var pendingTap: Map<String, Any?>? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "record_mood")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activityBinding = binding
        binding.addOnNewIntentListener(this)
        val launchIntent = binding.activity.intent
        val launchedFromHistory =
            launchIntent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (!launchedFromHistory) receive(launchIntent)
    }

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activityBinding = binding
        binding.addOnNewIntentListener(this)
    }

    override fun onDetachedFromActivity() {
        activityBinding?.removeOnNewIntentListener(this)
        activityBinding = null
    }

    override fun onNewIntent(intent: Intent): Boolean {
        if (!receive(intent)) return false
        channel.invokeMethod("tapped", null)
        return true
    }

    private fun receive(intent: Intent): Boolean {
        val tap = tapFor(intent) ?: return false
        pendingTap = tap
        ReminderNotification.cancel(context)
        return true
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "setGlyphs" -> {
                val glyphsByMood = call.argument<Map<Int, ByteArray>>("glyphs").orEmpty()
                RecordMoodGlyphs.save(context, glyphsByMood)
                RecordMoodWidgetProvider.refreshAll(context)
                result.success(null)
            }
            "showReminder" -> {
                ReminderNotification.show(
                    context,
                    title = call.argument<String>("title")!!,
                    body = call.argument<String>("body")!!,
                    smallIconName = call.argument<String>("smallIconName")!!,
                    date = call.argument<String>("date")!!,
                )
                result.success(null)
            }
            "consumeTap" -> {
                val tap = pendingTap
                pendingTap = null
                activityBinding?.activity?.intent = Intent()
                result.success(tap)
            }
            else -> result.notImplemented()
        }
    }

    private fun tapFor(intent: Intent): Map<String, Any?>? {
        if (intent.action != ACTION_RECORD_MOOD) return null
        val mood = if (intent.hasExtra(EXTRA_MOOD)) intent.getIntExtra(EXTRA_MOOD, 0) else null
        return mapOf("mood" to mood, "date" to intent.getStringExtra(EXTRA_DATE))
    }

    companion object {
        const val ACTION_RECORD_MOOD = "com.demizo.daily_you.record_mood.RECORD_MOOD"
        const val EXTRA_MOOD = "mood"
        const val EXTRA_DATE = "date"
    }
}
