{ pkgs, ... }: {
  imports = [
    ../git.nix
  ];

  environment.systemPackages = with pkgs; [
    npins
    wget
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.meslo-lg
  ];
}
