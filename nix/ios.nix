{
  pkgs,
  lib,
  config,
  ...
}:
let
  apple = import ./apple.nix { inherit pkgs lib config; };

  exporting = pkgs.writeText "ownsecret-export-options.plist" (
    lib.generators.toPlist { escape = true; } {
      method = "app-store-connect";
      destination = "export";
      signingStyle = "automatic";
      teamID = "@team@";
      uploadSymbols = true;
    }
  );

  build = ''
    set -euo pipefail
    cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"

    # App Store Connect takes a build only under a number higher than the last.
    number="$(date -u +%Y%m%d%H%M)"
    signed=yes
    for asked in "$@"; do
      case "$asked" in
        --unsigned) signed=no ;;
        *)
          printf '%s\n' "ios-archive takes --unsigned and nothing else, not $asked" >&2
          exit 1
          ;;
      esac
    done

    team="''${OWNSECRET_APPLE_TEAM:-}"
    if [ "$signed" = yes ] && [ -z "$team" ]; then
      printf '%s\n' 'ios-archive signs for the Apple team OWNSECRET_APPLE_TEAM names; --unsigned archives without one.' >&2
      exit 1
    fi

    ${apple.ready "ios-archive"}

    cd mobile
    signing=(--no-codesign)
    if [ "$signed" = yes ]; then
      printf 'DEVELOPMENT_TEAM = %s\n' "$team" > ios/Flutter/Team.xcconfig
      options="$(mktemp -d)/ExportOptions.plist"
      sed "s/@team@/$team/" ${exporting} > "$options"
      signing=(--export-options-plist "$options")
    fi
    ${pkgs.flutter}/bin/flutter build ipa --release --build-number="$number" "''${signing[@]}"

    printf '%s\n' "$PWD/build/ios/archive/Runner.xcarchive"
    shopt -s nullglob
    printf '%s\n' "$PWD"/build/ios/ipa/*.ipa
  '';
in
{
  tasks.ios-archive = {
    description = "Archive the iOS app and export it signed for TestFlight, or only archive it with --unsigned";
    body = if pkgs.stdenv.hostPlatform.isDarwin then build else apple.needsAMac "ios-archive";
  };
}
