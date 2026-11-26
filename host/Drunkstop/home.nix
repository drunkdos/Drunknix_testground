{ config, lib, pkgs, userSettings, ... }:

{
  imports = [
   ../../home/app/rofi.nix
   ../../home/wm/noctalia.nix
  ];



   xdg.portal = {
    enable = true;
    extraPortals =
      with pkgs; [
        kdePackages.xdg-desktop-portal-kde
        xdg-desktop-portal-gtk
      ];

    config = {
      common = {
        "org.freedesktop.impl.portal.FileChooser" = "kde";
      };
    };
  };
}
