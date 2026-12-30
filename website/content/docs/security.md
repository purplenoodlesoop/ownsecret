---
title: What is protected
section: Your server
order: 7
---

# What is protected, and what isn’t

OwnSecret is young, and nobody but its authors has looked its security over. This page says what it’s built to do. The [specification](https://github.com/purplenoodlesoop/ownsecret/blob/main/SPEC.md) has every format byte by byte.

## What the server can’t read

An entry’s name, the names of its fields and what is in them leave your device sealed. The key that opens an entry is sealed too, for the devices of your account and for your twelve words. The words themselves never go to the server.

An entry is tied to its place and its owner. If a server put one in the place of another, or into somebody else’s account, it wouldn’t open.

## What the server knows

- The email address of each account
- What your devices call themselves, their public keys and when each joined
- How many entries you have, how large each is and when it changes
- How many earlier versions and deleted entries there are, and when they were kept
- Whom an entry is shared with, and which links lead to it
- When your devices call, as every server does

## What the server can do

It can hold back what it keeps, your newest changes included, or lose it. It can’t add a device to your account in secret, or put its own key in place of somebody else’s, as long as you compare the six digits when the app shows them.

## The web version is the exception

A page in a browser comes from the server each time. So a server that somebody has taken over can send a page of its own, and that page reads whatever you open with it: the entries of an account signed in there, and an entry opened by a link. The apps have no code from the server.

If the server is run by somebody you wouldn’t show your passwords, use the apps.

## How things are sealed

| What                                        | With                                            |
| ------------------------------------------- | ----------------------------------------------- |
| Entries                                     | XChaCha20-Poly1305, each under a key of its own |
| Keys for a device, an account or your words | X25519 and ML-KEM-768 together                  |
| Who an account is                           | Ed25519 and ML-DSA-65 together                  |
| The twelve words                            | 132 random bits                                 |

ML-KEM and ML-DSA are made to withstand quantum computers. They’re used together with the older two, so somebody who copies the database today would have to break both kinds later. The proof that a device sends with each call is Ed25519 alone. It counts once, and only for five minutes.

An account from an early version moves to these keys when its twelve words are given once.

## What a device keeps

Your device keeps its keys in the store its system has for that, and the systems differ.

| System                      | What holds the keys                                                                           |
| --------------------------- | --------------------------------------------------------------------------------------------- |
| iPhone, and Android from 11 | They open only after your face, a finger or the passcode, and the system itself enforces that |
| Older Android               | The store of the system, with only the app asking for you                                     |
| Mac and Linux               | The keychain of your login, so somebody at your unlocked computer can get at them             |
| Browser                     | They’re wrapped under your passkey, and the page that asks for it is the server’s             |

A phone without any lock has nothing to hold the keys behind.

On Android the app’s window stays out of screenshots, recordings and the list of open apps. An iPhone hides it in that list only, and the other systems offer an app nothing that would do it.

## New versions

On Android and the Mac a new version is installed only when two keys have signed it, Ed25519 and ML-DSA-65. The server that holds your entries has no part in that.
