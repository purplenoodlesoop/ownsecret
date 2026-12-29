// The names the app calls, over mlkem-native and mldsa-native, which hold all
// of the mathematics. Randomness comes from the caller, and what is secret
// here is wiped before returning. Every function answers 0 when it worked.

#ifndef OWNSECRET_LATTICE_H
#define OWNSECRET_LATTICE_H

#include <stddef.h>
#include <stdint.h>

#if defined(__wasm__)
#define LATTICE_API(name) __attribute__((export_name(#name))) name
#elif defined(_WIN32)
#define LATTICE_API(name) __declspec(dllexport) name
#else
#define LATTICE_API(name) __attribute__((visibility("default"))) name
#endif

// ML-KEM-768 (FIPS 203). `seed` is d and z, 64 bytes; `public_key` 1,184
// bytes, `ciphertext` 1,088, `secret` 32 and `coins` 32.
int LATTICE_API(lattice_kem_public)(uint8_t *public_key, const uint8_t *seed);
int LATTICE_API(lattice_kem_encapsulate)(uint8_t *ciphertext, uint8_t *secret,
                                         const uint8_t *public_key,
                                         const uint8_t *coins);
int LATTICE_API(lattice_kem_decapsulate)(uint8_t *secret, const uint8_t *seed,
                                         const uint8_t *ciphertext);

// ML-DSA-65 (FIPS 204). `seed` is 32 bytes, `public_key` 1,952, `signature`
// 3,309 and `coins` 32.
int LATTICE_API(lattice_sign_public)(uint8_t *public_key, const uint8_t *seed);
int LATTICE_API(lattice_sign)(uint8_t *signature, const uint8_t *message,
                              size_t message_length, const uint8_t *context,
                              size_t context_length, const uint8_t *coins,
                              const uint8_t *seed);
int LATTICE_API(lattice_verify)(const uint8_t *signature,
                                const uint8_t *message, size_t message_length,
                                const uint8_t *context, size_t context_length,
                                const uint8_t *public_key);

#endif
