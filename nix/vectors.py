"""The formats of SPEC.md once more, over OpenSSL and libsodium, which neither the
apps nor the server use: `vectors.py make FOLDER` writes shared cases,
`vectors.py check FOLDER` works them out again and opens what is sealed."""

import hashlib
import hmac
import sys
from pathlib import Path

from cryptography.exceptions import InvalidSignature
from cryptography.hazmat.primitives.asymmetric import ed25519, mldsa, mlkem, x25519
from cryptography.hazmat.primitives.hashes import SHA512
from cryptography.hazmat.primitives.kdf.hkdf import HKDF
from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat
from nacl import bindings as sodium

LABEL = b"ownsecret/v2/"


def laid(label, *parts):
    return b"".join(
        len(part).to_bytes(8, "big") + part for part in (LABEL + label.encode(), *parts)
    )


def kdf(key, label, info=b"", length=32):
    salt = LABEL + label.encode()
    return HKDF(algorithm=SHA512(), length=length, salt=salt, info=info).derive(key)


def raw(public):
    return public.public_bytes(Encoding.Raw, PublicFormat.Raw)


def sha(label, *parts):
    return hashlib.sha256(laid(label, *parts)).digest()


class Sealing:
    def __init__(self, seed):
        both = kdf(seed, "sealing-key", length=96)
        self.classical = x25519.X25519PrivateKey.from_private_bytes(both[:32])
        self.lattice = mlkem.MLKEM768PrivateKey.from_seed_bytes(both[32:])
        self.public = raw(self.classical.public_key()) + (
            self.lattice.public_key().public_bytes_raw()
        )

    def secrets(self, sent):
        other = x25519.X25519PublicKey.from_public_bytes(sent[:32])
        return self.classical.exchange(other) + self.lattice.decapsulate(sent[32:])


def encapsulated(public):
    own = x25519.X25519PrivateKey.generate()
    first = own.exchange(x25519.X25519PublicKey.from_public_bytes(public[:32]))
    lattice = mlkem.MLKEM768PublicKey.from_public_bytes(public[32:])
    second, ciphertext = lattice.encapsulate()
    return first + second, raw(own.public_key()) + ciphertext


def boxed(key, secret):
    nonce = sodium.randombytes(24)
    return nonce + sodium.crypto_aead_xchacha20poly1305_ietf_encrypt(
        secret, b"", nonce, key
    )


def unboxed(key, box):
    return sodium.crypto_aead_xchacha20poly1305_ietf_decrypt(
        box[24:], b"", box[:24], key
    )


def seal_key(secrets, public, sent, purpose, context):
    return kdf(secrets, "seal", laid(purpose, context, public, sent))


def sealed(public, secret, purpose, context):
    secrets, sent = encapsulated(public)
    return b"\2" + sent + boxed(seal_key(secrets, public, sent, purpose, context), secret)


def opened(seed, box, purpose, context):
    own = Sealing(seed)
    assert box[0] == 2
    key = seal_key(own.secrets(box[1:1121]), own.public, box[1:1121], purpose, context)
    return unboxed(key, box[1121:])


class Phrase:
    def __init__(self, words):
        text = words.encode()
        # The Ed25519 key is the one that phrases always had, so that an
        # account that moves is known by it.
        self.classical_seed = HKDF(
            algorithm=SHA512(),
            length=32,
            salt=b"ownsecret/v1/phrase",
            info=b"ownsecret/v1/recovery-signing",
        ).derive(text)
        self.lattice_seed = kdf(text, "phrase", b"signing")
        self.sealing_seed = kdf(text, "phrase", b"sealing")
        self.classical = ed25519.Ed25519PrivateKey.from_private_bytes(
            self.classical_seed
        )
        self.lattice = mldsa.MLDSA65PrivateKey.from_seed_bytes(self.lattice_seed)
        self.identity = raw(self.classical.public_key()) + (
            self.lattice.public_key().public_bytes_raw()
        )
        self.sealing = Sealing(self.sealing_seed).public

    def sign(self, message):
        return self.classical.sign(message) + self.lattice.sign(message)


def is_signed(identity, message, signature):
    try:
        ed25519.Ed25519PublicKey.from_public_bytes(identity[:32]).verify(
            signature[:64], message
        )
        mldsa.MLDSA65PublicKey.from_public_bytes(identity[32:]).verify(
            signature[64:], message
        )
        return True
    except InvalidSignature:
        return False


def fingerprint(identity):
    return sha("identity", identity)


