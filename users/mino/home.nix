{ userSettings, ... }:

{
  imports = [
    ../../home/style/stylix.nix
  ];

  home.username = userSettings.username;
  home.homeDirectory = "/home/${userSettings.username}";
  home.stateVersion = "24.05";

  programs.home-manager.enable = true;
}
