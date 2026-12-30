package com.example.ownsecret.fill

import android.app.Activity
import android.text.Editable
import android.text.TextWatcher
import android.view.View
import android.view.ViewGroup
import android.widget.ArrayAdapter
import android.widget.EditText
import android.widget.ListView
import android.widget.TextView
import com.example.ownsecret.R

class FillScreen(private val activity: Activity) {
    fun say(said: String) {
        show(activity.getString(R.string.fill_name), said)
        button(R.id.fill_quiet, R.string.fill_close, activity::finish)
    }

    fun offer(place: Place, logins: List<Login>, chosen: (Login) -> Unit) {
        show(place.said, null)
        list(logins, { login -> login.username to null }, chosen)
    }

    fun pick(place: Place, logins: List<Login>, chosen: (Login) -> Unit) {
        show(place.said, reason(place))
        val said = { login: Login -> login.username to belonging(place, login) }
        list(logins, said, chosen)
        val search = activity.findViewById<EditText>(R.id.fill_search)
        search.visibility = View.VISIBLE
        search.addTextChangedListener(object : TextWatcher {
            override fun afterTextChanged(typed: Editable) =
                list(logins.filter { it.answers(typed.toString()) }, said, chosen)

            override fun beforeTextChanged(s: CharSequence, start: Int, count: Int, after: Int) =
                Unit

            override fun onTextChanged(s: CharSequence, start: Int, before: Int, count: Int) =
                Unit
        })
    }

    fun doubt(place: Place, login: Login, back: () -> Unit, filled: () -> Unit) {
        val said = activity.getString(R.string.fill_doubt, login.title, login.belongsTo, place.said)
        show(activity.getString(R.string.fill_elsewhere), said)
        button(R.id.fill_leading, R.string.fill_back, back)
        button(R.id.fill_quiet, R.string.fill_anyway, filled)
    }

    private fun reason(place: Place): String {
        if (place.isSite) {
            return activity.getString(R.string.fill_unnamed)
        }
        val doubt = activity.getString(R.string.fill_unproven, place.said)
        val note = activity.getString(R.string.fill_remembered).takeIf { place.app != null }
        return listOfNotNull(doubt, note).joinToString(" ")
    }

    private fun belonging(place: Place, login: Login): Belonging = when {
        login.sites.isEmpty() -> Belonging(activity.getString(R.string.fill_placeless), false)
        place.isSite ->
            Belonging(activity.getString(R.string.fill_belongs, login.belongsTo), true)
        else -> Belonging(login.belongsTo, false)
    }

    private fun show(title: String, said: String?) {
        activity.setContentView(R.layout.fill)
        activity.findViewById<TextView>(R.id.fill_title).text = title
        text(R.id.fill_said, said)
    }

    private fun button(id: Int, said: Int, pressed: () -> Unit) {
        text(id, activity.getString(said))
        activity.findViewById<View>(id).setOnClickListener { pressed() }
    }

    private fun text(id: Int, said: String?) =
        activity.findViewById<TextView>(id).says(said)

    private fun TextView.says(said: String?) {
        text = said
        visibility = if (said.isNullOrEmpty()) View.GONE else View.VISIBLE
    }

    private fun list(
        logins: List<Login>,
        said: (Login) -> Pair<String, Belonging?>,
        chosen: (Login) -> Unit,
    ) {
        val rows = object : ArrayAdapter<Login>(
            activity,
            R.layout.fill_row,
            R.id.fill_row_title,
            logins,
        ) {
            override fun getView(position: Int, held: View?, parent: ViewGroup): View =
                super.getView(position, held, parent).apply {
                    val login = logins[position]
                    val (username, belonging) = said(login)
                    findViewById<TextView>(R.id.fill_row_title).text = login.title
                    findViewById<TextView>(R.id.fill_row_username).says(username)
                    findViewById<TextView>(R.id.fill_row_belongs).apply {
                        says(belonging?.said)
                        val ink = if (belonging?.isElsewhere == true) {
                            R.color.fill_wrong
                        } else {
                            R.color.fill_soft
                        }
                        setTextColor(activity.getColor(ink))
                    }
                }
        }
        activity.findViewById<ListView>(R.id.fill_list).apply {
            visibility = View.VISIBLE
            adapter = rows
            setOnItemClickListener { _, _, position, _ -> chosen(logins[position]) }
        }
    }

    private data class Belonging(val said: String, val isElsewhere: Boolean)
}
