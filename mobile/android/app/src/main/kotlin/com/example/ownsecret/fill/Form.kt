package com.example.ownsecret.fill

import android.app.assist.AssistStructure
import android.app.assist.AssistStructure.ViewNode
import android.os.Build
import android.text.InputType
import android.view.View
import android.view.autofill.AutofillId
import androidx.annotation.RequiresApi

@RequiresApi(Build.VERSION_CODES.R)
class Form private constructor(
    val packageName: String,
    val page: String?,
    private val username: Field?,
    private val passwords: List<Field>,
) {
    val current get() = passwords.filterNot(Field::isNew).firstOrNull()

    val saved get() = passwords.firstOrNull(Field::isNew) ?: passwords.firstOrNull()

    val usernameId get() = username?.id

    val fillable get() = listOfNotNull(usernameId, current?.id)
        .takeIf { current != null || passwords.isEmpty() }
        .orEmpty()

    val typedUsername get() = username?.typed.orEmpty()

    val typedPassword get() = passwords.lastOrNull { it.isNew && it.typed.isNotEmpty() }?.typed
        ?: passwords.firstOrNull { it.typed.isNotEmpty() }?.typed.orEmpty()

    class Field(
        val id: AutofillId,
        val page: String?,
        val isPassword: Boolean,
        val isNew: Boolean,
        val isUsername: Boolean,
        val isFocused: Boolean,
        val typed: String,
    )

    companion object {
        fun of(structure: AssistStructure): Form? {
            val fields = (0 until structure.windowNodeCount).flatMap {
                fields(structure.getWindowNodeAt(it).rootViewNode, null)
            }
            val at = fields.firstOrNull(Field::isFocused)
                ?: fields.firstOrNull(Field::isPassword)
                ?: return null
            val here = fields.filter { it.page == at.page }
            val first = here.indexOfFirst(Field::isPassword)
            val before = if (first > 0) here[first - 1].takeUnless(Field::isPassword) else null
            val username = here.firstOrNull(Field::isUsername) ?: before
            val passwords = here.filter(Field::isPassword)
            if (username == null && passwords.isEmpty()) {
                return null
            }
            return Form(structure.activityComponent.packageName, at.page, username, passwords)
        }

        private fun fields(node: ViewNode, around: String?): List<Field> {
            val page = node.webDomain
                ?.let { "${node.webScheme ?: "unknown"}://$it" }
                ?: around
            val within = (0 until node.childCount).flatMap { fields(node.getChildAt(it), page) }
            return listOfNotNull(field(node, page)) + within
        }

        private fun field(node: ViewNode, page: String?): Field? {
            val id = node.autofillId ?: return null
            val html = node.htmlInfo?.takeIf { it.tag.equals("input", ignoreCase = true) }
                ?.attributes.orEmpty().associate { it.first.lowercase() to it.second.lowercase() }
            val typed = node.autofillValue?.takeIf { it.isText }?.textValue?.toString().orEmpty()
            val isText = node.autofillType == View.AUTOFILL_TYPE_TEXT &&
                node.visibility == View.VISIBLE
            val hints = node.autofillHints.orEmpty().map(::plain) +
                html["autocomplete"].orEmpty().split(" ").map(::plain)
            val isPassword = html["type"] == "password" ||
                hints.any(passwordHints::contains) ||
                html.isEmpty() && isPasswordInput(node.inputType)
            return Field(
                id = id,
                page = page,
                isPassword = isPassword,
                isNew = hints.any(newHints::contains),
                isUsername = !isPassword && hints.any(usernameHints::contains),
                isFocused = node.isFocused,
                typed = typed,
            ).takeIf { isText && hints.none(codeHints::contains) }
        }

        private fun plain(hint: String) = hint.lowercase().filter(Char::isLetter)

        private fun isPasswordInput(type: Int) =
            type and InputType.TYPE_MASK_CLASS == InputType.TYPE_CLASS_TEXT &&
                type and InputType.TYPE_MASK_VARIATION in passwordInputs

        private val newHints = setOf("newpassword")

        private val passwordHints = newHints + setOf("password", "currentpassword")

        private val usernameHints = setOf("username", "newusername")

        private val codeHints = setOf("onetimecode", "smsotpcode", "smsotp")

        private val passwordInputs = setOf(
            InputType.TYPE_TEXT_VARIATION_PASSWORD,
            InputType.TYPE_TEXT_VARIATION_WEB_PASSWORD,
        )
    }
}
