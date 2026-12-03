#!/bin/bash

# Converted from Windows batch file for macOS.

handle_error() {
    local rc="$1"
    popd
    echo "--- Error #${rc} ---"
    read -r -p "Press Enter to continue..."
    exit "$rc"
}

pushd "%~dp0"

echo --------- Convert Scrambled Egg ---------
echo Scrambled Egg Unpack roms
python3 -c "import pathlib, zipfile; src=pathlib.Path(r'../romszip/scregg.zip'); dst=pathlib.Path(r'../romszip/scregg_unpack'); dst.mkdir(parents=True, exist_ok=True); zipfile.ZipFile(src).extractall(dst)"
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

# echo Scrambled Egg Logo
# python ./logoconv.py ../logos/scregg.png ../source/src/machines/scregg/scregg_logo.h
# if errorlevel 1 goto :error

echo Converting Scrambled Egg
python3 ./scregg/convert_scregg.py
rc="$?"
if [ "$rc" -ge 1 ]; then
    handle_error "$rc"
fi

echo --- Success ---
popd
exit 0
