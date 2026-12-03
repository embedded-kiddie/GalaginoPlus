#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

cd "$(dirname "$0")/rocnrope"
python3 rocnrope_rom_convert.py
cd ..
