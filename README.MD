# NixOS config
* **device.toml** example:
```toml
host = "desktop"
system = "x86_64-linux"

[boot-entries.win]
label = "Windows 10" # optional; defaults to name of boot-entry ("win")
nix-efi = false # optional; is at nixos "/boot/efi" partition; defaults to false
path = "/EFI/Microsoft/Boot/bootmgr.efi" # path on partition
uuid = "1A2B-3C4D" # uuid of the partition, needed if nix-efi is false
```
