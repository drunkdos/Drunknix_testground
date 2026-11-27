{ colors, fonts }:
let
  cssFontNames = {
    JetBrainsMonoNerdFont = "JetBrainsMono Nerd Font";
    JetBrainsMonoNerdFontMono = "JetBrainsMono Nerd Font Mono";
  };
  cssFontName = name: cssFontNames.${name} or name;
in
''
  ${builtins.readFile ./vesktop-noctalia.css}

  /* Palette and font injected by Stylix.  Keep this after the upstream
     Noctalia/Midnight template so every base16 scheme overrides its defaults. */
  body {
    --font: '${cssFontName fonts.sansSerif.name}';
    --code-font: '${cssFontName fonts.monospace.name}';
  }

  :root {
    --text-0: #${colors.base00};
    --text-1: #${colors.base05};
    --text-2: #${colors.base06};
    --text-3: #${colors.base05};
    --text-4: #${colors.base04};
    --text-5: #${colors.base03};

    --bg-1: #${colors.base01};
    --bg-2: #${colors.base01};
    --bg-3: #${colors.base01};
    --bg-4: #${colors.base00};
    --hover: color-mix(in srgb, #${colors.base05} 8%, transparent);
    --active: #${colors.base02};
    --active-2: #${colors.base00};
    --message-hover: color-mix(in srgb, #${colors.base01} 75%, transparent);

    --accent-1: #${colors.base0D};
    --accent-2: color-mix(in srgb, #${colors.base0D} 35%, #${colors.base00});
    --accent-3: #${colors.base0E};
    --accent-4: color-mix(in srgb, #${colors.base0E} 70%, #${colors.base07});
    --accent-5: #${colors.base0E};
    --accent-new: #${colors.base08};

    --mention: linear-gradient(to right, color-mix(in srgb, var(--accent-2) 35%, transparent) 40%, transparent);
    --mention-hover: linear-gradient(to right, color-mix(in srgb, var(--accent-2) 45%, transparent) 40%, transparent);
    --reply: linear-gradient(to right, color-mix(in srgb, #${colors.base0C} 35%, transparent) 40%, transparent);
    --reply-hover: linear-gradient(to right, color-mix(in srgb, #${colors.base0C} 45%, transparent) 40%, transparent);

    --border-light: var(--hover);
    --border: var(--active);
    --border-hover: var(--active);
    --button-border: color-mix(in srgb, #${colors.base05} 10%, transparent);

    --red-1: color-mix(in srgb, #${colors.base08} 70%, #${colors.base07});
    --red-2: #${colors.base08};
    --red-3: #${colors.base08};
    --red-4: color-mix(in srgb, #${colors.base08} 85%, #${colors.base00});
    --red-5: color-mix(in srgb, #${colors.base08} 70%, #${colors.base00});
    --green-1: color-mix(in srgb, #${colors.base0B} 70%, #${colors.base07});
    --green-2: #${colors.base0B};
    --green-3: #${colors.base0B};
    --green-4: color-mix(in srgb, #${colors.base0B} 85%, #${colors.base00});
    --green-5: color-mix(in srgb, #${colors.base0B} 70%, #${colors.base00});
    --blue-1: color-mix(in srgb, #${colors.base0D} 70%, #${colors.base07});
    --blue-2: #${colors.base0D};
    --blue-3: #${colors.base0D};
    --blue-4: color-mix(in srgb, #${colors.base0D} 85%, #${colors.base00});
    --blue-5: color-mix(in srgb, #${colors.base0D} 70%, #${colors.base00});
    --yellow-1: color-mix(in srgb, #${colors.base0A} 70%, #${colors.base07});
    --yellow-2: #${colors.base0A};
    --yellow-3: #${colors.base0A};
    --yellow-4: color-mix(in srgb, #${colors.base0A} 85%, #${colors.base00});
    --yellow-5: color-mix(in srgb, #${colors.base0A} 70%, #${colors.base00});
    --purple-1: color-mix(in srgb, #${colors.base0E} 70%, #${colors.base07});
    --purple-2: #${colors.base0E};
    --purple-3: #${colors.base0E};
    --purple-4: color-mix(in srgb, #${colors.base0E} 85%, #${colors.base00});
    --purple-5: color-mix(in srgb, #${colors.base0E} 70%, #${colors.base00});
  }
''
