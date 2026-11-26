# Repository Guidelines

## Project Structure & Module Organization

This repository is a Nix flake that defines the `Drunkstop` NixOS system.
`flake.nix` declares inputs and the `nixosConfigurations.Drunkstop` output;
keep dependency changes paired with the generated `flake.lock` update.

- `host/Drunkstop/` and `host/Drunknix/` contain host-specific NixOS,
  Home Manager, and hardware configuration.
- `modules/` contains reusable system modules, grouped into `app/`,
  `hardware/`, `services/`, `style/`, and `wm/`.
- `home/` contains user-level application, window-manager, and styling modules.
- `themes/` stores theme definitions, templates, and wallpapers. Preserve each
  theme's related YAML, metadata, and README files together.

Add a feature in the narrowest relevant module, then import it from the
appropriate host or Home Manager configuration. Use lowercase, descriptive
filenames such as `modules/services/jellyfin.nix`.

## Build, Test, and Development Commands

Run commands from the repository root:

```sh
nix flake check
nix eval .#nixosConfigurations.Drunkstop.config.system.build.toplevel.drvPath
sudo nixos-rebuild switch --flake .#Drunkstop
```

`nix flake check` validates flake outputs. The evaluation command catches
module option and import errors without activating a system. Use the rebuild
command only after review, as it switches the running host configuration.

## Coding Style & Naming Conventions

Write Nix in the established style: two-space indentation where practical,
one option per line for longer attribute sets, and semicolons on assignments.
Follow nearby modules for argument ordering, comments, and `with pkgs` usage
instead of reformatting unrelated files. Keep module names lowercase and
hyphenated when they contain multiple words. No repository formatter is
configured; make focused, manually consistent edits.

## Testing Guidelines

There is no separate automated test suite. For every Nix change, run
`nix flake check` and evaluate the `Drunkstop` configuration above. For
service or desktop changes, also confirm the affected module is imported and
test its behavior after a deliberate rebuild.

## Commit & Pull Request Guidelines

Recent history uses short, lowercase summaries such as `flake updated` and
`xdg fixes`. Use an imperative, focused subject; avoid mixing unrelated
module, theme, and lockfile changes. Pull requests should state the affected
host/modules, the validation commands run, linked issues when applicable, and
screenshots for visible desktop or theme changes.
