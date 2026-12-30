# What the checks do not exercise

Some of what this app claims is its platform's own doing rather than the
code's: the prompt a phone puts up as it hands back what it keeps, what a
capture of the screen holds afterwards. No check here reaches any of that,
and none could. So each such claim is written down instead, one entry to a
claim: what is claimed, what the code asks the platform for so that it
holds, and what cannot be run here. Whoever holds the device runs these by
hand.

The platforms here are the ones nothing in this repository runs: an
Android, an iPhone or iPad, a Mac, and a web browser with a passkey. The
Linux desktop is not among them, being the one platform the repository can
put the app on for itself, with `nix run .#desktop`.

An entry somebody has run by hand says so as well -- when it was run, on
what device, and that it held. An entry with no such line has never been
seen to hold, which is how this file is read.

The file grows as the app does. A build adds the claims it could not run
here and leaves every other entry as it found it.

## A cold launch asks for the credential once

Which side asks follows from what the platform's own store can be asked to
hold the keys behind, which the README's table of the key stores gives
platform by platform.

### Android, from 11: the keystore asks, and the app does not

**The claim.** A cold launch puts up one prompt for the device's own
credential -- a strong biometric, or the passcode, pattern or PIN -- and the
entries are on screen as soon as it is accepted, with nothing further to
press. A credential refused leaves the app locked.

**What the code asks Android for.** The keystore key that encrypts what the
device keeps is generated to require that credential before the keystore
will use it, so the keystore raises the prompt itself as the keys are read
back, with no confirmation left waiting after a face is recognised
(`heldAndroid`, `mobile/lib/session/model/secure_device_store.dart`). The app puts
no asking of its own in front of it: `PlatformStoreEnforcement` answers that
an Android of this release holds what it keeps behind the credential, and
`unlock` opens without asking anything where that is the answer, the
keystore's refusal being what leaves the app locked
(`mobile/lib/session/model/store_enforcement.dart`,
`mobile/lib/unlock/store/unlock.dart`).

**What cannot be run here.** Only Android raises that prompt, and only a
person at the phone answers it. The tests drive a store that stands in for
the keystore and count how often it is asked; how many prompts a phone
actually puts up, and whether the entries are there straight after the one
that was accepted, wants the phone.

### Android, before 11: the app asks

**The claim.** A cold launch puts up one prompt, the app's own, and one
only.

**What the code asks Android for.** Such a keystore cannot be asked to hold
what it keeps behind a passcode, pattern or PIN, so what is kept is written
under the key the keystore needs no credential to use
(`unheldAndroid`, `mobile/lib/session/model/secure_device_store.dart`), and
`PlatformStoreEnforcement` answers that this release's store does not hold
it behind the credential. `unlock` then asks for the credential itself,
through `androidx.biometric` under `local_auth`
(`mobile/lib/unlock/model/platform_credential.dart`).

**What cannot be run here.** The prompt is the platform's, raised on a
release of Android that has to be the one running the app.

### iOS: the keychain asks, and the app does not

**The claim.** A cold launch puts up one prompt, the keychain's own, and the
entries are on screen as soon as it is accepted.

**What the code asks iOS for.** The keychain item carrying the keys is
written behind the biometric as currently enrolled or the device's passcode,
either of them (`heldApple`, `mobile/lib/session/model/secure_device_store.dart`),
so the keychain refuses to hand it over until one has been given and asks
for it as it does. As on an Android of 11 or later, `unlock` adds no asking
of its own.

**What cannot be run here.** The prompt belongs to iOS, and an iPhone or an
iPad is what raises it.

### macOS: the app asks

**The claim.** A cold launch puts up one prompt, the app's own, and one
only.

**What the code asks macOS for.** The login keychain, which holds an item
only as well as that keychain is held and has no per-item credential to ask
for (`macOs`, `mobile/lib/session/model/secure_device_store.dart`);
`PlatformStoreEnforcement` answers for a desktop that its store does not
hold what it keeps behind the credential, and `unlock` asks for it itself.

