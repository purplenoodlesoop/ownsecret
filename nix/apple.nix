# What only a Mac with Xcode builds and tests: the app for macOS and iOS, and its parts in Swift.
{
  flutter,
  task,
  job,
  parts,
  pkgs,
  lib,
  inputs,
  system,
  ...
}:
let
  tools = [
    flutter.sdk
    parts.app.lay
    pkgs.git
  ];

  ready = task: ''
    if ! /usr/bin/xcodebuild -version >/dev/null 2>&1; then
      printf '%s\n' '${task} needs Xcode, and /usr/bin/xcodebuild does not answer: install Xcode and point xcode-select at it.' >&2
      exit 1
    fi
    lay-app
    cd mobile
  '';

  updates = import ./update-feed.nix;

  exporting = pkgs.writeText "ownsecret-export-options.plist" (
    lib.generators.toPlist { escape = true; } {
      method = "app-store-connect";
      destination = "export";
      signingStyle = "automatic";
      teamID = "@team@";
      uploadSymbols = true;
    }
  );
in
{
  macos-app = task {
    about = "Build the macOS application bundle, to open on a Mac by hand; with --signed, for the Apple team OWNSECRET_APPLE_TEAM names, which filling in passwords needs";
    on = "darwin";
    inherit tools;
    run = ''
      signed=no
      for asked in "$@"; do
        case "$asked" in
          --signed) signed=yes ;;
          *)
            printf '%s\n' "macos-app takes --signed and nothing else, not $asked" >&2
            exit 1
            ;;
        esac
      done

      team="''${OWNSECRET_APPLE_TEAM:-}"
      if [ "$signed" = yes ] && [ -z "$team" ]; then
        printf '%s\n' 'macos-app --signed signs for the Apple team OWNSECRET_APPLE_TEAM names.' >&2
        exit 1
      fi

      ${ready "macos-app"}
      signing=macos/Runner/Configs/Team.xcconfig
      rm -f "$signing"
      products="$PWD/build/macos/Build/Products/Release"
      # As the APK that is published: a newer commit is a newer version.
      number="$(git log -1 --format=%ct)"
      if [ "$signed" = yes ]; then
        {
          printf 'DEVELOPMENT_TEAM = %s\n' "$team"
          printf '%s\n' \
            'CODE_SIGN_IDENTITY = Apple Development' \
            "OWNSECRET_BUNDLE = ''${OWNSECRET_BUNDLE:-codes.yakov.ownsecret}" \
            "OWNSECRET_BROWSER = ''${OWNSECRET_BROWSER:-app.sickle}" \
            'OWNSECRET_ENTITLEMENTS = Signed' \
            'ENABLE_HARDENED_RUNTIME = YES' \
            'REGISTER_APP_GROUPS = YES' \
            'EXCLUDED_SOURCE_FILE_NAMES ='
        } > "$signing"
        # Only an app signed by its team can take the place of another one of that team.
        flutter build macos --release --config-only --build-number="$number" \
          --dart-define=ownsecret.updates=${updates.push} \
          --dart-define=ownsecret.updateFiles=${updates.files} >&2
        FLUTTER_ROOT="$(flutter-root)" /usr/bin/xcodebuild \
          -workspace macos/Runner.xcworkspace -scheme Runner -configuration Release \
          -derivedDataPath build/macos -allowProvisioningUpdates OBJROOT="$PWD/build/macos/Build/Intermediates.noindex" \
          SYMROOT="$PWD/build/macos/Build/Products" build >&2
      else
        flutter build macos --release --build-number="$number" >&2
      fi

      shopt -s nullglob
      apps=("$products"/*.app)
      shopt -u nullglob
      if [ "''${#apps[@]}" -ne 1 ]; then
        printf '%s\n' "expected one .app under $products, found ''${#apps[@]}" >&2
        exit 1
      fi
      printf '%s\n' "''${apps[0]}"
    '';
  };

  macos-release = task {
    about = "Build the macOS app for the Apple team OWNSECRET_APPLE_TEAM names, let Apple notarize it, and print the path of ownsecret-macos.zip, for anybody to download";
    on = "darwin";
    tools = [
      inputs.molt.packages.${system}.molt
      parts.macos-app
    ];
    run = ''
      : "''${OWNSECRET_APPLE_TEAM:?macos-release signs with the Developer ID of the team OWNSECRET_APPLE_TEAM names}"
      app="$(macos-app --signed)"
      # macOS would keep the copy under build/ beside the installed app and ask both for passwords.
      forget() {
        for extension in "$app"/Contents/{PlugIns,Extensions}/*.appex; do
          [ ! -d "$extension" ] || /usr/bin/pluginkit -r "$extension" >&2 || true
        done
        /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$app" >&2 || true
      }
      trap forget EXIT
      zip="$PWD/mobile/build/macos/ownsecret-macos.zip"
      rm -f "$zip"
      molt notarize "$app" "$OWNSECRET_APPLE_TEAM" "$zip"
    '';
  };

  ios-archive = task {
    about = "Archive the iOS app and export it signed for TestFlight, or only archive it with --unsigned";
    on = "darwin";
    inherit tools;
    run = ''
      # App Store Connect takes a build only under a number higher than the last.
      number="$(date -u +%Y%m%d%H%M)"
      signed=yes
      for asked in "$@"; do
        case "$asked" in
          --unsigned) signed=no ;;
          *)
            printf '%s\n' "ios-archive takes --unsigned and nothing else, not $asked" >&2
            exit 1
            ;;
        esac
      done

      team="''${OWNSECRET_APPLE_TEAM:-}"
      if [ "$signed" = yes ] && [ -z "$team" ]; then
        printf '%s\n' 'ios-archive signs for the Apple team OWNSECRET_APPLE_TEAM names; --unsigned archives without one.' >&2
        exit 1
      fi

      ${ready "ios-archive"}
      signing=(--no-codesign)
      if [ "$signed" = yes ]; then
        printf 'DEVELOPMENT_TEAM = %s\n' "$team" > ios/Flutter/Team.xcconfig
        options="$(mktemp -d)/ExportOptions.plist"
        sed "s/@team@/$team/" ${exporting} > "$options"
        signing=(--export-options-plist "$options")
      fi
      flutter build ipa --release --build-number="$number" "''${signing[@]}" >&2

      printf '%s\n' "$PWD/build/ios/archive/Runner.xcarchive"
      shopt -s nullglob
      printf '%s\n' "$PWD"/build/ios/ipa/*.ipa
    '';
  };

  fill-apple = task {
    about = "Test the Swift part of filling in passwords, on a Mac";
    on = "darwin";
    tools = [ parts.app.lay ];
    run = ''
      lay-app
      /usr/bin/xcrun swift test --package-path mobile/apple
    '';
  };

  apple-lattice = task {
    about = "On a Mac with macOS 26 or later: hold the ML-KEM and ML-DSA of the system to vectors/";
    on = "darwin";
    run = ''
      work="$(mktemp -d)"
      trap 'rm -rf "$work"' EXIT
      # The Xcode of the machine, and not what Nix sets.
      env -u SDKROOT -u DEVELOPER_DIR /usr/bin/xcrun swiftc -parse-as-library -O -o "$work/check" \
        mobile/lattice/apple/Lattice.swift mobile/lattice/apple/check.swift
      "$work/check" vectors
    '';
  };

  # What Apple's systems bring of their own is on no other machine.
  apple = job {
    system = "aarch64-darwin";
    machine = "macos-26";
    runs = [ "apple-lattice" ];
  };
}
