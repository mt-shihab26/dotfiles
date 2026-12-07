#!/usr/bin/env bash

set -e

# Hide launcher entries from the app launcher. A user-level copy with
# NoDisplay=true in ~/.local/share/applications overrides the system entry and
# survives package updates. Entries are globs (without .desktop) so versioned
# names keep matching after upgrades.
#
# undo: rm ~/.local/share/applications/<entry>.desktop

entries=(
  appimagelaunchersettings # AppImageLauncher Settings (pulled in by todoist-appimage)
  htop                     # Htop
  'jconsole-java*-openjdk' # OpenJDK Java <version> Console
  'jshell-java*-openjdk'   # OpenJDK Java <version> Shell
  system-config-printer    # Print Settings
  omasnap                  # Screenshot
  nvim                     # Neovim
)

dest_dir="$HOME/.local/share/applications"
mkdir -p "$dest_dir"

shopt -s nullglob

for pattern in "${entries[@]}"; do
  matches=(/usr/share/applications/$pattern.desktop)
  if ((${#matches[@]} == 0)); then
    echo "skip: no /usr/share/applications/$pattern.desktop" >&2
    continue
  fi
  for src in "${matches[@]}"; do
    sed '/^NoDisplay=/d; /^\[Desktop Entry\]/a NoDisplay=true' "$src" >"$dest_dir/$(basename "$src")"
  done
done

update-desktop-database "$dest_dir" 2>/dev/null || true
