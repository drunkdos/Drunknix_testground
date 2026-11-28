{ pkgs, pkgs-unstable, userSettings, ... }:

{
  imports = [
    ../../home/style/stylix.nix
    ../../home/app/kitty.nix
  ];

  home.username = userSettings.username;
  home.homeDirectory = "/home/${userSettings.username}";
  home.stateVersion = "24.05";

  home.packages = (with pkgs; [
    lxqt.pavucontrol-qt
    keepassxc
    mpv
    kdePackages.kate
  ]) ++ (with pkgs-unstable; [
    vesktop
    orca-slicer
  ]);

  programs.git = {
    enable = true;
    settings.user = {
      name = userSettings.name;
      email = userSettings.email;
    };
  };

  programs.home-manager.enable = true;
}
