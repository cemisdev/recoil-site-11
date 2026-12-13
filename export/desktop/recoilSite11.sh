#!/bin/sh
printf '\033c\033]0;%s\a' recoil site 11
base_path="$(dirname "$(realpath "$0")")"
"$base_path/recoilSite11.x86_64" "$@"
