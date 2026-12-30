package com.example.ownsecret.fill

import android.app.Activity
import android.app.assist.AssistStructure
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import android.view.autofill.AutofillManager
import androidx.annotation.RequiresApi
import androidx.credentials.GetCredentialResponse
import androidx.credentials.PasswordCredential
import androidx.credentials.provider.PendingIntentHandler
import com.example.ownsecret.R

@RequiresApi(Build.VERSION_CODES.R)
class FillActivity : Activity() {
    private val vault by lazy { Vault(this) }

    private val places by lazy { Places(this) }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
        val asked = asked()
        if (asked == null) {
            finish()
        } else {
            unlock(asked)
        }
    }

    private fun unlock(asked: Asked) {
        val opening = try {
            vault.opening()
        } catch (failure: FillFailure) {
            FillScreen(this).say(failure.message.orEmpty())
            return
        }
        Unlocking(
            activity = this,
            given = { choose(asked, vault.logins(opening)) },
            refused = ::finish,
        ).ask(getString(R.string.fill_offer), asked.place.said, opening.cipher)
    }

    private fun choose(asked: Asked, logins: List<Login>) {
        val place = asked.place
        val offered = logins.filter { place.offers(it, places.suffixes, vault.picks) }
        val screen = FillScreen(this)
        when {
            offered.size == 1 -> fill(asked, offered.single())
            offered.isNotEmpty() -> screen.offer(place, offered) { fill(asked, it) }
            logins.isEmpty() -> screen.say(getString(R.string.fill_empty))
            asked.isBrowser && !place.isSite ->
                screen.say(getString(R.string.fill_nothing, place.said))
            else -> pick(asked, place.nearestFirst(logins, places.suffixes))
        }
    }

    private fun pick(asked: Asked, logins: List<Login>) {
        val place = asked.place
        val screen = FillScreen(this)
        screen.pick(place, logins) { login ->
            if (place.isSite && login.sites.isNotEmpty()) {
                screen.doubt(place, login, back = { pick(asked, logins) }) {
                    remember(asked, login)
                }
            } else {
                remember(asked, login)
            }
        }
    }

    private fun remember(asked: Asked, login: Login) {
        asked.place.remembered?.let { vault.remember(Pick(it.id, it.name, login.id)) }
        fill(asked, login)
    }

    private fun fill(asked: Asked, login: Login) {
        setResult(RESULT_OK, asked.answer(login))
        finish()
    }

    private fun asked(): Asked? = form() ?: credential()

    private fun form(): Asked? {
        @Suppress("DEPRECATION")
        val structure = intent
            .getParcelableExtra<AssistStructure>(AutofillManager.EXTRA_ASSIST_STRUCTURE)
        val form = structure?.let(Form::of) ?: return null
        val place = places.of(form.packageName, form.page) ?: return null
        return Asked(place, places.isBrowser(form.packageName)) { login ->
            Intent().putExtra(
                AutofillManager.EXTRA_AUTHENTICATION_RESULT,
                Offers(this).opened(form, login),
            )
        }
    }

    private fun credential(): Asked? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            return null
        }
        val calling = PendingIntentHandler.retrieveProviderGetCredentialRequest(intent)
            ?.callingAppInfo ?: return null
        val place = places.of(calling) ?: return null
        return Asked(place, calling.isOriginPopulated()) { login ->
            Intent().also {
                PendingIntentHandler.setGetCredentialResponse(
                    it,
                    GetCredentialResponse(PasswordCredential(login.username, login.password)),
                )
            }
        }
    }

    private class Asked(val place: Place, val isBrowser: Boolean, val answer: (Login) -> Intent)
}