def digits(transcript):
    number = int.from_bytes(hashlib.sha256(transcript).digest()[:4], "big")
    return f"{number % 1_000_000:06}"


def offering(name, sealing, signing, commitment):
    return laid("join-offering", name, sealing, signing, commitment)


def join_key(first, second, transcript, answer, sent):
    return kdf(first + second, "join-seal", laid("join-seal", transcript, answer, sent))


def field(value):
    if isinstance(value, bytes):
        value = value.hex()
    return value or "-"


def read(value):
    return b"" if value == "-" else bytes.fromhex(value)


def words(value):
    return b"" if value == "-" else value.replace(".", " ").encode()


def filled(start, length=32):
    return bytes((start + at) % 256 for at in range(length))


# One file each: what it is for, the cases to make, and how a case is checked.


def keys_made():
    for start in (0, 32, 200):
        yield "seed", filled(start), Sealing(filled(start)).public
    yield "seed", bytes(32), Sealing(bytes(32)).public
    for text in (
        "abandon ability able about above absent absorb abstract absurd abuse access accident",
        "zoo zone zero youth young you yellow year yard wrong write wrist",
    ):
        one = Phrase(text)
        yield (
            "phrase",
            text.replace(" ", "."),
            one.classical_seed,
            one.lattice_seed,
            one.sealing_seed,
            one.identity,
            one.sealing,
            fingerprint(one.identity),
        )


def keys_checked(kind, first, *rest):
    if kind == "seed":
        return [Sealing(read(first)).public] == [read(one) for one in rest]
    one = Phrase(words(first).decode())
    return [read(value) for value in rest] == [
        one.classical_seed,
        one.lattice_seed,
        one.sealing_seed,
        one.identity,
        one.sealing,
        fingerprint(one.identity),
    ]


def sealed_made():
    for start, purpose, context, secret in (
        (0, "entry-key", b"entry-0", b"\2" + filled(7)),
        (0, "entry-key", b"entry-0", b"\1" + filled(7)),
        (64, "entry-name", b"entry-0", "Bänk".encode()),
        (64, "link-secret", b"link-0", filled(9)),
        (128, "export-key", b"entry-0", b"\2" + filled(11)),
        (128, "key-material", b"", filled(0, 6646)),
        (128, "kept-session", b"", b""),
    ):
        seed = filled(start)
        yield seed, purpose, context, secret, sealed(
            Sealing(seed).public, secret, purpose, context
        )


def sealed_checked(seed, purpose, context, secret, box):
    return opened(read(seed), read(box), purpose, read(context)) == read(secret)


def bound_own(purpose, context):
    return laid(purpose, context)


def own_made():
    for start, purpose, context, secret in (
        (0, "entry-key", b"entry-0", b"\2" + filled(7)),
        (64, "link-secret", b"link-0", filled(9)),
    ):
        nonce = sodium.randombytes(24)
        kept = sodium.crypto_aead_xchacha20poly1305_ietf_encrypt(
            secret, bound_own(purpose, context), nonce, kdf(filled(start), "own")
        )
        yield filled(start), purpose, context, secret, b"\3" + nonce + kept


def own_checked(seed, purpose, context, secret, kept):
    whole = read(kept)
    opened = sodium.crypto_aead_xchacha20poly1305_ietf_decrypt(
        whole[25:], bound_own(purpose, read(context)), whole[1:25], kdf(read(seed), "own")
    )
    return whole[0] == 3 and opened == read(secret)


PHRASE = Phrase("legal winner thank year wave sausage worth useful legal winner thank yellow")


def material_made():
    for start, count, former in ((3, 1, bytes(32)), (5, 2**32 + 7, filled(90))):
        plain = filled(start) + count.to_bytes(8, "big")
        plain += PHRASE.identity + PHRASE.sealing + former
        signature = PHRASE.sign(material_signed(filled(start), count, former, PHRASE))
        yield filled(start), str(count), former, b"\2" + plain + signature


def material_signed(seed, count, former, phrase):
    return laid(
        "key-material",
        seed,
        count.to_bytes(8, "big"),
        phrase.identity,
        phrase.sealing,
        former,
    )


def material_checked(seed, count, former, encoded):
    whole = read(encoded)
    signed = material_signed(read(seed), int(count), read(former), PHRASE)
    middle = PHRASE.identity + PHRASE.sealing + read(former)
    return whole[: 1 + 40 + len(middle)] == b"\2" + read(seed) + int(count).to_bytes(
        8, "big"
    ) + middle and is_signed(PHRASE.identity, signed, whole[41 + len(middle) :])


