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

    val belongsTo get() = sites.map(Site::host).distinct().joinToString(", ")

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

data class Place(
    val said: String,
    val hosts: List<String>,
    val app: App?,
    val isSite: Boolean = false,
) {
    val remembered get() = if (isSite) App(SitePick.idOf(said), said) else app

    fun offers(login: Login, suffixes: PublicSuffixes, picks: List<Pick>) =
        hasSiteOf(login, suffixes) || picks.any { it.entryId == login.id && isPicked(it, suffixes) }

    fun isPicked(by: Pick, suffixes: PublicSuffixes) =
        if (isSite) SitePick.covers(by.app, said, suffixes) else by.app == app?.id

    fun nearestFirst(logins: List<Login>, suffixes: PublicSuffixes) = logins.sortedWith(
        compareBy(
            { login -> hosts.none { Host.isNamedBy(it, login.name, suffixes) } },
            { it.sites.isNotEmpty() },
            { it.title.lowercase() },
        ),
    )

    private fun hasSiteOf(login: Login, suffixes: PublicSuffixes) =
        login.sites.any { site -> hosts.any { site.covers(it, suffixes) } }

    companion object {
        fun ofSite(host: String) = Place(host, listOf(host), null, isSite = true)
    }
}

fun JSONArray.objects() = (0 until length()).map(::getJSONObject)
