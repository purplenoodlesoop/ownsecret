# ML-KEM-768 and ML-DSA-65 for the apps: mlkem-native and mldsa-native as they are released, and one
# WebAssembly module of them for the browser.
{
  check,
  task,
  parts,
  pkgs,
  lib,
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

  inherit (pkgs.llvmPackages) clang-unwrapped;

  # The compiler's own headers, and no C library: the code needs none.
  headers = "${lib.getLib clang-unwrapped}/lib/clang/${lib.versions.major clang-unwrapped.version}";

  python = pkgs.python3.withPackages (ps: [
    ps.cryptography
    ps.pynacl
  ]);
in
{
  # Where the app's build hook looks for them, under mobile/native.
  lattice-sources = pkgs.runCommandLocal "ownsecret-lattice-${version}" { } ''
    mkdir "$out"
    cp -r ${release "mlkem-native" "sha256-c6j7lfbknvknnqMy32UfRuiwxtYNzNfBBzXQMhcyrnY="}/mlkem "$out/mlkem"
    cp -r ${release "mldsa-native" "sha256-02qVNFZ45WHjjAYfEcEvykr+HlS/OJCpFprwTGtUGjc="}/mldsa "$out/mldsa"
  '';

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
          -Ilattice/freestanding -I${parts.lattice-sources}/mlkem -I${parts.lattice-sources}/mldsa \
          -Wl,--no-entry -Wl,-z,stack-size=1048576 -Wl,--strip-all -o "$out" \
          lattice/lattice.c lattice/freestanding/room.c \
          ${parts.lattice-sources}/mlkem/mlkem_native.c ${parts.lattice-sources}/mldsa/mldsa_native.c
      '';

  # The formats a third time, over OpenSSL and libsodium.
  vectors-check = check {
    tools = [ python ];
    run = "python3 -I ${./vectors.py} check ${../vectors}";
  };

  vectors = task {
    about = "Make the shared cases of the formats anew, in vectors/";
    tools = [ python ];
    run = "python3 -I nix/vectors.py make vectors";
  };
}
