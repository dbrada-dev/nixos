let
  npins = import ./npins;
in
import (npins.nixpkgs + "/nixos") {
  configuration.imports = [ ./configuration.nix ];
  specialArgs = {
    inherit npins;
    mod-root = p: ./modules + "/${p}";
  };
}
