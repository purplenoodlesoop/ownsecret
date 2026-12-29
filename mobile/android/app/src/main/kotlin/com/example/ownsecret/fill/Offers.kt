package com.example.ownsecret.fill

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.graphics.BlendMode
import android.graphics.drawable.Icon
import android.os.Build
import android.service.autofill.Dataset
import android.service.autofill.InlinePresentation
import android.view.autofill.AutofillId
import android.view.autofill.AutofillValue
import android.widget.RemoteViews
import android.widget.inline.InlinePresentationSpec
import androidx.annotation.RequiresApi
import androidx.autofill.inline.UiVersions
import androidx.autofill.inline.v1.InlineSuggestionUi
import com.example.ownsecret.MainActivity
import com.example.ownsecret.R

@Suppress("DEPRECATION")
@RequiresApi(Build.VERSION_CODES.R)
class Offers(private val context: Context) {
    fun closed(ids: List<AutofillId>, inline: InlinePresentationSpec?): Dataset {
        val asking = PendingIntent.getActivity(
            context,
            0,
            Intent(context, FillActivity::class.java),
            PendingIntent.FLAG_CANCEL_CURRENT or PendingIntent.FLAG_MUTABLE,
        )
        val shown = inline?.let(::inline)
        val offer = Dataset.Builder(menu()).setAuthentication(asking.intentSender)
        ids.forEach { id ->
            if (shown == null) {
                offer.setValue(id, null, menu())
            } else {
                offer.setValue(id, null, menu(), shown)
            }
        }
        return offer.build()
    }

    fun opened(form: Form, login: Login): Dataset {
        val offer = Dataset.Builder(menu())
        form.usernameId?.let { offer.setValue(it, AutofillValue.forText(login.username)) }
        form.current?.let { offer.setValue(it.id, AutofillValue.forText(login.password)) }
        return offer.build()
    }

    private fun menu() = RemoteViews(context.packageName, R.layout.fill_offer)

    @SuppressLint("RestrictedApi")
    private fun inline(spec: InlinePresentationSpec): InlinePresentation? {
        if (UiVersions.INLINE_UI_VERSION_1 !in UiVersions.getVersions(spec.style)) {
            return null
        }
        val opening = PendingIntent.getActivity(
            context,
            1,
            Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val name = context.getString(R.string.fill_offer)
        val icon = Icon.createWithResource(context, R.mipmap.ic_launcher)
            .setTintBlendMode(BlendMode.DST)
        val shown = InlineSuggestionUi.newContentBuilder(opening)
            .setTitle(name)
            .setContentDescription(name)
            .setStartIcon(icon)
            .build()
        return InlinePresentation(shown.slice, spec, false)
    }
}
