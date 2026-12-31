pkgs: pkgs.php.buildComposerProject2 (drv: {
  pname = "directorylister";
  version = "5.8.4";

  src = pkgs.fetchFromGitHub {
    owner = drv.pname;
    repo = drv.pname;
    tag = drv.version;
    hash = "sha256-gcaMJtWGsYtnUBWX9jvf0AuEvX93mmr/7qtpP8YXN4g=";
  };

  prePatch = ''
    sed -i 's|app/vendor|vendor|' composer.json
    sed -i '/footer/d' app/views/*.twig
  '';

  nativeBuildInputs = with pkgs; [
    nodejs
    npmHooks.npmConfigHook
  ];

  npmDeps = pkgs.fetchNpmDeps {
    inherit (drv) pname src version;
    hash = "sha256-fMSR+cibuzmcfesDWs/RnuULJisPE1eqz+TrIxZBlAk=";
  };

  vendorHash = "sha256-lnkQE+F5U6wPr+JpWCGSLAVVcLPD/tl9cayhpARuKqw=";

  buildPhase = ''
    setComposerEnvVariables
    cp -r $composerVendor/vendor app
    chmod -R +w app/vendor
    composer \
      --no-dev --no-plugins --no-scripts \
      --no-cache --no-interaction install

    npm run build
    rm -rf app/{cache/*,resources}
  '';

  installPhase = ''
    mkdir $out
    cp -r index.php app $out
  '';

  meta = {
    description = "Simple PHP-based directory lister";
    homepage = "https://github.com/DirectoryLister/DirectoryLister";
  };
})
