# The app

One Flutter app for iOS, Android, macOS, Linux and the web. The code of a
feature lies together under `lib/<feature>/`, as `model`, `store` and `widget`.

`lib/gen/` and `vectors/` are not in the tree: `nix run .#codegen` writes them,
and the rest of the tasks are named by `nix run .#tasks-help`.

To open the iOS project in Xcode with your own team, put
`DEVELOPMENT_TEAM = <your team>` into `ios/Flutter/Team.xcconfig`, which is
ignored. `nix run .#ios-archive` takes the team from `OWNSECRET_APPLE_TEAM`.
