#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert MrDo ---------
echo MrDo Unpack roms
python3 ./unpack.py mrdo.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo MrDo Logos
# python ./logoconv.py ../logos/mrdo.png ../source/src/machines/mrdo/mrdo_logo.h
# if errorlevel 1 goto :error

cd mrdo

echo MrDo CPU code
python3 ./cpu_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo MrDo Tiles
python3 ./bg_tiles.py
python3 ./fg_tiles.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo MrDo Sprites
python3 ./sprites.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo MrDo Colormaps
python3 ./Palette_mrdo.py
python3 ./sprite_colormap.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---

cd ..
