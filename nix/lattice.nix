# ML-KEM-768 and ML-DSA-65 for the apps: mlkem-native and mldsa-native as they are released, and one
# WebAssembly module of them for the browser.
{
  pkgs,
  lib,
  ownsecret,
  ...
}:
let
  version = "2.1.0";

  release =
    name: hash:
    pkgs.fetchFromGitHub {
      owner = "pq-code-package";
      repo = name;
      rev = "v${version}";
      inherit hash;
    };

  # Where the app's build hook looks for them, under mobile/native.
  lattice-sources = pkgs.runCommandLocal "ownsecret-lattice-${version}" { } ''
    mkdir "$out"
    cp -r ${release "mlkem-native" "sha256-c6j7lfbknvknnqMy32UfRuiwxtYNzNfBBzXQMhcyrnY="}/mlkem "$out/mlkem"
    cp -r ${release "mldsa-native" "sha256-02qVNFZ45WHjjAYfEcEvykr+HlS/OJCpFprwTGtUGjc="}/mldsa "$out/mldsa"
  '';

  inherit (pkgs.llvmPackages) clang-unwrapped;

  # The compiler's own headers, and no C library: the code needs none.
  headers = "${lib.getLib clang-unwrapped}/lib/clang/${lib.versions.major clang-unwrapped.version}";

  # The same names and sizes as in mobile/hook/build.dart.
  lattice-wasm =
    pkgs.runCommand "lattice.wasm"
      {
        nativeBuildInputs = [
          clang-unwrapped
          pkgs.lld
        ];
      }
      ''
        cp -r ${../mobile/lattice} lattice
        clang --target=wasm32-unknown-unknown -resource-dir ${headers} \
          -ffreestanding -nostdlib -O2 -mbulk-memory -Wall -Werror \
          -DMLK_CONFIG_PARAMETER_SET=768 -DMLK_CONFIG_NAMESPACE_PREFIX=lattice_mlkem \
          -DMLK_CONFIG_NO_RANDOMIZED_API \
          -DMLD_CONFIG_PARAMETER_SET=65 -DMLD_CONFIG_NAMESPACE_PREFIX=lattice_mldsa \
          -DMLD_CONFIG_NO_RANDOMIZED_API \
          -Ilattice/freestanding -I${lattice-sources}/mlkem -I${lattice-sources}/mldsa \
          -Wl,--no-entry -Wl,-z,stack-size=1048576 -Wl,--strip-all -o "$out" \
          lattice/lattice.c lattice/freestanding/room.c \
          ${lattice-sources}/mlkem/mlkem_native.c ${lattice-sources}/mldsa/mldsa_native.c
      '';

  python = pkgs.python3.withPackages (ps: [
    ps.cryptography
    ps.pynacl
  ]);
in
{
  flake.packages = { inherit lattice-sources lattice-wasm; };

  # The formats a third time, over OpenSSL and libsodium.
  flake.output.checks.vectors = pkgs.runCommandLocal "ownsecret-vectors" { } ''
    ${python}/bin/python3 -I ${./vectors.py} check ${ownsecret.vectorsSrc}
    touch "$out"
  '';

  tasks.apple-lattice = {
    description = "On a Mac with macOS 26 or later: hold the ML-KEM and ML-DSA of the system to vectors/";
    body = ''
      cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
      work="$(mktemp -d)"
      trap 'rm -rf "$work"' EXIT
      # The Xcode of the machine, and not what Nix sets.
      env -u SDKROOT -u DEVELOPER_DIR /usr/bin/xcrun swiftc -parse-as-library -O -o "$work/check" \
        mobile/lattice/apple/Lattice.swift mobile/lattice/apple/check.swift
      "$work/check" vectors
    '';
  };

  tasks.vectors = {
    description = "Make the shared cases of the formats anew, in vectors/";
    body = ''
      cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
      ${python}/bin/python3 -I nix/vectors.py make vectors
    '';
  };
}
