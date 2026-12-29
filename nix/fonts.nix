# The fonts of the web version for letters that the app's own font lacks: emoji, Chinese, Japanese,
# Korean and many more, in the 724 small files that Flutter knows by name. A browser fetches one only
# when a text needs it, and from the server, never from Google.
{ pkgs, ... }:
let
  list = "${pkgs.flutter}/bin/cache/flutter_web_sdk/lib/_engine/engine";

  names = ''
    grep -rhoE "[a-z0-9]+/v[0-9]+/[A-Za-z0-9_.-]+\.(woff2|ttf|otf)" \
      ${list}/font_fallback_data.dart ${list}/canvaskit/fonts.dart | sort -u > names
    test "$(wc -l < names)" -gt 700
  '';

  # What the names say does not change with Flutter's version alone, so the hash stands for the files.
  # `fallback-fonts` below notices when a new Flutter wants others.
  fetched =
    pkgs.runCommand "ownsecret-fetched-fonts"
      {
        nativeBuildInputs = [
          pkgs.cacert
          pkgs.curl
        ];
        outputHashMode = "recursive";
        outputHashAlgo = "sha256";
        outputHash = "sha256-iaXlVfi5Qrv1iBbC6j/YOQ9U71044dqONCnfKSdtF9c=";
      }
      ''
        ${names}
        sed 's#.*#url = "https://fonts.gstatic.com/s/&"\noutput = "&"#' names > wanted
        mkdir "$out"
        cd "$out"
        curl --silent --show-error --fail --retry 5 --retry-all-errors \
          --create-dirs --parallel --parallel-max 20 --config "$NIX_BUILD_TOP/wanted"
      '';

  fallback-fonts = pkgs.runCommandLocal "ownsecret-fallback-fonts" { } ''
    ${names}
    while read -r name; do
      test -s "${fetched}/$name" || {
        echo "Flutter wants $name, which nix/fonts.nix has not: give it a new hash"
        exit 1
      }
    done < names
    cp -r ${fetched} "$out"
    chmod u+w "$out"
    # Noto is under the first, Roboto under the second.
    cp ${pkgs.spdx-license-list-data.text}/text/OFL-1.1.txt "$out/OFL-1.1.txt"
    cp ${pkgs.spdx-license-list-data.text}/text/Apache-2.0.txt "$out/Apache-2.0.txt"
  '';
in
{
  flake.packages = { inherit fallback-fonts; };
}
