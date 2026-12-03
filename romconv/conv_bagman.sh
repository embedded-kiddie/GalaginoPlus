#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Bagman ---------
echo Bagman Unpack roms
python3 ./unpack.py bagmanm2.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Bagman Logos
# python ./logoconv.py ../logos/bagman.png ../source/src/machines/bagman/bagman_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bagman CPU code
python3 ./romconv.py bagman_rom_cpu ./roms/bagmanm2.1 ./roms/bagmanm2.2 ./roms/bagmanm2.3  ../source/src/machines/bagman/bagman_rom.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bagman Tiles
python3 ./tileconv.py bagman bagman_tilemap ./roms/bagmanm2.9 ./roms/bagmanm2.7 ../source/src/machines/bagman/bagman_tilemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bagman Sprites
python3 ./spriteconv.py bagman_sprites bagman ./roms/bagmanm2.9 ./roms/bagmanm2.7 ../source/src/machines/bagman/bagman_spritemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bagman Colormaps
python3 ./cmapconv.py bagman_colormap ./roms/bagmanmc.clr ../source/src/machines/bagman/bagman_cmap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
