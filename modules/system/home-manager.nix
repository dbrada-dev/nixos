{ pkgs, ... }:
let
  sources = import ../../npins;
in
{
  imports = [
    "${sources.home-manager}/nixos"
  ];

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";

    extraSpecialArgs = {
      inherit sources;
      nixvim = import sources.nixvim;
      flake-compat = import sources.flake-compat;
      pkgs-unstable = import sources.nixpkgs-unstble {
        system = pkgs.stdenv.hostPlatform.system;
        config = pkgs.config;
      };
    };
  };
}
