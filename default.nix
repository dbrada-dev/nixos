let
  sources = import ./npins;
in
import "${sources.nixpkgs}/nixos" {
  configuration = {
    imports = [ ./configuration.nix ];
    nixpkgs.config.allowUnfree = true;
    nix.nixPath = [
      "nixos-config=/etc/nixos/configuration.nix"
      "nixpkgs=${sources.nixpkgs}"
    ];
  };
}
