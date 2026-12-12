{ ... }: {
  imports = [
    ../packages/flake-compat.nix
    ../packages/nixvim.nix
    ../system/home-manager.nix
  ];

  users.users.dave = {
    isNormalUser = true;
    description = "Dave";
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
      "libvirtd"
      "kvm"
    ];
  };

  security.sudo.extraRules = [
    {
      users = [ "dave" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/nixos-rebuild switch -f /etc/nixos";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  home-manager.users.dave = import ../../home/dave/home.nix;
}
