# Technical Specifications for Atari 800 XL Fractal Viewer

## Hardware Constraints

### Memory
- Atari 800 XL has 64KB RAM (32KB for system, 32KB for user)
- Program memory: ~20KB (allowing room for data and code)
- Display memory: 12KB for hi-res screen

### Display Capabilities
- Resolution: 320x192 pixels
- Hi-res mode (SCREEN 12)
- Color modes:
  - Monochrome (1-bit): Black or white pixels
  - 4-color (2-bit): 4 different colors (0-3)

## Programming Environment

### QuickBASIC Limitations
- No floating-point arithmetic support in some versions
- Integer-based calculations only
- Limited memory for arrays and variables
- Screen drawing functions available (PSET, LINE, etc.)

### Atari 800 XL Specifics
- 6502 processor at 1.79 MHz
- Memory layout with ROM and RAM sections
- Screen memory mapped at $400-$800 for hi-res mode

## Fractal Algorithm Requirements

### Integer Arithmetic Only
All mathematical calculations must use integer arithmetic to maintain compatibility:
- Fixed-point arithmetic where necessary
- No floating-point operations
- Efficient loop structures
- Memory-efficient variable declarations

### Performance Considerations
- Maximum iterations: 100 (to keep calculation time reasonable)
- Screen resolution: 320x192 = 61,440 pixels to process
- Calculation time should complete within a few seconds

## Implementation Details

### Coordinate System
- Screen coordinates: (0,0) at top-left corner
- X range: 0 to 319
- Y range: 0 to 191
- Complex plane mapping:
  - Mandelbrot: -2.5 to 1.5 real axis, -1.5 to 1.5 imaginary axis
  - Julia: Varies by parameter

### Color Handling
- Monochrome mode: 0 (black) or 1 (white)
- 4-color mode: 0-3 for different colors
- Color mapping based on iteration count

### Data Structures
- Integer variables for coordinates and iterations
- Single variables for complex number components
- Minimal use of arrays to conserve memory