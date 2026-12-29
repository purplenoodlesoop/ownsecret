# The server and its page as they run: behind nginx on a machine, in Chromium and in WebKit.
args@{
  machine,
  check,
  parts,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  nixos = machine (import ./nixos-test.nix args);
  browser = machine (import ./browser-test.nix args);
}
// lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
  webkit = check (import ./webkit-check.nix args);
}
