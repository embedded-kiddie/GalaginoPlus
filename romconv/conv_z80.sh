#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Z80 ---------
echo Z80
python3 ./z80patch.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
