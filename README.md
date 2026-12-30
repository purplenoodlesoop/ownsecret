# OwnSecret

OwnSecret is a password manager with a server you run yourself. The apps seal
every entry on the device, so the server keeps only what it cannot read. There
is no master password; an account is its devices and a recovery phrase of twelve
words.

- Entries of any shape, made of named fields that hold text or an image.
- The same entries on every device of an account as they change. A new device is
  let in from an existing one by comparing six digits, or with the recovery
  phrase; a lost device is cut off, sealing everything afresh.
- Sharing an entry with another account on the server, or by a link that opens
  it in a browser for someone without an account, until you take it back.
- User names and passwords filled in by the system itself, in apps and on sites,
  on iOS, Android and macOS.
- One-time codes, from a secret or a picture of a QR code.
- Earlier versions of an entry, along with deleted entries kept for 30 days so
  they can be brought back.
- Import from KeePass (`.kdbx` and `.kdb`), and an encrypted export.

OwnSecret is young, and nobody besides its authors has reviewed its security.
What it protects, and what it does not, is set out below without rounding up.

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

It listens on `127.0.0.1:8443` without TLS. Because the apps require TLS, put
something in front of it that holds a certificate and forwards gRPC. The
`services.ownsecret.host` option documents that full setup for nginx.

