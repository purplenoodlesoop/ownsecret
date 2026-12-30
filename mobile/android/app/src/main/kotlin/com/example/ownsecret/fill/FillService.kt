package com.example.ownsecret.fill

import android.os.Build
import android.os.CancellationSignal
import android.service.autofill.AutofillService
import android.service.autofill.FillCallback
import android.service.autofill.FillRequest
import android.service.autofill.FillResponse
import android.service.autofill.SaveCallback
import android.service.autofill.SaveInfo
import android.service.autofill.SaveRequest
import androidx.annotation.RequiresApi
import com.example.ownsecret.R

@RequiresApi(Build.VERSION_CODES.R)
class FillService : AutofillService() {
    override fun onFillRequest(
        request: FillRequest,
        cancelled: CancellationSignal,
        callback: FillCallback,
    ) = callback.onSuccess(offer(request))

    override fun onSaveRequest(request: SaveRequest, callback: SaveCallback) {
        val forms = request.fillContexts.mapNotNull { Form.of(it.structure) }
        val last = forms.lastOrNull { it.typedPassword.isNotEmpty() }
        val places = Places(this)
        val place = last?.let { places.of(it.packageName, it.page) }
        if (last == null || place == null) {
            callback.onFailure(getString(R.string.fill_not_saved))
            return
        }
        val username = forms.lastOrNull {
            it.typedUsername.isNotEmpty() &&
                it.packageName == last.packageName && it.page == last.page
        }?.typedUsername.orEmpty()
        val vault = Vault(this)
        val picked = vault.picks.filter { place.isPicked(it, places.suffixes) }.map(Pick::entryId)
        vault.save(Arrival(place, username, last.typedPassword, picked))
        callback.onSuccess()
    }

    private fun offer(request: FillRequest): FillResponse? {
        val form = request.fillContexts.lastOrNull()?.let { Form.of(it.structure) } ?: return null
        if (form.packageName == packageName) {
            return null
        }
        Places(this).of(form.packageName, form.page) ?: return null
        val response = FillResponse.Builder()
        if (form.fillable.isNotEmpty()) {
            val inline = request.inlineSuggestionsRequest?.inlinePresentationSpecs?.firstOrNull()
            response.addDataset(Offers(this).closed(form.fillable, inline))
        }
        form.saved?.let { password ->
            val saving = SaveInfo.Builder(
                SaveInfo.SAVE_DATA_TYPE_USERNAME or SaveInfo.SAVE_DATA_TYPE_PASSWORD,
                arrayOf(password.id),
            )
            form.usernameId?.let { saving.setOptionalIds(arrayOf(it)) }
            if (form.page == null) {
                saving.setFlags(SaveInfo.FLAG_SAVE_ON_ALL_VIEWS_INVISIBLE)
            }
            response.setSaveInfo(saving.build())
        }
        return response.build()
    }
}
