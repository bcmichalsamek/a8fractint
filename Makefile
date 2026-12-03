# Makefile for Atari 800 XL Fractal Viewer

# Compiler (this would be specific to Atari development environment)
COMPILER = qbcompiler

# Source files
SOURCES = src/main.bas src/fractals.bas src/display.bas src/utils.bas

# Output file
OUTPUT = fractal_viewer.atr

# Default target
all: $(OUTPUT)

# Create the executable
$(OUTPUT): $(SOURCES)
	@echo "Compiling Atari 800 XL Fractal Viewer..."
	$(COMPILER) -o $(OUTPUT) $(SOURCES)
	@echo "Compilation complete!"

# Clean build files
clean:
	rm -f $(OUTPUT)
	rm -rf *.tmp

# Install dependencies (placeholder for Atari-specific setup)
install:
	@echo "Setting up Atari 800 XL development environment..."
	@echo "Please ensure QuickBASIC compiler is installed."
	@echo "This may require installing Atari development tools."

# Run the program in emulator
run: $(OUTPUT)
	@echo "Running fractal viewer in emulator..."
	# Placeholder for emulator command
	# atari800 $(OUTPUT)

# Documentation
docs:
	@echo "Generating documentation..."
	markdown src/README.md > docs/readme.html

.PHONY: all clean install run docs