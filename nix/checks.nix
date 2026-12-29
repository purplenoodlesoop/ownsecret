{
  pkgs,
  lib,
  config,
  ownsecret,
  ...
}:
let
  root = lib.cleanSource ../.;

  buf = check: ''
    export HOME="$TMPDIR"
    cd ${root}
    ${pkgs.buf}/bin/buf ${check}
    touch "$out"
  '';
in
{
  # What is slow has a job of its own in CI, and all others share the part `rest`.
  ci.parts = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    ownsecret-apk = [
      "ownsecret-apk"
      "apk-signing"
    ];
    app = [ "ownsecret-app" ];
    browser = [ "browser" ];
    machine = [ "nixos" ];
    move = [ "moves-an-earlier-account" ];
    webkit = [ "webkit" ];
  };

  flake.output.checks =
    config.flake.packages
    // {
      buf-lint = pkgs.runCommandLocal "buf-lint" { } (buf "lint");

      buf-format = pkgs.runCommandLocal "buf-format" { } (buf "format --diff --exit-code");

      buf-breaking = pkgs.runCommandLocal "buf-breaking" { } (
        buf "breaking --against ${root}/buf.baseline.binpb"
      );

      fmt-check = pkgs.runCommandLocal "fmt-check" { } ''
        cd ${root}
        ${pkgs.nixfmt}/bin/nixfmt --check flake.nix nix/*.nix nixos/*.nix
        touch "$out"
      '';

      xml-check = pkgs.runCommandLocal "xml-check" { } ''
        cd ${root}
        find mobile/android mobile/ios mobile/macos mobile/linux -type f \
          \( -name '*.xml' \
          -o -name '*.plist' \
          -o -name '*.entitlements' \
          -o -name '*.storyboard' \
          -o -name '*.xib' \
          -o -name '*.xcscheme' \
          -o -name '*.xcsettings' \
          -o -name '*.xcworkspacedata' \) \
          -exec ${pkgs.libxml2}/bin/xmllint --noout {} +
        touch "$out"
      '';
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      nixos = import ./nixos-test.nix { inherit pkgs config ownsecret; };
      browser = import ./browser-test.nix { inherit pkgs config; };
      webkit = import ./webkit-check.nix { inherit pkgs lib config; };
    };
}
