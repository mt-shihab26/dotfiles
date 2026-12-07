#!/usr/bin/env bash

set -e

# Move Chrome web app launchers from ~ into the app launcher.

src_dir=~
dest_dir=~/.local/share/applications

mkdir -p "$dest_dir"
mv -v "$src_dir"/chrome-*-Default.desktop "$dest_dir/"
