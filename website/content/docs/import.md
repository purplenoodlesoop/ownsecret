---
title: Import and export
section: Using it
order: 5
---

# Import and export

Both are under “You”, in “Bring in, take out”.

## From KeePass

OwnSecret reads `.kdbx` and the older `.kdb` files. Pick the file and type its master password; the file itself isn’t changed.

Each entry becomes one of yours, with its title as the name and fields for the user name, the password, the address, the notes and every string of your own. Secrets for one-time codes come along and work straight away.

Groups are flattened, while attachments, the history of entries and expiry dates are left out. Entries in the recycle bin and those that have expired aren’t imported at all. A database that needs more than a password, such as a key file, can’t be opened.

In a browser, this works in Chrome, Edge and Firefox, but not in Safari.

## An export

The export is one file with everything you own, and it opens with your twelve words. Entries that others share with you aren’t included, and neither are earlier versions.

Importing an export adds what’s missing and skips what’s already there, so if something interrupts the process, you can import the same file again. You can also import a file from another account, using that account’s twelve words.