def proof_made():
    for start in (1, 2):
        key = Sealing(filled(start)).public
        signed = laid("account-key-proof", PHRASE.identity, key)
        yield PHRASE.identity, key, signed, PHRASE.sign(signed)


def proof_checked(identity, key, signed, signature):
    return read(signed) == laid(
        "account-key-proof", read(identity), read(key)
    ) and is_signed(read(identity), read(signed), read(signature))


def recovery_made():
    for challenge, sealing, signing in (
        ("challenge-0", filled(0, 1216), filled(32)),
        ("", b"", b"\xff" * 32),
        ("nønce", b"abc", b"def"),
    ):
        yield (
            challenge,
            sealing,
            signing,
            laid("recovery", challenge.encode(), sealing, signing),
        )


def recovery_checked(challenge, sealing, signing, signed):
    text = "" if challenge == "-" else challenge
    return read(signed) == laid("recovery", text.encode(), read(sealing), read(signing))


def vouch(seed, signing, sealing):
    return hmac.digest(
        kdf(seed, "vouch"), laid("device", signing, sealing), "sha256"
    )


def vouch_made():
    for start in (0, 40):
        sealing = Sealing(filled(start)).public
        yield filled(start), filled(8), sealing, vouch(filled(start), filled(8), sealing)


def vouch_checked(seed, signing, sealing, made):
    return vouch(read(seed), read(signing), read(sealing)) == read(made)


def entry_made():
    for account, entry, version in (
        ("account-0", "entry-0", 1),
        ("account-0", "entry-0", 2),
        ("", "", 0),
        ("äccount-ü", "entry-7f3a", 2**32),
    ):
        yield account, entry, str(version), entry_bound(account, entry, version)


def entry_bound(account, entry, version):
    return laid(
        "entry-seal", account.encode(), entry.encode(), version.to_bytes(8, "big")
    )


def entry_checked(account, entry, version, bound):
    return read(bound) == entry_bound(
        words(account).decode(), words(entry).decode(), int(version)
    )


def share_made():
    for owner, opening, invited, answer in (
        (filled(0), filled(64), filled(32), filled(96)),
        (b"", b"", b"", b""),
        (b"abc", b"def", b"ghi", b"jkl"),
        (filled(0), filled(64), filled(32), filled(97)),
        (filled(0), filled(65), filled(32), filled(96)),
        (filled(32), filled(64), filled(0), filled(96)),
        (filled(1), filled(64), filled(32), filled(96)),
    ):
        commitment = sha("share-commitment", opening)
        yield (
            owner,
            opening,
            invited,
            answer,
            commitment,
            share_digits(owner, opening, invited, answer),
        )


def share_digits(owner, opening, invited, answer):
    offered = laid("share-offering", owner, sha("share-commitment", opening))
    return digits(laid("share-transcript", offered, invited, answer, opening))


def share_checked(owner, opening, invited, answer, commitment, shown):
    return (
        sha("share-commitment", read(opening)) == read(commitment)
        and share_digits(read(owner), read(opening), read(invited), read(answer))
        == shown
    )


def join_made():
    first = ("a-phone", filled(0, 1216), filled(32), filled(64), filled(96, 1216))
    for name, sealing, signing, opening, offer in (
        first,
        ("", b"", b"", b"", b""),
        ("código-ü", b"abc", b"def", b"ghi", b"jkl"),
        (*first[:4], filled(97, 1216)),
        (*first[:3], filled(65), first[4]),
        ("another-phone", *first[1:]),
    ):
        commitment = sha("join-commitment", opening)
        yield (
            name,
            sealing,
            signing,
            opening,
            offer,
            commitment,
            join_digits(name, sealing, signing, opening, offer),
        )


def join_transcript(name, sealing, signing, opening, offer):
    commitment = sha("join-commitment", opening)
    return laid(
        "join-transcript",
        offering(name.encode(), sealing, signing, commitment),
        offer,
        opening,
    )


def join_digits(*parts):
    return digits(join_transcript(*parts))


def join_checked(name, sealing, signing, opening, offer, commitment, shown):
    parts = (read(sealing), read(signing), read(opening), read(offer))
    return (
        sha("join-commitment", read(opening)) == read(commitment)
        and join_digits(words(name).decode(), *parts) == shown
    )


def offer_seed(seed, name, sealing, signing, opening):
    commitment = sha("join-commitment", opening)
    return kdf(seed, "join-offer", offering(name.encode(), sealing, signing, commitment))


