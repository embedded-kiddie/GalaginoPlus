#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Lizwiz ---------
echo Lizwiz Unpack roms
python3 ./unpack.py lizwiz.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Lizwiz Logos
# python ./logoconv.py ../logos/lizwiz.png ../source/src/machines/lizwiz/lizwiz_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Lizwiz CPU code
python3 ./romconv.py lizwiz_rom ./roms/6e.cpu ./roms/6f.cpu ./roms/6h.cpu ./roms/6j.cpu ./roms/wiza ./roms/wizb ../source/src/machines/lizwiz/lizwiz_rom.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Lizwiz Tiles
python3 ./tileconv.py lizwiz_tilemap ./roms/5e.cpu ../source/src/machines/lizwiz/lizwiz_tilemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Lizwiz Sprites
python3 ./spriteconv.py lizwiz_sprites lizwiz ./roms/5f.cpu ../source/src/machines/lizwiz/lizwiz_spritemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Lizwiz Colormaps
python3 ./cmapconv.py lizwiz_colormap ./roms/7f.cpu 0 ./roms/4a.cpu ../source/src/machines/lizwiz/lizwiz_cmap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Lizwiz Audio
python3 ./audioconv.py lizwiz_wavetable ./roms/82s126.1m ../source/src/machines/lizwiz/lizwiz_wavetable.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
