{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "dave" "packages/groups/fonts.nix")
    (mod-root "dave" "packages/groups/latex.nix")
    (mod-root "dave" "packages/groups/lua.nix")
    (mod-root "dave" "packages/groups/rust.nix")
    (mod-root "dave" "packages/groups/rust-esp32.nix")
    (mod-root "dave" "packages/groups/web-dev.nix")
    (mod-root "dave" "packages/groups/xdg-portals.nix")
    (mod-root "dave" "packages/fastfetch.nix")
    (mod-root "dave" "packages/fish.nix")
    (mod-root "dave" "packages/git.nix")
    (mod-root "dave" "packages/horizon-mc.nix")
    (mod-root "dave" "packages/hyprland.nix")
    (mod-root "dave" "packages/neovim.nix")
    (mod-root "dave" "packages/starship.nix")
    (mod-root "dave" "packages/wireplumber.nix")
    (mod-root "dave" "packages/wlctl.nix")
    (mod-root "dave" "packages/yazi.nix")
    (mod-root "dave" "system/shell.nix")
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
