pkgs: pkgs.buildGo126Module (drv: {
  pname = "waybar-weather";
  version = "0.3.1";

  src = pkgs.fetchFromGitHub {
    owner = "wneessen";
    repo = drv.pname;
    tag = "v${drv.version}";
    hash = "sha256-OAqwl3GILTzYOk7pbREaLbDVhDPpbrrkrUfuSo5L3oY=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  subPackages = [ "cmd/${drv.pname}" ];
  ldflags = [ "-s" ];
  vendorHash = "sha256-4Ccz/l1hX/NplF+M6jzUEuu8U90x986XBVJ9qNFVGoA=";

  meta = {
    description = "A waybar weather module with automatic geolocation lookup";
    homepage = "https://github.com/wneessen/waybar-weather";
    mainProgram = drv.pname;
  };
})
