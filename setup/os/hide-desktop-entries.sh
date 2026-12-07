#!/usr/bin/env bash

set -e

# Hide launcher entries from the app launcher. A user-level copy with
# NoDisplay=true in ~/.local/share/applications overrides the system entry and
# survives package updates. Hidden entries still work as file/link handlers.
# Entries are globs (without .desktop) so versioned names keep matching after
# upgrades.
#
# undo: rm ~/.local/share/applications/<entry>.desktop
#       (for omarchy-* entries, re-copy them from /usr/share/omarchy/applications)

entries=(
  appimagelaunchersettings # AppImageLauncher Settings (pulled in by todoist-appimage)
  htop                     # Htop
  'jconsole-java*-openjdk' # OpenJDK Java <version> Console
  'jshell-java*-openjdk'   # OpenJDK Java <version> Shell
  system-config-printer    # Print Settings
  omasnap                  # Screenshot
  nvim                     # Neovim
  vim                      # Vim
  omarchy-browser          # Browser (still routes http/https links)
  omarchy-terminal         # Terminal
  foot                     # Foot (terminal is still on Super+Enter)
  omarchy-agent            # Agent (coding agent picker)
  Herdr                    # Herdr (agent workspace manager)
  voxtype-configure        # Voxtype Configuration
)

src_dirs=(
  /usr/share/applications
  "${OMARCHY_PATH:-/usr/share/omarchy}/applications"
)

dest_dir="$HOME/.local/share/applications"
mkdir -p "$dest_dir"

shopt -s nullglob

for pattern in "${entries[@]}"; do
  matches=()
  for dir in "${src_dirs[@]}"; do
    for src in "$dir"/$pattern.desktop; do
      [[ -f "$src" ]] && matches+=("$src")
    done
  done
  if ((${#matches[@]} == 0)); then
    echo "skip: no $pattern.desktop in ${src_dirs[*]}" >&2
    continue
  fi
  for src in "${matches[@]}"; do
    sed '/^NoDisplay=/d; /^\[Desktop Entry\]/a NoDisplay=true' "$src" >"$dest_dir/$(basename "$src")"
  done
done

update-desktop-database "$dest_dir" 2>/dev/null || true
