---
title: Import and export
section: Using it
order: 5
---

# Import and export

Both are under “You”, in “Bring in, take out”.

## From KeePass

OwnSecret reads `.kdbx` and the older `.kdb`. Pick the file and type its master password. The file itself isn’t changed.

Each entry becomes one of yours, with its title as the name and a field for the user name, the password, the address, the notes and every string of your own. Secrets for one-time codes come along and run at once.

Some things don’t come along: groups are flattened, and attachments, the history of entries and expiry dates are left out. Entries in the recycle bin and those that have expired aren’t imported at all. A database that needs more than a password, such as a key file, can’t be opened.

In a browser this works in Chrome, Edge and Firefox. Safari can’t do it.

## An export

The export is one file with everything you own, and it opens with your twelve words. Entries that others share with you aren’t in it, and earlier versions aren’t either.

Importing it adds what’s missing and passes over what is there already, so you can import the same file again when something interrupted it. You can also import a file from another account, with the words of that account.
