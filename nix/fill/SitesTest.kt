package com.example.ownsecret.fill

import java.io.File
import kotlin.system.exitProcess

private fun cases(file: File) =
    file.readLines().filterNot { it.isBlank() || it.startsWith("#") }.map { it.split(" ") }

fun main(given: Array<String>) {
    val suffixes = PublicSuffixes(File(given[0]).readText())
    val vectors = File(given[1])

    val domains = cases(vectors.resolve("fill-domains.txt")).map { (written, expected) ->
        val host = Host.ofEntry("https://$written")
        val found = host?.takeUnless(Host::isNumeric)?.let(suffixes::registrable)
        Triple(written, expected, if (host == null) "refused" else found ?: "-")
    }
    val sites = cases(vectors.resolve("fill-sites.txt")).map { (kind, address, page, expected) ->
        val site = Host.ofEntry(address)?.let { Site(it, exact = kind == "exact") }
        val offered = Host.ofPage(page)?.let { site?.covers(it, suffixes) } ?: false
        Triple("$kind $address $page", expected, if (offered) "yes" else "no")
    }

    val picks = listOf(
        Triple("https://example.org", "accounts.example.org", true),
        Triple("https://example.org", "example.com", false),
        Triple("https://ann.github.io", "bob.github.io", false),
        Triple("org.example.app:00ff", "example.org", false),
    ).map { (pick, page, expected) ->
        val covered = SitePick.covers(pick, page, suffixes)
        Triple("pick $pick $page", "$expected", "$covered")
    }
    val named = listOf(
        Triple("www.example.org", "My Example (old)", true),
        Triple("example.org", "Exam", true),
        Triple("example.org", "Forum", false),
        Triple("example.org", "", false),
        Triple("x.com", "Example", false),
    ).map { (host, name, expected) ->
        Triple("name $host $name", "$expected", "${Host.isNamedBy(host, name, suffixes)}")
    }

    val wrong = (domains + sites + picks + named).filter { (_, expected, found) -> expected != found }
    wrong.forEach { (case, expected, found) -> println("$case: $found, not $expected") }
    println("${domains.size} domains and ${sites.size} pages, ${wrong.size} wrong")
    exitProcess(if (wrong.isEmpty() && domains.isNotEmpty() && sites.isNotEmpty()) 0 else 1)
}