def joined_made():
    seed, device, opening, signing = filled(1), filled(2), filled(3), filled(4)
    sealing = Sealing(device).public
    offer = Sealing(offer_seed(seed, "a-phone", sealing, signing, opening)).public
    first, answer = encapsulated(offer)
    second, sent = encapsulated(sealing)
    transcript = join_transcript("a-phone", sealing, signing, opening, offer)
    secret = filled(5, 100)
    box = b"\2" + sent + boxed(join_key(first, second, transcript, answer, sent), secret)
    yield seed, device, "a-phone", signing, opening, offer, answer, secret, box


def joined_checked(seed, device, name, signing, opening, offer, answer, secret, box):
    own = Sealing(read(device))
    held = offer_seed(
        read(seed), name, own.public, read(signing), read(opening)
    )
    sent = read(box)[1:1121]
    transcript = join_transcript(
        name, own.public, read(signing), read(opening), read(offer)
    )
    key = join_key(
        Sealing(held).secrets(read(answer)),
        own.secrets(sent),
        transcript,
        read(answer),
        sent,
    )
    return (
        Sealing(held).public == read(offer)
        and unboxed(key, read(box)[1121:]) == read(secret)
    )


FILES = {
    "keys": (
        """The keys that follow from a seed, and from a recovery phrase.
seed: a seed and its sealing key.
phrase: the words with dots for spaces; the seeds of its Ed25519, ML-DSA-65 and
sealing keys; its identity key, its sealing key and the identity's fingerprint.""",
        keys_made,
        keys_checked,
    ),
    "sealed": (
        """Secrets sealed to somebody: the seed of the key it is sealed to, the
purpose, the context, the secret and what was sealed.""",
        sealed_made,
        sealed_checked,
    ),
    "own": (
        """What an account keeps for itself: its seed, the purpose, the context, the
secret and what is kept.""",
        own_made,
        own_checked,
    ),
    "key-material": (
        """An account's key material: its seed, its count, the former seed and all of
it as it is sealed. The phrase is "legal winner thank year wave sausage worth
useful legal winner thank yellow".""",
        material_made,
        material_checked,
    ),
    "account-key-proof": (
        """The proof that ties an account's key to the identity of its recovery
phrase: the identity key, the account's key, the signed bytes and the
signature, which is two.""",
        proof_made,
        proof_checked,
    ),
    "recovery-message": (
        """The bytes a recovery is signed over: the challenge, the device's sealing
key, its signing key and the signed bytes.""",
        recovery_made,
        recovery_checked,
    ),
    "vouch": (
        """What an account's devices know each other by: the account's seed, the
device's signing key, its sealing key and the vouch.""",
        vouch_made,
        vouch_checked,
    ),
    "entry-seal": (
        """The bytes a sealed entry is bound to: the account that owns it, the
entry's id, the version and the bytes. Ciphertext put in another entry's place,
another account's or another version's does not open.""",
        entry_made,
        entry_checked,
    ),
    "share-code": (
        """The digits an owner and the user it first invites reach between them: the
fingerprint of the owner's identity, the opening the owner keeps until the
other's part has arrived, the invited user's fingerprint, their answer, the
commitment that opening makes, and the digits.""",
        share_made,
        share_checked,
    ),
    "join-code": (
        """The digits two devices reach between them: the name of the asking device,
its sealing key, its signing key, the opening it keeps until the account has put
its part in, the account's offer, the commitment that opening makes, and the
digits.""",
        join_made,
        join_checked,
    ),
    "join-sealed": (
        """What crosses a join: the account's seed, the seed of the new device's
sealing key, its name, its signing key, its opening, the account's offer, the
new device's encapsulation to it, the secret and what was sealed.""",
        joined_made,
        joined_checked,
    ),
}


def main(verb, folder):
    for name, (says, made, checked) in FILES.items():
        path = Path(folder) / f"{name}.txt"
        if verb == "make":
            head = [f"# {line}" for line in says.splitlines()]
            head += [
                "#",
                "# One line per case. Bytes are lowercase hexadecimal, and a blank field is a",
                "# single dash.",
            ]
            cases = [" ".join(map(field, case)) for case in made()]
            path.write_text("\n".join(head + cases) + "\n")
        cases = [
            line.split(" ")
            for line in path.read_text().splitlines()
            if line and not line.startswith("#")
        ]
        assert cases, f"{name}: no cases"
        for number, case in enumerate(cases):
            assert checked(*case), f"{name}: case {number} is not what SPEC.md says"
        print(f"{name}: {len(cases)} cases")


main(*sys.argv[1:])
