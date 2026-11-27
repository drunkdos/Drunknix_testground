{ colors }:

let
  palette = with colors; [
    base00 base01 base02 base03 base04 base05 base06 base07
    base08 base09 base0A base0B base0C base0D base0E base0F
  ];
in
''
  * {
    --foreground: ${colors.base07};
    --background: ${colors.base00};
    --cursor: ${colors.base07};
  ${builtins.concatStringsSep "\n" (builtins.genList (index: "  --color${toString index}: ${builtins.elemAt palette index};") 16)}
  }
''
