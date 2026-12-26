pkgs:
let
  py = pkgs.python3.pkgs;

  ecdsa' = pkgs.infuse py.ecdsa {
    __output.meta.knownVulnerabilities.__assign = [ ];
  };
in
py.buildPythonApplication (drv: {
  pname = "solo1-cli";
  version = "0.1.1";

  src = pkgs.fetchFromGitHub {
    owner = "solokeys";
    repo = drv.pname;
    tag = drv.version;
    hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
  };

  patches = [
    ./setuptools.patch
    ./update-fido2.patch
  ];

  pyproject = true;

  build-system = with py; [
    setuptools
  ];

  dependencies = with py; [
    click
    cryptography
    ecdsa'
    fido2
    intelhex
    pyserial
    pyusb
    requests
  ];

  meta = {
    description = "Solo 1 library and CLI in Python";
    homepage = "https://github.com/solokeys/solo1-cli";
    mainProgram = "solo";
  };
})
