# NixOS config

* **`host.nix`** example (gitignored, per machine):
```nix
{ ... }: {
  imports = [
    ./hosts/desktop.nix
  ];

  # Optional: custom UEFI boot entries
  boot.loader.customEntries.win = {
    label = "Windows 10"; # optional; defaults to attribute name ("win")
    nix-efi = false; # optional; is at nixos "/boot/efi" partition; defaults to false
    path = "/EFI/Microsoft/Boot/bootmgr.efi"; # path on partition
    uuid = "1A2B-3C4D"; # uuid of the partition, needed if nix-efi is false
  };
}
```
