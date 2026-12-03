#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

#pushd "%~dp0"

echo --------- Convert Nibbler ---------
python3 ./logoconv.py ../logos/nibbler.png ../source/src/machines/nibbler/nibbler_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

pushd "nibbler"
python3 nibbler_rom_convert.py
convert_error="$?"
popd
rc="${convert_error:-0}"
if [ "$rc" -ne 0 ]; then
    handle_error "$rc"
fi

echo --- Success ---
#popd
exit 0
