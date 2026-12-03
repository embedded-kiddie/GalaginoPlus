#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Xevious ---------
echo Xevious Unpack roms
python3 ./unpack.py xevious.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Xevious Logo
# python ./logoconv.py ../logos/xevious.png ../source/src/machines/xevious/xevious_logo.h
# if errorlevel 1 goto :error

echo Converting Xevious #(tiles+sprites+palette+roms+planetmap+wavetable)
cd xevious
python3 xevious_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
