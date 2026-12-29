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
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    core-flake = {
      url = "github:purplenoodlesoop/core-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # How the app updates itself, and the program that signs its updates.
    molt = {
      url = "github:purplenoodlesoop/molt";
      inputs.core-flake.follows = "core-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kelp.url = "github:purplenoodlesoop/kelp/4aabba301049";
  };

  outputs =
    {
      self,
      core-flake,
      kelp,
      molt,
      ...
    }:
    with core-flake;
    lib.evalFlake {
      specialArgs = {
        inherit kelp molt;
      };
      perSystem.imports = with nixosModules; [
        tasks
        ci
        ./nix/proto.nix
        ./nix/backend.nix
        ./nix/lattice.nix
        ./nix/fonts.nix
        ./nix/dart.nix
        ./nix/fill.nix
        ./nix/android.nix
        ./nix/macos.nix
        ./nix/updates.nix
        ./nix/icons.nix
        ./nix/checks.nix
        ./nix/tasks.nix
        ./nix/fixtures.nix
      ];
      topLevel = {
        nixosModules = rec {
          ownsecret = import ./nixos/module.nix self.packages;
          default = ownsecret;
        };
        overlays = rec {
          ownsecret = final: _prev: {
            inherit (self.packages.${final.stdenv.hostPlatform.system}) ownsecret-server;
          };
          default = ownsecret;
        };
      };
    };
}
