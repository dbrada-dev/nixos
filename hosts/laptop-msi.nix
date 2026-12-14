{ mod-root, ... }: {
  imports = [
    ./laptop-msi/hardware.nix
    ./groups/regular.nix

    (mod-root "packages/mssql.nix")
    (mod-root "packages/qemu.nix")
    (mod-root "scripts/x86_toggle-power.nix")
  ];

  networking.hostName = "laptop-msi";
}
