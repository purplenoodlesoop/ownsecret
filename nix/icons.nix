# The app's mark in every icon slot that Android, iOS, macOS and the web page hold.
{
  committed,
  pkgs,
  lib,
  ...
}:
let
  mark = ../mobile/icon/mark.svg;

  android =
    lib.mapAttrsToList
      (density: size: {
        inherit size;
        path = "mobile/android/app/src/main/res/mipmap-${density}/ic_launcher.png";
      })
      {
        mdpi = 48;
        hdpi = 72;
        xhdpi = 96;
        xxhdpi = 144;
        xxxhdpi = 192;
      };

  ios =
    lib.mapAttrsToList
      (slot: size: {
        inherit size;
        path = "mobile/ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-${slot}.png";
      })
      {
        "20x20@1x" = 20;
        "20x20@2x" = 40;
        "20x20@3x" = 60;
        "29x29@1x" = 29;
        "29x29@2x" = 58;
        "29x29@3x" = 87;
        "40x40@1x" = 40;
        "40x40@2x" = 80;
        "40x40@3x" = 120;
        "60x60@2x" = 120;
        "60x60@3x" = 180;
        "76x76@1x" = 76;
        "76x76@2x" = 152;
        "83.5x83.5@2x" = 167;
        "1024x1024@1x" = 1024;
      };

  macos =
    map
      (size: {
        inherit size;
        path = "mobile/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_${toString size}.png";
      })
      [
        16
        32
        64
        128
        256
        512
        1024
      ];

  web =
    lib.mapAttrsToList
      (name: size: {
        inherit size;
        path = "mobile/web/icons/${name}.png";
      })
      {
        "Icon-16" = 16;
        "Icon-32" = 32;
        "Icon-180" = 180;
        "Icon-192" = 192;
        "Icon-512" = 512;
        "Icon-maskable-192" = 192;
        "Icon-maskable-512" = 512;
      };

  slots = android ++ ios ++ macos ++ web;

  drawn =
    pkgs.runCommandLocal "ownsecret-icons"
      {
        nativeBuildInputs = [
          pkgs.resvg
          pkgs.oxipng
        ];
      }
      (
        lib.concatMapStrings (slot: ''
          mkdir -p "$out/${dirOf slot.path}"
          resvg --width ${toString slot.size} --height ${toString slot.size} ${mark} "$out/${slot.path}"
        '') slots
        + ''
          find "$out" -name '*.png' -exec oxipng --quiet --opt max --strip safe {} +
        ''
      );
in
{
  icons = committed (
    lib.listToAttrs (map (slot: lib.nameValuePair slot.path "${drawn}/${slot.path}") slots)
  );
}
