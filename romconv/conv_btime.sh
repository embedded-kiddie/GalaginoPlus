#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Burger Time ---------
echo Burger Time Unpack roms
python3 ./unpack.py btime.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Burger Time Logo
# python ./logoconv.py ../logos/btime.png ../source/src/machines/btime/btime_logo.h
# if errorlevel 1 goto :error

echo Converting Burger Time #(tiles+sprites+rom)
cd btime
python3 btime_rom_convert.py
cd ..

rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
