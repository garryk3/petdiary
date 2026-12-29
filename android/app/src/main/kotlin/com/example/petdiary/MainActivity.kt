package com.example.petdiary

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterFragmentActivity() {
    private val fileChannelName = "com.example.petdiary/file_saver"
    private val batteryChannelName = "com.example.petdiary/battery"
    private val saveFileRequest = 4041
    private val batteryRequest = 4042

    private var pendingSaveResult: MethodChannel.Result? = null
    private var pendingSaveSource: String? = null
    private var pendingBatteryResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, fileChannelName)
            .setMethodCallHandler { call, result ->
                if (call.method != "saveFile") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val source = call.argument<String>("sourcePath")
                val fileName = call.argument<String>("fileName")
                if (source == null || fileName == null) {
                    result.error("invalid_arguments", null, null)
                    return@setMethodCallHandler
                }
                if (pendingSaveResult != null) {
                    result.error("already_pending", null, null)
                    return@setMethodCallHandler
                }
                pendingSaveResult = result
                pendingSaveSource = source
                val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                    addCategory(Intent.CATEGORY_OPENABLE)
                    type = "application/octet-stream"
                    putExtra(Intent.EXTRA_TITLE, fileName)
                }
                try {
                    startActivityForResult(intent, saveFileRequest)
                } catch (error: Exception) {
                    pendingSaveResult = null
                    pendingSaveSource = null
                    result.error("save_unavailable", error.message, null)
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, batteryChannelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isIgnoringBatteryOptimizations" ->
                        result.success(isIgnoringBatteryOptimizations())

                    "requestIgnoreBatteryOptimizations" -> {
                        if (isIgnoringBatteryOptimizations()) {
                            result.success(true)
                            return@setMethodCallHandler
                        }
                        if (pendingBatteryResult != null) {
                            result.error("already_pending", null, null)
                            return@setMethodCallHandler
                        }
                        val intent = Intent(
                            Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                            Uri.parse("package:$packageName"),
                        )
                        try {
                            pendingBatteryResult = result
                            startActivityForResult(intent, batteryRequest)
                        } catch (error: Exception) {
                            pendingBatteryResult = null
                            result.error("unavailable", error.message, null)
                        }
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun isIgnoringBatteryOptimizations(): Boolean {
        val power = getSystemService(Context.POWER_SERVICE) as PowerManager
        return power.isIgnoringBatteryOptimizations(packageName)
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == saveFileRequest) {
            val result = pendingSaveResult
            val source = pendingSaveSource
            pendingSaveResult = null
            pendingSaveSource = null
            if (resultCode != Activity.RESULT_OK || data?.data == null || source == null) {
                result?.success(false)
                return
            }
            try {
                val uri: Uri = data.data!!
                contentResolver.openOutputStream(uri)?.use { output ->
                    File(source).inputStream().use { input -> input.copyTo(output) }
                } ?: throw IllegalStateException("no output stream")
                result?.success(true)
            } catch (error: Exception) {
                result?.success(false)
            }
            return
        }
        if (requestCode == batteryRequest) {
            val result = pendingBatteryResult
            pendingBatteryResult = null
            result?.success(isIgnoringBatteryOptimizations())
        }
    }
}
