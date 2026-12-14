{ pkgs, ... }: {
  imports = [
    ../modules/packages/groups/fonts.nix
    ../modules/packages/groups/latex.nix
    ../modules/packages/groups/lua.nix
    ../modules/packages/groups/rust.nix
    ../modules/packages/groups/rust-esp32.nix
    ../modules/packages/groups/web-dev.nix
    ../modules/packages/groups/xdg-portals.nix
    ../modules/packages/fastfetch.nix
    ../modules/packages/fish.nix
    ../modules/packages/git.nix
    ../modules/packages/horizon-mc.nix
    ../modules/packages/hyprland.nix
    ../modules/packages/neovim.nix
    ../modules/packages/starship.nix
    ../modules/packages/wireplumber.nix
    ../modules/packages/wlctl.nix
    ../modules/packages/yazi.nix
    ../modules/system/shell.nix
  ];

  home.packages = with pkgs; [
    antigravity-cli
    blender
    bluetui
    dbeaver-bin
    figlet
    file
    firefox
    fzf
    glow
    btop
    imv
    jq
    pamixer
    poppler-utils
    python3
    ripgrep
    unityhub
    util-linux
    whitesur-icon-theme
    wl-clipboard
    xdg-utils
    zathura
  ];
}
