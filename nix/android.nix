{
  pkgs,
  lib,
  config,
  nixpkgs,
  ...
}:
let
  androidPkgs = import nixpkgs {
    inherit (pkgs.stdenv.hostPlatform) system;
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };

  ndkVersion = "28.2.13676358";

  platformVersions = [
    "35"
    "36"
  ];

  cmakeVersion = "3.22.1";

  buildToolsVersion = "35.0.0";

  androidSdk =
    (androidPkgs.androidenv.composeAndroidPackages {
      inherit platformVersions;
      buildToolsVersions = [ buildToolsVersion ];
      includeNDK = true;
      ndkVersions = [ ndkVersion ];
      includeEmulator = false;
      includeSystemImages = false;
      includeCmake = true;
      cmakeVersions = [ cmakeVersion ];
    }).androidsdk;

  sdk = "${androidSdk}/libexec/android-sdk";

  aapt2 = "${sdk}/build-tools/${buildToolsVersion}/aapt2";

  jdk = pkgs.jdk17;

  inherit (pkgs) flutter gradle;

  buildsApk = pkgs.stdenv.hostPlatform.system == "x86_64-linux";

  apkSrc = pkgs.runCommandLocal "ownsecret-apk-src" { } ''
    cp -r ${lib.cleanSource ../mobile} "$out"
    chmod -R u+w "$out"
    mkdir -p "$out/lib/gen"
    cp -r ${config.flake.packages.proto-dart}/ownsecret "$out/lib/gen/"
    install -Dm644 ${config.flake.packages.public-suffixes} "$out/assets/public-suffixes.txt"
    mkdir -p "$out/native"
    cp -r ${config.flake.packages.sqlite-amalgamation} "$out/native/sqlite"
    cp -r ${config.flake.packages.lattice-sources} "$out/native/lattice"
    mkdir -p "$out/packages"
    cp -r ${config.flake.packages.molt-package} "$out/packages/molt"
  '';

  flutterSdkPackage =
    roots: name:
    pkgs.runCommandLocal "flutter-sdk-${name}" { passthru.packageRoot = "."; } ''
      for root in ${lib.escapeShellArgs roots}; do
        if [ -d "$root/${name}" ]; then
          ln -s "$root/${name}" "$out"
          exit 0
        fi
      done
      exit 1
    '';

  ownsecret-apk = (pkgs.buildDartApplication.override { dart = flutter; }) (finalAttrs: {
    pname = "ownsecret-apk";
    version = "0.1.0";
    src = apkSrc;

    pubspecLock = lib.importJSON ../mobile/pubspec.lock.json;

    sdkSourceBuilders.flutter =
      name:
      flutterSdkPackage [
        "${flutter}/packages"
        "${flutter}/bin/cache/pkg"
      ] name;
    sdkSourceBuilders.dart = name: flutterSdkPackage [ "${flutter.dart}/pkg" ] name;

    sdkSetupScript = ''
      export HOME="$NIX_BUILD_TOP"
      flutter config --no-analytics >/dev/null 2>&1
    '';

    nativeBuildInputs = [ gradle ];

    mitmCache = gradle.fetchDeps {
      pkg = finalAttrs.finalPackage;
      data = ../mobile/android/deps.json;
      useBwrap = false;
    };

    ANDROID_HOME = sdk;
    ANDROID_SDK_ROOT = sdk;
    JAVA_HOME = jdk;
    NIX_AAPT2_BINARY_PATH = aapt2;

    gradleFlags = [
      "-Dorg.gradle.java.home=${jdk}"
      "-Pandroid.aapt2FromMavenOverride=${aapt2}"
    ];

    gradleBuildTask = "assembleRelease";
    gradleUpdateTask = "assembleRelease";
    enableParallelBuilding = false;
    enableParallelUpdating = false;

    preBuild = ''
      gradleFlagsArray+=(
        "--project-cache-dir=$NIX_BUILD_TOP/gradle-project"
        "-Pkotlin.project.persistent.dir=$NIX_BUILD_TOP/kotlin"
      )
      gradlewFlags=()
      concatTo gradlewFlags gradleFlags gradleFlagsArray
      {
        printf '#!%s\nexec %s' ${pkgs.runtimeShell} ${gradle}/bin/gradle
        printf ' %q' "''${gradlewFlags[@]}"
        printf ' "$@"\n'
      } > android/gradlew
      chmod +x android/gradlew
      flutter build apk --release --config-only
      plugins="$NIX_BUILD_TOP/plugins"
      mkdir -p "$plugins"
      jq -r '.plugins.android[] | "\(.name)\t\(.path)"' .flutter-plugins-dependencies \
        | while IFS=$'\t' read -r name path; do
          cp -r "$path" "$plugins/$name"
          chmod -R u+w "$plugins/$name"
        done
      jq --arg plugins "$plugins" \
        '.plugins.android |= map(.path = "\($plugins)/\(.name)/")' \
        .flutter-plugins-dependencies > "$NIX_BUILD_TOP/plugins.json"
      mv "$NIX_BUILD_TOP/plugins.json" .flutter-plugins-dependencies
      cd android
    '';

    postBuild = ''
      cd ..
    '';

    dontDartBuild = true;
    dontDartInstall = true;

    installPhase = ''
      runHook preInstall
      install -Dm644 build/app/outputs/apk/release/app-release.apk "$out/ownsecret.apk"
      runHook postInstall
    '';

    meta.platforms = [ "x86_64-linux" ];
  });

  apksigner = "${pkgs.apksigner}/bin/apksigner";

  signApk = pkgs.writeShellScript "sign-apk" ''
    set -euo pipefail
    unsigned="$1"
    signed="$2"
    rm -f "$signed"
    if [ -z "''${OWNSECRET_SIGNING:-}" ]; then
      echo "sign-apk: OWNSECRET_SIGNING is not set; it names the directory holding keystore.jks and password" >&2
      exit 1
    fi
    for file in keystore.jks password; do
      if [ ! -f "$OWNSECRET_SIGNING/$file" ]; then
        echo "sign-apk: the directory OWNSECRET_SIGNING names holds no $file" >&2
        exit 1
      fi
    done
    work="$(mktemp -d)"
    trap 'rm -rf "$work"' EXIT
    ${apksigner} sign \
      --ks "$OWNSECRET_SIGNING/keystore.jks" \
      --ks-pass "file:$OWNSECRET_SIGNING/password" \
      --out "$work/signed.apk" \
      "$unsigned"
    ${apksigner} verify "$work/signed.apk"
    mkdir -p "$(dirname "$signed")"
    mv "$work/signed.apk" "$signed"
  '';

  signedApk = "build/signed/ownsecret.apk";

  refusesToSign = name: signing: missing: ''
    if OWNSECRET_SIGNING=${signing} ${signApk} ${ownsecret-apk}/ownsecret.apk "$TMPDIR/${name}.apk" 2> "$TMPDIR/${name}.err"; then
      echo "signing with ${name} succeeded" >&2
      exit 1
    fi
    cat "$TMPDIR/${name}.err"
    grep -q ${lib.escapeShellArg missing} "$TMPDIR/${name}.err"
    test ! -e "$TMPDIR/${name}.apk"
  '';

  apk-signing = pkgs.runCommandLocal "apk-signing" { nativeBuildInputs = [ jdk ]; } ''
    set -euo pipefail
    keys="$TMPDIR/keys"
    mkdir -p "$keys"
    printf 'check-password' > "$keys/password"

    ${refusesToSign "no-directory" "" "OWNSECRET_SIGNING is not set"}
    ${refusesToSign "no-keystore" "$keys" "holds no keystore.jks"}

    keytool -genkeypair -keystore "$keys/keystore.jks" -storetype JKS \
      -storepass check-password -keypass check-password \
      -alias check -keyalg RSA -keysize 2048 -validity 1 -dname CN=check
    keytool -exportcert -keystore "$keys/keystore.jks" -storepass check-password \
      -alias check -file "$TMPDIR/check.der"
    expected="$(sha256sum "$TMPDIR/check.der" | cut -d' ' -f1)"

    mv "$keys/password" "$TMPDIR/password"
    ${refusesToSign "no-password" "$keys" "holds no password"}
    mv "$TMPDIR/password" "$keys/password"

    OWNSECRET_SIGNING="$keys" ${signApk} ${ownsecret-apk}/ownsecret.apk "$TMPDIR/signed.apk"
    ${apksigner} verify --print-certs "$TMPDIR/signed.apk" > "$TMPDIR/certs"
    cat "$TMPDIR/certs"
    test "$(grep -c 'certificate SHA-256 digest:' "$TMPDIR/certs")" = 1
    grep -q "certificate SHA-256 digest: $expected" "$TMPDIR/certs"
    touch "$out"
  '';
