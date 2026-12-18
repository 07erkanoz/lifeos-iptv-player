package com.lifeostv.lifeostv

import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import io.flutter.plugin.common.MethodChannel

/**
 * Atölye (tr.com.lifeos.atolye), which runs Claude Code and Codex in the
 * phone's Termux behind a bridge on 127.0.0.1. LifeOS TV asks it once for a key
 * of its own: Atölye knows the caller by `callingActivity`, so it is opened
 * for a result, and the user is asked there ("LifeOS TV Atölye’ye bağlanmak
 * istiyor"). The answer is the bridge’s port and this app’s key; the app then runs
 * the AI features through Claude Code or Codex there, as on desktop.
 */
class AtolyeBridge(private val activity: Activity) {
    private var pending: MethodChannel.Result? = null

    /** Whether Atölye is on this phone: without it, nothing is offered. */
    fun installed(): Boolean = try {
        activity.packageManager.getPackageInfo(PACKAGE, 0)
        true
    } catch (_: PackageManager.NameNotFoundException) {
        false
    }

    fun connect(result: MethodChannel.Result) {
        if (pending != null) {
            result.error("ATOLYE_BUSY", "Atölye bağlantısı zaten soruluyor.", null)
            return
        }
        if (!installed()) {
            result.error("ATOLYE", "Atölye bu telefonda kurulu değil.", null)
            return
        }
        try {
            pending = result
            activity.startActivityForResult(
                Intent(ACTION).setPackage(PACKAGE),
                REQUEST_CODE
            )
        } catch (e: Exception) {
            pending = null
            result.error("ATOLYE", "Atölye açılamadı: ${e.message}", null)
        }
    }

    fun onActivityResult(request: Int, code: Int, data: Intent?): Boolean {
        if (request != REQUEST_CODE) return false
        val result = pending ?: return true
        pending = null
        if (code != Activity.RESULT_OK) {
            result.success(
                mapOf("hata" to (data?.getStringExtra("hata") ?: "Bağlantı reddedildi."))
            )
            return true
        }
        val port = data?.getIntExtra("port", 0) ?: 0
        val token = data?.getStringExtra("token")
        if (port <= 0 || token.isNullOrEmpty()) {
            result.success(mapOf("hata" to "Atölye bağlantı bilgisi vermedi."))
            return true
        }
        result.success(
            mapOf(
                "port" to port,
                "token" to token,
                "surum" to (data?.getStringExtra("surum") ?: "")
            )
        )
        return true
    }

    companion object {
        const val PACKAGE = "tr.com.lifeos.atolye"
        const val ACTION = "tr.com.lifeos.atolye.KOPRU_BAGLAN"
        const val REQUEST_CODE = 4120
    }
}
