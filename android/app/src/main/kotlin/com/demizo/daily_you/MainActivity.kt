// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

package com.demizo.daily_you

import android.content.ActivityNotFoundException
import android.content.Intent
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import androidx.activity.result.contract.ActivityResultContracts
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var pendingMediaResult: MethodChannel.Result? = null

    private val mediaLauncher =
        registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { activityResult ->
            val result = pendingMediaResult ?: return@registerForActivityResult
            pendingMediaResult = null
            result.success(pickedFiles(activityResult.data))
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            window.navigationBarColor = Color.TRANSPARENT
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "daily_you/media_picker")
            .setMethodCallHandler { call, result ->
                if (call.method != "pick") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                if (pendingMediaResult != null) {
                    result.error("busy", "A selection is already in progress", null)
                    return@setMethodCallHandler
                }
                pendingMediaResult = result
                val intent = Intent(Intent.ACTION_GET_CONTENT).apply {
                    type = "*/*"
                    addCategory(Intent.CATEGORY_OPENABLE)
                    putExtra(Intent.EXTRA_MIME_TYPES, arrayOf(call.argument<String>("mimeType")))
                    putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
                }
                try {
                    mediaLauncher.launch(intent)
                } catch (exception: ActivityNotFoundException) {
                    pendingMediaResult = null
                    result.error("no_picker", "No app can pick media", null)
                }
            }
    }

    private fun pickedFiles(data: Intent?): List<Map<String, Any?>> {
        if (data == null) return emptyList()
        val clipData = data.clipData
        val uris = if (clipData != null) {
            (0 until clipData.itemCount).mapNotNull { index -> clipData.getItemAt(index).uri }
        } else {
            listOfNotNull(data.data)
        }
        return uris.map { uri ->
            val (name, size) = displayNameAndSize(uri)
            mapOf("uri" to uri.toString(), "name" to name, "size" to size)
        }
    }

    private fun displayNameAndSize(uri: Uri): Pair<String?, Long?> {
        var name: String? = null
        var size: Long? = null
        try {
            contentResolver.query(uri, null, null, null, null)?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    val sizeIndex = cursor.getColumnIndex(OpenableColumns.SIZE)
                    if (nameIndex >= 0) name = cursor.getString(nameIndex)
                    if (sizeIndex >= 0 && !cursor.isNull(sizeIndex)) size = cursor.getLong(sizeIndex)
                }
            }
        } catch (exception: RuntimeException) {
            return Pair(null, null)
        }
        return Pair(name, size)
    }
}
