#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert TheGlob ---------
echo TheGlob Unpack roms
python3 ./unpack.py theglobp.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo TheGlob Logos
# python ./logoconv.py ../logos/theglob.png ../source/src/machines/theglob/theglob_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo TheGlob CPU code
python3 ./romconv.py theglob_rom ./roms/glob.u2 ./roms/glob.u3 ../source/src/machines/theglob/theglob_rom.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo TheGlob Tiles
python3 ./tileconv.py theglob_tilemap ./roms/glob.5e ../source/src/machines/theglob/theglob_tilemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo TheGlob Sprites
python3 ./spriteconv.py theglob_sprites pacman ./roms/glob.5f ../source/src/machines/theglob/theglob_spritemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo TheGlob Colormaps
python3 ./cmapconv.py theglob_colormap ./roms/glob.7f 0 ./roms/glob.4a ../source/src/machines/theglob/theglob_cmap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo TheGlob Audio
python3 ./audioconv.py theglob_wavetable ./roms/82s126.1m ../source/src/machines/theglob/theglob_wavetable.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
