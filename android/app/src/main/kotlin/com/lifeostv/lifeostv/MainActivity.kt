package com.lifeostv.lifeostv

import android.app.PictureInPictureParams
import android.app.UiModeManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.net.wifi.WifiManager
import android.opengl.GLES20
import android.opengl.EGL14
import android.opengl.EGLConfig
import android.opengl.EGLContext
import android.opengl.EGLDisplay
import android.opengl.EGLSurface
import android.os.Build
import android.util.Rational
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.lifeostv.lifeostv/platform"
    private val PIP_EVENT_CHANNEL = "com.lifeostv.lifeostv/pip_events"

    private var pipEventSink: EventChannel.EventSink? = null
    private val atolye by lazy { AtolyeBridge(this) }
    private var isPlayerActive = false

    /// Wi-Fi multicast lock used by DLNA (SSDP M-SEARCH on 239.255.255.250)
    /// and Chromecast (mDNS / _googlecast._tcp). Without this, most Android
    /// devices drop incoming multicast UDP frames to save battery once the
    /// screen is on for more than a few seconds — discovery returns zero
    /// devices even though the TV is on the same Wi-Fi.
    private var multicastLock: WifiManager.MulticastLock? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Method channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isTV" -> {
                    // UI_MODE_TYPE_TELEVISION alone misses many boxes/sticks
                    // (generic Android TV devices often report UI_MODE_TYPE_NORMAL).
                    // Fall back to the leanback system feature so those are still
                    // detected as TV — otherwise EVERY TV-lite optimization is
                    // bypassed and the app runs the full heavy path on weak HW.
                    val uiModeManager = getSystemService(Context.UI_MODE_SERVICE) as UiModeManager
                    val isTV = uiModeManager.currentModeType == Configuration.UI_MODE_TYPE_TELEVISION ||
                        packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK) ||
                        packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK_ONLY) ||
                        packageManager.hasSystemFeature("android.hardware.type.television")
                    result.success(isTV)
                }
                "getGpuRenderer" -> {
                    val renderer = getGpuRenderer()
                    result.success(renderer)
                }
                "getHardware" -> {
                    result.success(Build.HARDWARE)
                }
                "enterPipMode" -> {
                    val success = enterPipMode()
                    result.success(success)
                }
                "setPlayerActive" -> {
                    isPlayerActive = call.argument<Boolean>("active") ?: false
                    // Enable auto-enter PiP on Android 12+ when player is active
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        if (isPlayerActive) {
                            setPictureInPictureParams(buildPipParams(autoEnter = true))
                        } else {
                            setPictureInPictureParams(buildPipParams(autoEnter = false))
                        }
                    }
                    result.success(true)
                }
                "acquireMulticastLock" -> {
                    acquireMulticastLock()
                    result.success(true)
                }
                "releaseMulticastLock" -> {
                    releaseMulticastLock()
                    result.success(true)
                }
                "installApk" -> {
                    result.success(installApk(call.argument<String>("path")))
                }
                // Atölye (Claude Code / Codex in Termux): is it here, and ask it for a key.
                "atolyeKurulu" -> result.success(atolye.installed())
                "atolyeBaglan" -> atolye.connect(result)
                else -> result.notImplemented()
            }
        }

        // Event channel for PiP state changes
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, PIP_EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    pipEventSink = events
                }
                override fun onCancel(arguments: Any?) {
                    pipEventSink = null
                }
            }
        )
    }

    private fun buildPipParams(autoEnter: Boolean = false): PictureInPictureParams {
        val builder = PictureInPictureParams.Builder()
            .setAspectRatio(Rational(16, 9))

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setAutoEnterEnabled(autoEnter)
        }

        return builder.build()
    }

    /// Reference-counted multicast lock. Dart side balances acquire/release
    /// around discovery, but we tolerate sloppy calls (double-acquire is
    /// idempotent; release-without-acquire is a no-op).
    private fun acquireMulticastLock() {
        if (multicastLock?.isHeld == true) return
        val wifi = applicationContext.getSystemService(Context.WIFI_SERVICE) as? WifiManager
            ?: return
        val lock = wifi.createMulticastLock("lifeostv-dlna-discovery").apply {
            setReferenceCounted(false)
        }
        try {
            lock.acquire()
            multicastLock = lock
        } catch (_: Exception) {
            multicastLock = null
        }
    }

    private fun releaseMulticastLock() {
        val lock = multicastLock ?: return
        if (lock.isHeld) {
            try { lock.release() } catch (_: Exception) {}
        }
        multicastLock = null
    }

    @Deprecated("Atölye answers through startActivityForResult")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (atolye.onActivityResult(requestCode, resultCode, data)) return
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onDestroy() {
        // Don't leak the lock if discovery is in flight when the activity dies.
        releaseMulticastLock()
        super.onDestroy()
    }

    private fun enterPipMode(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            enterPictureInPictureMode(buildPipParams())
            true
        } catch (e: Exception) {
            false
        }
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        // Auto-enter PiP when user presses home while player is active (Android 8-11)
        // Android 12+ uses setAutoEnterEnabled instead
        if (isPlayerActive && Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            enterPipMode()
        }
    }

    override fun onPictureInPictureModeChanged(isInPipMode: Boolean, newConfig: Configuration) {
        super.onPictureInPictureModeChanged(isInPipMode, newConfig)
        // Notify Flutter of PiP state change
        pipEventSink?.success(isInPipMode)
    }

    private fun getGpuRenderer(): String {
        // Create a minimal EGL context to query GL renderer
        var display: EGLDisplay = EGL14.EGL_NO_DISPLAY
        var context: EGLContext = EGL14.EGL_NO_CONTEXT
        var surface: EGLSurface = EGL14.EGL_NO_SURFACE
        try {
            display = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY)
            if (display == EGL14.EGL_NO_DISPLAY) return ""

            val version = IntArray(2)
            if (!EGL14.eglInitialize(display, version, 0, version, 1)) return ""

            val configAttribs = intArrayOf(
                EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES2_BIT,
                EGL14.EGL_SURFACE_TYPE, EGL14.EGL_PBUFFER_BIT,
                EGL14.EGL_NONE
            )
            val configs = arrayOfNulls<EGLConfig>(1)
            val numConfigs = IntArray(1)
            if (!EGL14.eglChooseConfig(display, configAttribs, 0, configs, 0, 1, numConfigs, 0)) return ""
            if (numConfigs[0] == 0) return ""

            val contextAttribs = intArrayOf(
                EGL14.EGL_CONTEXT_CLIENT_VERSION, 2,
                EGL14.EGL_NONE
            )
            context = EGL14.eglCreateContext(display, configs[0]!!, EGL14.EGL_NO_CONTEXT, contextAttribs, 0)
            if (context == EGL14.EGL_NO_CONTEXT) return ""

            val surfaceAttribs = intArrayOf(
                EGL14.EGL_WIDTH, 1,
                EGL14.EGL_HEIGHT, 1,
                EGL14.EGL_NONE
            )
            surface = EGL14.eglCreatePbufferSurface(display, configs[0]!!, surfaceAttribs, 0)
            if (surface == EGL14.EGL_NO_SURFACE) return ""

            if (!EGL14.eglMakeCurrent(display, surface, surface, context)) return ""

            return GLES20.glGetString(GLES20.GL_RENDERER) ?: ""
        } catch (e: Exception) {
            return ""
        } finally {
            if (display != EGL14.EGL_NO_DISPLAY) {
                EGL14.eglMakeCurrent(display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT)
                if (surface != EGL14.EGL_NO_SURFACE) EGL14.eglDestroySurface(display, surface)
                if (context != EGL14.EGL_NO_CONTEXT) EGL14.eglDestroyContext(display, context)
                EGL14.eglTerminate(display)
            }
        }
    }

    /// In-app update: hands a downloaded, checksum-verified APK to the
    /// system installer. Android 8+ asks the user once to allow installs
    /// from this app; then we open that setting and report it.
    private fun installApk(path: String?): String {
        if (path == null) return "failed"
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                !packageManager.canRequestPackageInstalls()
            ) {
                val settings = android.content.Intent(
                    android.provider.Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    android.net.Uri.parse("package:$packageName")
                ).addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
                startActivity(settings)
                return "needs_permission"
            }
            val file = java.io.File(path)
            val uri = androidx.core.content.FileProvider.getUriForFile(
                this, "$packageName.update_provider", file
            )
            val intent = android.content.Intent(android.content.Intent.ACTION_VIEW)
                .setDataAndType(uri, "application/vnd.android.package-archive")
                .addFlags(
                    android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION or
                        android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                )
            startActivity(intent)
            "started"
        } catch (e: Exception) {
            "failed"
        }
    }
}
