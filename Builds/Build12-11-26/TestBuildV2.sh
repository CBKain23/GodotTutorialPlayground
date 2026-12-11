#!/bin/sh
printf '\033c\033]0;%s\a' Playground
base_path="$(dirname "$(realpath "$0")")"
"$base_path/TestBuildV2.x86_64" "$@"
