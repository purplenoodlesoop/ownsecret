package com.example.ownsecret.fill

import android.app.Activity
import android.hardware.biometrics.BiometricManager.Authenticators
import android.hardware.biometrics.BiometricPrompt
import android.os.Build
import android.os.CancellationSignal
import androidx.annotation.RequiresApi
import javax.crypto.Cipher

@RequiresApi(Build.VERSION_CODES.R)
class Unlocking(
    private val activity: Activity,
    private val given: () -> Unit,
    private val refused: () -> Unit,
) {
    fun ask(title: String, subtitle: String, cipher: Cipher? = null) {
        val prompt = BiometricPrompt.Builder(activity)
            .setTitle(title)
            .setSubtitle(subtitle)
            .setConfirmationRequired(false)
            .setAllowedAuthenticators(
                Authenticators.BIOMETRIC_STRONG or Authenticators.DEVICE_CREDENTIAL,
            )
            .build()
        val answered = object : BiometricPrompt.AuthenticationCallback() {
            override fun onAuthenticationSucceeded(result: BiometricPrompt.AuthenticationResult) =
                given()

            override fun onAuthenticationError(code: Int, said: CharSequence) = refused()
        }
        val executor = activity.mainExecutor
        if (cipher == null) {
            prompt.authenticate(CancellationSignal(), executor, answered)
        } else {
            val held = BiometricPrompt.CryptoObject(cipher)
            prompt.authenticate(held, CancellationSignal(), executor, answered)
        }
    }
}
