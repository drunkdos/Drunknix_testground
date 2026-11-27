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
      umbriel = {
        default = [ "umbriel" "kde" ];
        "org.freedesktop.impl.portal.Settings" = "kde";
        "org.freedesktop.impl.portal.FileChooser" = "kde";
        "org.freedesktop.impl.portal.Lockdown" = "gtk";
      };
    };
  };
}
