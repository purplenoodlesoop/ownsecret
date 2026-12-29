{ pkgs, lib, ... }:
let
  ownsecret = import ./packages.nix { inherit pkgs lib; };
in
{
  _module.args.ownsecret = ownsecret;

  flake.packages = { inherit (ownsecret) proto-dart; };
}
