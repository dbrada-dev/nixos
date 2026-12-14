{ mod-root, ... }: {
  imports = [
    (mod-root "packages/groups/core-packages.nix")
    (mod-root "packages/fish.nix")
    (mod-root "packages/hyprland.nix")
    (mod-root "packages/nix-ld.nix")
    (mod-root "packages/steam.nix")
    (mod-root "services/bluetooth.nix")
    (mod-root "services/network-manager.nix")
    (mod-root "services/ssh-off.nix")
    (mod-root "system/grub.nix")
    (mod-root "system/io-scheduler.nix")
    (mod-root "system/locale-prg.nix")
    (mod-root "system/nixpkgs-unstable.nix")
    (mod-root "system/shell.nix")
    (mod-root "system/sudo.nix")
    (mod-root "system/tty.nix")
    (mod-root "system/zram.nix")
    (mod-root "users/dave.nix")
  ];
}
