{ colors }:

let
  palette = with colors; [
    base00 base01 base02 base03 base04 base05 base06 base07
    base08 base09 base0A base0B base0C base0D base0E base0F
  ];
  renderColors = builtins.concatStringsSep "\n" (map (color: "      - \"${color}\"") palette);
in
''
  themes:
    - name: "stylix1"
      colors:
  ${renderColors}
    - name: "placeholder2"
      colors:
        - "#F73253"
        - "#FA39DF"
        - "#005382"
        - "#123456"
''
