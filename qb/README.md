# QuickBASIC Compiler Setup for Atari 800 XL

This directory contains instructions and configuration files for setting up a QuickBASIC compiler environment for Atari 800 XL development.

## Overview

This project requires a QuickBASIC compiler that targets the Atari 800 XL platform. The following tools are recommended:

1. **QB64** - Modern BASIC compiler with Atari 800 target support
2. **Atari800 QuickBASIC** - Official Atari development environment

## Directory Structure

```
qb/
├── README.md          # This file
├── compiler/          # Compiler installation directory (to be created)
│   ├── qb64/          # QB64 compiler files
│   └── atari800/      # Atari800 development tools
├── config/            # Configuration files
└── docs/              # Documentation
```

## Installation

Please see the main INSTALL.md file for detailed installation instructions.

## Usage

Once installed, you can compile the fractal viewer using:

```bash
# Navigate to project root
cd /srv/opencode/qbasic

# Compile with QB64 (example command)
qb64 -target atari800 -o fractal_viewer.atr src/main.bas src/fractals.bas src/display.bas src/utils.bas
```

## Requirements

- Atari 800 XL development environment
- QuickBASIC compiler supporting Atari 800 XL target
- 64KB RAM minimum (Atari 800 XL)
- Hi-res screen mode support (320x192 pixels)

## Notes

This directory serves as a placeholder for the development tools. Actual installation should be done on your host system, not in this environment.