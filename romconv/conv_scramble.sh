#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Scramble ---------
echo Scramble Unpack roms
python3 ./unpack.py scramble.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Scramble Logos
# python ./logoconv.py ../logos/scramble.png ../source/src/machines/scramble/scramble_logo.h

echo Converting Scramble
cd scramble
python3 ./scramble_rom_convert.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
