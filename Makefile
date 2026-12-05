# Makefile for Atari 800 XL Fractal Viewer

# FastBasic compiler for Atari 800 XL
# Uses integer-only compilation mode for maximum compatibility
COMPILER ?= fastbasic

# Source files
SOURCES = src/main.bas src/fractals.bas src/display.bas src/utils.bas

# Output file (Atari XEX format)
OUTPUT = fractal_viewer.xex

# Default target
all: $(OUTPUT)

# Create the executable using FastBasic compiler
$(OUTPUT): $(SOURCES)
	@echo "Compiling Atari 800 XL Fractal Viewer with FastBasic..."
	$(COMPILER) -t:atari-int $(SOURCES) -o $(OUTPUT)
	@echo "Compilation complete!"
	@echo "Output file: $(OUTPUT)"

# Clean build files
clean:
	rm -f $(OUTPUT)
	rm -rf *.tmp

# Install dependencies (FastBasic setup)
install:
	@echo "Setting up Atari 800 XL development environment with FastBasic..."
	@echo "Please ensure FastBasic compiler is installed."
	@echo "For example: Download from https://github.com/dmsc/fastbasic/releases"
	@echo "CC65 tools should also be installed for compilation."

# Run the program in emulator
run: $(OUTPUT)
	@echo "Running fractal viewer in emulator..."
	# Placeholder for emulator command
	# atari800 $(OUTPUT)

# Documentation
docs:
	@echo "Generating documentation..."
	markdown README.md > docs/readme.html

.PHONY: all clean install run docs