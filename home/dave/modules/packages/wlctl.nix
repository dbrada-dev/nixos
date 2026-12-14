{ npins, pkgs, ... }:
let
  wlctl = (import npins.flake-compat {
    src = npins.wlctl;
  }).defaultNix;
in
{
  home.packages = [
    wlctl.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
