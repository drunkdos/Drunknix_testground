{ lib, pkgs, inputs, userSettings, stylix,... }:

let
  themePath = "../../../themes/palettes/${userSettings.theme}.yaml";
in
{
  imports = [
    inputs.stylix.nixosModules.stylix
  ];

  stylix.enable = true;
  stylix.autoEnable = true;
  stylix.polarity = userSettings.polarity;
  stylix.base16Scheme = ./. + themePath;
  stylix.fonts = {
    sizes = {
      applications = 12;
      desktop = 10;
      popups = 10;
      terminal = 12;
    };
    monospace = {
      name = userSettings.font;
      package = userSettings.fontPkg;
    };
    serif = {
      name = userSettings.font;
      package = userSettings.fontPkg;
    };
    sansSerif = {
      name = userSettings.font;
      package = userSettings.fontPkg;
    };
    emoji = {
      name = "Noto Emoji";
      package = pkgs.noto-fonts-color-emoji;
    };
  };

  stylix.targets.console.enable = true;

  stylix.targets.qt.platform = lib.mkDefault "qtct";

  stylix.cursor = {
          name = userSettings.cursor;
       package = userSettings.cursorPkg;
          size= userSettings.cursorSize;
          };

  environment.systemPackages = [
  pkgs.adwaita-icon-theme
  ];

}
