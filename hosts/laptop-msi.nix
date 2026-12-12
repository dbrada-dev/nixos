{ ... }: {
  imports = [
    ./laptop-msi/hardware.nix
    ./groups/regular.nix
  ];

  networking.hostName = "laptop-msi";
}
