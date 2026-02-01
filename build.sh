#!/bin/bash
# Build script for ZivyObraz ESP-IDF project
# Usage: ./build.sh [esp32|esp32s3|esp32c3] [debug|release]

set -e

# Default values
TARGET=${1:-esp32}
BUILD_TYPE=${2:-release}

echo "========================================"
echo "ZivyObraz ESP-IDF Build Script"
echo "========================================"
echo "Target: $TARGET"
echo "Build type: $BUILD_TYPE"
echo "========================================"

# Check if IDF_PATH is set
if [ -z "$IDF_PATH" ]; then
    echo "ERROR: IDF_PATH not set. Please source the ESP-IDF environment first."
    echo "Example: . /path/to/esp-idf/export.sh"
    exit 1
fi

# Check if arduino-esp32 exists
if [ ! -d "$IDF_PATH/../components/arduino-esp32" ]; then
    echo "WARNING: Arduino-esp32 not found in components directory."
    echo "Please clone it: git clone https://github.com/espressif/arduino-esp32.git components/arduino-esp32"
    echo "And update submodules: cd components/arduino-esp32 && git submodule update --init --recursive"
fi

# Set target
echo "Setting target to $TARGET..."
idf.py set-target $TARGET

# Configure build type
if [ "$BUILD_TYPE" = "debug" ]; then
    echo "Configuring for debug build..."
    idf.py build -DCMAKE_BUILD_TYPE=Debug
else
    echo "Configuring for release build..."
    idf.py build -DCMAKE_BUILD_TYPE=Release
fi

echo "========================================"
echo "Build complete!"
echo "Output: build/zivyobraz.bin"
echo "========================================"
