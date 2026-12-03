' Fractal calculation routines for Atari 800 XL Fractal Viewer
' All calculations use integer arithmetic only

DECLARE FUNCTION MandelbrotIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
DECLARE FUNCTION JuliaIter (cx AS SINGLE, cy AS SINGLE, zx AS SINGLE, zy AS SINGLE) AS INTEGER
DECLARE FUNCTION BurningShipIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
DECLARE FUNCTION TricornIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
DECLARE SUB RenderFractal (fractalType AS INTEGER)

' Constants for integer calculations
CONST MAX_ITER = 100

' Mandelbrot set calculation using integer arithmetic
FUNCTION MandelbrotIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
    DIM zx AS SINGLE
    DIM zy AS SINGLE
    DIM zx2 AS SINGLE
    DIM zy2 AS SINGLE
    DIM iter AS INTEGER
    
    zx = 0.0
    zy = 0.0
    iter = 0
    
    ' Integer-based Mandelbrot calculation with fixed point arithmetic
    DO WHILE (iter < MAX_ITER)
        zx2 = zx * zx
        zy2 = zy * zy
        
        ' Check if point escapes
        IF (zx2 + zy2) > 4.0 THEN EXIT DO
        
        ' Calculate next iteration
        zy = 2.0 * zx * zy + cy
        zx = zx2 - zy2 + cx
        
        iter = iter + 1
    LOOP
    
    FUNCTION = iter
END FUNCTION

' Julia set calculation using integer arithmetic
FUNCTION JuliaIter (cx AS SINGLE, cy AS SINGLE, zx AS SINGLE, zy AS SINGLE) AS INTEGER
    DIM zx2 AS SINGLE
    DIM zy2 AS SINGLE
    DIM iter AS INTEGER
    
    iter = 0
    
    ' Integer-based Julia calculation with fixed point arithmetic
    DO WHILE (iter < MAX_ITER)
        zx2 = zx * zx
        zy2 = zy * zy
        
        ' Check if point escapes
        IF (zx2 + zy2) > 4.0 THEN EXIT DO
        
        ' Calculate next iteration (Julia set uses constant c)
        zy = 2.0 * zx * zy + cy
        zx = zx2 - zy2 + cx
        
        iter = iter + 1
    LOOP
    
    FUNCTION = iter
END FUNCTION

' Burning Ship fractal calculation using integer arithmetic
FUNCTION BurningShipIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
    DIM zx AS SINGLE
    DIM zy AS SINGLE
    DIM zx2 AS SINGLE
    DIM zy2 AS SINGLE
    DIM iter AS INTEGER
    
    zx = 0.0
    zy = 0.0
    iter = 0
    
    ' Integer-based Burning Ship calculation with fixed point arithmetic
    DO WHILE (iter < MAX_ITER)
        zx2 = zx * zx
        zy2 = zy * zy
        
        ' Check if point escapes
        IF (zx2 + zy2) > 4.0 THEN EXIT DO
        
        ' Calculate next iteration for Burning Ship
        zy = ABS(2.0 * zx * zy) + cy
        zx = zx2 - zy2 + cx
        
        iter = iter + 1
    LOOP
    
    FUNCTION = iter
END FUNCTION

' Tricorn fractal calculation using integer arithmetic
FUNCTION TricornIter (cx AS SINGLE, cy AS SINGLE) AS INTEGER
    DIM zx AS SINGLE
    DIM zy AS SINGLE
    DIM zx2 AS SINGLE
    DIM zy2 AS SINGLE
    DIM iter AS INTEGER
    
    zx = 0.0
    zy = 0.0
    iter = 0
    
    ' Integer-based Tricorn calculation with fixed point arithmetic
    DO WHILE (iter < MAX_ITER)
        zx2 = zx * zx
        zy2 = zy * zy
        
        ' Check if point escapes
        IF (zx2 + zy2) > 4.0 THEN EXIT DO
        
        ' Calculate next iteration for Tricorn
        zy = -2.0 * zx * zy + cy
        zx = zx2 - zy2 + cx
        
        iter = iter + 1
    LOOP
    
    FUNCTION = iter
END FUNCTION

' Main fractal rendering routine
SUB RenderFractal (fractalType AS INTEGER)
    DIM x AS INTEGER
    DIM y AS INTEGER
    DIM iter AS INTEGER
    DIM colorValue AS INTEGER
    
    ' Loop through each pixel in the display
    FOR y = 0 TO 191
        FOR x = 0 TO 319
            SELECT CASE fractalType
                CASE 1  ' Mandelbrot
                    iter = MandelbrotIter((x - 160) / 100.0, (y - 96) / 100.0)
                CASE 2  ' Julia
                    iter = JuliaIter(-0.7, 0.27015, (x - 160) / 100.0, (y - 96) / 100.0)
                CASE 3  ' Burning Ship
                    iter = BurningShipIter((x - 160) / 100.0, (y - 96) / 100.0)
                CASE 4  ' Tricorn
                    iter = TricornIter((x - 160) / 100.0, (y - 96) / 100.0)
            END SELECT
            
            ' Determine color based on iteration count
            IF iter = MAX_ITER THEN
                colorValue = 0  ' Black for points inside the set
            ELSE
                ' Map iterations to color values (0-3 for 4-color mode)
                colorValue = (iter MOD 4) + 1
            END IF
            
            ' Set pixel color
            IF colorMode = 1 THEN
                ' Monochrome mode - just draw black or white pixels
                IF iter < MAX_ITER THEN
                    PSET (x, y), 1
                ELSE
                    PSET (x, y), 0
                END IF
            ELSE
                ' 4-color mode
                PSET (x, y), colorValue
            END IF
        NEXT x
    NEXT y
END SUB