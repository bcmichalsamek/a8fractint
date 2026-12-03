' Utility functions for Atari 800 XL Fractal Viewer

DECLARE FUNCTION IntAbs (value AS SINGLE) AS INTEGER
DECLARE FUNCTION Clamp (value AS SINGLE, minVal AS SINGLE, maxVal AS SINGLE) AS SINGLE
DECLARE SUB Delay (milliseconds AS INTEGER)
DECLARE FUNCTION GetTime () AS SINGLE

' Integer absolute value function
FUNCTION IntAbs (value AS SINGLE) AS INTEGER
    IF value < 0 THEN
        FUNCTION = -value
    ELSE
        FUNCTION = value
    END IF
END FUNCTION

' Clamp a value between minimum and maximum
FUNCTION Clamp (value AS SINGLE, minVal AS SINGLE, maxVal AS SINGLE) AS SINGLE
    IF value < minVal THEN
        FUNCTION = minVal
    ELSEIF value > maxVal THEN
        FUNCTION = maxVal
    ELSE
        FUNCTION = value
    END IF
END FUNCTION

' Delay function (approximate)
SUB Delay (milliseconds AS INTEGER)
    DIM i AS INTEGER
    DIM j AS INTEGER
    
    ' Simple delay loop - actual implementation depends on system timing
    FOR i = 1 TO milliseconds * 100
        FOR j = 1 TO 100
            ' Empty loop for delay
        NEXT j
    NEXT i
END SUB

' Get current time (placeholder)
FUNCTION GetTime () AS SINGLE
    ' This would use system timer if available
    ' For now, return a placeholder value
    FUNCTION = 0.0
END FUNCTION

' Convert integer to string
FUNCTION IntToStr (value AS INTEGER) AS STRING
    DIM result AS STRING
    result = STR$(value)
    FUNCTION = result
END FUNCTION

' Convert single to string
FUNCTION SingleToStr (value AS SINGLE) AS STRING
    DIM result AS STRING
    result = STR$(value)
    FUNCTION = result
END FUNCTION

' Clear screen with specific color
SUB ClearScreenWithColor (color AS INTEGER)
    DIM x AS INTEGER
    DIM y AS INTEGER
    
    FOR y = 0 TO 191
        FOR x = 0 TO 319
            PSET (x, y), color
        NEXT x
    NEXT y
END SUB

' Draw text at specified position
SUB DrawText (x AS INTEGER, y AS INTEGER, text AS STRING, color AS INTEGER)
    ' Position cursor and print text
    LOCATE y, x
    COLOR color
    PRINT text;
END SUB