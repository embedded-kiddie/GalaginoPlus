#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert The Tower of Druaga ---------
echo Tower of Druaga Unpack roms
python3 ./unpack.py todruaga.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Tower of Druaga Logo
# python ./logoconv.py ../logos/todruaga.png ../source/src/machines/todruaga/todruaga_logo.h
# if errorlevel 1 goto :error

echo Converting Tower of Druaga #(tiles+sprites+palette+roms+wavetable, con autotest)
cd todruaga
python3 todruaga_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
