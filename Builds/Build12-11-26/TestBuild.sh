#!/bin/sh
printf '\033c\033]0;%s\a' Playground
base_path="$(dirname "$(realpath "$0")")"
"$base_path/TestBuild.x86_64" "$@"
