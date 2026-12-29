# The Android app for phones. The app itself is the package `app-apk` (app.nix), which Nix builds on x86_64
# Linux and without a key: another machine needs such a one as a builder.
{
  task,
  release,
  parts,
  pkgs,
  ...
}:
{
  # Published by hand, since GitHub holds no key.
  latest = release {
    files."ownsecret.apk" = parts.app.apk;
    on = "hand";
  };

  apk = task {
    about = "Build the Android APK, sign it with this machine's debug key and print where it is, to install on a phone by hand";
    tools = [
      pkgs.apksigner
      pkgs.jdk17
      pkgs.nix
    ];
    run = ''
      built="$(nix build --no-link --print-out-paths .#packages.x86_64-linux.app-apk)/app.apk"
      # The one that Android's own tools make, so that an app they installed can be updated.
      key="$HOME/.android/debug.keystore"
      if [ ! -f "$key" ]; then
        mkdir -p "$(dirname "$key")"
        keytool -genkeypair -keystore "$key" -storepass android -alias androiddebugkey \
          -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=Android Debug,O=Android,C=US' >&2
      fi
      mkdir -p build
      apksigner sign --ks "$key" --ks-pass pass:android --out build/ownsecret-debug.apk "$built"
      printf '%s\n' "$PWD/build/ownsecret-debug.apk"
    '';
  };
}
