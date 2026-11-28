{ inputs, pkgs, pkgs-unstable, userSettings, ... }:

{
  imports = [
    ../../home/style/stylix.nix
    ../../home/app/kitty.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  home.username = userSettings.username;
  home.homeDirectory = "/home/${userSettings.username}";
  home.stateVersion = "24.05";

  home.packages = (with pkgs; [
    lxqt.pavucontrol-qt
    keepassxc
    mpv
    kdePackages.kate
    protonup-qt
    protontricks
    wineWow64Packages.waylandFull
    winetricks
    lutris
    steamtinkerlaunch
    airshipper
    gzdoom
    prismlauncher
  ]) ++ (with pkgs-unstable; [
    vesktop
    orca-slicer
    r2modman
    heroic
    olympus
    sgdboop
  ]);

  services.flatpak.packages = [
    "net.retrodeck.retrodeck"
    "io.github.ryubing.Ryujinx"
    "org.DolphinEmu.dolphin-emu"
    "sh.ppy.osu"
    "org.kde.krita"
    "com.github.zocker_160.SyncThingy"
    "md.obsidian.Obsidian"
    "net.waterfox.waterfox"
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = userSettings.name;
      email = userSettings.email;
    };
  };

  programs.home-manager.enable = true;
}
