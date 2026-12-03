#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Gaplus ---------
echo Gaplus Unpack roms
python3 ./unpack.py gaplus.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Gaplus Logo
# python ./logoconv.py ../logos/bnj.png ../source/src/machines/bnj/bnj_logo.h
# if errorlevel 1 goto :error

echo Converting Gaplus #(tiles+sprites+rom)
cd gaplus
python3 gaplus_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
