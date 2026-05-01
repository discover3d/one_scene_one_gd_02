#!/bin/sh
echo -ne '\033c\033]0;the_hud\a'
base_path="$(dirname "$(realpath "$0")")"
"$base_path/the_hud.x86_64" "$@"
