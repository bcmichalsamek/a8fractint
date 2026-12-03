# QuickBASIC Development Environment Setup for Atari 800 XL

This document provides guidance on setting up a QuickBASIC development environment for Atari 800 XL.

## Required Tools

### QuickBASIC Compilers for Atari 800 XL:
1. **QB64** - Modern BASIC compiler with Atari 800 target
2. **Atari800 QuickBASIC** - Official Atari development tools
3. **ATARI BASIC** - Native Atari BASIC (limited features)

## Installation Instructions

### Option 1: Using QB64 (Recommended)
QB64 is a modern, cross-platform BASIC compiler that supports Atari 800 XL targets.

```bash
# Install QB64 (if not already installed)
# For Ubuntu/Debian:
sudo apt-get update
sudo apt-get install qb64

# Or download from: https://github.com/QB64Team/qb64
```

### Option 2: Using Atari Development Tools
1. Download Atari 800 development tools
2. Set up proper environment variables
3. Configure compiler settings for Atari 800 XL target

## Project Structure Setup

After installing a compiler, create the following directory structure:

```
qb/
├── src/
│   ├── main.bas
│   ├── fractals.bas
│   ├── display.bas
│   └── utils.bas
├── docs/
├── assets/
└── Makefile
```

## Compilation Commands

### Using QB64:
```bash
# Compile for Atari 800 XL
qb64 -target atari800 -o fractal_viewer.atr src/main.bas src/fractals.bas src/display.bas src/utils.bas
```

### Using Makefile (if available):
```bash
make
```

## Testing

After compilation, test in an Atari 800 emulator:
1. **Atari800** - Popular open-source emulator
2. **Altirra** - High-accuracy Atari emulator
3. **Stella** - Cross-platform Atari emulator

## Important Notes

### Memory Constraints:
- Atari 800 XL has limited RAM (64KB)
- Keep programs under 20KB to ensure compatibility
- Use integer-only calculations as specified in the project requirements

### Screen Resolution:
- Hi-res mode: 320x192 pixels
- Color modes: Monochrome or 4-color (2-bit)
- Screen memory mapping is critical for performance

## Troubleshooting

### Common Issues:
1. **Memory errors**: Reduce program size by optimizing calculations
2. **Compilation errors**: Ensure all functions are properly declared
3. **Display problems**: Verify screen mode settings match Atari specifications

### Debugging Tips:
1. Use `PRINT` statements for debugging (slow but effective)
2. Test individual functions before combining
3. Monitor memory usage during compilation