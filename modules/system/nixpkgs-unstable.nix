{ pkgs, ... }:
let
  unstableSrc = (import ../../npins).nixpkgs-unstable;
in
{
  _module.args.pkgs-unstable = import unstableSrc {
    system = pkgs.stdenv.hostPlatform.system;
    config = pkgs.config;
  };
}
