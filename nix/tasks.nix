{
  pkgs,
  config,
  kelp,
  ...
}:
let
  tools = kelp.packages.${pkgs.stdenv.hostPlatform.system};

  reroot = ''
    set -euo pipefail
    cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
  '';

  nix = "${pkgs.nix}/bin/nix";
in
{
  tasks = {
    codegen = {
      description = "Write the contract's bindings, the shared vectors, the public suffix list, the lattice code and molt into the tree. The server's bindings are committed";
      body = ''
        ${reroot}
        backend="$(${nix} build --no-link --print-out-paths .#proto-kelp)"
        dart="$(${nix} build --no-link --print-out-paths .#proto-dart)"
        rm -rf backend/Ownsecret mobile/lib/gen
        mkdir -p mobile/lib/gen
        cp -r "$backend"/Ownsecret backend/
        cp -r "$dart"/ownsecret mobile/lib/gen/
        chmod -R u+w backend/Ownsecret mobile/lib/gen
        rm -rf mobile/vectors
        cp -r vectors mobile/vectors
        suffixes="$(${nix} build --no-link --print-out-paths .#public-suffixes)"
        rm -rf mobile/assets
        mkdir -p mobile/assets
        cp "$suffixes" mobile/assets/public-suffixes.txt
        lattice="$(${nix} build --no-link --print-out-paths .#lattice-sources)"
        rm -rf mobile/native/lattice
        mkdir -p mobile/native
        cp -r "$lattice" mobile/native/lattice
        chmod -R u+w mobile/native/lattice
        molt="$(${nix} build --no-link --print-out-paths .#molt-package)"
        if [ -e mobile/packages/molt ]; then
          chmod -R u+w mobile/packages/molt
          rm -rf mobile/packages/molt
        fi
        mkdir -p mobile/packages
        cp -r "$molt" mobile/packages/molt
        chmod -R u+w mobile/packages/molt
      '';
    };

    fmt = {
      description = "Format Nix, Kelp, the contract and Dart";
      body = ''
        ${reroot}
        ${pkgs.nixfmt}/bin/nixfmt flake.nix nix/*.nix nixos/*.nix
        ${tools.kelp}/bin/kelp fmt backend
        ${pkgs.buf}/bin/buf format --write
        (cd mobile && ${pkgs.flutter}/bin/dart format hook lib server_test test)
      '';
    };

    pubspec-lock = {
      description = "Rewrite the Dart lockfile's JSON form, which the build reads";
      body = ''
        ${reroot}
        (cd mobile && ${pkgs.flutter}/bin/flutter pub get)
        ${pkgs.yq}/bin/yq . mobile/pubspec.lock > mobile/pubspec.lock.json
      '';
    };

    proto-baseline = {
      description = "Rewrite the image the breaking-change check is run against";
      body = ''
        ${reroot}
        ${pkgs.buf}/bin/buf build -o buf.baseline.binpb
      '';
    };

    dart-codegen = {
      description = "Run the Dart generators, whose output is committed";
      body = ''
        ${reroot}
        cd mobile
        ${pkgs.flutter}/bin/flutter pub get
        ${pkgs.flutter}/bin/flutter pub run build_runner build
      '';
    };

    builds-without-account = {
      description = "Evaluate the server, the APK and the macOS build in an empty store with no credentials, as a checkout with no account would";
      body = ''
        ${reroot}
        scratch="$(${pkgs.coreutils}/bin/mktemp -d)"
        trap '${pkgs.coreutils}/bin/chmod -R u+w "$scratch"; ${pkgs.coreutils}/bin/rm -rf "$scratch"' EXIT
        ${pkgs.coreutils}/bin/mkdir -p "$scratch/home" "$scratch/config" "$scratch/cache" "$scratch/etc"
        echo "experimental-features = nix-command flakes" > "$scratch/etc/nix.conf"
        : > "$scratch/config/nix.conf"
        without_account() {
          ${pkgs.coreutils}/bin/env -u NIX_CONFIG \
            HOME="$scratch/home" \
            XDG_CONFIG_HOME="$scratch/config" \
            XDG_CACHE_HOME="$scratch/cache" \
            NIX_CONF_DIR="$scratch/etc" \
            NIX_USER_CONF_FILES="$scratch/config/nix.conf" \
            ${nix} eval --store "$scratch/store" --raw ".#$1"
        }
        for output in \
          packages.x86_64-linux.ownsecret-apk.drvPath \
          apps.x86_64-linux.sign-apk.program \
          apps.aarch64-darwin.macos-app.program \
          packages.x86_64-linux.ownsecret-server.drvPath \
          packages.aarch64-darwin.proto-dart.drvPath; do
          without_account "$output" > /dev/null
          printf '%s\n' "$output evaluates"
        done
      '';
    };

    server = {
      description = "Run the server";
      body = ''
        ${reroot}
        ${nix} run --print-build-logs .#ownsecret-server -- "$@"
      '';
    };

    app = {
      description = "Run the app";
      body = ''
        ${reroot}
        ${nix} run --print-build-logs .#ownsecret-app -- "$@"
      '';
    };

    check = {
      description = "Run everything the gate runs";
      body = ''
        ${reroot}
        ${nix} flake check --print-build-logs
      '';
    };
  };

  flake.shell = [
    pkgs.buf
    pkgs.flutter
    pkgs.git
    tools.kelp
    pkgs.nixfmt
    pkgs.yq
  ];
}
