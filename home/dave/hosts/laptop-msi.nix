{ mod-root, pkgs, ... }: {
  imports = [
    ./groups/regular.nix
    
    (mod-root "dave" "packages/groups/web-dev.nix")
    (mod-root "dave" "packages/wlctl.nix")
  ];

  home.packages = with pkgs; [
    blender
    dbeaver-bin
    unityhub
  ];
}
