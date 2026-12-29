package com.example.ownsecret.fill

import android.app.PendingIntent
import android.content.Intent
import android.os.Build
import android.os.CancellationSignal
import android.os.OutcomeReceiver
import androidx.annotation.RequiresApi
import androidx.credentials.exceptions.ClearCredentialException
import androidx.credentials.exceptions.CreateCredentialException
import androidx.credentials.exceptions.CreateCredentialUnsupportedException
import androidx.credentials.exceptions.GetCredentialException
import androidx.credentials.provider.BeginCreateCredentialRequest
import androidx.credentials.provider.BeginCreateCredentialResponse
import androidx.credentials.provider.BeginCreatePasswordCredentialRequest
import androidx.credentials.provider.BeginGetCredentialRequest
import androidx.credentials.provider.BeginGetCredentialResponse
import androidx.credentials.provider.BeginGetPasswordOption
import androidx.credentials.provider.CreateEntry
import androidx.credentials.provider.CredentialProviderService
import androidx.credentials.provider.PasswordCredentialEntry
import androidx.credentials.provider.ProviderClearCredentialStateRequest
import com.example.ownsecret.R

@RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
class PasswordsService : CredentialProviderService() {
    override fun onBeginGetCredentialRequest(
        request: BeginGetCredentialRequest,
        cancellationSignal: CancellationSignal,
        callback: OutcomeReceiver<BeginGetCredentialResponse, GetCredentialException>,
    ) {
        val offers = request.beginGetCredentialOptions
            .filterIsInstance<BeginGetPasswordOption>()
            .take(1)
            .map {
                val title = getString(R.string.fill_offer)
                PasswordCredentialEntry.Builder(this, title, opening<FillActivity>(FILLING), it)
                    .build()
            }
        callback.onResult(BeginGetCredentialResponse(credentialEntries = offers))
    }

    override fun onBeginCreateCredentialRequest(
        request: BeginCreateCredentialRequest,
        cancellationSignal: CancellationSignal,
        callback: OutcomeReceiver<BeginCreateCredentialResponse, CreateCredentialException>,
    ) {
        if (request !is BeginCreatePasswordCredentialRequest) {
            callback.onError(CreateCredentialUnsupportedException())
            return
        }
        val entry = CreateEntry(getString(R.string.fill_name), opening<SaveActivity>(SAVING))
        callback.onResult(BeginCreateCredentialResponse(createEntries = listOf(entry)))
    }

    override fun onClearCredentialStateRequest(
        request: ProviderClearCredentialStateRequest,
        cancellationSignal: CancellationSignal,
        callback: OutcomeReceiver<Void?, ClearCredentialException>,
    ) = callback.onResult(null)

    private inline fun <reified Shown> opening(code: Int) = PendingIntent.getActivity(
        this,
        code,
        Intent(this, Shown::class.java),
        PendingIntent.FLAG_CANCEL_CURRENT or PendingIntent.FLAG_MUTABLE,
    )

    private companion object {
        const val FILLING = 2
        const val SAVING = 3
    }
}
