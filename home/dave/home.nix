{ device, ... }: {
  imports = [
    ./hosts/${device.host}.nix
  ] ++ (if builtins.pathExists ./tmp.nix then [ ./tmp.nix ] else []);

  home.username = "dave";
  home.homeDirectory = "/home/dave";

  programs.home-manager.enable = true;
}
