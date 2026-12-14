
package com.example.firebase

import android.os.Build
import java.io.File

object RootDetector {

    // Check 1: Search for SU binaries.
    private val suPaths = listOf(
        "/system/bin/su",
        "/system/xbin/su",
        "/sbin/su",
        "/system/sbin/su",
        "/vendor/bin/su",
        "/data/local/bin/su",
        "/data/local/xbin/su",
        "/su/bin/su"
    )

    private fun hasSuBinary(): Boolean {
        return suPaths.any { path ->
            File(path).exists()
        }
    }

    // Check 2: Search for known root-related paths.
    private val dangerousPaths = listOf(
        "/system/app/Superuser.apk",
        "/system/priv-app/Superuser",
        "/data/adb/magisk",
        "/sbin/.magisk",
        "/cache/.disable_magisk"
    )

    private fun hasDangerousPaths(): Boolean {
        return dangerousPaths.any { path ->
            File(path).exists()
        }
    }

    // Check 3: Check Android build tags.
    private fun hasTestKeys(): Boolean {
        return Build.TAGS?.contains("test-keys") == true
    }

    fun isRooted(): Boolean {
        return hasSuBinary() ||
                hasDangerousPaths() ||
                hasTestKeys()
    }
}
