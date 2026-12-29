#include "lattice.h"

#include "mldsa_native.h"
#include "mlkem_native.h"

static void wipe(uint8_t *bytes, size_t length) {
  volatile uint8_t *at = bytes;
  while (length--) {
    *at++ = 0;
  }
}

int LATTICE_API(lattice_kem_public)(uint8_t *public_key, const uint8_t *seed) {
  uint8_t own[MLKEM768_SECRETKEYBYTES];
  int failed = lattice_mlkem_keypair_derand(public_key, own, seed);
  wipe(own, sizeof own);
  return failed;
}

int LATTICE_API(lattice_kem_encapsulate)(uint8_t *ciphertext, uint8_t *secret,
                                         const uint8_t *public_key,
                                         const uint8_t *coins) {
  return lattice_mlkem_enc_derand(ciphertext, secret, public_key, coins);
}

int LATTICE_API(lattice_kem_decapsulate)(uint8_t *secret, const uint8_t *seed,
                                         const uint8_t *ciphertext) {
  uint8_t public_key[MLKEM768_PUBLICKEYBYTES];
  uint8_t own[MLKEM768_SECRETKEYBYTES];
  int failed = lattice_mlkem_keypair_derand(public_key, own, seed);
  if (!failed) {
    failed = lattice_mlkem_dec(secret, ciphertext, own);
  }
  wipe(own, sizeof own);
  return failed;
}

int LATTICE_API(lattice_sign_public)(uint8_t *public_key, const uint8_t *seed) {
  uint8_t own[MLDSA65_SECRETKEYBYTES];
  int failed = lattice_mldsa_keypair_internal(public_key, own, seed);
  wipe(own, sizeof own);
  return failed;
}

int LATTICE_API(lattice_sign)(uint8_t *signature, const uint8_t *message,
                              size_t message_length, const uint8_t *context,
                              size_t context_length, const uint8_t *coins,
                              const uint8_t *seed) {
  uint8_t public_key[MLDSA65_PUBLICKEYBYTES];
  uint8_t own[MLDSA65_SECRETKEYBYTES];
  uint8_t prefix[MLD_DOMAIN_SEPARATION_MAX_BYTES];
  size_t prefix_length = lattice_mldsa_prepare_domain_separation_prefix(
      prefix, NULL, 0, context, context_length, MLD_PREHASH_NONE);
  if (prefix_length == 0) {
    return -1;
  }
  int failed = lattice_mldsa_keypair_internal(public_key, own, seed);
  if (!failed) {
    failed = lattice_mldsa_signature_internal(signature, message,
                                              message_length, prefix,
                                              prefix_length, coins, own, 0);
  }
  wipe(own, sizeof own);
  return failed;
}

int LATTICE_API(lattice_verify)(const uint8_t *signature,
                                const uint8_t *message, size_t message_length,
                                const uint8_t *context, size_t context_length,
                                const uint8_t *public_key) {
  return lattice_mldsa_verify(signature, message, message_length, context,
                              context_length, public_key);
}
