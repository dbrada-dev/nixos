{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "packages/git.nix")
    (mod-root "packages/neovim.nix")
  ];

  environment.systemPackages = with pkgs; [
    npins
    wget
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.meslo-lg
  ];
}
