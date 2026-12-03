#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

#pushd "%~dp0"

echo --------- Convert Vanguard ---------
echo Vanguard Unpack roms
python3 ./unpack.py vanguard.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Vanguard Logo
python3 ./logoconv.py ../logos/vanguard.png ../source/src/machines/vanguard/vanguard_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo Converting Vanguard ROMs
pushd "vanguard"
python3 vanguard_rom_convert.py
convert_error="$?"
popd
rc="${convert_error:-0}"
if [ "$rc" -ne 0 ]; then
    handle_error "$rc"
fi

echo --- Success ---
#popd
exit 0
