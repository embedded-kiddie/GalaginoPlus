#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Star Force ---------
echo Star Force Unpack roms
python3 ./unpack.py starforc.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Star Force Logos
# python ./logoconv.py ../logos/starforce.png ../source/src/machines/starforce/starforce_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

cd starforce

echo Star Force CPU code
python3 ./cpu_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Star Force Tiles
python3 ./bg1_tiles.py
python3 ./bg2_tiles.py
python3 ./bg3_tiles.py
python3 ./fg_tiles.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Star Force Sprites
python3 ./sprites.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

cd ..

echo --- Success ---
