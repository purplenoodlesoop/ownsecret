---
title: What is protected
section: Your server
order: 7
---

# What is protected, and what isn’t

OwnSecret is young, and nobody but its authors has looked over its security. This page says what it’s built to do, and the [specification](https://github.com/purplenoodlesoop/ownsecret/blob/main/SPEC.md) gives every format byte by byte.

## What the server can’t read

An entry’s name, the names of its fields and what is in them leave your device sealed. The key that opens an entry is sealed too, for the devices on your account and for your twelve words, which never go to the server.

An entry is tied to its place and its owner. If a server replaced one entry with another, or put one into somebody else’s account, it wouldn’t open.

## What the server knows

- The email address of each account
- Your devices’ names, their public keys and when each joined
- How many entries you have, how large each is and when it changes
- How many earlier versions and deleted entries there are, and when they were kept
- Who an entry is shared with, and which links lead to it
- When your devices connect, as every server knows

## What the server can do

It can hold back what it keeps, your newest changes included, or lose it. It can’t add a device to your account in secret, or put its own key in place of somebody else’s, as long as you compare the six digits when the app shows them.

## The web version is the exception

A page in a browser comes from the server each time, so a server that somebody has taken over can send a page of its own that reads whatever you open with it: the entries of an account signed in there, and any entry opened by a link. The apps get no code from the server.

If the server is run by somebody you wouldn’t show your passwords to, use the apps.

## How things are sealed

| What                                        | With                                            |
| ------------------------------------------- | ----------------------------------------------- |
| Entries                                     | XChaCha20-Poly1305, each under a key of its own |
| Keys for a device, an account or your words | X25519 and ML-KEM-768 together                  |
| Who an account is                           | Ed25519 and ML-DSA-65 together                  |
| The twelve words                            | 132 random bits                                 |

ML-KEM and ML-DSA are made to withstand quantum computers, and they’re used alongside the older two so that somebody who copies the database today would have to break both kinds later. The proof a device sends with each call uses Ed25519 alone. It counts once, and only for five minutes.

An account from an early version moves to these keys once you enter its twelve words.

## What a device keeps

Your device keeps its keys in the store built into its system, and each system handles that differently.

| System                         | What holds the keys                                                                     |
| ------------------------------ | --------------------------------------------------------------------------------------- |
| iPhone and Android 11 or later | They open only with your face, finger or passcode, and the system itself enforces that  |
| Older Android                  | The system’s store, with only the app checking that it’s you                            |
| Mac and Linux                  | Your login keychain, so somebody at your unlocked computer can get at them              |
| Browser                        | They’re wrapped under your passkey, and the page that asks for it comes from the server |

A phone with no lock has nothing to keep the keys behind.

On Android, the app’s window stays out of screenshots, recordings and the list of open apps. An iPhone hides it only in that list, and the other systems give an app no way to do that.

## New versions

On Android and the Mac, a new version is installed only when two keys have signed it, Ed25519 and ML-DSA-65. The server that holds your entries has no part in that.
