{ ... }: {
  imports = [
    ./laptop-msi/hardware.nix
    ./groups/regular.nix

    ../modules/packages/mssql.nix
    ../modules/packages/qemu.nix
    ../modules/scripts/x86_toggle-power.nix
  ];

  networking.hostName = "laptop-msi";
}
