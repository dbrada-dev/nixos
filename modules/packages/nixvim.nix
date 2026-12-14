{ npins, ... }: {
  imports = [
    (import npins.nixvim).nixosModules.nixvim
  ];
}
