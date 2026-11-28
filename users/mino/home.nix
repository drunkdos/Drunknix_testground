{ inputs, userSettings, ... }:

{
  imports = [
    ../../home/style/stylix.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  home.username = userSettings.username;
  home.homeDirectory = "/home/${userSettings.username}";
  home.stateVersion = "24.05";

  # Give Mino a user-scoped Flathub installation for Discover.
  # Manually installed apps remain unmanaged by nix-flatpak.
  services.flatpak.enable = true;

  programs.home-manager.enable = true;
}
