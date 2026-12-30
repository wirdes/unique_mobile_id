package com.wirdes.unique_mobile_id

import android.annotation.SuppressLint
import android.content.Context
import android.media.MediaDrm
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.StandardMethodCodec
import java.io.File
import java.util.UUID

class UniqueMobileIdPlugin : FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        // Reading the DRM ID and the disk can be slow, so stay off the main thread.
        val messenger = binding.binaryMessenger
        channel = MethodChannel(
            messenger,
            "unique_mobile_id",
            StandardMethodCodec.INSTANCE,
            messenger.makeBackgroundTaskQueue()
        )
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getDeviceId" -> result.success(getDeviceId())
            else -> result.notImplemented()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    private fun getDeviceId(): String {
        return widevineDeviceId() ?: androidSecureId() ?: installationId()
    }

    private fun widevineDeviceId(): String? {
        var drm: MediaDrm? = null
        return try {
            drm = MediaDrm(WIDEVINE_UUID)
            val bytes = drm.getPropertyByteArray(MediaDrm.PROPERTY_DEVICE_UNIQUE_ID)
            bytes.takeIf { it.isNotEmpty() }?.joinToString(":") { "%02X".format(it) }
        } catch (_: Throwable) {
            null
        } finally {
            try {
                drm?.let(::release)
            } catch (_: Throwable) {
            }
        }
    }

    private fun release(drm: MediaDrm) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            drm.close()
        } else {
            @Suppress("DEPRECATION")
            drm.release()
        }
    }

    @SuppressLint("HardwareIds")
    private fun androidSecureId(): String? {
        return try {
            Settings.Secure.getString(context.contentResolver, Settings.Secure.ANDROID_ID)
                ?.takeIf { it.isNotBlank() && it != "9774d56d682e549c" }
        } catch (_: Throwable) {
            null
        }
    }

    /**
     * Random ID that is created once per installation. It is excluded from
     * backups, so it cannot end up on a second device.
     */
    private fun installationId(): String = synchronized(LOCK) {
        val file = File(context.noBackupFilesDir, "unique_mobile_id")
        try {
            UUID.fromString(file.readText()).toString()
        } catch (_: Exception) {
            val id = UUID.randomUUID().toString()
            try {
                file.writeText(id)
            } catch (_: Exception) {
            }
            id
        }
    }

    companion object {
        private val LOCK = Any()
        private val WIDEVINE_UUID = UUID(-0x121074568629b532L, -0x5c37d8232ae2de13L)
    }
}
