#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Pooyan ---------
echo Pooyan Unpack roms
python3 ./unpack.py pooyan.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Pooyan Logos
# python ./logoconv.py ../logos/pooyan.png ../source/src/machines/pooyan/pooyan_logo.h
# if errorlevel 1 goto :error

echo Converting Pooyan
cd pooyan
python3 pooyan_rom_convert.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
