---
title: Filling in
section: Using it
order: 2
---

# Filling in

Once you’ve turned it on in the settings of your system, OwnSecret fills in user names and passwords wherever the system asks for them. In the app, “You” and then “Fill in passwords” leads you to the right place.

## Where it works

| From       | Where                                                                                                                     |
| ---------- | ------------------------------------------------------------------------------------------------------------------------- |
| Android 11 | In apps and browsers. Chrome needs “Autofill using another service” turned on in its own settings                         |
| macOS 14   | In Safari and in apps that use the system’s own password fields                                                           |
| macOS 26   | In [Sickle](https://github.com/purplenoodlesoop/sickle) too, once OwnSecret is allowed there under Sickle > Password Apps |
| iOS 17     | In Safari and in apps, when the app for the iPhone is out                                                                 |

Other browsers on a Mac don’t ask the system for passwords, and Linux and the web version have no filling in.

## Where an entry is offered

An entry belongs to the site its website field names. It’s offered on that site and on its subdomains, over https and nowhere else. If you want one single host, name the field `exact website`.

In an app it’s offered when the system itself has proven that the app belongs to the site. In any other app you pick the entry yourself, and OwnSecret says that nothing proves it.

An entry with no website is never offered by itself. The same screen lists those entries and lets you type an address for each.

## What it reads

For filling in, a device keeps a second sealed copy with the name, user name, password and sites of each entry that has a password, and nothing else. The copy opens after your face, a finger or the passcode, once for each filling in. No call goes to the server, so it works without a connection.

On a Mac and an iPhone the system also gets a list of domains and user names, to suggest them before anything is unlocked. It never gets a password that way. Android gets nothing: every form has the same one offer, whether something matches or not.

## Saving a new password

On Android the system offers to save what you typed into a form. The next time you open OwnSecret it shows you what came in, and you keep it or throw it away. A Mac has no such offer for apps like this one.
