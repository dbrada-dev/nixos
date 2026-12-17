{ mod-root, ... }: {
  imports = [
    ./optiplex/hardware.nix
    ./groups/server.nix

    (mod-root "system/grub.nix")
    (mod-root "system/io-scheduler.nix")
    (mod-root "system/locale-prg.nix")
    (mod-root "system/sudo.nix")
  ];

  networking.hostName = "optiplex";
}
