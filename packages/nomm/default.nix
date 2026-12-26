pkgs:
let
  inherit (pkgs.lib) makeLibraryPath;

  gradle = pkgs.gradle_9;
  jdk = pkgs.jetbrains.jdk-no-jcef;

  ldpath = makeLibraryPath (with pkgs; [
    libGL
  ]);

  rpath = makeLibraryPath (with pkgs; [
    fontconfig
    libGL
    libgcc.lib
    libx11
  ]);
in
pkgs.stdenv.mkDerivation (drv: {
  pname = "nomm";
  version = "5.6.0";

  src = pkgs.fetchFromGitHub {
    owner = "Combat787";
    repo = drv.pname;
    tag = drv.version;
    hash = "sha256-I1aa6WiJbcxYreHfmYahAW2Xx72JOXaVJ76g8QjISTM=";
  };

  patchPhase = ''
    sed -i composeApp/build.gradle.kts \
      -e '/languageVersion.set(JavaLanguageVersion.of(25))/d' \
      -e '/vendor.set(JvmVendorSpec.JETBRAINS)/d'
  '';

  nativeBuildInputs = with pkgs; [
    gradle
    jdk
    makeBinaryWrapper
  ];

  gradleFlags = [
    "-Dorg.gradle.java.home=${jdk}"
    "-Porg.gradle.java.installations.auto-detect=false"
    "-Porg.gradle.java.installations.auto-download=false"
  ];

  gradleBuildTask = "createReleaseDistributable";

  gradleUpdateScript = ''
    gradle ${drv.gradleBuildTask} --write-verification-metadata sha256
  '';

  mitmCache = gradle.fetchDeps {
    pkg = drv.finalPackage;
    data = ./deps.json;
  };

  installPhase = ''
    cp -r composeApp/build/compose/binaries/main-release/app/NOMM $out

    wrapProgram $out/bin/NOMM \
      --prefix LD_LIBRARY_PATH : ${ldpath}

    mv $out/lib/app/{NOMM,.NOMM-wrapped}.cfg

    patchelf $out/lib/app/libskiko-linux-*.so \
      --add-rpath ${rpath}

    rm -rf $out/lib/runtime
    ln -s ${pkgs.temurin-jre-bin-25} $out/lib/runtime
  '';

  meta = {
    description = "A Mod Manager for the Game Nuclear Option";
    homepage = "https://github.com/Combat787/NOMM";
    mainProgram = "NOMM";
    broken = pkgs.stdenv.hostPlatform.isAarch64; # cba + it's only for mel
  };
})
