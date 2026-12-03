#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Bombjack ---------
echo Bombjack Unpack roms
python3 ./unpack.py bombjack.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Bombjack Logos
# python ./logoconv.py ../logos/bombjack.png ../source/src/machines/bombjack/bombjack_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

cd bombjack

echo Bombjack CPU code
python3 ./cpu_conv.py
python3 ./audio_cpu_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bombjack Tiles
python3 ./tiles_bg_conv.py
python3 ./tiles_fg_conv.py
python3 ./bgmaps_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Bombjack Sprites
python3 ./sprites_conv.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---

cd ..
