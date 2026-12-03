#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

echo --------- Convert Alibaba ---------
echo Alibaba Unpack roms
python3 ./unpack.py alibaba.zip
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Alibaba Logos
# python ./logoconv.py ../logos/alibaba.png ../source/src/machines/alibaba/alibaba_logo.h
# if errorlevel 1 goto :error

cd alibaba
python3 ./alibaba_rom_convert.py
cd ..
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
