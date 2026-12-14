{ npins, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import npins.nixpkgs-unstable {
        system = prev.stdenv.hostPlatform.system;
        config = prev.config;
      };
    })
  ];
}
