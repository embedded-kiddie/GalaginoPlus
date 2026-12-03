#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Galaxian ---------
echo Galaxian Unpack roms
python3 ./unpack.py galaxian.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Galaxian Logos
# python ./logoconv.py ../logos/galaxian.png ../source/src/machines/galaxian/galaxian_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Converting Galaxian
cd galaxian
python3 galaxian_rom_convert.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
