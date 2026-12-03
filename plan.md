# QuickBASIC Fractal Viewer for Atari 800 XL

## Project Overview
This project will create a fractal viewer for the Atari 800 XL using QuickBASIC. The application will implement several types of fractals using only integer calculations, similar to FractInt, and display them in high-resolution monochromatic or 4-color modes.

## Technical Requirements
- Target platform: Atari 800 XL
- Programming language: QuickBASIC
- Display modes:
  - Hi-res monochromatic (320x192)
  - 4-color mode (320x192)
- Fractal types to implement:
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
├── README.md
├── plan.md
├── src/
│   ├── main.bas
│   ├── fractals.bas
│   ├── display.bas
│   └── utils.bas
├── docs/
│   └── technical_specs.md
└── assets/
    └── (graphics and data files)
```

## Technical Specifications
- Resolution: 320x192 pixels
- Color modes:
  - Monochrome: 1 bit per pixel
  - 4-color: 2 bits per pixel
- Integer arithmetic only (no floating point)
- Memory constraints: Atari 800 XL RAM limitations
- Screen memory layout for hi-res mode
```