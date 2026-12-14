package com.example.firebase

import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.focax.task7/device_security"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "isDeviceRooted" -> {
                    Log.d("RootCheck", "Kotlin: Root check requested")

                    try {
                        val isRooted = RootDetector.isRooted()

                        Log.d("RootCheck", "Kotlin: isRooted = $isRooted")

                        result.success(isRooted)

                    } catch (e: Exception) {
                        Log.e("RootCheck", "Kotlin error", e)

                        result.error(
                            "ROOT_CHECK_ERROR",
                            "Failed to check device security",
                            e.message
                        )
                    }
                }

                else -> result.notImplemented()
            }
        }
    }
}