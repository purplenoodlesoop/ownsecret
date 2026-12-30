{
  description = "OwnSecret - a self-hosted password manager";

  # Kelp and Go's standard library come compiled from here.
  nixConfig = {
    extra-substituters = [ "https://kelp.cachix.org" ];
    extra-trusted-public-keys = [
      "kelp.cachix.org-1:GgImd5oMm+wrKKQp8CZoYwxRtiYiahs4z9EBu0Wxf9M="
    ];
  };

  inputs = {
    core-flake.url = "github:purplenoodlesoop/core-flake";
    # How the app updates itself, and the program that signs its updates.
    molt = {
      url = "github:purplenoodlesoop/molt";
      inputs.core-flake.follows = "core-flake";
    };
  };

  outputs =
    inputs:
    inputs.core-flake.lib.project {
      inherit inputs;
      parts = [
        ./nix/server.nix
        ./nix/app.nix
        ./nix/lattice.nix
        ./nix/fonts.nix
        ./nix/fill.nix
        ./nix/icons.nix
        ./nix/android.nix
        ./nix/apple.nix
        ./nix/updates.nix
        ./nix/machines.nix
        ./nix/website.nix
      ];
      nixos = ./nixos/module.nix;
      flake.overlays.default = final: _: {
        inherit (inputs.self.packages.${final.stdenv.hostPlatform.system}) ownsecret-server;
      };
    };
}
