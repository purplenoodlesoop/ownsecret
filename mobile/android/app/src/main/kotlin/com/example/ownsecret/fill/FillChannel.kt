package com.example.ownsecret.fill

import android.app.Activity
import android.app.KeyguardManager
import android.content.ComponentName
import android.content.Intent
import android.credentials.CredentialManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.view.autofill.AutofillManager
import androidx.annotation.RequiresApi
import com.example.ownsecret.R
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject

class FillChannel(private val activity: Activity) {
    fun register(messenger: BinaryMessenger) =
        MethodChannel(messenger, "ownsecret/fill").setMethodCallHandler { call, result ->
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R || !hasLock()) {
                without(call, result)
            } else {
                try {
                    answer(call, result)
                } catch (failure: FillFailure) {
                    result.error("fill", failure.message, null)
                }
            }
        }

    private fun without(call: MethodCall, result: MethodChannel.Result) = result.success(
        when (call.method) {
            "state" -> "unavailable"
            "waiting" -> 0
            else -> null
        },
    )

    @RequiresApi(Build.VERSION_CODES.R)
    private fun answer(call: MethodCall, result: MethodChannel.Result) {
        val vault = Vault(activity)
        when (call.method) {
            "state" -> result.success(state(vault))
            "turnOn" -> result.success(turnOn())
            "keep" -> result.success(vault.keep(call.arguments as String).let { null })
            "wipe" -> result.success(vault.wipe().let { null })
            "waiting" -> result.success(vault.waiting)
            "arrivals" -> arrivals(vault, result)
            "settled" -> result.success(settle(vault, call))
            "picks" -> result.success(JSONArray(vault.picks.map(Pick::json)).toString())
            "forget" -> result.success(pick(call)?.let(vault::forget).let { null })
            else -> result.notImplemented()
        }
    }

    private fun hasLock() =
        activity.getSystemService(KeyguardManager::class.java).isDeviceSecure

    @RequiresApi(Build.VERSION_CODES.R)
    private fun state(vault: Vault): String {
        if (!isOn()) {
            vault.dropCopy()
            return "off"
        }
        return if (vault.holdsCopy) "on" else "empty"
    }

    private fun isOn(): Boolean {
        val fills = activity.getSystemService(AutofillManager::class.java)
            ?.hasEnabledAutofillServices() == true
        return fills || Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
            activity.getSystemService(CredentialManager::class.java)
                ?.isEnabledCredentialProviderService(
                    ComponentName(activity, PasswordsService::class.java),
                ) == true
    }

    private fun turnOn(): Nothing? {
        val settings = if (isOn()) {
            Intent(Settings.ACTION_SETTINGS)
        } else {
            Intent(
                Settings.ACTION_REQUEST_SET_AUTOFILL_SERVICE,
                Uri.parse("package:${activity.packageName}"),
            )
        }
        activity.startActivity(settings)
        return null
    }

    @RequiresApi(Build.VERSION_CODES.R)
    private fun arrivals(vault: Vault, result: MethodChannel.Result) = Unlocking(
        activity = activity,
        given = { result.success(vault.arrivals()) },
        refused = { result.error("fill", FillFailure.Refused().message, null) },
    ).ask(activity.getString(R.string.fill_name), activity.getString(R.string.fill_arrivals))

    @RequiresApi(Build.VERSION_CODES.R)
    private fun settle(vault: Vault, call: MethodCall): Nothing? {
        call.argument<String>("arrival")?.let(vault::settle)
        pick(call)?.let(vault::remember)
        return null
    }

    private fun pick(call: MethodCall): Pick? =
        JSONObject(call.arguments<Map<String, Any?>>().orEmpty())
            .takeIf { it.has("app") }
            ?.let(Pick::of)
}
