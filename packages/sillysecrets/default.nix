pkgs: pkgs.buildGoModule (drv: {
  pname = "sillysecrets";
  version = "3.0.0";

  src = pkgs.fetchFromGitHub {
    owner = "42LoCo42";
    repo = drv.pname;
    tag = drv.version;
    hash = "sha256-Ocq1Cie9N5ma0PLa1DaYYym6iQoyaN2TL2Ux+YXuQxM=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  ldflags = [
    "-s"
    "-X github.com/42LoCo42/sillysecrets/cmd.version=${drv.version}"
  ];

  subPackages = [ "." ];
  vendorHash = "sha256-4mT1MTLFfy4AHoEX/04FJb6OZqujGbCH6ase0Bvt8+k=";

  nativeBuildInputs = with pkgs; [
    installShellFiles
    makeBinaryWrapper
  ];

  doCheck = false;

  postInstall = ''
    mv $out/bin/{${drv.pname},sesi}

    wrapProgram $out/bin/sesi \
      --prefix PATH : ${pkgs.moreutils}/bin

    $out/bin/sesi man
    installManPage man/*

    for i in bash fish zsh; do
      $out/bin/sesi completion $i > sesi.$i
      installShellCompletion sesi.$i
    done
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = with pkgs; [ versionCheckHook ];

  meta = {
    description = "The silliest secret manager! :3";
    homepage = "https://github.com/42LoCo42/sillysecrets";
    mainProgram = "sesi";
  };
})
