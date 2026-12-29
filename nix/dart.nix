{
  pkgs,
  lib,
  config,
  ownsecret,
  ...
}:
let
  sqlite-amalgamation = pkgs.stdenvNoCC.mkDerivation {
    pname = "sqlite-amalgamation";
    version = "3530300";
    src = pkgs.fetchurl {
      url = "https://sqlite.org/2026/sqlite-amalgamation-3530300.zip";
      hash = "sha256-ZGQh4SqsEQKC74zGjxpi1LsV/HuPCdoLU+Ke5pBQBDE=";
    };
    nativeBuildInputs = [ pkgs.unzip ];
    installPhase = ''
      install -Dm644 -t "$out" sqlite3.c sqlite3.h
    '';
  };

  customSourceBuilders = {
    kpasslib =
      { version, src, ... }:
      pkgs.stdenvNoCC.mkDerivation {
        pname = "kpasslib";
        inherit version src;
        inherit (src) passthru;

        postPatch = ''
          substituteInPlace lib/kpasslib.dart \
            --replace-fail "export 'src/crypto/ffi/crypto_ffi.dart';" \
              "export 'src/crypto/ffi/crypto_ffi.dart' if (dart.library.js_interop) 'src/crypto/crypto_engine.dart';"
        '';

        installPhase = ''
          runHook preInstall
          cp -r . "$out"
          runHook postInstall
        '';
      };
  };

  appSrc = pkgs.runCommandLocal "ownsecret-app-src" { } ''
    cp -r ${lib.cleanSource ../mobile} "$out"
    chmod -R u+w "$out"
    mkdir -p "$out/lib/gen"
    cp -r ${config.flake.packages.proto-dart}/ownsecret "$out/lib/gen/"
    cp -r ${ownsecret.vectorsSrc} "$out/vectors"
    install -Dm644 ${config.flake.packages.public-suffixes} "$out/assets/public-suffixes.txt"
    mkdir -p "$out/native"
    cp -r ${config.flake.packages.lattice-sources} "$out/native/lattice"
    mkdir -p "$out/packages"
    cp -r ${config.flake.packages.molt-package} "$out/packages/molt"
  '';

  ownsecret-app = pkgs.flutter.buildFlutterApplication {
    pname = "ownsecret";
    version = "0.1.0";
    src = appSrc;

    pubspecLock = lib.importJSON ../mobile/pubspec.lock.json;
    inherit customSourceBuilders;

    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [
      pkgs.libsecret
      pkgs.jsoncpp
    ];
    runtimeDependencies = [ pkgs.sqlite ];

    doCheck = true;
    checkPhase = ''
      runHook preCheck
      export LD_LIBRARY_PATH=${lib.makeLibraryPath [ pkgs.sqlite ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
      dart analyze
      flutter test
      dart format --output=none --set-exit-if-changed hook lib server_test test
      runHook postCheck
    '';

    meta = {
      description = "OwnSecret, the app";
      mainProgram = "ownsecret";
      platforms = lib.platforms.linux;
    };
  };
  # The app's own stores against the real server, which has the database that an earlier one left, and
  # the devices of an earlier app: their account moves, and what comes after works.
  moves-an-earlier-account = ownsecret-app.overrideAttrs (old: {
    pname = "ownsecret-moves-an-earlier-account";
    nativeBuildInputs = old.nativeBuildInputs ++ [
      pkgs.sqlite
      pkgs.curl
      config.flake.packages.ownsecret-server
    ];
    outputs = [ "out" ];
    dontBuild = true;
    checkPhase = ''
      runHook preCheck
      export LD_LIBRARY_PATH=${lib.makeLibraryPath [ pkgs.sqlite ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
      export OWNSECRET_TEST_PORT=18443
      sqlite3 "$TMPDIR/earlier.db" < server_test/recorded/earlier-accounts.sql
      ownsecret-server serve --port "$OWNSECRET_TEST_PORT" --database "$TMPDIR/earlier.db" \
        --existing-database --behind-proxy --open-registration &
      serving=$!
      flutter test server_test
      kill "$serving"
      wait "$serving" || true
      # Nothing that was sealed before is left in the file, not even in what it no longer uses.
      ${pkgs.python3}/bin/python3 ${./former-gone.py} \
        server_test/recorded/earlier-accounts.sql "$TMPDIR/earlier.db"
      runHook postCheck
    '';
    installPhase = "touch $out";
    dontFixup = true;
  });

  sqlite-wasm-name = "sqlite3-3.6.0.wasm";

  sqlite-wasm = pkgs.fetchurl {
    url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.6.0/sqlite3.wasm";
    hash = "sha256-E9PxHQWzm6BhinEV+0FkCl1ItjAPXT8yX1VLQr1miKQ=";
  };

  drift-worker-name = "drift_worker-2.35.0.js";

  drift-worker = pkgs.fetchurl {
    url = "https://github.com/simolus3/drift/releases/download/drift-2.35.0/drift_worker.js";
    hash = "sha256-3wBm51Njqb7VmhTu273tQhwfWRD4N5gS3xZHFqoubu0=";
  };

  ownsecret-web = pkgs.flutter.buildFlutterApplication {
    pname = "ownsecret-web";
    version = "0.1.0";
    src = appSrc;

    pubspecLock = lib.importJSON ../mobile/pubspec.lock.json;
    inherit customSourceBuilders;

    targetFlutterPlatform = "web";

    flutterBuildFlags = [
      "--wasm"
      "--no-web-resources-cdn"
      "--dart-define=ownsecret.sqlite=${sqlite-wasm-name}"
      "--dart-define=ownsecret.driftWorker=${drift-worker-name}"
    ];

    preBuild = ''
      install -m644 ${sqlite-wasm} web/${sqlite-wasm-name}
      install -m644 ${drift-worker} web/${drift-worker-name}
      install -m644 ${config.flake.packages.lattice-wasm} web/lattice.wasm
    '';

    postInstall = ''
      cp -r --no-preserve=mode ${config.flake.packages.fallback-fonts} "$out/fonts"
      bash ${./web-page.sh} "$out"
    '';

    meta.description = "OwnSecret, the app, for a web browser";
  };
in
{
  flake.packages = {
    inherit sqlite-amalgamation ownsecret-web;
  }
  // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    inherit ownsecret-app;
  };

  flake.output.checks = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    inherit moves-an-earlier-account;
  };
}
