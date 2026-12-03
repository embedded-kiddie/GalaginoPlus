#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Pinball Action ---------
echo Pinball Action Unpack roms
python3 ./unpack.py pbaction.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Pinball Action Logos
# python ./logoconv.py ../logos/pbaction.png ../source/src/machines/pbaction/pbaction_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Converting Pinball Action
cd pbaction
python3 pbaction_rom_convert.py
convert_error="$?"
cd ..
rc="${convert_error:-0}"
if [ "$rc" -ne 0 ]; then
    handle_error "$rc"
fi

echo --- Success ---