in
{
  flake.packages = lib.optionalAttrs buildsApk {
    inherit ownsecret-apk;
  };

  flake.output.checks = lib.optionalAttrs buildsApk {
    inherit apk-signing;
  };

  tasks = {
    apk = {
      description = "Build the Android APK, to install on a phone by hand";
      body = ''
        set -euo pipefail
        cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"

        ${lib.getExe config.flake.apps.codegen}

        export ANDROID_HOME='${sdk}'
        export ANDROID_SDK_ROOT="$ANDROID_HOME"
        export JAVA_HOME='${jdk}'

        GRADLE_USER_HOME="''${XDG_CACHE_HOME:-$HOME/.cache}/ownsecret/gradle"
        export GRADLE_USER_HOME
        mkdir -p "$GRADLE_USER_HOME"
        cat > "$GRADLE_USER_HOME/gradle.properties" <<EOF
        android.aapt2FromMavenOverride=$ANDROID_HOME/build-tools/${buildToolsVersion}/aapt2
        org.gradle.java.home=$JAVA_HOME
        EOF

        cd mobile
        rm -rf native/sqlite
        mkdir -p native
        cp -r ${config.flake.packages.sqlite-amalgamation} native/sqlite
        chmod -R u+w native/sqlite
        ${pkgs.flutter}/bin/flutter build apk --release

        apk="$PWD/build/app/outputs/flutter-apk/app-release.apk"
        test -f "$apk"
        printf '%s\n' "$apk"
      '';
    };
  }
  // lib.optionalAttrs buildsApk {
    android-deps = {
      description = "Rewrite the Android build's Gradle and Maven dependency lockfile, which the APK check reads";
      body = ''
        set -euo pipefail
        cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
        ${ownsecret-apk.mitmCache.updateScript}
        # Lists of all versions there are, which only lint asks for, and which Google writes anew
        # every few weeks: their hashes would soon be wrong, and lint does without.
        lock=mobile/android/deps.json
        ${pkgs.jq}/bin/jq --indent 1 'with_entries(.value |=
          if type == "object" then with_entries(select(.key | test("(^|/)(group-index|master-index|index/snapshot)$") | not)) else . end)
          | with_entries(select(.value != {}))' "$lock" > "$lock.new"
        mv "$lock.new" "$lock"
      '';
    };

    sign-apk = {
      description = "Sign the APK the check builds with the key in the directory OWNSECRET_SIGNING names, and print where the signed APK is";
      body = ''
        set -euo pipefail
        cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
        ${signApk} ${ownsecret-apk}/ownsecret.apk ${signedApk}
        printf '%s\n' ${signedApk}
      '';
    };

    publish-apk = {
      description = "Sign the APK as sign-apk does and publish it to the repository's standing GitHub release, tagged latest, at the commit checked out; needs GH_TOKEN and OWNSECRET_SIGNING";
      body = ''
        set -euo pipefail
        cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
        : "''${GH_TOKEN:?publish-apk needs GH_TOKEN, a token with write access to the repository contents}"
        ${lib.getExe config.flake.apps.sign-apk}

        gh=${pkgs.gh}/bin/gh
        commit="$(${pkgs.git}/bin/git rev-parse HEAD)"

        if "$gh" api 'repos/{owner}/{repo}/git/ref/tags/latest' --silent 2>/dev/null; then
          "$gh" api --method PATCH 'repos/{owner}/{repo}/git/refs/tags/latest' \
            -f sha="$commit" -F force=true --silent
        else
          "$gh" api --method POST 'repos/{owner}/{repo}/git/refs' \
            -f ref=refs/tags/latest -f sha="$commit" --silent
        fi

        if "$gh" release view latest >/dev/null 2>&1; then
          "$gh" release upload latest ${signedApk} --clobber
        else
          "$gh" release create latest ${signedApk} \
            --verify-tag --title 'OwnSecret (latest main)' --notes ""
        fi
      '';
    };
  };
}
