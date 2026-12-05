# QuickBASIC Fractal Viewer for Atari 800 XL

A fractal visualization program for the Atari 800 XL, written in QuickBASIC with integer-only calculations similar to classic FractInt.

## Project Overview

This project implements a fractal viewer for the Atari 800 XL using QuickBASIC. The application features several types of fractals calculated using only integer arithmetic, similar to the classic FractInt program, and displays them in high-resolution monochromatic or 4-color modes.

## Technical Requirements

- **Target platform**: Atari 800 XL
- **Programming language**: QuickBASIC
- **Display modes**:
  - Hi-res monochromatic (320x192)
  - 4-color mode (320x192)
- **Fractal types to implement**:
  - Mandelbrot set
  - Julia set
  - Burning Ship fractal
  - Tricorn fractal

## Implementation Plan

### Phase 1: Project Setup
1. Initialize Git repository
2. Install QuickBASIC compiler for Atari 800 XL
3. Set up project directory structure

### Phase 2: Core Engine Development
1. Implement integer-based fractal calculation routines
2. Create display routines for hi-res modes
3. Develop color handling for 4-color mode
4. Implement zoom/pan functionality

### Phase 3: Fractal Algorithms
1. Mandelbrot set calculation (integer arithmetic)
2. Julia set calculation (integer arithmetic)
3. Burning Ship fractal calculation (integer arithmetic)
4. Tricorn fractal calculation (integer arithmetic)

### Phase 4: User Interface
1. Main menu system
2. Fractal selection
3. View controls (zoom, pan, color mode)
4. Performance optimization

## File Structure

```
/qbasic/
├── README.md          # This file
├── INSTALL.md         # Installation and setup instructions
├── plan.md            # Project plan and specifications
├── Makefile           # Build configuration
├── build.sh           # Compilation script
├── .gitignore         # Git ignore rules
├── src/
│   ├── main.bas       # Main program entry point
│   ├── fractals.bas   # Fractal calculation routines
│   ├── display.bas    # Display and graphics routines
│   └── utils.bas      # Utility functions
├── docs/
│   ├── technical_specs.md  # Technical requirements
│   └── demo.png       # Demo screenshot (placeholder)
└── qb/
    └── README.md      # Development tools directory
```

## Technical Specifications

- **Resolution**: 320x192 pixels
- **Color modes**:
  - Monochrome: 1 bit per pixel
  - 4-color: 2 bits per pixel
- **Integer arithmetic only**: No floating point operations
- **Memory constraints**: Atari 800 XL RAM limitations (64KB)
- **Screen memory layout**: Hi-res mode implementation

## Fractal Types Implemented

1. **Mandelbrot Set** - The classic fractal visualization
2. **Julia Set** - With parameter c = -0.7 + 0.27015i
3. **Burning Ship Fractal** - Complex plane with absolute value operations
4. **Tricorn Fractal** - Similar to Mandelbrot but with conjugate operation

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

## Related Resources

For additional inspiration and reference material on Atari 8-bit fractal implementations, see:
- [Other Atari Fractal Software](docs/other_fractal_sw.md) - Documentation of classic fractal programs and resources

This project follows the same principles as historical implementations while providing a modern code structure.
```