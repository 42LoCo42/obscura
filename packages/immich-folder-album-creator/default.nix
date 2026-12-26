pkgs:
let
  inherit (pkgs.lib) getExe;
  py = pkgs.python3.pkgs;

  immichpy = py.buildPythonPackage (drv: {
    pname = "immichpy";
    version = "11.0.1";

    src = pkgs.fetchFromGitHub {
      owner = "timonrieger";
      repo = drv.pname;
      tag = "v${drv.version}";
      hash = "sha256-grf5+CF49eTLJtu+EEKL0WSnnyOiXNM76xPK2jDf2qY=";
    };

    pyproject = true;

    build-system = with py; [
      uv-build
    ];

    dependencies = with py; [
      aiohttp
      pydantic
    ];
  });

  python = pkgs.python3.withPackages (p: with p; [
    aiohttp
    immichpy
    pyaml
    regex
    tenacity
  ]);
in
pkgs.stdenv.mkDerivation rec {
  pname = "immich-folder-album-creator";
  version = "3.0.0";

  src = pkgs.fetchFromGitHub {
    owner = "Salvoxia";
    repo = pname;
    tag = version;
    hash = "sha256-OFxFhdbyXtYlCZM8bxTj33owb9dT4SbX4jVECpxbPYQ=";
  };

  buildPhase = ''
    sed -i '1i#!${getExe python}' immich_auto_album.py
  '';

  installPhase = ''
    install -Dm755 immich_auto_album.py $out/bin/${pname}
  '';

  meta = {
    description = " Automatically create and populate albums in Immich from a folder structure in external libraries";
    homepage = "https://github.com/Salvoxia/immich-folder-album-creator";
    mainProgram = pname;
  };
}
