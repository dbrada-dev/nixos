{ npins, ... }: {
  imports = [
    (import npins.nixvim).homeModules.nixvim
  ];
}
