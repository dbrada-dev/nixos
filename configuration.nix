{ ... }: {
  imports = [
    ./host.nix
  ];

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    tarball-ttl = 10000000; # 115.7407 days
  };

  system.stateVersion = "26.11";
}
