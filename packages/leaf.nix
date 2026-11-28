{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  autoPatchelfHook,
}: let
  sources = {
    aarch64-darwin = {
      asset = "macos-arm64";
      hash = "sha256-bfffpwqXMVz/ArIMvsPt1PQOohiNAu4ClIISv/Uq4a8=";
    };
    aarch64-linux = {
      asset = "linux-arm64";
      hash = "sha256-8HqHvkxsy6vShkvGHB1yqiSdgyzxsqAb7ZgFKbGe8SU=";
    };
    x86_64-linux = {
      asset = "linux-x86_64";
      hash = "sha256-QDfL5pokggkhrVbyxDWVxSVj7Ff/zoDpuc9T0uLEDPc=";
    };
  };
  source = sources.${stdenvNoCC.hostPlatform.system};
in
  stdenvNoCC.mkDerivation rec {
    pname = "leaf";
    version = "1.29.3";

    src = fetchurl {
      url = "https://github.com/RivoLink/leaf/releases/download/${version}/leaf-${source.asset}";
      inherit (source) hash;
    };

    dontUnpack = true;

    nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [autoPatchelfHook];
    buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [stdenv.cc.cc.lib];

    installPhase = ''
      install -Dm755 $src $out/bin/leaf
    '';

    meta = {
      description = "Terminal Markdown previewer";
      homepage = "https://github.com/RivoLink/leaf";
      license = lib.licenses.mit;
      platforms = builtins.attrNames sources;
      mainProgram = "leaf";
    };
  }
