# The app updates itself with molt: its package, which the app is built with, and the task that signs what
# a release holds as an update. The digest of the keys is in the app, in Info.plist and AndroidManifest.xml.
{
  task,
  pkgs,
  inputs,
  system,
  ...
}:
let
  feed = import ./update-feed.nix;
in
{
  molt-package = pkgs.runCommandLocal "molt-package" { } ''
    mkdir "$out"
    cd ${inputs.molt}
    cp -r pubspec.yaml LICENSE lib bin android macos "$out"
  '';

  publish-update = task {
    about = "On a Mac: sign the published APK, and the Mac app that macos-release made, as updates of the app, put them onto the release and tell the open apps of them; with a folder, only into that";
    on = "darwin";
    tools = [
      inputs.molt.packages.${system}.molt
      pkgs.aapt
      pkgs.bash
      pkgs.coreutils
      pkgs.gh
      pkgs.gnugrep
      pkgs.gnused
    ];
    run = ''
      export PUSH=${feed.push}
      exec bash ${./publish-update.sh} "$@"
    '';
  };
}
