{config, lib, pkgs, pkgs-unstable,inputs, ...}:
{
  imports = [
  #  ../animesaturn.nix
    ./zen.nix
  ];

  services.desktopManager.plasma6.enable = true;

  programs.firefox.enable = true;          # Install firefox.
  programs.dconf.enable = true;
  security.rtkit.enable = true; 

  programs.kdeconnect = {
      enable = true;
   };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };


  environment.systemPackages = (
  with pkgs; [
  #stable packages
  #System App
    kdePackages.partitionmanager
    kdePackages.kirigami
    kdePackages.dolphin
    kdePackages.kservice
    kdePackages.kio-admin
    kdePackages.ark
    kdePackages.knewstuff
    kdePackages.qtmultimedia
    kdePackages.kcalc
    kdePackages.kolourpaint

    chromium
    amule
  ]) ++ (with pkgs-unstable; [
  ]);



  #Fonts
    fonts.fontDir.enable = true;
    fonts.packages = with pkgs; [
	nerd-fonts.jetbrains-mono
	nerd-fonts.departure-mono
      ];

}
