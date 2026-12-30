# OwnSecret

A password manager whose server you run yourself. The apps seal every entry on
the device, so the server keeps only what it cannot read. There is no master
password: an account is its devices and twelve words of a recovery phrase.

- Entries of any shape: named fields that hold text or an image.
- The same entries on every device of an account, as they change. A new device
  is let in from one that is there, with six digits to compare, or with the
  recovery phrase. One that is lost is cut off, and everything is sealed afresh.
- Sharing an entry with another account on the server, or by a link that opens
  it in a browser for somebody without one, until you take it back.
- User names and passwords filled in by the system itself, in apps and on sites,
  on iOS, Android and macOS.
- One-time codes, from a secret or a picture of a QR code.
- Earlier versions of an entry, and deleted ones for 30 days, to bring back.
- Import from KeePass (`.kdbx` and `.kdb`), and an encrypted export.

It is young, and nobody but its authors has looked its security over. What it
protects, and what it does not, is written down below without rounding up.

## Running a server

The server is one program with one SQLite file. On NixOS:

```nix
{
  inputs.ownsecret.url = "github:purplenoodlesoop/ownsecret";

  # In the configuration of the host:
  imports = [ ownsecret.nixosModules.default ];

  services.ownsecret = {
    enable = true;
    registration = {
      mode = "listed";
      allowedAddresses = [ "someone@example.org" ];
    };
  };
}
```

It listens on `127.0.0.1:8443` without TLS, which the apps insist on, so
something in front of it has to have a certificate and pass gRPC on. The
option `services.ownsecret.host` documents that whole for nginx.

