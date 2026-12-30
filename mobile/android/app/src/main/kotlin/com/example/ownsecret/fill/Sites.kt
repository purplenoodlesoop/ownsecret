package com.example.ownsecret.fill

class PublicSuffixes(listed: String) {
    private val rules = listed.lineSequence().filter(String::isNotEmpty).toHashSet()

    fun registrable(host: String): String? {
        val labels = host.split(".")
        val suffix = suffixLength(labels)
        return if (labels.size > suffix) from(labels, labels.size - suffix - 1) else null
    }

    private fun suffixLength(labels: List<String>): Int {
        for (at in labels.indices) {
            if ("!" + from(labels, at) in rules) {
                return labels.size - at - 1
            }
            val wildcard = at + 1 < labels.size && "*." + from(labels, at + 1) in rules
            if (wildcard || from(labels, at) in rules) {
                return labels.size - at
            }
        }
        return 1
    }

    private fun from(labels: List<String>, at: Int) =
        labels.subList(at, labels.size).joinToString(".")
}

data class Site(val host: String, val exact: Boolean) {
    fun covers(page: String, suffixes: PublicSuffixes): Boolean {
        if (host == page) {
            return true
        }
        if (exact || Host.isNumeric(host) || Host.isNumeric(page)) {
            return false
        }
        val own = suffixes.registrable(host)
        return own != null && own == suffixes.registrable(page)
    }
}

object SitePick {
    private const val PAGE = "https://"

    fun idOf(host: String) = PAGE + host

    fun covers(id: String, page: String, suffixes: PublicSuffixes) =
        id.startsWith(PAGE) && Site(id.removePrefix(PAGE), exact = false).covers(page, suffixes)
}

object Host {
    private val address = Regex("(?:(https?)://)?([a-z0-9.-]+)(?::[0-9]{0,5})?(?:[/?#].*)?")
    private val label = Regex("[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?")
    private val number = Regex("[0-9]+")
    private val byte = Regex("0|[1-9][0-9]?|1[0-9][0-9]|2[0-4][0-9]|25[0-5]")

    private const val LONGEST = 253
    private const val SHORTEST = 3
    private const val LAST_ASCII = '\u007f'

    fun ofEntry(address: String): String? {
        val (scheme, host) = read(address)
        return host?.takeIf { scheme != null || '.' in it }
    }

    fun ofPage(address: String): String? {
        val (scheme, host) = read(address)
        return host?.takeIf { scheme == "https" }
    }

    fun isNamedBy(host: String, name: String, suffixes: PublicSuffixes): Boolean {
        val own = suffixes.registrable(host)?.substringBefore('.') ?: return false
        val said = name.lowercase().filter(Char::isLetterOrDigit)
        val asked = own.filter(Char::isLetterOrDigit)
        return minOf(said.length, asked.length) >= SHORTEST && (asked in said || said in asked)
    }

    fun isNumeric(host: String) = number.matches(host.substringAfterLast('.'))

    private fun read(written: String): Pair<String?, String?> {
        val trimmed = written.trim()
        if (trimmed.any { it > LAST_ASCII }) {
            return null to null
        }
        val found = address.matchEntire(trimmed.lowercase()) ?: return null to null
        return found.groups[1]?.value to sound(found.groupValues[2])
    }

    private fun sound(written: String): String? {
        val host = written.removeSuffix(".")
        val labels = host.split(".")
        val isSound = if (isNumeric(host)) {
            labels.size == 4 && labels.all(byte::matches)
        } else {
            labels.all(label::matches)
        }
        return host.takeIf { isSound && it.length <= LONGEST }
    }
}
