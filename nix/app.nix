# The app in mobile/, and the page that the server serves.
{
  flutter,
  check,
  task,
  parts,
  pkgs,
  lib,
  ...
}:
let
  updates = import ./update-feed.nix;

  # Named for the versions, since a browser keeps them for good.
  sqlite = "sqlite3-3.6.0.wasm";
  driftWorker = "drift_worker-2.35.0.js";
in
{
  app = flutter {
    src = ../mobile;
    messages = parts.contract;
    targets = [
      "android"
      "linux"
      "web"
    ];
    processors = [
      "android-arm"
      "android-arm64"
      "android-x64"
    ];
    libraries = [
      pkgs.sqlite
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      pkgs.libsecret
      pkgs.jsoncpp
    ];
    files = {
      vectors = ../vectors;
      "assets/public-suffixes.txt" = parts.public-suffixes;
      "native/lattice" = parts.lattice-sources;
      "packages/molt" = parts.molt-package;
      "android/molt-listen" = pkgs.writeText "molt-listen" (
        if updates.push == "" then "" else "${updates.push}/listen"
      );
      # Android has no SQLite for apps to load, so the app brings one.
      "native/sqlite" = pkgs.fetchzip {
        url = "https://sqlite.org/2026/sqlite-amalgamation-3530300.zip";
        hash = "sha256-QgNam6cJkD3hVe8B/EZBapbneu6N23ehrgzy35egCcw=";
      };
      "web/lattice.wasm" = parts.lattice-wasm;
      "web/${sqlite}" = pkgs.fetchurl {
        url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.6.0/sqlite3.wasm";
        hash = "sha256-E9PxHQWzm6BhinEV+0FkCl1ItjAPXT8yX1VLQr1miKQ=";
      };
      "web/${driftWorker}" = pkgs.fetchurl {
        url = "https://github.com/simolus3/drift/releases/download/drift-2.35.0/drift_worker.js";
        hash = "sha256-3wBm51Njqb7VmhTu273tQhwfWRD4N5gS3xZHFqoubu0=";
      };
    };
    defines = {
      "ownsecret.sqlite" = sqlite;
      "ownsecret.driftWorker" = driftWorker;
      "ownsecret.updates" = updates.push;
      "ownsecret.updateFiles" = updates.files;
    };
    patches = {
      # Its ciphers over FFI are no code for a browser.
      kpasslib = ''
        substituteInPlace lib/kpasslib.dart \
          --replace-fail "export 'src/crypto/ffi/crypto_ffi.dart';" \
            "export 'src/crypto/ffi/crypto_ffi.dart' if (dart.library.js_interop) 'src/crypto/crypto_engine.dart';"
      '';
      # As it is: pubspec.yaml says where SQLite comes from, and nixpkgs' own patch of the package lacks this
      # version.
      sqlite3 = "";
    };
    # The app's own stores against the real server, which has the database that an earlier one left, and
    # the devices of an earlier app: their account moves, and what comes after works.
    testParts = 3;
    beforeTests = ''
      # For mobile/hook/build.dart, which looks for it by this name.
      export PATH="${pkgs.clang}/bin:$PATH"
      # What the app says of itself to each system is tested too.
      cp -r --no-preserve=mode ${../mobile/android} android
      cp -r --no-preserve=mode ${../mobile/ios} ios
      cp -r --no-preserve=mode ${../mobile/macos} macos
      if [ "$part" = 1 ]; then
      dart format --output=none --set-exit-if-changed hook server_test
      ${pkgs.sqlite}/bin/sqlite3 "$TMPDIR/earlier.db" < server_test/recorded/earlier-accounts.sql
      ${parts.ownsecret-server}/bin/ownsecret-server serve --port 18443 --database "$TMPDIR/earlier.db" \
        --existing-database --behind-proxy --open-registration &
      serving=$!
      OWNSECRET_TEST_PORT=18443 flutter test --no-pub server_test
      kill "$serving"
      wait "$serving" || true
      # Nothing that was sealed before is left in the file, not even in what it no longer uses.
      ${pkgs.python3}/bin/python3 ${./former-gone.py} \
        server_test/recorded/earlier-accounts.sql "$TMPDIR/earlier.db"
      fi
    '';
  };

  # The app for a browser, as the server serves it.
  ownsecret-web = pkgs.runCommandLocal "ownsecret-web" { } ''
    cp -r --no-preserve=mode ${parts.app.web} "$out"
    cp -r --no-preserve=mode ${parts.fallback-fonts} "$out/fonts"
    bash ${./web-page.sh} "$out"
  '';

  desktop = task {
    about = "Run the app on a Linux desktop";
    on = "linux";
    run = ''exec ${parts.app.linux}/bin/ownsecret "$@"'';
  };

  # The server lets no other script run inside the page, and this one only as it is.
  page-script = check {
    tools = [
      pkgs.openssl
      pkgs.perl
    ];
    run = ''
      script="$(bash ${./page-script.sh} ${../mobile/web/index.html})"
      grep -Fq "\"$script\"" ${../backend/Page.kelp} || {
        echo "backend/Page.kelp has another hash than the script in mobile/web/index.html: $script" >&2
        exit 1
      }
    '';
  };

  # A file that only one of the two projects knows breaks the other one, which no machine here archives.
  shared-swift = check {
    run = ''
      for project in ios macos; do
        for file in ${../mobile/apple/Sources}/{App,Fill}/*.swift; do
          name="$(basename "$file")"
          grep -Fq "/* $name in Sources */," "${../mobile}/$project/Runner.xcodeproj/project.pbxproj" || {
            echo "mobile/$project/Runner.xcodeproj does not build $name" >&2
            exit 1
          }
        done
      done
    '';
  };

  xml-check = check {
    tools = [ pkgs.libxml2 ];
    run = ''
      cd ${../mobile}
      find android ios macos linux -type f \
        \( -name '*.xml' \
        -o -name '*.plist' \
        -o -name '*.entitlements' \
        -o -name '*.storyboard' \
        -o -name '*.xib' \
        -o -name '*.xcscheme' \
        -o -name '*.xcsettings' \
        -o -name '*.xcworkspacedata' \) \
        -exec xmllint --noout {} +
    '';
  };

  keepass-fixtures = task {
    about = "Rewrite the KeePass databases the app's import tests read";
    tools = [
      (pkgs.python3.withPackages (python: [ python.pykeepass ]))
      (pkgs.perl.withPackages (perl: [
        perl.FileKeePass
        perl.XMLParser
      ]))
    ];
    run = ''
      cd mobile/test/keepass
      rm -f sample.kdbx sample.kdb legacy.kdbx
      python3 ${./keepass/kdbx.py} sample.kdbx
      perl ${./keepass/kdb.pl} sample.kdb legacy.kdbx
    '';
  };
}
