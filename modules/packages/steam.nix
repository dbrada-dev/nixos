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
}