Elsewhere, on Linux or macOS with [Nix](https://nixos.org):

```sh
nix run github:purplenoodlesoop/ownsecret#ownsecret-server -- serve \
  --database ./ownsecret.db --allow-address someone@example.org \
  --page "$(nix build --no-link --print-out-paths github:purplenoodlesoop/ownsecret#ownsecret-web)"
```

`--help` lists the remaining options. To show or remove accounts, run
`ownsecret-server accounts --database FILE list` or `remove ADDRESS`; on NixOS
the command is `ownsecret-accounts`.

A server has one address, which every device uses and every link carries. To
make it reachable both at home and away, have your own network's DNS answer that
name with the private address while public DNS answers the same name with the
public address. This is split DNS, and one certificate fits both.

### The database

The server opens its database file, checks that every table fits and only then
starts listening, so nobody is answered before the database is in place.

A device erases itself only when the server says it was removed: cut off, signed
out or gone with its account. If the server's database is empty or older than
the device, the server reports that it does not recognise the device, and the
device keeps what it has. To move a server, stop the old one, copy its database
file along with the `-wal` file beside it if there is one, and start the new
server with `--existing-database` (`services.ownsecret.createDatabase = false`).
With that set, it refuses to start without the file instead of making an empty
one.

## The apps

Ready to download:

- [for a Mac](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret-macos.zip),
  notarised by Apple
- [for Android](https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/ownsecret.apk),
  an APK to install by hand

Both apps update themselves afterwards, on a Mac from macOS 26 on. For the web
version, open the server's own address in a browser that supports passkeys.

The other apps are built from this repository, as those two can be:

- `nix run .#macos-app` on a Mac prints the path of the app, which is not signed
  for anybody. With `--signed`, it is signed for the team in
  `OWNSECRET_APPLE_TEAM` and can fill in passwords too.
- `nix run .#ios-archive` on a Mac archives the app for iOS 15 and later and
  exports it for TestFlight, signed for the team in `OWNSECRET_APPLE_TEAM`; with
  `--unsigned` it only archives.
- `nix run .#desktop` runs the app on a Linux desktop.

The web version loads nothing from anywhere except the server. The server also
holds the Noto fonts in small files, so a browser fetches one only when a text
needs it, such as emoji, Chinese, Japanese, Korean and the like. The web version
imports KeePass files in Chrome, Edge and Firefox, and not in Safari or on an
iPhone.

## What the server can and cannot read

Entry contents are the whole of what is protected: an entry's name, its field
keys and its field values leave the device sealed, and the key that opens them
is sealed in turn to a key held only by a device of the account or by its
recovery phrase.

Sharing does not take the server at its word for the recipient's key. An
account's key is sealed to only if it has been signed by the identity derived
from its recovery phrase. On an owner's first invitation to another user, both
screens show six digits formed so that neither side can choose its part after
seeing the other's. If the server substitutes a key of its own for either
side's, the two screens show different digits, which the two users catch by
comparing them outside the app. The digits are only shown; nothing asks either
user to confirm a match, and the invitation goes on whether or not anyone
compares them. Once they have been shown, each account remembers the other's
identity, and every later invitation between the two is sealed only to a key
that identity has signed. If that user's key has changed since, the invitation
is refused until the owner chooses to remember that user anew through new
digits. Shares made before the six digits existed are left as they were.

An owner can also make links to an entry from the same list that shows who it is
shared with. A link opens that entry for reading in the web version for whoever
holds it, with no account and nothing signed in, until the owner revokes it or
the entry is gone. Just like revoking a share, revoking a link mints the entry's
key afresh for the accounts and links that remain, and takes back nothing its
holder has already read.

Keys are sealed with X25519 and ML-KEM-768 together, and an account's identity
signs with Ed25519 and ML-DSA-65 together, so a copy of the database made today
is not left waiting for a quantum computer to read it. An account created before
that change moves over when its twelve words are entered once. Database backups
from before the move stay as readable as they were, so delete them once every
account has moved. `SPEC.md` documents every format byte by byte.

The web version is the one place where the server is taken at its word, because
the browser trusts it for the page it serves. Since that page comes from the
server's own address, a server serving a page of its own reads whatever a
browser opens with it: an account's entries in a signed-in browser, and any
entry whose link is opened in one.

The server sees the addresses of the accounts it holds, how many entries each
account has, when each entry changes and which accounts an entry is shared with.
It can withhold anything it holds from anyone.

The server keeps the last ten earlier versions of an entry, along with deleted
entries for 30 days, so their owner can bring them back. They are sealed just as
entries are, under keys that nobody an entry is shared with ever gets, while the
server sees how many there are and when they were kept.

## What a device's own platform does for the keys it keeps

A device keeps its own key and the account's key material in the store its
platform provides, asking that store to hold them behind the device's own
credential wherever the store allows it. The platforms do not behave equally,
and Android itself differs across releases, so what someone who has the machine
can do with it varies accordingly.

| | |
|---|---|
| iOS | The keychain item is stored behind the currently enrolled biometric or the passcode. Regardless of who is asking, the keychain refuses to hand it over until one of them has been given, and the key it is encrypted under never leaves the device's hardware. Enrolling a biometric afresh closes the biometric half, while the passcode still opens the item, so the phone keeps its account. A phone with neither a biometric nor a passcode has nothing to hold the item behind, so the item is stored without one. |
| Android, from 11 | The keystore key that encrypts what is kept is generated to require the device's own credential (either a strong biometric or the device's passcode, pattern or PIN) before the keystore will use it, whoever is asking, and it is backed by hardware where the device has it. The key itself never leaves the keystore. Because the passcode can give that credential too, the keystore ties the key to the device's credential rather than to the currently enrolled biometrics, so enrolling a biometric afresh leaves the key intact and the phone keeps its account. Removing the lock screen drops that key for good: setting up a credential again from nothing creates a new one, and what the dropped key encrypted stays closed, so the device no longer holds that account. A device with no credential at all gets that key without the requirement. |
| Android, before 11 | Nothing holds what is kept behind the credential. On these releases the keystore can be asked for a key that requires the credential, yet nothing can authorise it with a passcode, pattern or PIN (only with a biometric, and before Android 9 not even that), so a phone whose credential is a passcode could never read its own keys again. Instead, what is kept is written under a key the keystore needs no credential to use, as it has been all along: the key never leaves the keystore, and the app's own prompt for the credential is all that stands in front of what it encrypts. |
| macOS | The login keychain holds the item only as tightly as that keychain itself is held: anyone at an unlocked Mac whose login keychain is unlocked can read it, and the app's own prompt for the credential is all that stands in front of it. Holding an item behind the credential on macOS requires the data protection keychain, which in turn requires an entitlement, a provisioning profile and therefore an Apple account. Building the app needs none of those, which is the trade this makes. |
| Linux | The desktop's secret service through libsecret, in its default collection, holds the item only as tightly as that collection is held. It is usually unlocked with the login session, so anyone at an unlocked desktop can read it, and there is no per-item credential to ask for. |
| Web browser | The browser's storage for the server's address enforces nothing, so any script the page runs can read it. What it holds is sealed to a key of the browser's own, whose seed is wrapped under a secret returned by the browser's passkey through the WebAuthn PRF extension once the passkey has verified whoever is at the browser, and under nothing else. Without the passkey, what is in storage opens nothing. How that verification is held depends on the passkey itself: a platform authenticator, a phone or a security key. If the passkey is gone, what is kept becomes unreadable. None of this guards against the page itself, which comes from the server: a server serving a page of its own is handed the keys as the passkey releases them. A browser whose passkeys cannot return that secret keeps no account at all. |

