# This file describes your repository contents.
# It should return a set of nix derivations
# and optionally the special attributes `lib`, `overlays`,
# `nixosModules`, `homeModules`, `darwinModules` and `flakeModules`.
# It should NOT import <nixpkgs>. Instead, you should take pkgs as an argument.
# Having pkgs default to <nixpkgs> is fine though, and it lets you use short
# commands such as:
#     nix-build -A mypackage

{
  pkgs ? import <nixpkgs> { },
  # pyproject-nix ? null,
  # uv2nix ? null,
  # pyproject-build-systems ? null,
}:

{
  # The `lib`, `overlays`, `nixosModules`, `homeModules`,
  # `darwinModules` and `flakeModules` names are special
  lib = import ./lib { inherit pkgs; }; # functions
  nixosModules = import ./nixos-modules; # NixOS modules
  # homeModules = { }; # Home Manager modules
  # darwinModules = { }; # nix-darwin modules
  # flakeModules = { }; # flake-parts modules
  overlays = import ./overlays; # nixpkgs overlays

  fuzzel-powermenu-niri = pkgs.callPackage ./pkgs/fuzzel-powermenu-niri { };
  game-udev-rules = pkgs.callPackage ./pkgs/game-udev-rules { };
  probe-rs-udev-rules = pkgs.callPackage ./pkgs/probe-rs-udev-rules { };
  majdatax = pkgs.callPackage ./pkgs/majdatax { };
  #astrbot = pkgs.callPackage ./pkgs/astrbot {
  #  inherit
  #    pyproject-nix
  #    uv2nix
  #    pyproject-build-systems
  #    ;
  #};
  # ...
}
