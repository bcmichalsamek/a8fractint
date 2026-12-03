' Display and graphics routines for Atari 800 XL Fractal Viewer

DECLARE SUB ClearScreen ()
DECLARE SUB SetColor (color AS INTEGER)
DECLARE SUB DrawPixel (x AS INTEGER, y AS INTEGER, color AS INTEGER)
DECLARE SUB DrawLine (x1 AS INTEGER, y1 AS INTEGER, x2 AS INTEGER, y2 AS INTEGER, color AS INTEGER)
DECLARE SUB FillScreen (color AS INTEGER)
DECLARE SUB InitHiRes ()
DECLARE SUB SetPalette (color AS INTEGER, r AS INTEGER, g AS INTEGER, b AS INTEGER)

' Initialize hi-res display mode
SUB InitHiRes
    SCREEN 12  ' Hi-res mode (320x192)
    COLOR 1, 0 ' White text on black background
END SUB

' Clear the screen
SUB ClearScreen
    CLS
END SUB

' Fill entire screen with a color
SUB FillScreen (color AS INTEGER)
    DIM x AS INTEGER
    DIM y AS INTEGER
    
    FOR y = 0 TO 191
        FOR x = 0 TO 319
            PSET (x, y), color
        NEXT x
    NEXT y
END SUB

' Set pixel color at specified coordinates
SUB DrawPixel (x AS INTEGER, y AS INTEGER, color AS INTEGER)
    IF x >= 0 AND x <= 319 AND y >= 0 AND y <= 191 THEN
        PSET (x, y), color
    END IF
END SUB

' Draw a line between two points
SUB DrawLine (x1 AS INTEGER, y1 AS INTEGER, x2 AS INTEGER, y2 AS INTEGER, color AS INTEGER)
    DIM dx AS INTEGER
    DIM dy AS INTEGER
    DIM stepX AS INTEGER
    DIM stepY AS INTEGER
    DIM i AS INTEGER
    DIM steps AS INTEGER
    
    dx = ABS(x2 - x1)
    dy = ABS(y2 - y1)
    
    IF dx > dy THEN
        steps = dx
    ELSE
        steps = dy
    END IF
    
    IF steps = 0 THEN EXIT SUB
    
    stepX = (x2 - x1) / steps
    stepY = (y2 - y1) / steps
    
    FOR i = 0 TO steps
        DrawPixel x1 + (i * stepX), y1 + (i * stepY), color
    NEXT i
END SUB

' Set color for drawing operations
SUB SetColor (color AS INTEGER)
    COLOR color
END SUB

' Initialize palette for 4-color mode
SUB SetPalette (color AS INTEGER, r AS INTEGER, g AS INTEGER, b AS INTEGER)
    ' Note: Atari 800 XL has predefined colors
    ' This is a placeholder - actual implementation would depend on system capabilities
    SELECT CASE color
        CASE 0
            COLOR 0, 0  ' Black background
        CASE 1
            COLOR 1, 0  ' White foreground
        CASE 2
            COLOR 2, 0  ' Red
        CASE 3
            COLOR 3, 0  ' Green
        CASE 4
            COLOR 4, 0  ' Blue
    END SELECT
END SUB

' Draw a simple frame around the display area
SUB DrawFrame
    DrawLine 0, 0, 319, 0, 1      ' Top edge
    DrawLine 0, 191, 319, 191, 1  ' Bottom edge
    DrawLine 0, 0, 0, 191, 1      ' Left edge
    DrawLine 319, 0, 319, 191, 1  ' Right edge
END SUB

' Display fractal information
SUB ShowInfo (fractalName AS STRING, zoomLevel AS SINGLE)
    PRINT "Fractal: "; fractalName
    PRINT "Zoom: "; zoomLevel
    PRINT "Resolution: 320x192"
END SUB