#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

#pushd "%~dp0"

echo --------- Convert Fantasy ---------
python3 ./logoconv.py ../logos/fantasy.png ../source/src/machines/fantasy/fantasy_logo.h
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

pushd "fantasy"
python3 fantasy_rom_convert.py
convert_error="$?"
popd
rc="${convert_error:-0}"
if [ "$rc" -ne 0 ]; then
    handle_error "$rc"
fi

echo --- Success ---
#popd
exit 0
