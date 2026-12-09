// Fill.asm
// Simple program which fills the screen of black pixels if any keyboard is
// pressed.

@8192
D=A
@totalWords
M=D

@color
M=-1

@current
M=0

//(MAIN_LOOP)
//@KBD
//D=M

// If zero no key is pressed then white
//@WHITE
//D;JEQ

// Else black
//(BLACK)
//@color
//M=-1
//@START_COLORING_LOOP
//0;JMP

//(WHITE)
//@color
//M=0

(START_COLORING_LOOP)
// i = 0;
@i
M=0

(COLORING_LOOP)
@i
D=M

@totalWords
D=D-M

// Frame colored, go back to main loop
//@MAIN_LOOP
//D;JEQ

@tmp
M=0

@SCREEN
D=A

@i
D=D+M 

@tmp
M=D

@color
D=M

@tmp
M=D // coloring the screen

// Increment i
@i
M=M+1

@COLORING_LOOP
0;JMP