**What cannot be run here.** The asking goes through the platform's own
credential, which only a Mac with someone in front of it can answer.

## Locking, and coming back after a minute

Both put the app where a cold launch puts it. Before anything asks, the
session gives up the keys it read back and `unlock` waits for a frame
drawn without the entries (`frames`, `mobile/lib/unlock/store/frames.dart`);
the gate over the whole navigator keeps every screen, an open entry or a
dialog included, off the screen until the keys have been read back again
(`mobile/lib/unlock/store/gate.dart`, `mobile/lib/app/widget/app_frame.dart`).

### Android: the app asks, once the keystore has answered

**The claim.** Using the lock, or coming back after a minute away, takes the
entries off the screen and then puts up one prompt for the device's own
credential; the entries are back as soon as it is accepted, and a refusal
leaves the app saying it is locked.

**What the code asks Android for.** From Android 11, the keystore asks for
the credential only the first time the app reads back what it keeps: once
that read has been given, the storage plugin keeps the unlocked key for the
rest of the process and asks nothing more. So `PlatformStoreEnforcement`
answers that an Android store does not ask on every read, and once the
store has answered (`storeHasAnswered`,
`mobile/lib/unlock/store/answered.dart`) `unlock` asks for the credential
itself, through `androidx.biometric` under `local_auth`
(`mobile/lib/unlock/model/platform_credential.dart`), before the keys are
read back. Before Android 11 the app asks, as it does on a cold launch.

**What cannot be run here.** The prompt is Android's, and only a person at
the phone answers it. The tests drive a store that asks only on its first
read and count both its reads and the asking; that a phone puts up exactly
one prompt, and nothing of the entries beneath it, wants the phone.

### macOS: the app asks, with nothing beneath it

**The claim.** Using the lock, or coming back after a minute away, takes the
entries off the window before Touch ID or the password is asked for, and
they are back as soon as it is given.

**What the code asks macOS for.** Nothing new of the keychain: as on a cold
launch, `unlock` asks for the credential itself, through `local_auth`. What
changes is when: it asks only after the frame without the entries has been
drawn, so the window behind the system's sheet is the locked one.

**What cannot be run here.** The sheet is the system's, drawn over a window
only a Mac shows; what is in that window while the sheet is up wants a Mac
with someone in front of it.

### A Mac and a Linux desktop: quitting waits for what is being written

**The claim.** Quitting while entries are being saved locks the app at once,
and the app goes when they are saved, or after twenty seconds.

**What the code asks the platform for.** Flutter asks the app before it quits
(`onExitRequested`, `mobile/lib/app/foregrounds.dart`), and `unlock` answers
once nothing is under way (`mobile/lib/finishing/store/finishing.dart`). A
phone and a browser ask nothing: there the app ends when the system ends it.

**What cannot be run here.** The tests ask in the place of the platform. That
closing the window or quitting from the menu asks wants the desktop.

### A phone: a sign-up goes on after the system ended the app

**The claim.** A phone that ends the app between the four words given back
and the server's answer goes on with the same account once the app is opened
and the credential given, and keeping the sign-up puts up no prompt of its
own.

**What the code asks the platform for.** What is kept of the sign-up is
written before the server is asked, with the options a session is written
with (`begin`, `mobile/lib/session/model/secure_device_store.dart`): on iOS
an item under the same access control, which asks as it is read and not as it
is written, and on Android from 11 a value under the keystore key that the
unlock has already opened.

**What cannot be run here.** The tests end the app and open it again over a
store that stands in for the platform's. How a phone ends an app in the
background, and whether it prompts as the sign-up is written, wants the
phone.

## What a capture of the screen holds

The three captures are the same three the README's table names: a
screenshot, a screen recording, and the picture the system keeps to show the
app among what is running.

### Android: all three withheld

**The claim.** A screenshot of the app is refused, a screen recording holds
nothing of it, and the app is blank where the system lists what is running
-- on every screen of the app, not only the ones showing a value.

