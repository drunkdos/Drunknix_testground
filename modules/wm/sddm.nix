{ lib, pkgs, inputs, userSettings, stylix,config,... }:

let
  colors = config.lib.stylix.colors.withHashtag;
  solidBackground = pkgs.writeText "stylix-sddm-background.svg" ''
    <svg xmlns="http://www.w3.org/2000/svg" width="1" height="1" viewBox="0 0 1 1">
      <rect width="1" height="1" fill="${colors.base00}"/>
    </svg>
  '';
in

{

  services.displayManager.sddm= {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    package = lib.mkDefault pkgs.kdePackages.sddm;
    settings.Theme = {
          CursorTheme = config.stylix.cursor.name;
          CursorSize = config.stylix.cursor.size;
        };
  };

  environment.systemPackages = [(
  pkgs.sddm-astronaut.override {
    themeConfig = with colors; {
      Font = "JetBrainsMono";
      FontSize = "12";
      # An empty value makes Astronaut fall back to its bundled wallpaper.
      Background = "${solidBackground}";
          CropBackground = "false";
          BackgroundHorizontalAlignment = "center";
          BackgroundVerticalAlignment = "center";
          DimBackground = "0.0";
          HeaderTextColor = "${base07}";
          DateTextColor = "${base07}";
          TimeTextColor = "${base07}";

          FormBackgroundColor = "${base00}";
          BackgroundColor = "${base00}";
          DimBackgroundColor = "${base00}";

          LoginFieldBackgroundColor = "#${base00}";
          PasswordFieldBackgroundColor = "${base00}";
          LoginFieldTextColo = "${base0D}";
          PasswordFieldTestColor = "${base0D}";
          UserIconColor = "${base0D}";
          PasswordIconColor = "${base0D}";

          PlaceholderTextColor = "${base02}";
          WarningColor = "${base0A}";

          LoginButtonTextColor = "${base0D}";
          LoginButtonBackgroundColor = "${base00}";
          SystemButtonsIconsColor = "${base0D}";
          SessionButtonTextColor = "${base0D}";
          VirtualKeyboardButtonTextColor = "${base0D}";

          DropdownTextColor = "${base0D}";
          DropdownSelectedBackgroundColor = "${base00}";
          DropdownBackgroundColor = "${base00}";

          HighlightTextColor = "${base0D}";
          HighlightBackgroundColor = "${base0D}";
          HighlightBorderColor = "${base0D}";

          HoverUserIconColor = "${base0A}";
          HoverPasswordIconColor = "${base0A}";
          HoverSystemButtonsIconsColor = "${base0A}";
          HoverSessionButtonTextColor = "${base0A}";
          HoverVirtualKeyboardButtonTextColor = "${base0A}";

          PartialBlur = "true";
          BlurMax = "35";
          Blur = "2.0";

          HaveFormBackground = "false";
          FormPosition = "left";

  };
}
)];
}
