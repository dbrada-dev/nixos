{ pkgs, ... }:

let
  runtimeLibs = with pkgs; [
    stdenv.cc.cc.lib
    alsa-lib
    libpulseaudio
    udev
    libxkbcommon
    libxcb
    wayland
    libGL
    vulkan-loader
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXrandr
    fontconfig
    freetype
    dbus
    openssl
    zlib
  ];

  horizon = pkgs.stdenv.mkDerivation rec {
    pname = "horizon-launcher";
    version = "0.2.108";

    src = pkgs.fetchurl {
      name = "horizon-launcher-linux-x86_64.tar.gz";
      url = "https://sourceforge.net/projects/horizon-rust.mirror/files/launcher%40${version}/horizon-launcher-linux-x86_64.tar.gz/download";
      hash = "sha256-qX94e/vOab9W83ppv0SeDZp+9037y5B4ZakTsiaRo2U=";
    };

    sourceRoot = ".";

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
