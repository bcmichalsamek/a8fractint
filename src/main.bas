' Main program for Atari 800 XL Fractal Viewer
' QuickBASIC implementation

DECLARE SUB ClearScreen ()
DECLARE SUB DrawMenu ()
DECLARE SUB HandleInput ()
DECLARE SUB InitDisplay ()
DECLARE SUB ShowFractal (fractalType AS INTEGER)
DECLARE SUB Mandelbrot ()
DECLARE SUB JuliaSet ()
DECLARE SUB BurningShip ()
DECLARE SUB Tricorn ()

' Global variables
DIM SHARED fractalType AS INTEGER
DIM SHARED colorMode AS INTEGER
DIM SHARED zoomLevel AS SINGLE
DIM SHARED centerX AS SINGLE
DIM SHARED centerY AS SINGLE

' Main program entry point
SCREEN 12  ' Set to hi-res mode (320x192)

' Initialize program
CALL InitDisplay
fractalType = 1  ' Start with Mandelbrot set
colorMode = 1    ' Start with monochrome
zoomLevel = 1.0
centerX = 0.0
centerY = 0.0

' Main loop
DO
    CALL DrawMenu
    CALL HandleInput
LOOP UNTIL FALSE

END

' Initialize display settings
SUB InitDisplay
    COLOR 1, 0  ' White text on black background
    SCREEN 12   ' Hi-res mode (320x192)
END SUB

' Draw main menu
SUB DrawMenu
    CLS
    PRINT "ATARI 800 XL FRACTAL VIEWER"
    PRINT
    PRINT "1. Mandelbrot Set"
    PRINT "2. Julia Set"
    PRINT "3. Burning Ship"
    PRINT "4. Tricorn"
    PRINT
    PRINT "C. Change Color Mode"
    PRINT "Z. Zoom In"
    PRINT "X. Zoom Out"
    PRINT "Q. Quit"
    PRINT
    PRINT "Current Fractal: "; fractalType
    PRINT "Color Mode: "; colorMode
    PRINT "Zoom: "; zoomLevel
END SUB

' Handle user input
SUB HandleInput
    DIM key AS STRING
    
    key = INPUT$(1)
    
    SELECT CASE UCASE$(key)
        CASE "1"
            fractalType = 1
            CALL ShowFractal(1)
        CASE "2"
            fractalType = 2
            CALL ShowFractal(2)
        CASE "3"
            fractalType = 3
            CALL ShowFractal(3)
        CASE "4"
            fractalType = 4
            CALL ShowFractal(4)
        CASE "C"
            colorMode = colorMode + 1
            IF colorMode > 2 THEN colorMode = 1
        CASE "Z"
            zoomLevel = zoomLevel * 0.8
        CASE "X"
            zoomLevel = zoomLevel * 1.25
        CASE "Q"
            END
    END SELECT
END SUB

' Show selected fractal
SUB ShowFractal (fractalType AS INTEGER)
    CLS
    
    SELECT CASE fractalType
        CASE 1
            CALL Mandelbrot
        CASE 2
            CALL JuliaSet
        CASE 3
            CALL BurningShip
        CASE 4
            CALL Tricorn
    END SELECT
    
    PRINT "Press any key to continue..."
    INPUT key$
END SUB

' Placeholder for Mandelbrot set calculation
SUB Mandelbrot
    ' This will be implemented in fractals.bas
    PRINT "Mandelbrot Set Calculation"
END SUB

' Placeholder for Julia set calculation
SUB JuliaSet
    ' This will be implemented in fractals.bas
    PRINT "Julia Set Calculation"
END SUB

' Placeholder for Burning Ship fractal
SUB BurningShip
    ' This will be implemented in fractals.bas
    PRINT "Burning Ship Fractal"
END SUB

' Placeholder for Tricorn fractal
SUB Tricorn
    ' This will be implemented in fractals.bas
    PRINT "Tricorn Fractal"
END SUB