#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Anteater ---------
echo Anteater Unpack roms
python3 ./unpack.py anteater.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Anteater Logos
# python ./logoconv.py ../logos/anteater.png ../source/src/machines/anteater/anteater_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Anteater CPU code
python3 ./romconv.py anteater_rom_cpu1 ./roms/ra1-2c ./roms/ra1-2e ./roms/ra1-2f ./roms/ra1-2h ../source/src/machines/anteater/anteater_rom1.h
python3 ./romconv.py anteater_rom_cpu2 ./roms/ra4-5c ./roms/ra4-5d ../source/src/machines/anteater/anteater_rom2.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Anteater Tiles
python3 ./tileconv.py anteater anteater_tilemap ./roms/ra6-5f ./roms/ra6-5h ../source/src/machines/anteater/anteater_tilemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Anteater Sprites
python3 ./spriteconv.py anteater_sprites anteater ./roms/ra6-5f ./roms/ra6-5h ../source/src/machines/anteater/anteater_spritemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Anteater Colormaps
python3 ./cmapconv.py anteater_colormap ./roms/colr6f.cpu ../source/src/machines/anteater/anteater_cmap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