**What the code asks Android for.** `FLAG_SECURE`, added to the window as
the activity is created, which is one flag for all three and stands over the
whole window
(`mobile/android/app/src/main/kotlin/com/example/ownsecret/MainActivity.kt`;
the manifest declares that one activity).

**What cannot be run here.** What the flag does is done by the system that
takes the capture. A test can read the flag in the source, and the release
APK can be disassembled to find it still added to the window; neither is a
screenshot coming back refused.

### iOS: the picture among what is running is withheld

**The claim.** The app shows nothing of its screens where iOS lists what is
running -- on every screen of the app.

**What the code asks iOS for.** iOS takes that picture from the app's own
windows as the app goes to the background, and offers no flag to withhold a
window from it; what it offers is the moment. So every window of the scene
is covered on `UIScene.didEnterBackgroundNotification` and uncovered on
`UIScene.willEnterForegroundNotification`, the cover going over the window
rather than over any one field (`SnapshotCover`,
`mobile/ios/Runner/AppDelegate.swift`; `Info.plist` declares the scene
manifest those notifications come from).

**What cannot be run here.** Whether the picture holds the cover instead of
a screen is what iOS did with the windows at the moment it took it.

### iOS: a screenshot and a recording are not withheld

**The claim.** A screenshot and a screen recording taken on an iPhone or an
iPad hold what is on the app's screen, and the README says so rather than
claiming otherwise.

**What the code asks iOS for.** Nothing: Apple states that no public API
withholds a window from screen capture, so the app asks for nothing it
cannot have.

**What cannot be run here.** That the app is visible in such a capture is
iOS's own doing, and seeing it wants the device.

### macOS: nothing is withheld, and there is no picture of what is running

**The claim.** A screenshot and a screen recording taken on a Mac hold what
is on the app's screen, and macOS keeps no picture of an application to show
it among what is running, so there is none to withhold.

**What the code asks macOS for.** Nothing. A window's old refusal to be read
by another process no longer reaches the system's own capture, and Apple
states there is no public API for preventing it, so the app sets nothing
that would buy an unverifiable claim.

**What cannot be run here.** What a Mac's own capture holds is the Mac's to
show.

## A bundle a Mac builds, and a Mac opens

**The claim.** On a Mac, a checkout told nothing and given nothing -- no
Apple account, no signing key kept outside the tree -- builds one
application bundle with one command, and that Mac opens it.

**What the code asks macOS for.** Linking and signing a bundle is Xcode's
work, so the `macos-app` task hands it there: a release build of the
project under `mobile/macos/`, driven through Flutter, and the one `.app`
left among its products is what the task prints (`nix/apple.nix`). The one
thing that task expects to find on the machine rather than in the store is
Xcode itself, at `/usr/bin/xcodebuild`, which Apple licenses to a person
and a machine rather than to a store path; where that does not answer, the
task stops saying so, and on anything that is not a Mac it stops at once
and builds nothing, being declared there all the same (`nix/apple.nix`).
The signature asks for nothing anybody has to hold: the release build signs
ad hoc, `CODE_SIGN_IDENTITY = "-"` with no development team and an empty
provisioning profile, which is the signature a Mac makes out of itself and
the one macOS asks of a bundle built on the Mac that opens it
(`mobile/macos/Runner.xcodeproj/project.pbxproj`).

**What cannot be run here.** Only a Mac links and signs such a bundle and
only a Mac opens one, and no machine this repository can reach is a Mac:
`macos-app` refuses anywhere else, and `nix flake check` never builds the
bundle at all. What the checks do reach is the text of the files that build
reads -- the entitlements the bundle carries, read by
`mobile/test/platform_setup_test.dart` -- and a setting read out of a file
is not a bundle that was linked, signed and opened.

## The published APK installs over the app already on a phone

