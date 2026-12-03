#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Super Cobra ---------
# echo Super Cobra Logos
# python ./logoconv.py ../logos/supercobra.png ../source/src/machines/supercobra/supercobra_logo.h

echo Converting Super Cobra
cd supercobra
python3 ./supercobra_rom_convert.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
