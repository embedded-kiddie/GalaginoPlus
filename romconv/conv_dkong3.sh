#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Donkey Kong 3 ---------
echo Donkey Kong Junior Unpack roms
python3 ./unpack.py dkong3.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Donkey Kong 3 Logos
# python ./logoconv.py ../logos/dkong3.png ../source/src/machines/dkong3/dkong3_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi
cd dkong3

echo Donkey Kong 3 CPU code
python3 ./cpu_conv.py
python3 ./sound_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong 3 Tiles
python3 ./tilemap_conv.py
# python ./view_tiles_graphic.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong 3 Colormaps
python3 ./cmap_conv.py
python3 ./color_codes_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong 3 Sprites
python3 ./sprites_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---

cd ..
