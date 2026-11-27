{ config, lib, pkgs, ... }:

let
  cfg = config.stylix.targets.papirus;
  colors = config.lib.stylix.colors.withHashtag;
  replacements = {
    "#dfdfdf" = colors.base05;
    "#e4e4e4" = colors.base06;
    "#4f4f4f" = colors.base01;
    "#676767" = colors.base02;
    "#8e8e8e" = colors.base03;
    "#607d8b" = colors.base04;
    "#4877b1" = colors.base0D;
    "#5294e2" = colors.base0D;
    "#93c0ea" = colors.base0D;
    "#4285f4" = colors.base0D;
    "#ffffff" = colors.base07;
    "#00bcd4" = colors.base0C;
    "#45abb7" = colors.base0C;
    "#16a085" = colors.base0C;
    "#87b158" = colors.base0B;
    "#e25252" = colors.base08;
    "#a30002" = colors.base08;
    "#ee923a" = colors.base09;
    "#eb6637" = colors.base09;
    "#f9bd30" = colors.base0A;
    "#ca71df" = colors.base0E;
    "#7e57c2" = colors.base0E;
    "#ae8e6c" = colors.base0F;
    "#d1bfae" = colors.base0F;
    "#eeca8f" = colors.base0F;
    "#f06292" = colors.base0E;
    "#ff9800" = colors.base09;
    "#f44336" = colors.base08;
    "#4caf50" = colors.base0B;
  };
  sedExpressions = lib.mapAttrsToList (from: to: "-e 's/${from}/${to}/g'") replacements;
  stylixPapirus = pkgs.runCommandLocal "stylix-papirus-icons" { } ''
    theme="$out/share/icons/Stylix-Papirus-Dark"

    mkdir -p "$theme"
    ln -s ${pkgs.papirus-icon-theme}/share/icons/Papirus-Dark "$out/share/icons/Papirus-Dark"
    ln -s ${pkgs.papirus-icon-theme}/share/icons/Papirus-Light "$out/share/icons/Papirus-Light"

    source_theme=${pkgs.papirus-icon-theme}/share/icons/Papirus-Dark
    find -L "$source_theme" -type f \
      \( -name 'folder*.svg' -o -name 'inode-directory*.svg' -o -name 'directory*.svg' \) \
      -printf '%P\n' |
      while IFS= read -r icon; do
        install -Dm644 "$source_theme/$icon" "$theme/$icon"
      done

    find "$theme" -type f \
      \( -name 'folder*.svg' -o -name 'inode-directory*.svg' -o -name 'directory*.svg' \) \
      -print |
      while IFS= read -r icon; do
        sed -i ${builtins.concatStringsSep " " sedExpressions} "$icon"
      done

    cp "$source_theme/index.theme" "$theme/index.theme"
    sed -i \
      -e 's/^Name=.*/Name=Stylix Papirus Dark/' \
      -e 's/^Comment=.*/Comment=Papirus folders recolored by Stylix/' \
      -e 's/^Inherits=/Inherits=Papirus-Dark,/' \
      "$theme/index.theme"
  '';
in
{
  options.stylix.targets.papirus.enable =
    config.lib.stylix.mkEnableTarget "Papirus icon theme" true;

  config = lib.mkIf (config.stylix.enable && cfg.enable) {
    stylix.icons = {
      enable = true;
      package = stylixPapirus;
      dark = "Stylix-Papirus-Dark";
      light = "Papirus-Light";
    };
  };
}
