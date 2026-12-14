{ mod-root, ... }: {
  imports = [
    ./desktop/hardware.nix
    ./groups/regular.nix

    (mod-root "scripts/x86_toggle-power.nix")
  ];

  networking.hostName = "desktop";
}
