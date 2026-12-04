{ ... }: {
  imports = [
    ./pkg-foot.nix
    ./pkg-hyprlock.nix
    ./pkg-rofi.nix
    ./pkg-swaync.nix
    ./pkg-waybar.nix
  ];

  xdg.configFile."hypr/hyprland.lua".source = ./assets/hypr/hyprland.lua;
  xdg.configFile."hypr/cfg".source = ./assets/hypr/cfg;
}