**The claim.** The APK that `nix run .#latest` puts into the `latest` release,
opened on an Android phone that already has OwnSecret installed from an
earlier one, installs as an update of that app: over it, keeping what it
keeps, rather than beside it or only after the old one is removed.

**What the code asks Android for.** Android lets an APK replace an installed
app only when both carry the same package name and the same signing
certificate, so the APK is signed with the one key its publisher holds,
read at run time from the directory `SIGNING` names, and never with a key
the build makes for itself: Nix builds the APK without a signature
(`nix/android.nix`). That an APK without the key is refused, and that a signed one
carries the certificate of its keystore, is a check of core-flake, whose
`release` this is.

**What cannot be run here.** The key is its publisher's and no check here
holds it. Only a phone with the app already on it, asked to install the
published APK, shows whether Android takes it as an update.

## Lattice keys come from the system on Apple's devices

**The claim.** From iOS 26 and macOS 26 the app takes ML-KEM and ML-DSA from
the system, and on older ones from the code it brings, and what one of them
sealed or signed the other opens and takes.

**What the code asks Apple for.** `Lattice.swift` asks CryptoKit, and
`LatticeChannel.swift` hands the answers to the app
(`mobile/lattice/apple/`), which uses its own code wherever nobody answers
there (`mobile/lib/lattice/model/lattice_apple.dart`). The
`apple-lattice` task holds CryptoKit to the cases of `vectors/`, and the
app's tests hold its own code to the same.

**What cannot be run here.** The two joined, in an app on a device.

**Held on macOS**, 29 December 2026, macOS 27.2 on a MacBookPro18,3, in a
debug build: keys, encapsulations and signatures were taken both ways.

## A web browser

A browser keeps what the device keeps of its keys in its own storage for the
server's address, sealed to a key of the browser's own whose seed is wrapped
under the secret the browser's passkey gives back through the WebAuthn PRF
extension (`PasskeyDeviceStore`,
`mobile/lib/session/model/passkey_device_store.dart`). The README's table of
the key stores gives what that enforces and what it does not.

The `browser` check runs the app in headless Chromium against the server
behind a terminator, with Chromium's virtual authenticator standing in for a
passkey: it signs up, keeps an entry, comes back after the
page is loaded afresh and after the lock, brings the account back by the
phrase in another browser, forgets that browser once its passkey is removed
and brings the account back there again, and is refused with a passkey that
has no PRF. In WebKit, the engine under Safari, which gets the app compiled to
JavaScript, it signs up, comes back, makes a link and opens it, with a passkey
made in script. In both it takes up a new version of the page
(`nix/browser-test.nix`, `nix/browser/drive.py`, `nix/browser/webkit.py`). What
those stand-ins cannot show is below: a real passkey answers a person, not a
test, and Safari on a Mac or an iPhone is its own browser.

### A cold launch asks for the passkey, and the entries follow it

**The claim.** Opening the app cold in a browser that has signed in asks for
the browser's passkey before any entry is shown, and the entries appear the
moment it is given, with nothing further to press.

**What the code asks the browser for.** `storeEnforcement` answers in a
browser that the store asks on every read
(`mobile/lib/session/store/enforcement.dart`), so `unlock` opens without
asking anything of its own and the session reads the store, which asks the
browser for an assertion from the passkey it made, with user verification
required and the PRF extension evaluated over the salt kept beside it
(`BrowserPasskeys.secret`,
`mobile/lib/session/model/browser_passkeys_web.dart`). The entries are read
back with the secret that assertion gives.

**What cannot be run here.** The prompt a real passkey puts up, and the
person who answers it. Chromium's virtual authenticator answers by itself,
so the check sees the entries come back with nothing pressed, but not the
prompt that stands before them.

### Coming back to a tab hidden a minute asks again

**The claim.** A tab hidden for a minute and shown again asks for the
passkey before the entries come back; hidden for less, it asks nothing; a
tab left showing while another window has the focus is not away at all.

