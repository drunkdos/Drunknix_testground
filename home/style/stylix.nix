{ config, lib, pkgs, inputs, userSettings, stylix, ... }:

let
  themePath = ../../themes/palettes + "/${userSettings.theme}.yaml";
  wallpaperSource = ../../themes/wallpapers;
  wallpaperScript = wallpaperSource + "/convert.sh";
  paletteFingerprint = builtins.hashString "sha256" (builtins.toJSON config.lib.stylix.colors);

in
{
  imports = [
    ./papirus.nix
  ];

  home.file.".currenttheme".text = userSettings.theme;
  stylix.enable = true;
  stylix.autoEnable = true;
  stylix.polarity = userSettings.polarity;
  stylix.base16Scheme = themePath;

  stylix.targets = {
    fuzzel.enable = false;
    vesktop.enable = false;
  };

  stylix.fonts = {
    sizes = {
      applications = 12;
      desktop = 10;
      popups = 10;
      terminal = 11;
    };
    emoji = {
      name = "Noto Emoji";
      package = pkgs.noto-fonts-color-emoji;
    };
  } // lib.optionalAttrs (userSettings.font != null) {
    monospace = {
      name = userSettings.font + "Mono";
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
  };

  home.file = {
    "Pictures/Wallpaper".source = wallpaperSource;
    ".local/bin/gowall-convert-wallpapers" = {
      source = wallpaperScript;
      executable = true;
    };
    ".config/stylix/color.css".text = import ./color.nix {
      colors = config.lib.stylix.colors.withHashtag;
    };
    ".config/hypr/hyprcolor.conf".text = import ./hyprcolor.nix {
      colors = config.lib.stylix.colors.withHashtag;
    };
    ".local/share/rofi/themes/rofi.rasi".text = import ./rofi-theme.nix {
      colors = config.lib.stylix.colors.withHashtag;
    };
    ".config/gowall/config.yml".text = import ./gowall-config.nix {
      colors = config.lib.stylix.colors.withHashtag;
    };
    ".config/waybar/color.css".text = import ./waybar-colors.nix {
      colors = config.lib.stylix.colors.withHashtag;
    };
    ".config/vesktop/themes/mystylix.theme.css".text = import ./vesktop.nix {
      inherit (config.lib.stylix) colors;
      inherit (config.stylix) fonts;
    };

   };

  home.activation.generateStylixWallpapers =
    lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      palette_stamp="$HOME/.cache/gowall/stylix-palette"
      if [ ! -f "$palette_stamp" ] \
        || [ "$(cat "$palette_stamp")" != "${paletteFingerprint}" ]; then
        mkdir -p "$(dirname "$palette_stamp")"
        GOWALL_BIN="${pkgs.gowall}/bin/gowall" \
          "${pkgs.bash}/bin/bash" "${wallpaperScript}"
        printf '%s\\n' "${paletteFingerprint}" > "$palette_stamp"
      fi
    '';


  home.activation.setKdeIconTheme =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 \
        --file kdeglobals \
        --group Icons \
        --key Theme ${config.stylix.icons.dark}
    '';

#    stylix.icons = {
#      dark = "breeze-dark"; # used
#      light = "breeze-light"; # unused
#     };

  stylix.cursor = lib.mkIf (userSettings.cursor != null) {
    name = userSettings.cursor;
    package = userSettings.cursorPkg;
    size = userSettings.cursorSize;
  };

  gtk = {
    enable = true;
    # Plasma owns ~/.gtkrc-2.0; avoid recurring Home Manager backup conflicts.
    gtk2.enable = false;
    colorScheme = "dark";
    gtk3.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
      '';
    };

    gtk4.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
      '';
    };
  };


  home.pointerCursor = lib.mkIf (userSettings.cursor != null) {
    enable = true;
    hyprcursor = {
      enable = true;
      size = userSettings.cursorSize;
    };
  };

   home.packages = with pkgs; [
    libsForQt5.qt5ct
    kdePackages.qt6ct
    libsForQt5.qtstyleplugin-kvantum
    kdePackages.qtstyleplugin-kvantum
  ];
}
