// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

@R2
M=0      // Initialize product to 0

@i
M=0      // Initialize counter to 0

(Loop)
@i
D=M
@R1
D=D-M    // D = i - R1
@END
D;JEQ    // If i == R1, jump to END

@R0
D=M      // D = R0
@R2
D=D+M    // D = R0 + R2
M=D      // Store the new sum back into R2!

@i
M=M+1    // i = i + 1

@Loop
0;JMP    // Repeat loop

(END)
@END
0;JMP    // Infinite loop to safely terminate