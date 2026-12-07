#!/usr/bin/env bash

set -e

# Uninstall Xournal++.
# https://xournalpp.github.io/
#
# undo: omarchy pkg add xournalpp
omarchy pkg drop xournalpp

# Leftover launcher override (if one was ever created)
rm -f "$HOME/.local/share/applications/com.github.xournalpp.xournalpp.desktop"
