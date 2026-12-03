#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Phoenix ---------

# echo Phoenix Logo
# python ./logoconv.py ../logos/phoenix.png ../source/src/machines/phoenix/phoenix_logo.h
# if errorlevel 1 goto :error

echo Converting Phoenix ROMs
cd phoenix
python3 romconv_phoenix.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
