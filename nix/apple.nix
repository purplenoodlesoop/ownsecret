{
  pkgs,
  lib,
  config,
}:
let
  xcodebuild = "/usr/bin/xcodebuild";

  copySdk = "${pkgs.rsync}/bin/rsync --archive --copy-unsafe-links --chmod=Du+rwx,Fu+rw";
in
{
  needsAMac = task: ''
    set -euo pipefail
    printf '%s\n' '${task} needs a Mac: Xcode links and signs the bundle, and Xcode runs on macOS only.' >&2
    exit 1
  '';

  ready = task: ''
    if ! ${xcodebuild} -version >/dev/null 2>&1; then
      printf '%s\n' '${task} needs Xcode, and ${xcodebuild} does not answer: install Xcode and point xcode-select at it.' >&2
      exit 1
    fi

    FLUTTER_ROOT="''${XDG_CACHE_HOME:-$HOME/.cache}/ownsecret/flutter/${baseNameOf pkgs.flutter.outPath}"
    export FLUTTER_ROOT
    if [ ! -d "$FLUTTER_ROOT" ]; then
      printf '%s\n' "${task}: copying the Flutter SDK into $FLUTTER_ROOT" >&2
      staging="$FLUTTER_ROOT.staging.$$"
      trap 'rm -rf "$staging"' EXIT
      rm -rf "$staging"
      mkdir -p "$staging"
      ${copySdk} '${pkgs.flutter}/' "$staging/"

      rm -f "$staging/bin/dart"
      ln -s cache/dart-sdk/bin/dart "$staging/bin/dart"

      if [ -d "$FLUTTER_ROOT" ]; then
        rm -rf "$staging"
      else
        mv "$staging" "$FLUTTER_ROOT"
      fi
    fi

    ${lib.getExe config.flake.apps.codegen}
  '';
}
