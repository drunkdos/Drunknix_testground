{ userSettings, ... }:

{
  imports = [
    ../../home/style/stylix.nix
    ../../home/app/kitty.nix
  ];

  home.username = userSettings.username;
  home.homeDirectory = "/home/${userSettings.username}";
  home.stateVersion = "24.05";

  programs.git = {
    enable = true;
    settings.user = {
      name = userSettings.name;
      email = userSettings.email;
    };
  };

  programs.home-manager.enable = true;
}
