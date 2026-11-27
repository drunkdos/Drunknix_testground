#!/usr/bin/env bash

set -euo pipefail

pictures_dir="${XDG_PICTURES_DIR:-$HOME/Pictures}"
gowall_bin="${GOWALL_BIN:-gowall}"

mkdir -p "$pictures_dir/wall/Monitor1" "$pictures_dir/wall/Monitor2"
"$gowall_bin" convert --dir "$pictures_dir/Wallpaper/oriz" -t stylix1 --output "$pictures_dir/wall/Monitor1"
"$gowall_bin" convert --dir "$pictures_dir/Wallpaper/vert" -t stylix1 --output "$pictures_dir/wall/Monitor2"