**What the code asks the browser for.** Its visibility, as Flutter reports it:
in a browser only a hidden tab counts as having left
(`PlatformForegrounds`, `mobile/lib/app/foregrounds.dart`), and a return
after a minute gives up the keys and reads them back through the passkey
(`mobile/lib/unlock/store/unlock.dart`).

**What cannot be run here.** What counts as away is held by the tests on the
states Flutter reports; that a browser reports a tab hidden and shown as
those states, and the prompt on the way back, want a browser someone is
using.

### What a browser keeps opens only with the passkey's secret

**The claim.** Nothing the browser's storage holds opens the device's keys
without the secret the passkey gives back, and that secret comes only from
the passkey, once it has verified whoever is at the browser.

**What the code asks the browser for.** A passkey made with the PRF
extension and user verification required, and an evaluation of it over a
salt of the browser's own each time the keys are read
(`BrowserPasskeys.enrol` and `BrowserPasskeys.secret`,
`mobile/lib/session/model/browser_passkeys_web.dart`). What the storage
holds is the sealed session, the salt, the passkey's identifier, the public
half of the sealing key and its seed wrapped under the PRF output
(`BrowserKept`, `mobile/lib/session/model/browser_kept.dart`).

**What cannot be run here.** That the PRF output stays inside a real
authenticator until it has verified someone is the authenticator's own
doing. The tests hold that the store keeps nothing unwrapped and opens
nothing with a secret another passkey gives, and the `browser` check that
nothing readable of the account is in the browser's storage.

### A passkey that is gone leaves the browser with no account

**The claim.** A browser whose passkey has been removed cannot open what it
keeps, and nothing it keeps is lost to a prompt merely declined: the locked
screen offers Forget this browser, which wipes everything the browser keeps
of the account and shows sign-in, from where approval and the recovery
phrase both bring the account back.

**What the code asks the browser for.** An assertion from the one passkey
the browser made, named by its identifier (`BrowserPasskeys.secret`,
`mobile/lib/session/model/browser_passkeys_web.dart`). WebAuthn rejects a
passkey that is gone and a prompt the person declined with the same error,
so either leaves what is kept in place and the app locked
(`PasskeyDeviceStore.read`,
`mobile/lib/session/model/passkey_device_store.dart`). Forget this browser
clears the browser's storage of the session and empties the entries it
holds (`sessionForgotten`, `mobile/lib/session/store/session.dart`;
`mobile/lib/unlock/widget/unlock_gate.dart`).

**What cannot be run here.** How a real browser behaves once a passkey is
removed from the system or the password manager that held it -- whether it
says the passkey is missing, how long it waits before rejecting -- is the
browser's own. The `browser` check removes the virtual authenticator's
passkey, presses Forget this browser and brings the account back by the
phrase in the same browser; the tests hold that a declined prompt wipes
nothing.

### Which browsers' passkeys can give a secret back

**The claim.** A browser whose passkeys cannot give a secret back cannot
sign up, join or recover, and says why; one whose passkeys can, does.

**What the code asks the browser for.** Whether it offers the WebAuthn API
in a secure context at all, and then a passkey made with the PRF extension:
a browser that reports the extension neither enabled nor evaluated is taken
for one whose passkeys cannot give the secret back
(`BrowserPasskeys.enrol`,
`mobile/lib/session/model/browser_passkeys_web.dart`).

**What cannot be run here.** Chromium and WebKit are the browsers the check
runs, and a virtual authenticator and a script stand in for the passkey. Which other browsers, and which
real authenticators, answer the PRF extension is theirs to say.

### Export goes to the browser's share sheet or its download, and import comes from its picker

**The claim.** Export hands its file to the browser's own share sheet where
the browser offers one, and to its download otherwise; import takes the file
from the browser's own file picker.

**What the code asks the browser for.** The Web Share API with the file,
where the browser says it can share one, and a download of it otherwise,
through `share_plus` (`PlatformExportTarget`,
`mobile/lib/transfer/model/target.dart`); a file input, through
`file_selector`, for import.

