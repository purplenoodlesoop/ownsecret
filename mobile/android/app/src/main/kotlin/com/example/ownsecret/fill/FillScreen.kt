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
    fun say(said: String) = show(activity.getString(R.string.fill_name), said)

    fun offer(place: Place, logins: List<Login>, chosen: (Login) -> Unit) {
        show(place.said, null)
        list(logins, chosen)
    }

    fun pick(place: Place, logins: List<Login>, chosen: (Login) -> Unit) {
        val remembered = place.app != null
        val doubt = activity.getString(R.string.fill_unproven, place.said)
        val note = activity.getString(R.string.fill_remembered).takeIf { remembered }
        show(place.said, listOfNotNull(doubt, note).joinToString(" "))
        list(logins, chosen)
        val search = activity.findViewById<EditText>(R.id.fill_search)
        search.visibility = View.VISIBLE
        search.addTextChangedListener(object : TextWatcher {
            override fun afterTextChanged(typed: Editable) =
                list(logins.filter { it.answers(typed.toString()) }, chosen)

            override fun beforeTextChanged(s: CharSequence, start: Int, count: Int, after: Int) =
                Unit

            override fun onTextChanged(s: CharSequence, start: Int, before: Int, count: Int) =
                Unit
        })
    }

    private fun show(title: String, said: String?) {
        activity.setContentView(R.layout.fill)
        activity.findViewById<TextView>(R.id.fill_title).text = title
        activity.findViewById<TextView>(R.id.fill_said).apply {
            text = said
            visibility = if (said == null) View.GONE else View.VISIBLE
        }
    }

    private fun list(logins: List<Login>, chosen: (Login) -> Unit) {
        val rows = object : ArrayAdapter<Login>(
            activity,
            android.R.layout.simple_list_item_2,
            android.R.id.text1,
            logins,
        ) {
            override fun getView(position: Int, held: View?, parent: ViewGroup): View =
                super.getView(position, held, parent).apply {
                    val login = logins[position]
                    findViewById<TextView>(android.R.id.text1).text = login.title
                    findViewById<TextView>(android.R.id.text2).text = login.username
                }
        }
        activity.findViewById<ListView>(R.id.fill_list).apply {
            adapter = rows
            setOnItemClickListener { _, _, position, _ -> chosen(logins[position]) }
        }
    }
}
