{ ... }: {
  imports = [
    ../../modules/packages/groups/core-packages.nix
    ../../modules/packages/fish.nix
    ../../modules/packages/hyprland.nix
    ../../modules/packages/neovim-nvchad.nix
    ../../modules/packages/nix-ld.nix
    ../../modules/packages/steam.nix
    ../../modules/services/bluetooth.nix
    ../../modules/services/network-manager.nix
    ../../modules/services/ssh-off.nix
    ../../modules/system/grub.nix
    ../../modules/system/io-scheduler.nix
    ../../modules/system/locale-prg.nix
    ../../modules/system/shell.nix
    ../../modules/system/sudo.nix
    ../../modules/system/tty.nix
    ../../modules/system/zram.nix
    ../../modules/users/dave.nix
  ];
}
