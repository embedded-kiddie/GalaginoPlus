#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Donkey Kong Junior ---------
echo Donkey Kong Junior Unpack roms
python3 ./unpack.py dkongjrj.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Donkey Kong Junior Logos
# python ./logoconv.py ../logos/dkongjr.png ../source/src/machines/dkongjr/dkongjr_logo.h

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi
cd dkongjr

echo Donkey Kong Junior CPU code
python3 ./cpu_conv.py
python3 ./sound_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong Junior Tiles
python3 ./tilemap_conv.py
python3 ./view_tiles_graphic.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong Junior Colormaps
python3 ./cmap_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Donkey Kong Junior Sprites
python3 ./sprites_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---

cd ..
