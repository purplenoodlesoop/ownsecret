---
title: Filling in
section: Using it
order: 2
---

# Filling in

Once you’ve turned it on in your system settings, OwnSecret fills in user names and passwords wherever the system asks for them. In the app, “You” and then “Fill in passwords” takes you to the right place.

## Where it works

| From       | Where                                                                                                                     |
| ---------- | ------------------------------------------------------------------------------------------------------------------------- |
| Android 11 | In apps and browsers. Chrome needs “Autofill using another service” turned on in its own settings                         |
| macOS 14   | In Safari and in apps that use the system’s own password fields                                                           |
| macOS 26   | In [Sickle](https://github.com/purplenoodlesoop/sickle) too, once OwnSecret is allowed there under Sickle > Password Apps |
| iOS 17     | In Safari and in apps, when the app for the iPhone is out                                                                 |

Other browsers on a Mac don’t ask the system for passwords, while Linux and the web version don’t support filling in.

## Where an entry is offered

An entry matches the site named in its website field and is offered on that site and its subdomains, over https and nowhere else. To limit it to a single host, name the field `exact website`.

In an app, an entry is offered when the system itself has proved that the app belongs to the site. In any other app, you pick the entry yourself, and OwnSecret tells you that nothing proves that.

An entry with no website is never offered on its own. The screen behind “Fill in passwords” lists those entries and lets you type an address for each.

## What it reads

For filling in, a device keeps a second sealed copy with the name, user name, password and sites of each entry that has a password, and nothing else. That copy unlocks with your face, fingerprint or passcode, once for each filling in. Because no request goes to the server, it works without a connection.

On a Mac or an iPhone, the system also gets a list of domains and user names so it can suggest them before anything is unlocked. It never gets a password that way. Android gets nothing, so every form shows the same single offer, whether something matches or not.

## Saving a new password

On Android, the system offers to save what you typed into a form. The next time you open OwnSecret, it shows you what came in so you can keep it or throw it away. A Mac doesn’t offer this for apps like OwnSecret.
