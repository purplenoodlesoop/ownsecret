{
  pkgs,
  lib,
  config,
  ...
}:
let
  apple = import ./apple.nix { inherit pkgs lib config; };

  build = ''
    set -euo pipefail
    cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"

    signed=no
    for asked in "$@"; do
      case "$asked" in
        --signed) signed=yes ;;
        *)
          printf '%s\n' "macos-app takes --signed and nothing else, not $asked" >&2
          exit 1
          ;;
      esac
    done

    team="''${OWNSECRET_APPLE_TEAM:-}"
    if [ "$signed" = yes ] && [ -z "$team" ]; then
      printf '%s\n' 'macos-app --signed signs for the Apple team OWNSECRET_APPLE_TEAM names.' >&2
      exit 1
    fi

    ${apple.ready "macos-app"}

    cd mobile
    signing=macos/Runner/Configs/Team.xcconfig
    rm -f "$signing"
    products="$PWD/build/macos/Build/Products/Release"
    if [ "$signed" = yes ]; then
      {
        printf 'DEVELOPMENT_TEAM = %s\n' "$team"
        printf '%s\n' \
          'CODE_SIGN_IDENTITY = Apple Development' \
          'OWNSECRET_BUNDLE = codes.yakov.ownsecret' \
          'OWNSECRET_ENTITLEMENTS = Signed' \
          'EXCLUDED_SOURCE_FILE_NAMES ='
      } > "$signing"
      ${pkgs.flutter}/bin/flutter build macos --release --config-only
      /usr/bin/xcodebuild -workspace macos/Runner.xcworkspace -scheme Runner -configuration Release \
        -derivedDataPath build/macos -allowProvisioningUpdates OBJROOT="$PWD/build/macos/Build/Intermediates.noindex" \
        SYMROOT="$PWD/build/macos/Build/Products" build >&2
    else
      ${pkgs.flutter}/bin/flutter build macos --release
    fi

    shopt -s nullglob
    apps=("$products"/*.app)
    shopt -u nullglob
    if [ "''${#apps[@]}" -ne 1 ]; then
      printf '%s\n' "expected one .app under $products, found ''${#apps[@]}" >&2
      exit 1
    fi
    printf '%s\n' "''${apps[0]}"
  '';
in
{
  imports = [ ./ios.nix ];

  tasks.macos-app = {
    description = "Build the macOS application bundle, to open on a Mac by hand; with --signed, for the Apple team OWNSECRET_APPLE_TEAM names, which filling in passwords needs";
    body = if pkgs.stdenv.hostPlatform.isDarwin then build else apple.needsAMac "macos-app";
  };
}
