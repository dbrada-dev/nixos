{ config, lib, mod-root, pkgs, ... }:
let
  cfg = config.boot.loader.customEntries;

  mkGrubEntry = _name: entry:
    let
      efiPath = "/${lib.removePrefix "/" entry.path}";
      searchCmd =
        if entry.nix-efi then
          "search --no-floppy --file --set=root ${efiPath}"
        else
          "search --no-floppy --fs-uuid --set=root ${entry.uuid}";
    in
    ''
      menuentry "${entry.label}" {
        insmod part_gpt
        insmod fat
        ${searchCmd}
        chainloader ${efiPath}
      }
    '';

  biosEntry = ''
    menuentry "UEFI Firmware Settings" --id "uefi-firmware" {
      fwsetup
    }
  '';

  deviceEntries = lib.concatStringsSep "\n" (
    (lib.mapAttrsToList mkGrubEntry cfg) ++ [ biosEntry ]
  );
in
{
  imports = [
    (mod-root "system/boot-entries.nix")
  ];

  boot.loader.efi = {
    canTouchEfiVariables = true;
  };

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    useOSProber = false;
    enableCryptodisk = true;
    extraEntriesBeforeNixOS = false;
    configurationLimit = 5;

    mirroredBoots = [
      {
        path = "/boot/efi";
        efiSysMountPoint = "/boot/efi";
        devices = [ "nodev" ];
      }
    ];

    extraEntries = deviceEntries;

    extraInstallCommands = ''
      if [ -f /boot/efi/EFI/NixOS-boot-efi/grubx64.efi ]; then
        ${pkgs.coreutils}/bin/mkdir -p /boot/efi/EFI/BOOT /boot/efi/EFI/nixos-grub
        ${pkgs.coreutils}/bin/cp -f /boot/efi/EFI/NixOS-boot-efi/grubx64.efi /boot/efi/EFI/BOOT/BOOTX64.EFI
        ${pkgs.coreutils}/bin/rm -rf /boot/efi/EFI/nixos-grub
        ${pkgs.coreutils}/bin/mv -f /boot/efi/EFI/NixOS-boot-efi /boot/efi/EFI/nixos-grub
      fi
    '';
  };
}
