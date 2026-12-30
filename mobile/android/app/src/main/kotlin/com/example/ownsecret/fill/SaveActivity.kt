package com.example.ownsecret.fill

import android.app.Activity
import android.content.Intent
import android.os.Build
import android.os.Bundle
import androidx.annotation.RequiresApi
import androidx.credentials.CreatePasswordRequest
import androidx.credentials.CreatePasswordResponse
import androidx.credentials.exceptions.CreateCredentialUnknownException
import androidx.credentials.provider.PendingIntentHandler

@RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
class SaveActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val answer = Intent()
        if (saved()) {
            PendingIntentHandler.setCreateCredentialResponse(answer, CreatePasswordResponse())
        } else {
            PendingIntentHandler.setCreateCredentialException(
                answer,
                CreateCredentialUnknownException(),
            )
        }
        setResult(RESULT_OK, answer)
        finish()
    }

    private fun saved(): Boolean {
        val request = PendingIntentHandler.retrieveProviderCreateCredentialRequest(intent)
            ?: return false
        val given = request.callingRequest as? CreatePasswordRequest ?: return false
        val places = Places(this)
        val place = places.of(request.callingAppInfo) ?: return false
        val vault = Vault(this)
        val picked = vault.picks.filter { place.isPicked(it, places.suffixes) }.map(Pick::entryId)
        vault.save(Arrival(place, given.id, given.password, picked))
        return true
    }
}
