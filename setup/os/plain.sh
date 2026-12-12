#!/usr/bin/env bash

set -e

# Open text files in Plain, Omarchy's plain text editor, while $EDITOR stays as it is
# (omarchy-launch-editor follows $EDITOR, so the mime types point at plain.desktop directly).

echo "==> Installing Plain..."
# plain: https://github.com/omacom/plain (omarchy repo)
omarchy pkg add plain

echo -e "\n==> Setting Plain as the default for text files..."
# Every type Omarchy's editor entry and Plain register, plus common text types neither lists.
mapfile -t text_types < <(
    {
        grep -sh '^MimeType=' {~/.local/share,/usr/share}/applications/{omarchy-launch-editor,plain}.desktop |
            cut -d= -f2 | tr ';' '\n'
        printf '%s\n' \
            text/markdown text/x-markdown text/x-log text/x-readme text/x-patch text/x-diff \
            text/x-python text/x-python3 text/x-rust text/x-go text/javascript application/javascript \
            application/x-php text/x-csv text/csv text/tab-separated-values application/x-zerosize
    } | grep -v '^$' | sort -u
)
xdg-mime default plain.desktop "${text_types[@]}"
echo "Default for: ${text_types[*]}"

echo -e "\nPlain set as the text editor."