On an iPhone and on Android 11 or later, then, what a device keeps sits behind
the credential in hardware; on older Android and on the two desktops it sits
behind the session the machine is already in; and a browser gives less than any
of them, since the page that asks for the passkey comes from the server.

Launching the app asks for the credential once, and which side prompts follows
from the table. Where the store holds the keys behind the credential, the store
itself asks for it when handing them back and the app adds no prompt of its own:
one unlocking, one prompt, and the keys arrive with it. Where the table says
nothing holds the keys behind the credential, the app asks for it itself on
every platform that offers one, though that prompt is only the app's own, with
nothing beneath enforcing it.

## What a device's own platform withholds from a capture

An entry's value is masked until its field is being edited, yet nothing the app
draws is its own to keep once the platform photographs the screen. Wherever a
platform offers to withhold windows from capture, the app asks it to do so
across the whole window, covering every screen of the app rather than only the
ones showing a value. Here too the platforms differ, and three of them offer
nothing at all.

| | screenshot | screen recording | the picture of the app among what is running |
|---|---|---|---|
| Android | withheld | withheld | withheld |
| iOS | not withheld | not withheld | withheld |
| macOS | not withheld | not withheld | there is none |
| Linux | not withheld | not withheld | there is none |
| Web browser | not withheld | not withheld | not withheld |

Android's window carries `FLAG_SECURE`, a single flag that covers all three: the
system refuses screenshots of the window, a recording shows nothing of it and
the overview shows it blank.

iOS takes its picture of the app from the app's windows as the app moves to the
background, and Apple's guidance for keeping something out of that picture is to
change what the windows show before it is taken. The app does that by covering
them until it is back in front of the user. There is no equivalent for a
screenshot or a recording: Apple states that no public API prevents screen
capture, and the app claims nothing it cannot do.

macOS takes the same line and offers nothing in addition. A window used to be
able to refuse to be read by another process, yet that no longer blocks the
system's own capture, so a Mac screenshot and a Mac recording show whatever is
on the screen. Linux gives a window no say in it either. Neither desktop keeps a
picture of an application to show it among what is running.

A browser withholds nothing from any of the three. A page has no say in what the
browser, or the system beneath it, captures of it, so a screenshot, a recording
and the picture of the tab among open tabs all hold whatever the page showed,
and the web version asks for nothing it cannot have.

## Filling in passwords

On iOS, Android and macOS, the app can act as the system's password provider
once it is turned on in the system settings, which the app's Filling in screen
leads to. What is offered where, and what a provider may see, is in
[SPEC.md](SPEC.md) under Filling in. In short, an entry is offered on the site
named in its `website` field (by registrable domain, over https only) or on that
host alone when the field's key is `exact website`; in an app the system itself
has proven to belong to that site; and in any other app, or on Android on a site
that no entry names, only once the user has picked the entry for it.

| | |
|---|---|
| What is kept | A second copy on the device of each entry that holds a password (its name, user name, password and hosts, with no other field), sealed under a key minted for that one write. The provider reads that copy and never the account: it is given no key of the account's and makes no calls to the server. |
| iOS, from 17 | The copy's key is a keychain item behind the currently enrolled biometric or the passcode, and is asked for on each filling in. For the suggestions above the keyboard, iOS is told each entry's domain and user name, which it keeps in a list of its own and shows without unlocking anything. Saving a new password works from iOS 26.2. |
| Android, from 11 | The copy's key lies in the keystore and is good for one use after a strong biometric or the device's passcode, pattern or PIN. Android is told nothing: a form gets the same single offer whether anything matches or not. Credential Manager asks the same provider from Android 14. Chrome asks it once "Autofill using another service" is turned on in Chrome's settings, and Sickle always does. |
| macOS, from 14 | As on iOS, but only in a bundle signed for an Apple account (`OWNSECRET_APPLE_TEAM=<team> nix run .#macos-app -- --signed`), since the bundle built without an account has no provider. Safari and apps that use the system's password fields ask it. From macOS 26 so does [Sickle](https://github.com/purplenoodlesoop/sickle), once OwnSecret is allowed under Sickle > Password Apps; other browsers do not. macOS lets no provider save passwords. |

A device that has been cut off keeps its copy until the app on it next reaches
the server. A change made on another device is filled in once the app on this
device has been opened and has read it.

## Working on it

`SPEC.md` says what the product is and when it is done.

