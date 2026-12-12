args@{ lib, ... }:
let
  home-manager = (import ../../npins).home-manager;
in
{
  imports = [
    "${home-manager}/nixos"
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";

    extraSpecialArgs =
      lib.optionalAttrs (args ? flake-compat) { inherit (args) flake-compat; }
      // lib.optionalAttrs (args ? nixvim) { inherit (args) nixvim; }
      // lib.optionalAttrs (args ? pkgs-unstable) { inherit (args) pkgs-unstable; };
  };
}
