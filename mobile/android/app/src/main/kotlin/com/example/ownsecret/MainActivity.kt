package com.example.ownsecret

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import android.os.PersistableBundle
import android.view.WindowManager
import com.example.ownsecret.fill.FillChannel
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CLIPBOARD_CHANNEL)
            .setMethodCallHandler(::copying)
        FillChannel(this).register(flutterEngine.dartExecutor.binaryMessenger)
    }

    private fun copying(call: MethodCall, result: MethodChannel.Result) {
        val value = call.arguments as? String
        when {
            call.method != COPY_SENSITIVE -> result.notImplemented()
            value == null -> result.error("argument", "A value to copy, as text.", null)
            else -> {
                copied(value)
                result.success(null)
            }
        }
    }

    private fun copied(value: String) {
        val clip = ClipData.newPlainText(null, value)
        clip.description.extras = PersistableBundle().apply {
            putBoolean(IS_SENSITIVE, true)
        }
        val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        clipboard.setPrimaryClip(clip)
    }

    private companion object {
        const val CLIPBOARD_CHANNEL = "ownsecret/clipboard"
        const val COPY_SENSITIVE = "copySensitive"

        const val IS_SENSITIVE = "android.content.extra.IS_SENSITIVE"
    }
}
