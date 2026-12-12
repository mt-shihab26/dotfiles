#!/usr/bin/env bash

set -e

# Open office documents in LibreOffice. Other apps also claim these types, and the ChatGPT
# desktop app (openai-codex-desktop) lists .docx, .pptx, .xlsx and .xls ahead of LibreOffice,
# so without an explicit default it opens them.

echo "==> Installing LibreOffice..."
# libreoffice-fresh: https://archlinux.org/packages/extra/x86_64/libreoffice-fresh/
omarchy pkg add libreoffice-fresh

echo -e "\n==> Setting LibreOffice as the default for office documents..."
# Writer, Calc and Impress become the default for every type their own entries register,
# except PDF (Papers) and plain text like CSV (Plain, see plain.sh). Draw and Math are left
# out: Draw claims PDF and images.
for app in writer calc impress; do
    entry="libreoffice-$app.desktop"
    mapfile -t types < <(
        grep -sh '^MimeType=' "/usr/share/applications/$entry" | cut -d= -f2 | tr ';' '\n' |
            grep -v -e '^$' -e '^text/' -e '^application/pdf$' | sort -u
    )
    [[ ${#types[@]} -gt 0 ]] || continue
    xdg-mime default "$entry" "${types[@]}"
    echo "$entry: ${types[*]}"
done

echo -e "\nLibreOffice set for office documents."
