{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

{
  imports = [
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
  '';
  security.polkit.enable = true;

  services.flatpak.update.auto = {
  enable = true;
  onCalendar = "Sat --* 04:00:00"; # Default value
  };

  services.flatpak.remotes = [
  {name = "flathub-beta"; location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";}
  {name = "flathub"; location = "https://dl.flathub.org";}
  ];

  services.flatpak.overrides = {
    global = {
      # Force Wayland by default
      Context.filesystems = [
        "/nix/store:ro" # Expose Nix
        "~/.icons:ro"
      ];
      Environment = {
        # Fix un-themed cursor in some Wayland apps
        XCURSOR_PATH = "/run/host/user-share/icons:/run/host/share/icons:~/.icons:ro";
      };
    };
    "com.obsproject.Studio" = {
      Environment = {
        # Do not load host Qt plugins into Flatpak's incompatible Qt runtime.
        QT_PLUGIN_PATH = "";
        QT_QPA_PLATFORMTHEME = "";
        QT_STYLE_OVERRIDE = "";
      };
    };
  };

  services.flatpak.enable = true;
  services.flatpak.packages = [
    "org.upscayl.Upscayl"
    "org.jdownloader.JDownloader"
    "net.waterfox.waterfox"
    "com.obsproject.Studio"
    "org.kde.krita"
    "tv.kodi.Kodi"
    "org.onlyoffice.desktopeditors"
    "com.github.zocker_160.SyncThingy"
    "md.obsidian.Obsidian"
  ];
}
