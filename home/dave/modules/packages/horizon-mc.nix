{ npins, pkgs, ... }:
let
  runtimeLibs = with pkgs; [
    alsa-lib
    flite
    libGL
    libxcb
    libxkbcommon
    libX11
    libXcursor
    libXi
    libXrandr
    stdenv.cc.cc.lib
    udev
    vulkan-loader
    wayland
  ];

  horizonUnwrapped = pkgs.stdenv.mkDerivation {
    pname = "horizon-launcher-unwrapped";
    version = "latest";
    src = npins.horizon-launcher;

    unpackPhase = ''
      runHook preUnpack
      ${pkgs.gnutar}/bin/tar -xzf "$src"
      runHook postUnpack
    '';

    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = runtimeLibs;

    installPhase = ''
      runHook preInstall
      install -Dm755 horizon-launcher $out/bin/horizon-launcher
      runHook postInstall
    '';
  };

  horizon = pkgs.buildFHSEnv {
    pname = "horizon-launcher";
    version = "latest";

    targetPkgs = p: runtimeLibs ++ (with p; [
      alsa-lib.dev
      dbus
      fontconfig
      freetype
      gamemode
      gcc
      glibc.dev
      libglvnd
      libXext
      libXrender
      libXt
      libXtst
      libXxf86vm
      pkg-config
      procps
      udev.dev
      xdg-utils
      zlib
    ]);

    runScript = "${horizonUnwrapped}/bin/horizon-launcher";

    profile = ''
      export HORIZON_LAUNCHER_NO_SELF_UPDATE=1
      export PKG_CONFIG_PATH="/usr/lib/pkgconfig:/usr/share/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
    '';
  };
in
{
  home.packages = [
    horizon
  ];
}
