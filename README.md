# QuickBASIC Fractal Viewer for Atari 800 XL

This project implements a fractal viewer for the Atari 800 XL using QuickBASIC. The application features several fractal types calculated using only integer arithmetic, similar to the classic FractInt program.

## Features
- Multiple fractal types: Mandelbrot, Julia, Burning Ship, Tricorn
- High-resolution display modes (320x192)
- Monochrome and 4-color modes
- Integer-based calculations for performance
- Zoom and pan functionality

## Technical Details
- Target platform: Atari 800 XL
- Programming language: QuickBASIC
- Display resolution: 320x192 pixels
- Color modes: 1-bit (monochrome) or 2-bit (4-color)

## Project Structure
```
/qbasic/
├── README.md          # This file
├── plan.md            # Project plan and specifications
├── src/               # Source code directory
│   ├── main.bas       # Main program entry point
│   ├── fractals.bas   # Fractal calculation routines
│   ├── display.bas    # Display and graphics routines
│   └── utils.bas      # Utility functions
├── docs/              # Documentation
└── assets/            # Graphics and data files
```

## Getting Started
1. Install QuickBASIC compiler for Atari 800 XL
2. Set up the development environment
3. Compile and run the program

## Compilation Notes
The program uses integer arithmetic exclusively to maintain compatibility with Atari 800 XL's hardware limitations.