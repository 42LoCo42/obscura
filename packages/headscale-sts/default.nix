pkgs: pkgs.buildGoModule (drv: {
  pname = "headscale-sts";
  version = "0.3.1";

  src = pkgs.fetchFromGitHub {
    owner = "fredrikekre";
    repo = drv.pname;
    tag = "v${drv.version}";
    hash = "sha256-OvTVpnTxFf4V02NV31k8SVS+0ZsguMtjRBmQkHL0gU4=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  subPackages = [ "." ];
  ldflags = [ "-s" ];
  vendorHash = "sha256-koTZPYZYWOX4vN1PkdaYLu2Q3+qaK9/eGQWnkjY5xbo=";

  meta = {
    description = "Workload Identity Federation for Headscale";
    homepage = "https://github.com/fredrikekre/headscale-sts";
    mainProgram = drv.pname;
  };
})
