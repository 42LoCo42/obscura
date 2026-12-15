pkgs: pkgs.infuse pkgs.hydroxide {
  __output = {
    patches.__append = [
      ./pagesize.patch # TODO https://codeberg.org/emersion/hydroxide/pulls/138
    ];

    vendorHash.__assign = "sha256-+V91fEnC2U3fvuW6EJPn18FRXOLTnUQLDNllBxFf//M=";
  };
}
