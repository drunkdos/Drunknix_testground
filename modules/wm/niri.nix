{ inputs, config, pkgs, pkgs-unstable, ... }:

{

  imports =
    [./waylandcommon.nix
    ];

  nixpkgs.overlays = [
    inputs.niri.overlays.niri
  ];

  # Enable Niri
  programs.niri = {
    enable = true;
    package = pkgs.niri;
   };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];

}
