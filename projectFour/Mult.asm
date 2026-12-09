// Mult.asm
// Simply multiplies the numbers stored in RAM0, RAM1 and stores the value into
// RAM2.
@i
M=0

@R2
M=0

(LOOP)

 // The loop works by checking that the 'i' var, which keeps track of the iterations
 // is equals to the R1 argument, if so we have done adding and the multiplication
 // is done.
 @i
 D=M

 @R1
 D=D-M

 @END
 D;JEQ

 @R0
 D=M
 
 @R2
 M=D+M

 @i
 M=M+1

 @LOOP
 0;JMP

(END)
 @END
 0;JMP