Elsewhere, on Linux or macOS with [Nix](https://nixos.org):

```sh
nix run github:purplenoodlesoop/ownsecret#ownsecret-server -- serve \
  --database ./ownsecret.db --allow-address someone@example.org \
  --page "$(nix build --no-link --print-out-paths github:purplenoodlesoop/ownsecret#ownsecret-web)"
```

`--help` says the rest. `ownsecret-server accounts --database FILE list` and
`remove ADDRESS` show and remove accounts; on NixOS that is
`ownsecret-accounts`.

A server has one address, which every device uses and every link carries. For it
to work at home as well as away, let the DNS of your own network answer its name
with the private address and the public DNS answer the same name with the public
one. That is called split DNS, and one certificate fits both.

### The database

The server opens its file, checks that every table fits and only then listens,
so nobody is answered before the database is in place.

A device erases itself only when the server says that it was removed: cut off,
signed out, or gone with its account. A server whose database is empty or older
than the device says that it does not know it, and the device keeps what it
has. To move a server, stop the old one, copy its file and the one beside it
that ends in `-wal`, if there is one, and start the new one with
`--existing-database` (`services.ownsecret.createDatabase = false`): it does not
start without the file, instead of making an empty one.

## The apps

Ready to download:

- [for a Mac](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret-macos.zip),
  notarized by Apple
- [for Android](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret.apk),
  an APK to install by hand

Both then bring newer versions by themselves, a Mac from macOS 26 on. For the
web version open the server's own address in a browser with passkeys.

The others are built from here, as those two can be:

- `nix run .#macos-app` on a Mac prints the path of the app, which is not signed
  for anybody. With `--signed`, for the team in `OWNSECRET_APPLE_TEAM`, it can
  fill in passwords too.
- `nix run .#ios-archive` on a Mac archives the app for iOS 15 and later and
  exports it for TestFlight, signed for the team in `OWNSECRET_APPLE_TEAM`; with
  `--unsigned` it only archives.
- `nix run .#desktop` runs it on a Linux desktop.

The web version loads nothing from anywhere but the server. That has the Noto
fonts too, in small files of which a browser fetches one when a text needs it,
for emoji, Chinese, Japanese, Korean and the like. It imports KeePass files in
Chrome, Edge and Firefox, and not in Safari or on an iPhone.

## What the server can and cannot read

Entry contents are the whole of what is protected: an entry's name, its field
keys and its field values leave the device sealed, and the key that opens them
is sealed in turn to a key only a device of the account or its recovery phrase
holds.

Sharing does not take the server at its word for the recipient's key. An
account's key is sealed to only where the identity its recovery phrase derives
has signed it, and an owner's first invitation to a user shows both of them
six digits that neither side can put its own part into after seeing the
other's. A server that answered with a key of its own in place of either
side's leaves the two screens showing different digits, and comparing them by
some channel other than the app is how two users catch it. The digits are only
shown: nothing asks either user to confirm a match, and the invitation goes on
whether or not anyone compares them. Once they have been shown, each account
remembers the other's identity, and every later invitation between the two is
sealed only to a key that identity has signed; one whose key has changed since
is refused. Shares made before the digits existed are left as they were.

An owner can also make links to an entry, from the same list that shows who
it is shared with. A link opens that entry, to read, in the web version for
whoever holds it, with no account and nothing signed in, until the owner
revokes it or the entry is gone. Revoking a link mints the entry's key afresh
for the accounts and links that remain, as revoking a share does, and takes
back nothing its holder has already read.

Keys are sealed with X25519 and ML-KEM-768 together, and an account's identity
signs with Ed25519 and ML-DSA-65 together, so a copy of the database made today
does not wait for a quantum computer to be read. An account made before that
moves when its twelve words are given once. Backups of the database from before
the move stay as readable as they were: delete them once every account has
moved. `SPEC.md` has every format byte by byte.

The web version is the one place the server is taken at its word: it trusts
the server for the page it serves. The page a browser runs comes from the
server's own address, so a server serving a page of its own reads whatever a
browser opens with it: an account's entries in a signed-in browser, and an
entry whose link is opened in one.

The server sees how many entries an account has and when each of them changes,
which accounts an entry is shared with, and the addresses of the accounts it
holds. It can withhold anything it holds from anyone.

It keeps the last ten earlier versions of an entry, and a deleted entry for 30
days, so that their owner can bring them back. They are sealed as entries are,
under keys that nobody an entry is shared with ever gets, and the server sees
how many there are and when they were kept.

## What a device's own platform does for the keys it keeps

A device keeps its own key and the account's key material in the store its
platform gives it, and asks that store to hold them behind the device's own
credential wherever the store can be asked for that. The platforms do not
answer equally -- and Android does not answer the same way across its own
releases -- so what someone who has the machine can do with it differs
accordingly.

| | |
|---|---|
| iOS | The keychain item is written behind the biometric as currently enrolled, or the passcode. The keychain refuses to hand it over until one of them has been given, whoever is asking, and the key it is encrypted under never leaves the device's hardware. Enrolling a biometric afresh closes the biometric half of that: the passcode still opens the item, so the phone keeps its account. A phone with neither a biometric nor a passcode has nothing to hold the item behind, and there it is written with none. |
| Android, from 11 | The keystore key that encrypts what is kept is generated to require the device's own credential -- a strong biometric or the device's own passcode, pattern or PIN, either of them -- before the keystore will use it, whoever is asking, and backed by hardware where the device has it. The key itself never leaves the keystore. Because the passcode may give that credential too, the keystore ties the key to the device's credential itself rather than to the biometrics as currently enrolled: enrolling a biometric afresh leaves the key where it was, and the phone keeps its account. Removing the lock screen drops that key for good: a credential set up again from nothing is a new one, and what the dropped key encrypted stays closed -- which is an account the device no longer holds. A device with no credential at all gets that key without the requirement. |
| Android, before 11 | Nothing holds what is kept behind the credential. Such a keystore can be asked for a key that requires the credential, but nothing can then authorise it with a passcode, pattern or PIN -- only with a biometric, and before Android 9 not even that -- so a phone whose credential is a passcode could never read its own keys again. What is kept is written under the key the keystore needs no credential to use, as it has been since before any of this: the key never leaves the keystore, and the app's own asking for the credential is all that stands in front of what it encrypts. |
| macOS | The login keychain, which holds the item only as well as that keychain is held: anyone at an unlocked Mac whose login keychain is unlocked can read it, and the app's own asking for the credential is all that stands in front of it. Holding an item behind the credential on macOS needs the data protection keychain, which needs an entitlement, a provisioning profile and so an Apple account -- and building the app needs none of those, which is the trade this makes. |
| Linux | The desktop's own secret service through libsecret, in its default collection, which holds the item only as well as that collection is held -- usually unlocked with the login session, so anyone at an unlocked desktop can read it. There is no per-item credential to ask for. |
| Web browser | The browser's own storage for the server's address, which enforces nothing: any script the page runs reads it. What it holds is sealed to a key of the browser's own, and the seed of that key is wrapped under a secret the browser's passkey gives back -- through the WebAuthn PRF extension, once the passkey has verified whoever is at the browser -- and under nothing else, so what the storage holds opens nothing without the passkey. How that verification is held is the passkey's own: a platform authenticator, a phone or a security key. A passkey that is gone leaves what is kept unreadable. What none of this guards against is the page itself, which is the server's: a server serving a page of its own is handed the keys as the passkey releases them. A browser whose passkeys cannot give that secret back keeps no account at all. |

So on an iPhone and on an Android of 11 or later what a device keeps is behind
the credential in hardware; on an older Android and on the two desktops it is
behind the session the machine is already in; and a browser gives less than
any of them, since the page that asks for the passkey is the server's own.

A launch asks for the credential once, and which side asks follows from the
table. Where the store holds the keys behind the credential it asks for that
credential itself, as it hands them back, and the app puts no asking of its
own in front of it: one unlocking, one prompt, and the keys arrive with it.
Where the table says nothing holds the keys behind the credential, the app
asks for it itself on every platform that offers one -- and there that asking
is the app's own, with nothing enforcing it beneath.

## What a device's own platform withholds from a capture

An entry's value is masked until its field is being edited, but nothing the
app draws is its own to keep once the platform photographs the screen. The
app asks each platform to withhold its windows from that, wherever the
platform offers to -- over the whole window, so it covers every screen of the
app and not only the ones showing a value. Here too the platforms differ, and
three of them offer nothing at all.

| | screenshot | screen recording | the picture of the app among what is running |
|---|---|---|---|
| Android | withheld | withheld | withheld |
| iOS | not withheld | not withheld | withheld |
| macOS | not withheld | not withheld | there is none |
| Linux | not withheld | not withheld | there is none |
| Web browser | not withheld | not withheld | not withheld |

Android's window carries `FLAG_SECURE`, which is one flag for all three: the
system refuses a screenshot of the window, a recording holds nothing of it,
and the overview shows it blank.

iOS takes its picture of the app from the app's own windows as the app goes
to the background, and Apple's own guidance for keeping something out of that
picture is to change what the windows show before it is taken -- which is what
the app does, covering them until it is in front of the user again. There is
no equivalent for a screenshot or a recording: Apple states that no public API
prevents screen capture, and the app claims nothing it cannot do.

macOS says the same thing and has nothing left over. A window used to be able
to refuse to be read by another process, and that no longer reaches the
system's own capture, so a Mac screenshot and a Mac recording hold whatever is
on the screen. Linux offers a window no say in it either. Neither desktop
keeps a picture of an application to show it among what is running.

A browser withholds nothing from any of them. A page has no say in what the
browser, or the system beneath it, captures of it: a screenshot, a recording
and the picture of the tab among what is open all hold what the page showed,
and the web version asks for nothing it cannot have.

## Filling in passwords

On iOS, Android and macOS the app can be the system's own provider of
passwords, once it is turned on in the system's settings; the app's Filling in
screen leads there. What is offered where, and what a provider may see, is in
[SPEC.md](SPEC.md) under Filling in. In short: an entry is offered on the site
its `website` field names -- by registrable domain, over https only -- or on
that one host alone where the field's key is `exact website`; in an app the
system itself has proven to belong to that site; and in any other app, or on
Android on a site that no entry names, only once its user has picked the entry
for it.

| | |
|---|---|
| What is kept | A second copy on the device of each entry that holds a password -- its name, user name, password and hosts, and no other field -- sealed under a key minted for that one writing. The provider reads that copy, never the account: it is given no key of the account's and makes no call to the server. |
| iOS, from 17 | The copy's key is a keychain item behind the biometric as currently enrolled, or the passcode, and is asked for at each filling in. For the suggestions above the keyboard iOS is told each entry's domain and user name, which it keeps in a list of its own and shows without unlocking anything. Saving a new password is from 26.2. |
| Android, from 11 | The copy's key lies in the keystore and is good for one use after a strong biometric or the device's own passcode, pattern or PIN. Android is told nothing: a form gets the same one offer whether anything matches or not. Credential Manager asks the same provider from 14. Chrome asks it once "Autofill using another service" is on in Chrome's own settings, and Sickle always. |
| macOS, from 14 | As on iOS, but only in a bundle signed for an Apple account: `OWNSECRET_APPLE_TEAM=<team> nix run .#macos-app -- --signed`. The bundle built without an account has no provider. Safari and apps that use the system's own password fields ask it. From macOS 26 so does [Sickle](https://github.com/purplenoodlesoop/sickle), once OwnSecret is allowed there under Sickle > Password Apps; other browsers do not. macOS lets no provider save. |

A device that has been cut off keeps its copy until the app on it next reaches
the server. A change made on another device is filled in once the app here has
been opened and read it.

## Working on it

`SPEC.md` says what the product is and when it is done.

| | |
|---|---|
| `proto/` | the contract, single source of truth for every language |
| `backend/` | the server, in [Kelp](https://github.com/purplenoodlesoop/kelp) |
| `mobile/` | the Flutter app |
| `nix/` | the parts it consists of, which [core-flake](https://github.com/purplenoodlesoop/core-flake) makes the packages, checks and tasks of |
| `mobile/apple/` | the provider of passwords iOS and macOS share, in Swift |
| `vectors/` | what every language is held to alike, one file per kind, and NIST's cases |
| `mobile/lattice/` | how the app reaches ML-KEM and ML-DSA on each platform |
| `website/` | the site and its docs, as static files: `nix build .#website` |
| `UNEXERCISED.md` | the claims no check here reaches, left to a device |

`nix run .#generate` writes everything that is generated into the tree. The
app's side of the contract goes into a gitignored `gen/` directory, so that
editors can see it. The server's, `backend/Ownsecret/`, is committed like the
icons, the workflow and what the Dart generators write (freezed,
json_serializable, auto_route). A check fails when the server's, the icons or the
workflow are not as they are made.

Every operation is a task. `nix flake show` lists them; a few of the ones
reached for most:

```sh
nix flake check          # everything the gate runs
nix fmt                  # format Nix, Kelp and the contract
nix run .#generate       # write the generated files into the tree
nix run .#ownsecret-server -- serve --database /tmp/ownsecret.db --open-registration
nix run .#desktop        # on Linux: the app
nix run .#apk            # prints the path of the Android APK to install by hand
nix run .#macos-app      # on a Mac: prints the path of the .app bundle to open
nix run .#fill-apple     # on a Mac: tests the Swift part of filling in
nix run .#ios-archive    # on a Mac: archives the iOS app
```

`nix flake check` is the gate, and CI runs the same checks, in parts. The APK is
built on x86_64 Linux, so elsewhere Nix needs such a machine as a builder.

GitHub's own machines run the same on every push to main and every pull
request, and hold no key of anybody's. So no workflow makes the APK that is
published: whoever holds the signing key does, on x86_64 Linux, from the commit
that is checked out and pushed:

```sh
SIGNING=/directory/with/keystore.jks/and/password \
  GH_TOKEN="$(gh auth token)" nix run .#latest
```

With `-- files FOLDER` it only signs the APK and puts it there.

On Android and on a Mac the app then updates itself, with
[molt](https://github.com/purplenoodlesoop/molt), from what two keys sign that
are on one Mac and nowhere else. An open app hears of a new version from a push
service the moment that it is published. A build has the time of its commit as
its number, so that a version of a newer commit is newer. After
`nix run .#latest`, on that Mac and with the same commit checked out:

```sh
nix run .#macos-release    # lets Apple notarize the app; leave it out for Android alone
nix run .#publish-update   # with the keys in MOLT_KEYS, or ~/.config/molt/keys
```

`publish-update` may be run again at any time, and with a folder that holds
`ownsecret.apk` it only writes there and tells nobody. If you build the app for
yourself, make keys with
`nix run github:purplenoodlesoop/molt#molt -- keys DIRECTORY` and put the line it
prints into `mobile/android/app/src/main/AndroidManifest.xml` and
`mobile/macos/Runner/Info.plist`, and your addresses, or none, into
`nix/update-feed.nix`; otherwise our versions replace yours.

Nothing here needs an account: `nix run .#builds-without-account` evaluates the
server, the APK and the macOS bundle in an empty store with no credentials.

The server alone is checked faster, and one of its test modules faster still:

```sh
nix build -L .#check
nix build -L .#test.EntriesTests
```

The web version is built as `index.html`, `build.json` and a few files that
never change, beside one folder that is named for the content of all the rest.
The server tells browsers to keep what is in that folder and to ask for the
others each time, so a new version is there from the next visit on.

### Changing the contract

`proto/ownsecret/v1/` is the contract. After editing it:

```sh
nix fmt
nix run .#generate
nix run .#proto-baseline   # only when the break is meant
```

`buf breaking` is checked against `buf.baseline.binpb`, a committed image: the
gate is handed a source tree and no repository, so there is no git ref to
compare against. Rewriting that image is how a break is declared deliberate.

### Changing the Dart dependencies

`mobile/pubspec.lock.json` and `mobile/android/deps.json`, which has what Gradle
fetches, are what the build reads, since it has no network. After editing
`pubspec.yaml` or the Gradle files, on x86_64 Linux:

```sh
nix run .#deps -- app
```

### The KeePass databases the import tests read

`mobile/test/keepass/` holds three real databases — a KDBX 4 with Argon2, a
KDBX 3.1 and a KeePass 1 `.kdb` — every one of them opened by `open sesame`
and written by a real KeePass implementation rather than by this repository.
Nothing needs them rewritten, but if something ever does:

```sh
nix run .#keepass-fixtures
```

## Licence

MIT, see `LICENSE`. The typeface in `mobile/fonts/`, Rubik, is under the SIL
Open Font License, which lies beside it and goes with the app.
