#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Mappy ---------
echo Mappy Unpack roms
python3 ./unpack.py mappy.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Mappy Logo
# python ./logoconv.py ../logos/mappy.png ../source/src/machines/mappy/mappy_logo.h
# if errorlevel 1 goto :error

echo Converting Mappy #(tiles+sprites+palette+roms+wavetable, con autotest)
cd mappy
python3 mappy_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
