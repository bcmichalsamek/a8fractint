#!/bin/bash

# Build script for Atari 800 XL FastBasic Fractal Viewer
# This script assumes you have the FastBasic compiler installed

echo "Building Atari 800 XL Fractal Viewer with FastBasic..."

# Check if FastBasic compiler is available
if command -v fastbasic &> /dev/null; then
    echo "Using FastBasic compiler..."
    
    # Compile the program for Atari 800 XL (integer mode)
    fastbasic -t:atari-int \
              src/main.bas \
              src/fractals.bas \
              src/display.bas \
              src/utils.bas \
              -o fractal_viewer.xex
    
    if [ $? -eq 0 ]; then
        echo "Compilation successful!"
        echo "Output file: fractal_viewer.xex"
    else
        echo "Compilation failed!"
        exit 1
    fi
    
elif command -v ./fastbasic/fastbasic &> /dev/null; then
    # Try with local fastbasic directory
    echo "Using local FastBasic compiler..."
    
    ./fastbasic/fastbasic -t:atari-int \
                          src/main.bas \
                          src/fractals.bas \
                          src/display.bas \
                          src/utils.bas \
                          -o fractal_viewer.xex
    
    if [ $? -eq 0 ]; then
        echo "Compilation successful!"
        echo "Output file: fractal_viewer.xex"
    else
        echo "Compilation failed!"
        exit 1
    fi
    
else
    echo "Error: FastBasic compiler not found."
    echo "Please install FastBasic from https://github.com/dmsc/fastbasic/releases"
    echo "CC65 tools should also be installed for compilation."
    echo "See INSTALL.md for installation instructions."
    exit 1
fi

echo "Build complete!"