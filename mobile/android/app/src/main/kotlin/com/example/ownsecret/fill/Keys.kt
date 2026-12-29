package com.example.ownsecret.fill

import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.security.keystore.KeyProtection
import androidx.annotation.RequiresApi
import java.security.KeyStore
import java.util.UUID
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

enum class Purpose(val secondsOpen: Int) {
    COPY(0),
    ARRIVAL(30);

    private val start = "${name.lowercase()}-"

    fun mint() = start + UUID.randomUUID()

    fun names(name: String) = name.startsWith(start)
}

@RequiresApi(Build.VERSION_CODES.R)
object Keys {
    private const val STORE = "AndroidKeyStore"
    private const val PREFIX = "ownsecret.fill."
    private const val PICKS = "picks"
    private const val SEALING = "AES/GCM/NoPadding"
    private const val KEY_BITS = 256
    private const val TAG_BITS = 128
    private const val NONCE_BYTES = 12

    private val store = KeyStore.getInstance(STORE).apply { load(null) }

    fun sealed(plain: ByteArray, name: String, purpose: Purpose): ByteArray {
        val key = KeyGenerator.getInstance("AES").apply { init(KEY_BITS) }.generateKey()
        val sealed = seal(plain, name, key)
        store.setEntry(
            PREFIX + name,
            KeyStore.SecretKeyEntry(key),
            KeyProtection.Builder(KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setUserAuthenticationRequired(true)
                .setUserAuthenticationParameters(
                    purpose.secondsOpen,
                    KeyProperties.AUTH_BIOMETRIC_STRONG or KeyProperties.AUTH_DEVICE_CREDENTIAL,
                )
                .build(),
        )
        return sealed
    }

    fun opening(name: String, sealed: ByteArray): Cipher {
        val key = store.getKey(PREFIX + name, null) as? SecretKey
            ?: throw FillFailure.Unreadable()
        return decrypting(key, sealed)
    }

    fun open(name: String, sealed: ByteArray, cipher: Cipher): ByteArray {
        cipher.updateAAD(bound(name))
        return cipher.doFinal(sealed, NONCE_BYTES, sealed.size - NONCE_BYTES)
    }

    fun sealedPicks(plain: ByteArray): ByteArray = seal(plain, PICKS, picksKey())

    fun openPicks(sealed: ByteArray): ByteArray =
        open(PICKS, sealed, decrypting(picksKey(), sealed))

    fun forget(name: String) = store.deleteEntry(PREFIX + name)

    fun forgetAll() = store.aliases().toList()
        .filter { it.startsWith(PREFIX) }
        .forEach(store::deleteEntry)

    private fun seal(plain: ByteArray, name: String, key: SecretKey): ByteArray {
        val cipher = Cipher.getInstance(SEALING)
        cipher.init(Cipher.ENCRYPT_MODE, key)
        cipher.updateAAD(bound(name))
        return cipher.iv + cipher.doFinal(plain)
    }

    private fun decrypting(key: SecretKey, sealed: ByteArray): Cipher {
        if (sealed.size <= NONCE_BYTES) {
            throw FillFailure.Unreadable()
        }
        return Cipher.getInstance(SEALING).apply {
            init(Cipher.DECRYPT_MODE, key, GCMParameterSpec(TAG_BITS, sealed, 0, NONCE_BYTES))
        }
    }

    private fun bound(name: String) = "ownsecret/v1 filling in\u0000$name".toByteArray()

    private fun picksKey(): SecretKey =
        store.getKey(PREFIX + PICKS, null) as? SecretKey
            ?: KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, STORE).apply {
                init(
                    KeyGenParameterSpec.Builder(
                        PREFIX + PICKS,
                        KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT,
                    )
                        .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                        .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                        .setKeySize(KEY_BITS)
                        .build(),
                )
            }.generateKey()
}

sealed class FillFailure(said: String) : Exception(said) {
    class NothingKept :
        FillFailure("Open OwnSecret once: it has not left anything to fill in on this device.")

    class Unreadable : FillFailure(
        "What this device keeps for filling in does not open. Open OwnSecret to write it anew.",
    )

    class Refused :
        FillFailure("OwnSecret stays locked until this device's own unlocking is given.")
}
