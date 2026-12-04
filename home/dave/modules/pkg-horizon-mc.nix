{ pkgs, ... }:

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

  horizon = pkgs.stdenv.mkDerivation rec {
    pname = "horizon-launcher";
    version = "0.2.109-mirror.2";
    version-hash = "7ce09f3398a1906406e744ce147737523c4c15f8b12532a8ff81aec7244c6383";

    src = pkgs.fetchurl {
      name = "horizon-launcher-linux-x86_64.tar.gz";
      url = "https://dl.playhorizon.dev/launcher%40${version}/horizon-launcher-linux-x86_64.tar.gz";
      sha256 = "${version-hash}";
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