| | |
|---|---|
| `proto/` | the contract, single source of truth for every language |
| `backend/` | the server, in [Kelp](https://github.com/purplenoodlesoop/kelp) |
| `mobile/` | the Flutter app |
| `nix/` | the parts from which [core-flake](https://github.com/purplenoodlesoop/core-flake) builds the packages, checks and tasks |
| `mobile/apple/` | the password provider shared by iOS and macOS, in Swift |
| `vectors/` | test vectors that every language is held to alike, one file per kind, along with NIST's cases |
| `mobile/lattice/` | how the app reaches ML-KEM and ML-DSA on each platform |
| `website/` | the site and its docs, built as static files with `nix build .#website` |
| `UNEXERCISED.md` | the claims no check here reaches, left to a device |

`nix run .#generate` writes every generated file into the tree. The app's side
of the contract goes into a gitignored `gen/` directory so editors can see it,
while the server's (`backend/Ownsecret/`) is committed alongside the icons, the
workflow and what the Dart generators write (freezed, json_serializable,
auto_route). A check fails when the server's generated files, the icons or the
workflow drift from what is generated.

Every operation is a task. `nix flake show` lists all of them; the ones used
most often are:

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

`nix flake check` is the gate, and CI runs the same checks in parts. The APK is
built on x86_64 Linux, so on any other machine Nix needs an x86_64 Linux
builder.

GitHub's own machines run the same checks on every push to main and every pull
request, and hold nobody's keys. No workflow builds the published APK; instead,
whoever holds the signing key builds it on x86_64 Linux from the checked-out,
pushed commit:

```sh
SIGNING=/directory/with/keystore.jks/and/password \
  GH_TOKEN="$(gh auth token)" nix run .#latest
```

With `-- files FOLDER`, it only signs the APK and puts it there.

On Android and macOS, the app updates itself with
[molt](https://github.com/purplenoodlesoop/molt) from updates signed by two keys
kept on one Mac and nowhere else. An open app hears of a new version from a push
service the moment it is published. A build has the time of its commit as its
number, so a version from a newer commit is newer. After
`nix run .#latest`, on that Mac with the same commit checked out:

```sh
nix run .#macos-release    # lets Apple notarize the app; leave it out for Android alone
nix run .#publish-update   # with the keys in MOLT_KEYS, or ~/.config/molt/keys
```

`publish-update` can be run again at any time, and when given a folder holding
`ownsecret.apk` it only writes there and tells nobody. If you build the app
yourself, make keys with
`nix run github:purplenoodlesoop/molt#molt -- keys DIRECTORY` and put the line
it prints into `mobile/android/app/src/main/AndroidManifest.xml` and
`mobile/macos/Runner/Info.plist`, along with your own addresses (or none) in
`nix/update-feed.nix`; otherwise the published versions replace yours.

Nothing here requires an account: `nix run .#builds-without-account` evaluates
the server, the APK and the macOS bundle in an empty store with no credentials.

Checking the server alone is faster, and running one of its test modules is
faster still:

```sh
nix build -L .#check
nix build -L .#test.EntriesTests
```

The web version is built as `index.html`, `build.json` and a few unchanging
files alongside one folder named after the content of all the rest. The server
tells browsers to cache what is in that folder and request the other files each
time, so a new version is there on the next visit.

### Changing the contract

`proto/ownsecret/v1/` is the contract. After editing it:

```sh
nix fmt
nix run .#generate
nix run .#proto-baseline   # only when the break is meant
```

`buf breaking` checks against `buf.baseline.binpb`, a committed image, because
the gate receives only a source tree without a repository and therefore has no
git ref to compare against. Rewriting that image marks a break as deliberate.

### Changing the Dart dependencies

Because the build has no network access, it reads `mobile/pubspec.lock.json`
along with `mobile/android/deps.json` for what Gradle fetches. After editing
`pubspec.yaml` or the Gradle files, run this on x86_64 Linux:

```sh
nix run .#deps -- app
```

### The KeePass databases the import tests read

`mobile/test/keepass/` holds three real databases (a KDBX 4 with Argon2, a KDBX
3.1 and a KeePass 1 `.kdb`), each opened by `open sesame` and written by a real
KeePass implementation rather than by this repository. Nothing needs them
rewritten, though if something ever does:

```sh
nix run .#keepass-fixtures
```

## Licence

MIT; see `LICENSE`. The Rubik typeface in `mobile/fonts/` is under the SIL Open
Font License, which sits beside it and goes with the app.
