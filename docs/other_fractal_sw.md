# Other Atari 8-Bit Fractal Software

This document lists various fractal-related programs and resources for Atari 8-bit computers, particularly the Atari 800 XL.

## Classic Fractal Programs

### 1. Fractal Zoom by Charles Jackson
- **Published**: Antic Magazine, April 1986 (Vol. 4, No. 12)
- **Description**: A fractal plotter with zoom functionality that works on Atari computers
- **Features**: 
  - Mandelbrot/Julia set plotting
  - Zoom capability
  - Works on Atari BASIC with disk drive requirements
- **Requirements**: Atari BASIC, disk drive (62 sectors per picture plus up to 246 for a scratch file), joystick in port 1

### 2. Fast-Fractal Generator by Mark Gamber
- **Published**: 1988 (Babarsoft)
- **Description**: A fast fractal generator with custom floating-point arithmetic
- **Features**:
  - Create, load and save fractal graphics
  - Custom floating point add, subtract, multiply and divide package
  - Enhanced speed compared to other fractal programs
- **License**: Released to the Public Domain

### 3. Fractari by Antonin "R0ger" Holik
- **Published**: FLOP magazine issue 65
- **Description**: Colorful Mandelbrot set generator for Atari 8-bit computers
- **Features**:
  - 32-bit precision calculations
  - Fast rendering times (from minutes to hours)
  - Assembly language implementation using MADS assembler
- **Language**: Assembly (MADS)

## BASIC Implementations

### 1. D. Scott Williamson's 10-line Mandelbrot Explorer
- **Description**: Compact Mandelbrot set explorer in just 10 lines of BASIC
- **Features**:
  - Easy to use implementation
  - Produces interesting fractal images
  - Requires emulator for faster execution on real hardware
- **Note**: This is a simple but effective implementation that demonstrates the core concepts

### 2. Turbo BASIC XL Fractal Examples
- **Description**: Collection of Turbo BASIC XL programs including fractal visualizations
- **Featured Program**: `MANDEL.TBA` - The Mandelbaum set example from Reddit r/fractals
- **Features**:
  - Graphics demonstrations
  - Mathematical visualizations
  - Works with Turbo BASIC XL on Atari 8-bit computers

## Advanced Implementations

### 1. Fractal Microscope by Terry Newton
- **Description**: Fractal image generator for Mandelbrot and Julia sets
- **Features**:
  - Low or high resolution modes
  - Simulated GR15 mode using GR8 (runs on all 8-bit Ataris)
  - Compressed bitmaps support
- **Development**: Written in C with ACE or L.S.C. compiler
- **Dependencies**: Requires SCSUB.CCC, PLOTSUB.CCC, and ACECIO.CCC libraries

### 2. Lightspeed C Fractal Graphics by Matt Ratcliff
- **Description**: Professional fractal graphics implementation using Lightspeed C
- **Features**:
  - MANDEL.COM for generating fractal pictures
  - MANVIEW.COM for displaying fractals
  - Runtime library support
- **Requirements**: Lightspeed C compiler and Atari 8-bit computer

## Resources and Documentation

### AtariAge Forums
- **Topic**: "My Mandelbrot Set Generator for Atari 800XL" 
- **Author**: Foebane (2007)
- **Description**: Detailed account of developing a Mandelbrot set generator on Atari 800XL with zoom and image saving capabilities

### Atari Projects
- **Article**: "Explore Mandelbrot Set Fractals on an Atari 8-Bit Computer"
- **Description**: Tutorial with downloadable ATR file containing BASIC program for Mandelbrot exploration

## Key Programming Insights

These implementations demonstrate various approaches to fractal generation on Atari 8-bit computers:

1. **Integer Arithmetic Focus**: Many programs use integer-only calculations due to hardware limitations
2. **Memory Constraints**: Programs are optimized to work within 64KB RAM limits of Atari 800 XL
3. **Screen Resolution**: Typically target the hi-res 320x192 pixel mode
4. **Performance Optimization**: Techniques for faster rendering on 1.79 MHz processors
5. **Color Handling**: Various approaches to 1-bit and multi-color display modes

## References

1. Charles Jackson, "Fractal Zoom", Antic Magazine, April 1986
2. D. Scott Williamson, "10-line Mandelbrot Explorer", Atari Projects Blog
3. Terry Newton, "Fractal Microscope", Newton's Website
4. Antonin Holik, "Fractari", Atariteca Blog
5. AtariAge Forums - "My Mandelbrot Set Generator for Atari 800XL"
6. Mariano Dominguez, "8bit-samples" GitHub Repository