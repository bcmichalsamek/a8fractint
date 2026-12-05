# QuickBASIC Development Environment Setup for Atari 800 XL

This document provides guidance on setting up a FastBasic development environment for Atari 800 XL.

## About FastBasic

FastBasic is a modern BASIC implementation for Atari 8-bit computers developed by Daniel Serpell ('dmsc'). It features:
- No line numbers (structured programming)
- Integrated full-screen editor
- Integer arithmetic by default (faster than floating point)
- Cross-compilation capability from PC to Atari
- Compatible with Atari BASIC and Turbo-BASIC XL syntax

## Required Tools

### FastBasic Compiler
- **FastBasic Cross Compiler** - For compiling on PC to Atari executable
- **CC65 Tools** - Required for assembly and linking (included in FastBasic package)

### Installation Options:
1. **PC-based compilation** (recommended) - Compile on PC, load to Atari
2. **Atari-native execution** - Run directly on Atari with FastBasic interpreter

## Installation Instructions

### Option 1: Using FastBasic Cross Compiler (Recommended)
1. Download FastBasic cross compiler from GitHub releases:
   - https://github.com/dmsc/fastbasic/releases
   
2. Extract to a directory (e.g., `fastbasic/`)

3. Install CC65 tools (if not included):
   ```bash
   # Ubuntu/Debian
   sudo apt-get install cc65
   
   # Or download from: https://cc65.github.io/
   ```

### Option 2: Atari Installation
1. Install FastBasic interpreter directly on Atari system
2. Use integrated editor for development

## Project Structure Setup

After installing FastBasic, create the following directory structure:

```
qb/
├── README.md          # This file
├── fastbasic/         # FastBasic compiler tools (to be installed)
│   ├── fastbasic      # FastBasic compiler executable
│   └── cc65/          # CC65 tools (if separate)
├── src/               # Source files
│   ├── main.bas       # Main program entry point
│   ├── fractals.bas   # Fractal calculation routines
│   ├── display.bas    # Display and graphics routines
│   └── utils.bas      # Utility functions
├── docs/              # Documentation
└── assets/            # Graphics and data files
```

## Compilation Commands

### Using FastBasic Cross Compiler:
```bash
# Navigate to project root
cd /srv/opencode/qbasic

# Compile for Atari 800 XL (integer only version)
fastbasic -t:atari-int src/main.bas src/fractals.bas src/display.bas src/utils.bas

# Or if FastBasic is in a subdirectory:
./fastbasic/fastbasic -t:atari-int src/main.bas src/fractals.bas src/display.bas src/utils.bas
```

### Output Format:
- Generates `.XEX` executable files for Atari DOS
- Compatible with Atari 800 XL and other 8-bit Ataris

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

## FastBasic Specific Features Used

Our project leverages these FastBasic features:
- Integer arithmetic by default (no floating point operations)
- Structured programming without line numbers
- Modern syntax while maintaining compatibility with Atari BASIC
- Cross-compilation support for efficient development