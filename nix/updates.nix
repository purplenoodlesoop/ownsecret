# The app updates itself with molt: its package, which the app is built with, and the task that signs what
# a release holds as an update.
{
  pkgs,
  lib,
  molt,
  ...
}:
let
  tools = [
    molt.packages.${pkgs.stdenv.hostPlatform.system}.molt
    pkgs.aapt
    pkgs.coreutils
    pkgs.gh
    pkgs.gnugrep
    pkgs.gnused
  ];
in
{
  flake.packages.molt-package = pkgs.runCommandLocal "molt-package" { } ''
    mkdir "$out"
    cd ${molt}
    cp -r pubspec.yaml LICENSE lib bin android macos "$out"
  '';

  tasks.publish-update = {
    description = "On a Mac: sign the published APK, and the Mac app that macos-release made, as updates of the app, and put them onto the release; with a folder, into that instead";
    body = ''
      set -euo pipefail
      asked=("$@")
      if [ "''${#asked[@]}" -gt 0 ]; then
        asked=("$(cd "''${asked[0]}" && pwd)")
      fi
      cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
      export PATH="${lib.makeBinPath tools}:$PATH"
      exec ${pkgs.bash}/bin/bash ${./publish-update.sh} "''${asked[@]}"
    '';
  };
}
