#!/usr/bin/env bash

set -e

# undo: omarchy bar defaults

# if [[ ! -d "$HOME/.config/omarchy/plugins/omarchy-orivo-plugin" ]]; then
#     omarchy plugin add https://github.com/mt-shihab26/omarchy-orivo-plugin --yes
# fi
#
# omarchy plugin enable omarchy-orivo-plugin --section center --after omarchy.indicators

omarchy bar set omarchy.clock format "ddd d MMM h:mm AP"

omarchy shell -q omarchy.system-update refresh
