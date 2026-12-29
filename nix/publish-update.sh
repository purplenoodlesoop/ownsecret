# Signs what the release holds as updates of the app and puts the signed documents beside it, together with
# the Mac app that `macos-release` made here. Then it brings the documents to the push service at PUSH, which
# tells every open app. What is already as it should be is left alone, so it may be run again at any time, also
# after it broke off.
#
#   publish-update            the release that GitHub calls the latest
#   publish-update <folder>   a folder instead, which holds ownsecret.apk, to see what would be there
#
# MOLT_KEYS names the folder with the two keys, which stays on this Mac.
set -euo pipefail

apk=ownsecret.apk
mac=mobile/build/macos/ownsecret-macos.zip
keys=${MOLT_KEYS:-$HOME/.config/molt/keys}

fail() {
  printf 'publish-update: %s\n' "$1" >&2
  exit 1
}

folder=
tag=
if [ $# != 0 ]; then
  folder=$(cd "$OLDPWD" && cd "$1" && pwd)
else
  tag=$(gh release view --json tagName --jq .tagName)
  printf 'publish-update: release %s\n' "$tag" >&2
fi

has() {
  if [ -n "$folder" ]; then
    [ -e "$folder/$1" ]
  else
    grep -Fxq "$1" <<<"$(gh release view "$tag" --json assets --jq '.assets[].name')"
  fi
}

take() {
  if [ -n "$folder" ]; then
    cp "$folder/$1" "$2/"
  else
    gh release download "$tag" --pattern "$1" --dir "$2" --clobber
  fi
}

put() {
  if [ -n "$folder" ]; then
    cp "$1" "$folder/"
  else
    gh release upload "$tag" "$1" --clobber
  fi
}

# tell DOCUMENT: the service takes one that it has already for the same.
tell() {
  if [ -z "$folder" ]; then
    molt publish "$1" "$PUSH"
  fi
}

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/android" "$work/macos" "$work/before"

# before SYSTEM: the document that is there says which build it is for; none is build 0.
before() {
  local name=update-$1.txt
  if has "$name"; then
    take "$name" "$work/before"
    sed -n 's/^build //p' "$work/before/$name"
  else
    echo 0
  fi
}

# older SYSTEM BUILD: whether what is there is older. A phone or a Mac takes a build only once.
older() {
  local there
  there=$(before "$1")
  [ "$there" -le "$2" ] ||
    fail "$1: build $there is out, and this one is only $2: it is of an older commit"
  [ "$there" -lt "$2" ]
}

has "$apk" || fail "there is no $apk yet: nix run .#latest puts it there"
take "$apk" "$work/android"
grep -Fq '"molt.key"' <<<"$(aapt2 dump xmltree --file AndroidManifest.xml "$work/android/$apk")" ||
  fail "$apk pins no key: it is from before the app updated itself"
badging=$(aapt2 dump badging "$work/android/$apk")
of() { sed -n "1s/.* $1='\([^']*\)'.*/\1/p" <<<"$badging"; }
build=$(of versionCode)
if older android "$build"; then
  document=$(molt sign "$keys" "$(of name)" android "$build" "$(of versionName)" "$work/android/$apk")
  put "$document"
  printf 'android: build %s (%s) is out\n' "$build" "$(of versionName)"
else
  sum=$(sha256sum "$work/android/$apk" | cut -d ' ' -f 1)
  grep -Fxq "sha256 $sum" "$work/before/update-android.txt" ||
    fail "android: build $build is out with another APK: a build has the time of its commit as its number, so commit what changed first"
  document=$work/before/update-android.txt
  printf 'android: build %s is out already\n' "$build"
fi
tell "$document"

if [ ! -e "$mac" ]; then
  echo "macos: there is no $mac; nix run .#macos-release makes it, and then this can be run again" >&2
  exit
fi
/usr/bin/ditto -x -k "$mac" "$work/macos"
app=$work/macos/OwnSecret.app
info() { /usr/bin/plutil -extract "$1" raw "$app/Contents/Info.plist"; }
/usr/bin/codesign --verify --deep --strict "$app"
/usr/bin/xcrun stapler validate -q "$app" || fail "Apple has not notarized $mac: nix run .#macos-release"
[[ "$(info MoltKey)" =~ ^[0-9a-f]{64}$ ]] || fail "the Mac app pins no key, and would never take another update"
build=$(info CFBundleVersion)
if older macos "$build" || ! has "$(basename "$mac")"; then
  cp "$mac" "$work/"
  file=$work/$(basename "$mac")
  document=$(molt sign "$keys" "$(info CFBundleIdentifier)" macos "$build" "$(info CFBundleShortVersionString)" "$file")
  # The file comes before the document that names it.
  put "$file"
  put "$document"
  printf 'macos: build %s (%s) is out\n' "$build" "$(info CFBundleShortVersionString)"
else
  document=$work/before/update-macos.txt
  printf 'macos: build %s is out already\n' "$build"
fi
tell "$document"
