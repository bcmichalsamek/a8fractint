#!/bin/bash

# Build script for Atari 800 XL QuickBASIC Fractal Viewer
# This script assumes you have a QuickBASIC compiler installed

echo "Building Atari 800 XL Fractal Viewer..."

# Check if QB64 is available (common Atari BASIC compiler)
if command -v qb64 &> /dev/null; then
    echo "Using QB64 compiler..."
    
    # Compile the program for Atari 800 XL
    qb64 -target atari800 \
         -o fractal_viewer.atr \
         src/main.bas \
         src/fractals.bas \
         src/display.bas \
         src/utils.bas
    
    if [ $? -eq 0 ]; then
        echo "Compilation successful!"
        echo "Output file: fractal_viewer.atr"
    else
        echo "Compilation failed!"
        exit 1
    fi
    
elif command -v basic &> /dev/null; then
    echo "Using generic BASIC compiler..."
    
    # Generic compilation (adjust as needed for your specific compiler)
    basic -o fractal_viewer.atr \
          src/main.bas \
          src/fractals.bas \
          src/display.bas \
          src/utils.bas
    
    if [ $? -eq 0 ]; then
        echo "Compilation successful!"
        echo "Output file: fractal_viewer.atr"
    else
        echo "Compilation failed!"
        exit 1
    fi
    
else
    echo "Error: No suitable BASIC compiler found."
    echo "Please install QB64 or another QuickBASIC compiler for Atari 800 XL."
    echo "See INSTALL.md for installation instructions."
    exit 1
fi

echo "Build complete!"