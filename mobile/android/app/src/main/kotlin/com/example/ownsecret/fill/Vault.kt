package com.example.ownsecret.fill

import android.content.Context
import android.os.Build
import androidx.annotation.RequiresApi
import java.io.File
import java.security.GeneralSecurityException
import javax.crypto.Cipher
import org.json.JSONArray

@RequiresApi(Build.VERSION_CODES.R)
class Vault(context: Context) {
    private val folder = File(context.filesDir, "fill")

    val holdsCopy get() = try {
        opening()
        true
    } catch (_: FillFailure) {
        false
    }

    val waiting get() = names(Purpose.ARRIVAL).size

    fun keep(logins: String) {
        val before = names(Purpose.COPY)
        put(logins.toByteArray(), Purpose.COPY.mint(), Purpose.COPY)
        before.forEach(::drop)
    }

    fun opening(): Opening {
        val name = names(Purpose.COPY).lastOrNull() ?: throw FillFailure.NothingKept()
        val sealed = file(name).readBytes()
        return Opening(name, sealed, readable { Keys.opening(name, sealed) })
    }

    fun logins(opening: Opening): List<Login> = readable {
        Login.listed(String(Keys.open(opening.name, opening.sealed, opening.cipher)))
    }

    fun save(arrival: Arrival) {
        val name = Purpose.ARRIVAL.mint()
        put(arrival.json(name).toString().toByteArray(), name, Purpose.ARRIVAL)
    }

    fun arrivals(): String = names(Purpose.ARRIVAL).mapNotNull { name ->
        val sealed = file(name).readBytes()
        try {
            readable { String(Keys.open(name, sealed, Keys.opening(name, sealed))) }
        } catch (_: FillFailure.Unreadable) {
            drop(name)
            null
        }
    }.joinToString(",", "[", "]")

    fun settle(arrival: String) {
        if (arrival in names(Purpose.ARRIVAL)) {
            drop(arrival)
        }
    }

    val picks: List<Pick> get() {
        val held = picked.takeIf(File::exists) ?: return emptyList()
        return try {
            JSONArray(String(Keys.openPicks(held.readBytes()))).objects().map(Pick::of)
        } catch (_: GeneralSecurityException) {
            emptyList()
        }
    }

    fun remember(pick: Pick) {
        if (pick !in picks) {
            keepPicks(picks + pick)
        }
    }

    fun forget(pick: Pick) =
        keepPicks(picks.filterNot { it.app == pick.app && it.entryId == pick.entryId })

    fun dropCopy() = names(Purpose.COPY).forEach(::drop)

    fun wipe() {
        folder.deleteRecursively()
        Keys.forgetAll()
    }

    private val picked get() = File(folder, "picks.sealed")

    private fun keepPicks(picks: List<Pick>) =
        write(picked, Keys.sealedPicks(JSONArray(picks.map(Pick::json)).toString().toByteArray()))

    private fun put(plain: ByteArray, name: String, purpose: Purpose) =
        write(file(name), Keys.sealed(plain, name, purpose))

    private fun write(to: File, sealed: ByteArray) {
        folder.mkdirs()
        val written = File(folder, "${to.name}.new")
        written.writeBytes(sealed)
        check(written.renameTo(to))
    }

    private fun names(purpose: Purpose) = folder.listFiles().orEmpty()
        .filter { it.extension == SUFFIX && purpose.names(it.name) }
        .sortedBy(File::lastModified)
        .map(File::nameWithoutExtension)

    private fun file(name: String) = File(folder, "$name.$SUFFIX")

    private fun drop(name: String) {
        file(name).delete()
        Keys.forget(name)
    }

    private fun <Opened> readable(open: () -> Opened) = try {
        open()
    } catch (_: GeneralSecurityException) {
        throw FillFailure.Unreadable()
    }

    class Opening(val name: String, val sealed: ByteArray, val cipher: Cipher)

    private companion object {
        const val SUFFIX = "sealed"
    }
}