**What cannot be run here.** The sheet, the download and the picker are the
browser's own, and open outside the page the check drives.

### The app compiled to JavaScript reads no KeePass database

**The claim.** Chrome, Edge and Firefox run the page as WebAssembly. Safari,
and every browser on an iPhone or iPad, gets the same app compiled to
JavaScript, in which a KeePass database is refused with the reason rather
than read.

**What the code asks the browser for.** The bundle is built with `--wasm`,
whose loader picks which of the two a browser gets
(`ownsecret-web`, `nix/app.nix`). The KeePass reader needs whole 64-bit
integers, which JavaScript does not have, so the build compiled to
JavaScript carries a reader that refuses
(`mobile/lib/transfer/model/keepass_reader.dart`).

**What cannot be run here.** The check runs both builds, but it opens no file
picker, and Safari itself is not a browser this repository can run.

### A capture holds the page

**The claim.** A screenshot, a screen recording and the picture of the tab
among what is open hold what the page showed, and the README says so rather
than claiming otherwise.

**What the code asks the browser for.** Nothing: a page has no say in what
the browser or the system beneath it captures.

**What cannot be run here.** What a capture holds is the browser's and the
system's to show.

## The keyboard leaves what is typed alone

**The claim.** Nothing typed into a value or into the recovery phrase is
corrected, replaced by a typographic quote or dash, or learnt by the
keyboard.

**What the code asks the platform for.** The fields switch off autocorrection,
suggestions and smart punctuation as Flutter hands them to the platform's
keyboard (`mobile/lib/entries/widget/value_field.dart`,
`mobile/lib/phrase/widget/words_field.dart`). The words of the phrase are kept
from autofill services too.

**What cannot be run here.** The keyboard is the platform's, and an iPhone's
is the one that changes most.

## A signed iOS archive goes to TestFlight

**The claim.** `ios-archive` archives the app and exports it signed for the
team that `OWNSECRET_APPLE_TEAM` names, for iOS 15 and later.

**What the code asks Apple's tools for.** An archive and its export with
automatic signing (`nix/apple.nix`).

**What cannot be run here.** Only a Mac with Xcode archives, and only an Apple
account signs. `nix flake check` builds neither.

## An image field takes its picture from the camera

**The claim.** On a phone, choosing an image for a field, or replacing one
with its edit button, offers the camera beside a file; the camera opens, and
the picture taken is the field's image, hidden until it is tapped. Leaving
the camera without taking one leaves the
entry as it was.

**What the code asks the platform for.** Whether there is a camera to offer
is the platform plugin's own answer (`ImagePicker.supportsImageSource`), and
the picture is asked of the platform's camera through `image_picker`
(`PlatformImageTaker`, `mobile/lib/entries/model/image_taker.dart`). On
Android that is the system's own camera app, reached by its capture intent,
so the app declares no camera permission of its own. On iOS it is the
system's camera screen, which asks once for the camera with the reason the
app gives as `NSCameraUsageDescription` (`mobile/ios/Runner/Info.plist`,
read by `mobile/test/platform_setup_test.dart`).

**What cannot be run here.** No camera is reachable from a check. The tests
stand a fake in for the platform, with a camera and without one, and drive
the menu, the refusal of an image too large and the tap that shows it; that
a phone's camera opens, and that the picture it takes comes back as the
field's image, wants the phone.

## The downloaded Mac app opens without a warning

**The claim.** The app from `ownsecret-macos.zip` opens on a Mac that has never
seen it with no more than the question every download gets, and can be turned on
in the system's settings to fill in passwords.

**What the code asks Apple's tools for.** `macos-release` (`nix/apple.nix`)
builds the app for the team, and Xcode signs it with a Developer ID, sends it to
Apple and fetches Apple's ticket. `publish-update` refuses an app without it.

**What cannot be run here.** Apple notarizes for an account and signs for one,
and the checks have none.

## A one-time code is read from a QR code before the camera

