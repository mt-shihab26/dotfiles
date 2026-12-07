#!/usr/bin/env bash

set -e

# https://www.gimp.org/
# https://archlinux.org/packages/extra/x86_64/gimp/
omarchy pkg add gimp

# Rename the launcher entry from "GNU Image Manipulation Program" to "GIMP".
# A user-level copy in ~/.local/share/applications overrides the system entry
# and survives package updates. Localized Name[..] lines are dropped so every
# locale shows the short name.
#
# undo: rm ~/.local/share/applications/gimp.desktop
src="/usr/share/applications/gimp.desktop"
dest="$HOME/.local/share/applications/gimp.desktop"

mkdir -p "$(dirname "$dest")"
sed '/^Name\[/d; s/^Name=.*/Name=GIMP/' "$src" >"$dest"

update-desktop-database "$(dirname "$dest")" 2>/dev/null || true
