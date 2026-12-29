package com.example.ownsecret.fill

import org.json.JSONArray
import org.json.JSONObject

data class Login(
    val id: String,
    val name: String,
    val username: String,
    val password: String,
    val sites: List<Site>,
) {
    val title get() = name.ifBlank { "Unnamed" }

    fun answers(query: String): Boolean {
        val needle = query.trim().lowercase()
        return (listOf(name, username) + sites.map(Site::host)).any { needle in it.lowercase() }
    }

    override fun toString() = "Login"

    companion object {
        fun listed(written: String) = JSONArray(written).objects().map(::of)

        private fun of(json: JSONObject) = Login(
            id = json.getString("id"),
            name = json.getString("name"),
            username = json.getString("username"),
            password = json.getString("password"),
            sites = json.getJSONArray("sites").objects()
                .map { Site(it.getString("host"), it.getBoolean("exact")) },
        )
    }
}

data class App(val id: String, val name: String)

data class Pick(val app: String, val name: String, val entryId: String) {
    fun json() = JSONObject().put("app", app).put("name", name).put("entryId", entryId)

    companion object {
        fun of(json: JSONObject) =
            Pick(json.getString("app"), json.getString("name"), json.getString("entryId"))
    }
}

data class Arrival(
    val place: Place,
    val username: String,
    val password: String,
    val picked: List<String>,
) {
    fun json(name: String): JSONObject = JSONObject()
        .put("id", name)
        .put("place", place.said)
        .put("username", username)
        .put("password", password)
        .put("host", place.hosts.firstOrNull())
        .put("app", place.app?.let { JSONObject().put("id", it.id).put("name", it.name) })
        .put("picked", JSONArray(picked))

    override fun toString() = "Arrival"
}

data class Place(val said: String, val hosts: List<String>, val app: App?) {
    fun offers(login: Login, suffixes: PublicSuffixes, picks: List<Pick>) =
        login.sites.any { site -> hosts.any { site.covers(it, suffixes) } } ||
            app != null && picks.any { it.app == app.id && it.entryId == login.id }
}

fun JSONArray.objects() = (0 until length()).map(::getJSONObject)