**The claim.** On a phone, "Read a QR code" at an empty one-time code offers
the camera beside a file, and a picture taken of a QR code fills the field in.

**What the code asks the platform for.** The same picture as for an image
field, by the same means and with no permission more
(`mobile/lib/entries/widget/image_asking.dart`). The code in it is found by
the app itself (`mobile/lib/codes/model/qr_picture.dart`).

**What cannot be run here.** The checks draw a QR code, make a picture of it,
small and large, and read it back. Whether a photograph of a screen, tilted
and in poor light, is read too wants a phone.

## The app replaces itself with a newer version

**The claim.** An open app says "Version ... is ready" as soon as one is
published, and a touch on that installs it. Android 12 and later does it by
itself once the app is no longer in front. A Mac with macOS 26 or later does it
by itself once nobody has touched it for ten minutes, and opens the app again.
Neither does while something would be lost, such as a change to an entry or the
phrase of an account that is being made.

**What the code asks the platform for.** On Android the system's package
installer, which asks once whether the app may install apps, and from Android 12
on is told that no question is needed for a version of the app itself. It may
ask all the same; then nothing is shown until somebody touches the notice. On
a Mac a small installer inside the bundle (`dart run molt:embed` in
`mobile/macos/Runner.xcodeproj`), which checks the signatures again and puts the
new bundle in the place of the old one. How long nobody has touched the machine
is the system's answer. When not to is decided
in `mobile/lib/update/store/calm.dart` and `begun.dart` beside it.

**What cannot be run here.** The checks stand a machine in for the real one,
and check the rules of when. An installation needs a phone or a Mac and two
signed versions; molt's own tests do that with an app of theirs. On a Mac with
an older system every version is refused.

## A copied link shows no preview of itself

**The claim.** Copying a link to an entry -- from the card shown as it is
made, or from its row in the entry's share list -- leaves it on the
clipboard, and where the platform previews what was copied, that preview
does not show it.

**What the code asks the platform for.** A link is copied through the same
channel a copied value is (`SensitiveClipboard`,
`mobile/lib/entries/widget/clipboard.dart`, from
`mobile/lib/link/widget/link_copy.dart`). On Android the clip is written
with `android.content.extra.IS_SENSITIVE` set in its description
(`mobile/android/app/src/main/kotlin/com/example/ownsecret/MainActivity.kt`),
which is the mark Android reads to keep its clipboard preview from showing
it. No other platform answers that channel, and there the link goes onto
the clipboard as plain text, having no such mark to ask for.

**What cannot be run here.** The tests see the link handed to that channel
under that method; whether a phone's clipboard preview then holds it back
wants the phone.

## Filling in passwords

The rules for what is offered where are run by the checks in Dart and in
Kotlin, and on a Mac in Swift by `nix run .#fill-apple`, all from
`vectors/fill-domains.txt` and `vectors/fill-sites.txt`. What is left is what
the systems do with the providers.

### iOS: a suggestion above the keyboard fills in after one unlocking

**The claim.** With filling in turned on and the app not started since the
phone was, a sign-in form on a page whose address an entry holds shows that
entry's user name above the keyboard; choosing it asks for Face ID, Touch ID
or the passcode once, and fills in both fields. Refused, it fills in nothing.
A page without https shows nothing.

**What the code asks iOS for.** The app hands the system each entry's domain
and user name (`Suggestions`, `mobile/apple/Sources/Fill/Suggestions.swift`)
and writes the sealed copy, its key a keychain item with
`biometryCurrentSet` or `devicePasscode` in a group the app and its extension
share (`Keys`, `mobile/apple/Sources/Fill/Keys.swift`). The extension unlocks
once it is on screen, and reads the item with the context that was unlocked
(`ProviderViewController`,
`mobile/apple/Sources/Provider/ProviderViewController.swift`).

**What cannot be run here.** The simulator shows the suggestion, the
extension and the filling in, but its keychain hands such an item over
without asking, and it does not evaluate the item's own condition at all, so
there the code asks for the device's unlocking in general. That the item is
refused without the credential, that one prompt is all a phone shows, and that
the provider stays turned on after a restart want a phone.

