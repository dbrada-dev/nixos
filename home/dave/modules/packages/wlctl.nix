{ pkgs, sources, flake-compat, ... }:
let
  wlctl = (flake-compat {
    src = sources.wlctl;
  }).defaultNix;
in
{
  home.packages = [
    wlctl.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
