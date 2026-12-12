{ ... }:
let
  nixvim = import (import ../../npins).nixvim;
in
{
  imports = [
    nixvim.nixosModules.nixvim
  ];

  _module.args.nixvim = nixvim;
}
