#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Bump'n'Jump ---------
echo Bump'n'Jump Unpack roms
python3 ./unpack.py bnj.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Bump'n'Jump Logo
# python ./logoconv.py ../logos/bnj.png ../source/src/machines/bnj/bnj_logo.h
# if errorlevel 1 goto :error

echo Converting Bump'n'Jump #(tiles+sprites+rom)
cd bnj
python3 bnj_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
