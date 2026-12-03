#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Gyruss ---------
echo Gyruss Unpack roms
python3 ./unpack.py gyruss.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Gyruus Logos
# python ./logoconv.py ../logos/gyruss.png ../source/src/machines/gyruss/gyruss_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Converting Gyruss
cd gyruss
python3 gyruss_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
