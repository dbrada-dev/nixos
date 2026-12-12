{ pkgs, sources, ... }:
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

  horizon = pkgs.stdenv.mkDerivation {
    pname = "horizon-launcher";
    version = "latest";

    src = sources.horizon-launcher;

    unpackPhase = ''
      runHook preUnpack
      ${pkgs.gnutar}/bin/tar -xzf "$src"
      runHook postUnpack
    '';

    nativeBuildInputs = [
      pkgs.autoPatchelfHook
      pkgs.makeWrapper
    ];

    buildInputs = runtimeLibs;

    installPhase = ''
      runHook preInstall
      install -Dm755 horizon-launcher $out/bin/horizon-launcher
      runHook postInstall
    '';

    postFixup = ''
      wrapProgram $out/bin/horizon-launcher \
        --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath runtimeLibs}"
    '';
  };
in
{
  home.packages = [
    horizon
  ];
}
