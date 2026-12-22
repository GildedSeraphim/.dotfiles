{ lib, stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation {
  pname = "dotmatrix-font";
  version = "2.000";

  src = fetchFromGitHub {
    owner = "Gissio";
    repo = "font_DotMatrix";
    rev = "d502ef0ed32ff6ded8c324c2b058d1fe787bc4b8"; # tag 2.000
    hash = "sha256-7h1P0shLpD4Dn6PAGgCUQFv+rrcQGbjI37vu+/1PqTQ=";
  };

  # The repository has a Makefile. Do not run it.
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 fonts/ttf/*.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Dot matrix printer font family";
    homepage = "https://github.com/Gissio/font_DotMatrix";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
