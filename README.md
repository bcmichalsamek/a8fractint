# QuickBASIC Fractal Viewer for Atari 800 XL

A fractal visualization program for the Atari 800 XL, written in FastBasic with integer-only calculations similar to classic FractInt.

![Atari 800 XL Fractal Viewer](docs/demo.png)

## Features

- **Multiple Fractal Types**: Mandelbrot set, Julia set, Burning Ship fractal, and Tricorn fractal
- **Hi-Res Display Support**: 320x192 pixel resolution with both monochrome and 4-color modes
- **Integer Arithmetic Only**: Optimized for Atari 800 XL hardware limitations
- **Interactive Controls**: Zoom, pan, and color mode switching
- **Memory Efficient**: Designed to run within Atari 800 XL's 64KB RAM constraints

## Technical Specifications

- **Target Platform**: Atari 800 XL (6502 processor)
- **Display Mode**: Hi-res SCREEN 12 (320x192 pixels)
- **Color Modes**: 
  - Monochrome (1-bit: black/white)
  - 4-color (2-bit: 4 different colors)
- **Programming Language**: FastBasic with integer-only calculations
- **Memory Usage**: ~20KB program size

## About FastBasic

This project uses [FastBasic](https://github.com/dmsc/fastbasic), a modern BASIC implementation for Atari 8-bit computers that:
- Eliminates line numbers and GOTO statements
- Uses integer arithmetic by default (faster than floating point)
- Provides structured programming with modern syntax
- Cross-compiles from PC to Atari executable
- Maintains compatibility with Atari BASIC and Turbo-BASIC XL

## Fractal Types Implemented

1. **Mandelbrot Set** - The classic fractal visualization
2. **Julia Set** - With parameter c = -0.7 + 0.27015i
3. **Burning Ship Fractal** - Complex plane with absolute value operations
4. **Tricorn Fractal** - Similar to Mandelbrot but with conjugate operation

## Project Structure

```
/qbasic/
├── README.md          # This file
├── INSTALL.md         # Installation and setup instructions
├── plan.md            # Project plan and specifications
├── Makefile           # Build configuration
├── build.sh           # Compilation script
├── .gitignore         # Git ignore rules
├── src/               # Source code directory
│   ├── main.bas       # Main program entry point
│   ├── fractals.bas   # Fractal calculation routines
│   ├── display.bas    # Display and graphics routines
│   └── utils.bas      # Utility functions
├── docs/              # Documentation
│   ├── technical_specs.md  # Technical requirements
│   └── demo.png       # Demo screenshot (placeholder)
└── qb/                # Development tools directory (placeholder)
```

## Installation & Setup

### Prerequisites
- QuickBASIC compiler for Atari 800 XL (QB64 recommended)
- Atari 800 emulator for testing (Atari800, Altirra, or Stella)

### Quick Setup
1. Clone this repository:
```bash
git clone <your-repo-url>
```

2. Install a QuickBASIC compiler for Atari 800 XL:
   - QB64 with Atari 800 target
   - Or official Atari development tools

3. Compile the program:
```bash
./build.sh
# or
make
```

## Usage

Run the compiled program in an Atari 800 emulator:

1. Launch your preferred Atari 800 emulator
2. Load the compiled `.atr` file
3. Navigate using keyboard controls:
   - 1-4: Select fractal type
   - C: Change color mode
   - Z: Zoom in
   - X: Zoom out
   - Q: Quit

## Development Notes

### Integer Arithmetic Only
All calculations use integer arithmetic to maintain compatibility with Atari 800 XL's hardware limitations.

### Memory Constraints
- Program size should remain under 20KB
- Screen resolution is fixed at 320x192 pixels
- Color modes are limited to 1-bit or 2-bit

### Performance Considerations
- Maximum iterations set to 100 for reasonable calculation time
- Loop optimizations for pixel-by-pixel rendering

## Contributing

This project is designed as an educational example of Atari 800 XL programming. Contributions to improve the fractal algorithms, optimize performance, or add new features are welcome.

## License

This project is for educational purposes and demonstrates QuickBASIC programming techniques for retro computing.

## Author

Michal Samek - bc.michal.samek@gmail.com

## Related Resources

For additional information about fractal programs on Atari 8-bit computers, see:
- [Other Atari Fractal Software](docs/other_fractal_sw.md) - Documentation of classic fractal implementations and resources

## Acknowledgments

Inspired by classic fractal visualization programs like FractInt.