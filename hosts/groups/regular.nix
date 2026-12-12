{ ... }: {
  imports = [
    ../../modules/packages/groups/core-packages.nix
    ../../modules/system/grub.nix
    ../../modules/users/dave.nix
  ];
}