### iOS, from 26.2: a password typed into a form is saved

**The claim.** Signing in with a password OwnSecret does not hold, iOS offers
to save it to OwnSecret; the app, opened next, says so and adds it once agreed
to.

**What the code asks iOS for.** The extension declares
`SupportsSavePasswordCredentials` and seals what it is given
(`mobile/apple/Sources/Provider/Saving.swift`).

**What cannot be run here.** Only iOS makes that offer, to an extension that
is turned on.

### macOS: Safari fills in from the signed app

**The claim.** In the bundle `nix run .#macos-app -- --signed` builds, filling
in can be turned on, and Safari fills in from it after Touch ID or the Mac's
password. The bundle built without an account carries no provider.

**What the code asks macOS for.** The entitlement for a provider of
passwords, an app group and a keychain group
(`mobile/macos/Runner/Signed.entitlements`,
`mobile/macos/Fill/Signed.entitlements`), and the same extension as on iOS.

**What cannot be run here.** macOS ends a program that claims that
entitlement without a profile Apple has issued to an account, and no check has
one.

### Android, from 11: one offer, one unlocking

**The claim.** A sign-in form, in an app or in a browser that asks the
system's autofill, gets one offer from OwnSecret, in the keyboard where the
keyboard shows suggestions; it asks for the credential once and fills in the
entry, or shows the entries where several belong. An app nothing proves, and
a site no entry names, shows a warning and the whole list, and remembers the
pick; an entry that belongs to another site is asked about once more. A page
without https gets no offer. A password typed into a form can be saved.

**What the code asks Android for.** The copy's key is imported into the
keystore for decryption alone, with authentication required for each use
(`Keys`, `mobile/android/app/src/main/kotlin/com/example/ownsecret/fill/Keys.kt`),
and is unlocked through `BiometricPrompt` with the cipher it is for
(`FillActivity.kt`, `Unlocking.kt`). Apps are proven by
`DomainVerificationManager`, and browsers are known by name and signature
together from `res/raw/browsers.json` (`Places.kt`).

**What cannot be run here.** The checks build the app and hold its rules to
the cases; the prompt, the keyboard and the system's own offers want Android
running, and a fingerprint, a face and hardware behind the keystore want a
phone.

### macOS, from 26: Sickle fills in from the signed app

**The claim.** Once OwnSecret is allowed under Password Apps in Sickle, a
click into a sign-in's field there shows the user names that belong to the
page, choosing one asks for Touch ID or the Mac's password under the page's
host, and the user name and the password are typed in, whether OwnSecret is
open or not. Any other program, one of the same team among them, gets an
empty answer. With filling in turned off nothing is shown.

**What the code asks macOS for.** An extension for the point
`app.sickle.passwords` (`mobile/macos/Browser/Info.plist`), which macOS starts
for Sickle alone and only when its user has allowed it, and for every message
whether its sender is of the extension's own team and carries Sickle's
identifier (`mobile/apple/Sources/Browser/BrowserExtension.swift`). The key of
the copy is asked for as Safari's provider asks for it.

**What cannot be run here.** Only an app signed for an Apple account may share
a keychain with its extension, so no check builds one, and the switch and the
finger are its user's. The rules, and what is answered to whom about which
page, are held by `nix run .#fill-apple` on a Mac.

### Android, from 14: Credential Manager asks the same provider

**The claim.** An app that asks Credential Manager for a password is offered
OwnSecret, with nothing said of whether anything matches, and gets the entry
picked after one unlocking; one that asks it to keep a password has it sealed
for the app to add.

**What the code asks Android for.** `PasswordsService.kt` answers with a
single entry that opens the same `FillActivity`, and `SaveActivity.kt` seals
what is to be kept.

**What cannot be run here.** Only the system asks a provider, and only one
its user has chosen.
