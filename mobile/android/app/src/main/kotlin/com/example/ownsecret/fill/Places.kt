package com.example.ownsecret.fill

import android.content.Context
import android.content.pm.PackageManager
import android.content.pm.verify.domain.DomainVerificationManager
import android.content.pm.verify.domain.DomainVerificationUserState
import android.os.Build
import androidx.annotation.RequiresApi
import androidx.credentials.provider.CallingAppInfo
import com.example.ownsecret.R
import java.security.MessageDigest
import org.json.JSONObject

@RequiresApi(Build.VERSION_CODES.R)
class Places(private val context: Context) {
    val browsers: String by lazy {
        context.resources.openRawResource(R.raw.browsers).bufferedReader().use { it.readText() }
    }

    val suffixes: PublicSuffixes by lazy {
        PublicSuffixes(context.assets.open(SUFFIXES).bufferedReader().use { it.readText() })
    }

    fun of(packageName: String, page: String?): Place? {
        val signers = signers(packageName) ?: return null
        if (signers.size == 1 && signers.single() in browserSigners(packageName)) {
            return page?.let(Host::ofPage)?.let { Place(it, listOf(it), null) }
        }
        val name = nameOf(packageName)
        val app = App("$packageName:${signers.sorted().joinToString(",")}", name)
        return Place(name, proven(packageName), app.takeIf { page == null })
    }

    fun isBrowser(packageName: String) = browserSigners(packageName).isNotEmpty()

    private fun signers(packageName: String): List<String>? = try {
        context.packageManager
            .getPackageInfo(packageName, PackageManager.GET_SIGNING_CERTIFICATES)
            .signingInfo?.apkContentsSigners
            ?.map { hex(MessageDigest.getInstance("SHA-256").digest(it.toByteArray())) }
            ?.takeIf(List<String>::isNotEmpty)
    } catch (_: PackageManager.NameNotFoundException) {
        null
    }

    private fun nameOf(packageName: String) = context.packageManager.run {
        getApplicationLabel(getApplicationInfo(packageName, 0)).toString()
    }

    private fun proven(packageName: String): List<String> {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            return emptyList()
        }
        return try {
            context.getSystemService(DomainVerificationManager::class.java)
                .getDomainVerificationUserState(packageName)
                ?.hostToStateMap.orEmpty()
                .filterValues { it == DomainVerificationUserState.DOMAIN_STATE_VERIFIED }
                .keys
                .mapNotNull { Host.ofEntry("https://${it.removePrefix("*.")}") }
                .distinct()
                .sorted()
        } catch (_: PackageManager.NameNotFoundException) {
            emptyList()
        }
    }

    private fun browserSigners(packageName: String): List<String> =
        JSONObject(browsers).getJSONArray("apps").objects()
            .map { it.getJSONObject("info") }
            .filter { it.getString("package_name") == packageName }
            .flatMap { it.getJSONArray("signatures").objects() }
            .map { it.getString("cert_fingerprint_sha256").replace(":", "").lowercase() }

    private fun hex(bytes: ByteArray) = bytes.joinToString("") { "%02x".format(it) }

    private companion object {
        const val SUFFIXES = "flutter_assets/assets/public-suffixes.txt"
    }
}

@RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
fun Places.of(calling: CallingAppInfo): Place? {
    if (!calling.isOriginPopulated()) {
        return if (isBrowser(calling.packageName)) null else of(calling.packageName, null)
    }
    return try {
        of(calling.packageName, calling.getOrigin(browsers))
    } catch (_: IllegalStateException) {
        null
    }
}
