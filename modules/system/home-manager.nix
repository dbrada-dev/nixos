{ mod-root, npins, ... }: {
  imports = [
    "${npins.home-manager}/nixos"
  ];

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";

    extraSpecialArgs = {
      inherit npins;
      mod-root = user: p: (mod-root "..") + "/home/${user}/modules/${p}";
    };
  };
}
