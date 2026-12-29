import "dart:io";

import "package:code_assets/code_assets.dart";
import "package:hooks/hooks.dart";
import "package:native_toolchain_c/native_toolchain_c.dart";

void main(List<String> arguments) => build(arguments, (input, output) async {
  if (!input.config.buildCodeAssets) {
    return;
  }
  const mlkem = "native/lattice/mlkem";
  const mldsa = "native/lattice/mldsa";
  if (!File.fromUri(input.packageRoot.resolve("$mlkem/mlkem_native.c"))
      .existsSync()) {
    throw StateError(
      "native/lattice is missing: run `nix run .#generate`, which puts "
      "mlkem-native and mldsa-native there.",
    );
  }
  final isApple =
      input.config.code.targetOS == OS.iOS ||
      input.config.code.targetOS == OS.macOS;
  await CBuilder.library(
    name: "ownsecret_lattice",
    assetName: "lattice/model/lattice_library.dart",
    sources: const [
      "lattice/lattice.c",
      "$mlkem/mlkem_native.c",
      "$mldsa/mldsa_native.c",
    ],
    includes: const ["lattice", mlkem, mldsa],
    defines: const {
      "MLK_CONFIG_PARAMETER_SET": "768",
      "MLK_CONFIG_NAMESPACE_PREFIX": "lattice_mlkem",
      "MLK_CONFIG_NO_RANDOMIZED_API": null,
      "MLD_CONFIG_PARAMETER_SET": "65",
      "MLD_CONFIG_NAMESPACE_PREFIX": "lattice_mldsa",
      "MLD_CONFIG_NO_RANDOMIZED_API": null,
    },
    flags: [
      "-fvisibility=hidden",
      if (isApple) ...const [
        "-headerpad_max_install_names",
        "-install_name",
        "@rpath/libownsecret_lattice.dylib",
      ],
    ],
  ).run(input: input, output: output);
});
