{
  pkgs,
  lib,
  config,
  ...
}:
let
  apple = import ./apple.nix { inherit pkgs lib config; };

  public-suffixes = pkgs.runCommandLocal "public-suffixes" { } ''
    ${pkgs.python3Minimal}/bin/python3 - \
      ${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat > "$out" <<'EOF'
    import sys

    def plain(label):
        return label if label.isascii() else "xn--" + label.encode("punycode").decode()

    with open(sys.argv[1], encoding="utf-8") as listed:
        rules = [line.split()[0] for line in listed if line.strip() and not line.startswith("//")]

    for rule in sorted({".".join(plain(label) for label in rule.lower().split(".")) for rule in rules}):
        print(rule)
    EOF
    test "$(wc -l < "$out")" -gt 5000
  '';

  kotlin = ../mobile/android/app/src/main/kotlin/com/example/ownsecret/fill/Sites.kt;
in
{
  flake.packages = { inherit public-suffixes; };

  tasks.fill-apple = {
    description = "Test the Swift part of filling in passwords, on a Mac";
    body =
      if pkgs.stdenv.hostPlatform.isDarwin then
        ''
          set -euo pipefail
          cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
          ${lib.getExe config.flake.apps.codegen}
          /usr/bin/xcrun swift test --package-path mobile/apple
        ''
      else
        apple.needsAMac "fill-apple";
  };

  flake.output.checks.fill-kotlin =
    pkgs.runCommandLocal "fill-kotlin" { nativeBuildInputs = [ pkgs.kotlin ]; }
      ''
        export HOME="$TMPDIR"
        kotlinc ${kotlin} ${./fill/SitesTest.kt} -include-runtime -d sites.jar
        ${pkgs.jdk17_headless}/bin/java -jar sites.jar ${public-suffixes} ${../vectors}
        touch "$out"
      '';
}
