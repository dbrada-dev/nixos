{ config, lib, ... }: {
  options.boot.loader.customEntries = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule (
        { name, ... }:
        {
          options = {
            label = lib.mkOption {
              type = lib.types.str;
              default = name;
              description = "Display name in the boot menu.";
            };
            nix-efi = lib.mkOption {
              type = lib.types.bool;
              default = false;
              description = "Whether the EFI binary is on NixOS's /boot/efi partition.";
            };
            path = lib.mkOption {
              type = lib.types.str;
              description = "Path to the EFI binary on the partition.";
            };
            uuid = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              description = "Partition UUID (required when nix-efi is false).";
            };
          };
        }
      )
    );
    default = { };
    description = "Custom UEFI chainloader entries for the active bootloader.";
  };

  config.assertions = lib.mapAttrsToList (name: entry: {
    assertion = entry.nix-efi || entry.uuid != null;
    message = "boot.loader.customEntries.${name}: `uuid` must be set when `nix-efi` is false.";
  }) config.boot.loader.customEntries;
}
