{ lib, osConfig, ... }:
let
  host = osConfig.networking.hostName;
  hostFile = ./hosts/${host}.nix;
in
{
  imports = lib.optional (builtins.pathExists hostFile) hostFile;

  home = {
    username = "dave";
    homeDirectory = "/home/dave";
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;
}
