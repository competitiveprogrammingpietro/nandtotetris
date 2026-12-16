// Fill.asm
// Simple program which fills the screen of black pixels if any keyboard is
// pressed.

// Variables mapping:
// totalWords          = R16
// color     	       = R17
// currentPixelAddress = R18
// i 		       = R19
@8192
D=A
@totalWords
M=D

@color
M=-1

@currentPixelAddress
M=0

(MAIN_LOOP)
@KBD
D=M

// If zero no key is pressed then white
@WHITE
D;JEQ

// Else black
(BLACK)
@color
M=-1
@START_COLORING_LOOP
0;JMP

(WHITE)
@color
M=0

(START_COLORING_LOOP)
// i = 0;
@i
M=0

(COLORING_LOOP)
@i
D=M

@totalWords
D=D-M

// Job done jump straight back to main loop to fetch the new color state
@MAIN_LOOP
D;JEQ

@SCREEN
D=A

@i
D=D+M           	// D = &SCREEN[i] 

@currentPixelAddress
M=D

@color
D=M

// *currentPixelAddress = color
@currentPixelAddress
A=M
M=D

// Increment i
@i
M=M+1

@COLORING_LOOP
0;JMP
