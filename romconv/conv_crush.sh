#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Crush ---------
echo Crush Unpack roms
python3 ./unpack.py crush.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Crush Logos
# python ./logoconv.py ../logos/crush.png ../source/src/machines/crush/crush_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Crush CPU code
python3 ./romconv.py crush_rom ./roms/crushkrl.6e ./roms/crushkrl.6f ./roms/crushkrl.6h ./roms/crushkrl.6j ../source/src/machines/crush/crush_rom.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Crush Tiles
python3 ./tileconv.py crush_tilemap ./roms/maketrax.5e ../source/src/machines/crush/crush_tilemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Crush Sprites
python3 ./spriteconv.py crush_sprites crush ./roms/maketrax.5f ../source/src/machines/crush/crush_spritemap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Crush Colormaps
python3 ./cmapconv.py crush_colormap ./roms/82s123.7f 0 ./roms/2s140.4a ../source/src/machines/crush/crush_cmap.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Crush Audio
python3 ./audioconv.py crush_wavetable ./roms/82s126.1m ../source/src/machines/crush/crush_wavetable.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
