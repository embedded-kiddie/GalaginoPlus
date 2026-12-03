#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Circus Charlie ---------
echo Circus Charlie Unpack roms
python3 ./unpack.py circusc.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Circus Charlie Logo
# python ./logoconv.py ../logos/circusc.png ../source/src/machines/circusc/circusc_logo.h
# if errorlevel 1 goto :error

echo Converting Circus Charlie #(tiles+sprites+palette+roms)
cd circusc
python3 circusc_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
