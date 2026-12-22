{ mod-root, ... }: {
  imports = [
    (mod-root "services/32bit-graphics.nix")
  ];

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
  };

  networking.hosts = {
    "0.0.0.0" = [
      "test-s1.battleye.com"
      "paradise-s1.battleye.com"          # Legacy edition
      "paradiseenhanced-s1.battleye.com"  # Enhanced edition
    ];
  };
}
