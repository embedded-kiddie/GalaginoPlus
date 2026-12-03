#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Pengo ---------
echo Pengo Unpack roms
python3 ./unpack.py pengo.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Pengo Logos
# python ./logoconv.py ../logos/pengo.png ../source/src/machines/pengo/pengo_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

cd pengo

echo Pengo CPU code
python3 ./cpu_conv.py
python3 ./audio_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Pengo Tiles
python3 ./tiles_fg_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Pengo Sprites
python3 ./sprites_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Pengo Colormaps
python3 ./colormap.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---

cd ..
