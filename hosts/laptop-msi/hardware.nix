{ config, lib, modulesPath, ... }: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "uas" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  boot.loader.systemd-boot.enable = false;
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  boot.initrd.luks.devices."new".device = "/dev/disk/by-uuid/c9cbcdc2-b92b-4a97-9502-51fb804286a1";

  fileSystems."/" = {
    device = "/dev/mapper/new";
    fsType = "ext4";
  };

  fileSystems."/boot/efi" = {
    device = "/dev/disk/by-uuid/CCF9-BE40";
    fsType = "vfat";
     options = [ "fmask=0022" "dmask=0022" ];
  };
}
