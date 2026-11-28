{ inputs, ... }:

{
  imports = [
    inputs.aerothemeplasma-nix.nixosModules.aerothemeplasma-nix
  ];

  # Install AeroThemePlasma as an optional session for Mino. Existing SDDM,
  # Plymouth, and Plasma sessions remain unchanged for the rest of the host.
  programs.aeroshell = {
    enable = true;
    fonts.segoe.enable = true;
    polkit.enable = true;
    aerothemeplasma = {
      enable = true;
      sddm.enable = false;
      plymouth.enable = false;
    };
  };
}
