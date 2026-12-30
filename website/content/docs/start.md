---
title: Getting started
section: Using it
order: 1
---

# Getting started

OwnSecret has two parts. One is the app, where your passwords are, and the other is a server that carries them between your devices without being able to read them. The server is yours or belongs to somebody you know, so before anything else there has to be one. [Running a server](/docs/server) shows how to start it.

## Get the app

- [For a Mac](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret-macos.zip), notarized by Apple. Unzip it and move it to your applications.
- [For Android](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret.apk), an APK to install by hand. Android asks once whether you allow that.
- In a browser, open the address of your server. The browser has to offer passkeys, since a passkey is what unlocks your account there. Please read [what that means for your trust](/docs/security#the-web-version-is-the-exception) first.

Newer versions come by themselves on Android, and on a Mac from macOS 26 on. An iPhone app is on its way. Until then it can be [built from the source](https://github.com/purplenoodlesoop/ownsecret#the-apps), and so can one for a Linux desktop.

## Make an account

Give the app your email address and the address of the server. The email address is only a name: nothing is ever sent to it, and nothing is confirmed by mail. If the server has a list of who may sign up, your address has to be on it.

Then the app shows twelve words. Write them on paper, because they’re shown this once and never again. The app asks for four of them back, and then the account is there.

There’s no master password. On your devices you unlock OwnSecret as you unlock the device, with your face, a finger or its passcode.

## Add another device

Install the app on it, choose to be let in by a device you have, and give the same two addresses. A device of yours that has the app open shows the question together with six digits, and the new one shows six digits too. When they’re the same, let it in.

When no other device is at hand, the twelve words do it as well.

## When a device is lost

Open “You”, then “Your devices”, and cut it off. The app asks for the twelve words, takes the device off the account and seals everything afresh for the ones that remain. The lost one erases itself the next time it reaches the server. Whatever it had read until then, it had read, so change the passwords that matter.
