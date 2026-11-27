{ colors }:

let
  palette = with colors; [
    base00 base01 base02 base03 base04 base05 base06 base07
    base08 base09 base0A base0B base0C base0D base0E base0F
  ];
in
''
  @define-color foreground ${colors.base07};
  @define-color background ${colors.base00};
  @define-color cursor ${colors.base07};

  ${builtins.concatStringsSep "\n" (builtins.genList (index: "  @define-color color${toString index} ${builtins.elemAt palette index};") 16)}
''
