pkgs: pkgs.clangStdenv.mkDerivation (drv: {
  pname = "raddbg";
  version = "0.9.29-unstable-2026-11-04";

  src = pkgs.fetchFromGitHub {
    owner = "EpicGames";
    repo = "raddebugger";
    rev = "5b0d5f67a46af5fffa52322e95a116dabf393103";
    hash = "sha256-fmFGAI2MCvvWAJ1GgmQ3rZOw5ocU+FzRpYSQeUH/z0o=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  buildInputs = with pkgs; [
    freetype
    libGL
    libx11
    libxext
    libxfixes
    libxrandr
  ];

  patchPhase = ''
    patchShebangs build.sh
  '';

  buildPhase = ''
    ./build.sh release
  '';

  installPhase = ''
    install -Dm755 {build,$out/bin}/$pname
  '';

  meta = {
    description = "A native, user-mode, multi-process, graphical debugger";
    homepage = "https://github.com/EpicGames/raddebugger";
    mainProgram = drv.pname;
    broken = pkgs.stdenv.hostPlatform.isAarch64;
  };
})
