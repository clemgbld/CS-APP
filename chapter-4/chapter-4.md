# Chapter 4 Processor architecture

## problem 4.1

Determine the byte encoding of the Y86-64 instruction sequence that follows. The
line .pos 0x100 indicates that the starting address of the object code should be

0x100.
.pos 0x100 # Start code at address 0x100
0x100 irmovq $15,%rbx # 0x30F3000000000000000F
0x10A rrmovq %rbx,%rcx # 0x2031
 loop: # 10 + 2 = 0x10C
0x10C rmmovq %rcx,-3(%rbx) # 0x4013FDFFFFFFFFFFFFF
0x116 addq %rbx,%rcx # 0x6031
0x118 jmp loop # 0x70000000000000010C

## problem 4.2

For each byte sequence listed, determine the Y86-64 instruction sequence it en-
codes. If there is some invalid byte in the sequence, show the instruction sequence
up to that point and indicate where the invalid value occurs. For each sequence,
we show the starting address, then a colon, and then the byte sequence.

A) 0x100: 30f3fcffffffffffffff40630008000000000000


0x100: irmovq $-4, %rbx
0x10A: rmmovq %rsi, 0x800(%rbx)
0x114: halt

B) 0x200: a06f800c020000000000000030f30a00000000000000

0x200: pushq %rsi
0x202: call 0x20C0
0x20B: halt
0x20C: irmovq $10 ,%rbx 


C) 0x300: 5054070000000000000010f0b01f

0x300: mrmovq 7(%rbp), $rsp
0x30A: nop
invalid sequence at 18 : 0xf0

popq %rcx

D) 0x400: 611373000400000000000000

0x400: subq %rcx, %rbx
0x402: je 0x0004
0x40B: halt

E) 0x500: 6362a0f0

0x500: xorq %rsi, %rdx

Fail at A0F0 doesn't match any byte codes pattern

## problem 4.3

One common pattern in machine-level programs is to add a constant value to a
register. With the Y86-64 instructions presented thus far, this requires first using an
irmovq instruction to set a register to the constant, and then an addq instruction to
add this value to the destination register. Suppose we want to add a new instruction
iaddq with the following format:

iaddq V , rb C O F rb V for the remaining spaces

This instruction adds the constant value V to register rB.
Rewrite the Y86-64 sum function of Figure 4.6 to make use of the iaddq
instruction. In the original version, we dedicated registers %r8 and %r9 to hold
constant values. Now, we can avoid using those registers altogether

23 sum:
26 xorq %rax,%rax # sum = 0
27 andq %rsi,%rsi # Set CC
28 jmp test # Goto test
29 loop:
30 mrmovq (%rdi),%r10 # Get *start
31 addq %r10,%rax # Add to sum
32 iaddq $8,%rdi # start++
33 iaddq $-1,%rsi # count--. Set CC
34 test:
35 jne loop # Stop when 0
36 ret # Return

## problem 4.4

Write Y86-64 code to implement a recursive product function rproduct, based
on the following C code:

```c
long rproduct(long *start, long count)
{
if (count <= 1)
return 1;
return *start * rproduct(start+1, count-1);
}
```


Use the same argument passing and register saving conventions as x86-64 code
does. You might find it helpful to compile the C code on an x86-64 machine and
then translate the instructions to Y86-64.

x86-64 version:
rproduct
push   %rbp
mov    %rsp,%rbp
push   %rbx
sub    $0x18,%rsp
mov    %rdi,-0x18(%rbp)
mov    %rsi,-0x20(%rbp)
cmpq   $0x1,-0x20(%rbp)
jg     L1
mov    $0x1,%eax
jmp    L2
L1
mov    -0x18(%rbp),%rax
mov    (%rax),%rbx
mov    -0x20(%rbp),%rax
lea    -0x1(%rax),%rdx
mov    -0x18(%rbp),%rax
add    $0x8,%rax
mov    %rdx,%rsi
mov    %rax,%rdi
call   rproduct 
imul   %rbx,%rax
.L2
mov    -0x8(%rbp),%rbx
leave
ret

Y86-64 version:

rproduct
pushq   %rbp
rrmovq %rsp,%rbp
pushq   %rbx
irmovq $0x18, %r8
subq   %r8,%rsp
rmmovq %rdi,-0x18(%rbp)
rmmovq %rsi,-0x20(%rbp)
irmovq $1, %r8
mrmovq -0x20(%rbp), %r9
subq   %r8, %r9
jg     L1
irmovq $0x1,%eax
jmp    L2
L1
mrmovq  -0x18(%rbp),%rax
mrmovq  (%rax),%rbx
mrmovq  -0x20(%rbp),%rax
irmovq $0x1, %r8
subq  %r8, %rax
rrmovq   %rax,%rdx
mrmovq  -0x18(%rbp),%rax
irmovq  $0x8, %r8
addq    %r8,%rax
rrmovq  %rdx,%rsi
rrmovq  %rax,%rdi
call    rproduct
imulq   %rbx,%rax
.L2
mrmovq    -0x8(%rbp),%rbx
ret

## problem 4.5

Modify the Y86-64 code for the sum function (Figure 4.6) to implement a function
absSum that computes the sum of absolute values of an array. Use a conditional
jump instruction within your inner loop.

21 22 # long absSum(long *start, long count)
# start in %rdi, count in %rsi
absSum:
irmovq $8,%r8 # Constant 8
irmovq $1,%r9 # Constant 1
xorq %rax,%rax # sum = 0
andq %rsi,%rsi # Set CC
jmp test # Goto test
loop:
mrmovq (%rdi),%r10 # Get *start
irmovq $0 , %r11
subq %r10, %r11
jle pos 
rrmovq %r11, %r10
pos:
addq %r10,%rax # Add to sum
irmovq $2, %r11
mulq %r11, %r12 # double negative number
subq %r12, %r10 # negative number - double negative number = negation
addq %r10, %rax # add abs number to sum
addq %r8,%rdi # start++
subq %r9,%rsi # count--. Set CC
test:
jne loop # Stop when 0
ret

## problem 4.6

Modify the Y86-64 code for the sum function (Figure 4.6) to implement a function
absSum that computes the sum of absolute values of an array. Use a conditional
mov instruction within your inner loop.

21 22 # long absSum(long *start, long count)
# start in %rdi, count in %rsi
absSum:
irmovq $8,%r8 # Constant 8
irmovq $1,%r9 # Constant 1
xorq %rax,%rax # sum = 0
andq %rsi,%rsi # Set CC
jmp test # Goto test
loop:
mrmovq (%rdi),%r10 # Get *start
irmovq $0 , %r11
subq %r10, %r11
cmovg %r11, %r10
addq %r10,%rax # Add to sum
irmovq $2, %r11
mulq %r11, %r12 # double negative number
subq %r12, %r10 # negative number - double negative number = negation
addq %r10, %rax # add abs number to sum
addq %r8,%rdi # start++
subq %r9,%rsi # count--. Set CC
test:
jne loop # Stop when 0
ret

## problem 4.7

Let us determine the behavior of the instruction pushq %rsp for an x86-64 pro-
cessor. We could try reading the Intel documentation on this instruction, but a
impler approach is to conduct an experiment on an actual machine. The C com-
piler would not normally generate this instruction, so we must use hand-generated
assembly code for this task. Here is a test function we have written (Web Aside
asm:easm on page 214 describes how to write programs that combine C code with
handwritten assembly code):

1 .text
2 .globl pushtest
3 pushtest:
4 movq %rsp, %rax # Copy stack pointer
5 pushq %rsp Push # stack pointer
6 popq %rdx # Pop it back
7 subq %rdx, %rax # Return 0 or 4
8 ret

In our experiments, we find that function pushtest always returns 0. What
does this imply about the behavior of the instruction pushq %rsp under x86-64?

We can make the conclusion that the original value is pushed.

## problem 4.8

The following assembly-code function lets us determine the behavior of the in-
struction popq %rsp for x86-64:

1 .text
2 .globl poptest
3 poptest:
4 movq %rsp, %rdi # Save stack pointer
5 pushq $0xabcd # Push test value
6 popq %rsp # Pop to stack pointer
7 movq %rsp, %rax # Set popped value as return value
8 movq %rdi, %rsp # Restore stack pointer
9 ret

We find this function always returns 0xabcd. What does this imply about the
behavior of popq %rsp? 

We can make the conclusion that it set %rsp to the value read from memory and not the stack pointer.

What other Y86-64 instruction would have the exact same
behavior?

mrmovq (rsp), rsp

## problem 4.9

Write an HCL expression for a signal xor, equal to the exclusive-or of inputs a
and b.

```c
bool xor = (a || b) && !(a && b);
```

What is the relation between the signals xor and eq defined above?

eq defined above is the inverse of xor because xor is true when a or b is 1.0 whereas eq above is true only when a and b are 1.0 or a and b are 0.0.

## problem 4.10

Suppose you want to implement a word-level equality circuit using the exclusive-
or circuits from Problem 4.9 rather than from bit-level equality circuits. Design
such a circuit for a 64-bit word consisting of 64 bit-level exclusive-or circuits and
two additional logic gates.

[solution](./problem.4.10.png)

## problem 4.11

The HCL code given for computing the minimum of three words contains four
comparison expressions of the form X<= Y. Rewrite the code to compute the
same result, but using only three comparisons.

```c
word Min3 = [
A<=B &&A <=C: A;
B <=C: B;
1 : C;
];
```

## problem 4.12

Write HCL code describing a circuit that for word inputs A, B, and C selects the
median of the three values. That is, the output equals the word lying between the
minimum and maximum of the three inputs.

```c
word Median3 = [
 (A >= B && A <= C) || (A >= C && A <= B) : A;
 (B >= A && B <= C) || (B >= C && B <= A) : B;
  1: C;
];
```

## problem 4.13

Fill in the right-hand column of the following table to describe the processing of
the irmovq instruction on line 4 of the object code in Figure 4.17:


        Generic               Specific
stage   irmovq                irmovq $128, %rsp

Fetch   icode :ifun ← M1[PC]  icode: ifun <- M1[0x16] = 3:0
        rA :rB ← M1[PC + 1]   r1: rb M1[0x17] <- F: 4
        valC ← M8[PC + 2]   valc <- M8[0x18] = 128
        valP ← PC + 10     valP <- 0x20      

Decode

Execute  valE ← 0 + valC   valE <- 128

Memory  

Write back R[rB] ← valE   R[4] <- 128

PC update  PC <- valP   PC <- 0x20

How does this instruction execution modify the registers and the PC?

PC go to 0x20 (the next instruction)
%rsp become 128

## problem 4.14

Fill in the right-hand column of the following table to describe the processing of
the popq instruction on line 7 of the object code in Figure 4.17.

            Generic                 Specific
Stage       popq rA                 popq %rax

Fetch       icode :ifun ← M1[PC]   icode:ifunc <- M1[0x2C] = B:0
            rA :rB ← M1[PC + 1]  rA: rB <- M1[0x2D] = 0:F
            valP ← PC + 2      valP <- 0x2D

Decode      valA ← R[%rsp]     valA <- R[%rsp] = 120
            valB ← R[%rsp]     valB <- R[%rsp] = 120

Execute     valE ← valB + 8  valE <- 128 + 8 = 128

Memory      valM ← M8[valA]  valM <- M8[120]

Write back  R[%rsp] ← valE   R[%rsp] ← 128
            R[rA] ← valM   R[rA] <- 9

PC update   PC ← 0x2D

What effect does this instruction execution have on the registers and the PC?

it sets rax to 9 and increment %rsp by 8 which become 128 and the PC advance of 2 byte 0x2C -> 0X2E

## problem 4.15

What would be the effect of the instruction pushq %rsp according to the steps
listed in Figure 4.20? 

Fetch     icode :ifun ← M1[PC] = A:0
          rA :rB ← M1[PC + 1] = 4:F

          valP ← PC + 2 

Decode    valA ← R[%rsp]
          valB ← R[%rsp]

Execute   valE ← valB + (−8)

Memory    M8[valE] ← valA

Write back R[%rsp] ← valE 

PC update  PC ← valP 
Does this conform to the desired behavior for Y86-64, as
determined in Problem 4.7?

Yes it does conform to the desired behavior for Y86-64 we read %rsp from memory then decrement it's value then we do M8[decremented %rsp] = %rsp and then wirte the new memory location at R[%rsp]

## problem 4.16

Assume the two register writes in the write-back stage for popq occur in the order
listed in Figure 4.20. What would be the effect of executing popq %rsp? Does this
conform to the desired behavior for Y86-64, as determined in Problem 4.8?

Yes it would conformed to the desired behavior for Y86-64 before it read M8[%rsp] value for memory and place it into valA before incrementing the pointer.

## problem 4.17

We can see by the instruction encodings (Figures 4.2 and 4.3) that the rrmovq
instruction is the unconditional version of a more general class of instructions
that include the conditional moves. Show how you would modify the steps for the
rrmovq instruction below to also handle the six conditional move instructions.
You may find it useful to see how the implementation of the jXX instructions
(Figure 4.21) handles conditional behavior.

Stage   cmovXX rA, rB
Fetch     icode :ifun ← M1[PC]
          a:rB ← M1[PC + 1]
          valP ← PC + 2

Decode    valA ← R[rA]

Execute   Cnd <- Cond(CC,ifun) 
          valE ← 0 + valA

Memory
Write back if(Cnd) R[rB] ← valE
PC update PC ← valP

## problem 4.18

Fill in the right-hand column of the following table to describe the processing of
the call instruction on line 9 of the object code in Figure 4.17:

Generic Specific
Stage       call Dest             call 0x041
Fetch   icode :ifun ← M1[PC]      icode: ifun <- M1[0x37] = 8:0
        valC ← M8[PC + 1]         valC ← M8[0x38] = 0x41
        valP ← PC + 9           valP <- 0x40

Decode  valB ← R[%rsp]            valB <- 128

Execute valE ← valB + (−8)      valE <- 120

Memory  M8[valE] ← valP           M8[120] ← 0x40

Write back R[%rsp] ← valE       R[%rsp] = 120

PC update  PC ← valC            PC = 0x41 

What effect would this instruction execution have on the registers, the PC,
and the memory?

%rsp = 120, M8[120] = 0x40, PC = 0x41

## problem 4.19

Write HCL code for the signal need_valC in the SEQ implementation.

```c
bool need_valC = icode in {IIRMOVQ, IRMMOVQ, IMRMOVQ, IJXX,ICALL};
```

## problem 4.20

The register signal srcB indicates which register should be read to generate the
signal valB. The desired value is shown as the second step in the decode stage in
Figures 4.18 to 4.21. Write HCL code for srcB.

```c
word srcB = [
   icode in { IOPL, IRMMOVQ, IMRMOVQ } : rA;
   icode in { IPUSHQ, IPOPQ, ICALL, IRET } : RRSP;
   1 : RNONE; # don't need register
];
```

## problem 4.21

Register ID dstM indicates the destination register for write port M, where valM,
the value read from memory, is stored. This is shown in Figures 4.18 to 4.21 as the
second step in the write-back stage. Write HCL code for dstM.

```c
word dstM = [
    icode in { IMRMOVQ, IPOPQ } : rA;
   1 : RNONE; # don't need register
]
```

## problem 4.22

Only the popq instruction uses both register file write ports simultaneously. For
the instruction popq %rsp, the same address will be used for both the E and M
write ports, but with different data. To handle this conflict, we must establish a
priority among the two write ports so that when both attempt to write the same
register on the same cycle, only the write from the higher-priority port takes place.
Which of the two ports should be given priority in order to implement the desired
behavior, as determined in Practice Problem 4.8?

The write port dstM should be given the priority in order to achieve the desired behavior.

## problem 4.23

Based on the first operand of the first step of the execute stage in Figures 4.18 to
4.21, write an HCL description for the signal aluB in SEQ.

```c
word aluB = [
  icode in { IOPQ, IRMMOVQ, IMRMOVQ, IPUSHQ, IPOPQ, ICALL, IRET }: valB;
  icode in { IRRMOVQ, IIRMOVQ}: 0;
  # Other instructions don't need alu
]
```


## problem 4.24

The conditional move instructions, abbreviated cmovXX, have instruction code
IRRMOVQ. As Figure 4.28 shows, we can implement these instructions by making
use of the Cnd signal, generated in the execute stage. Modify the HCL code for
dstE to implement these instructions.

```c
word dstE = [
Cnd && icode == IRRMOVQ: rB;
icode in { IIRMOVQ, IOPQ} : rB;
icode in { IPUSHQ, IPOPQ, ICALL, IRET } : RRSP;
1 : RNONE; # Don’t write any register
];
```

## problem 4.25

Looking at the memory operations for the different instructions shown in Fig-
ures 4.18 to 4.21, we can see that the data for memory writes are always either
valA or valP. Write HCL code for the signal mem_data in SEQ.

```c
word mem_data = [
  icode in { IRMMOVQ, IPUSHQ } : valA;
icode == ICALL: valP
]
```

## problem 4.26
We want to set the control signal mem_write only for instructions that write data
to memory. Write HCL code for the signal mem_write in SEQ

```c
bool mem_read = icode in { IRMMOVQ, IPUSHQ, ICALL };
```

## problem 4.27

Write HCL code for Stat, generating the four status codes SAOK, SADR, SINS, and
SHLT (see Figure 4.26).

```c
word Stat = [
  icode == 0: SHLT;
  instr_valid: SAOK;
  imem_error || dmem_error: SADR;
  1: SINS
]
```

## problem 4.28

Suppose we analyze the combinational logic of Figure 4.32 and determine that it
can be separated into a sequence of six blocks, named A to F, having delays of 80,
30, 60, 50, 70, and 10 ps, respectively, illustrated as follows:
We can create pipelined versions of this design by inserting pipeline registers
between pairs of these blocks. Different combinations of pipeline depth (how
many stages) and maximum throughput arise, depending on where we insert the
pipeline registers. Assume that a pipeline register has a delay of 20 ps.

A) Inserting a single register gives a two-stage pipeline. Where should the
register be inserted to maximize throughput? What would be the throughput
and latency?


We should insert the register between C and D.

A stage is 190 ps and the latency 380 ps, the throughput 5.26 GIPS

B) Where should two registers be inserted to maximize the throughput of a
three-stage pipeline? What would be the throughput and latency?

A stage is 130 ps and the latency 390ps , the throughput is 7.69

C) Where should three registers be inserted to maximize the throughput of a
4-stage pipeline? What would be the throughput and latency?

A stage is 110 ps and the latency 440ps , the throughput is 9.09 GIPS 

D) What is the minimum number of stages that would yield a design with the
maximum achievable throughput? Describe this design, its throughput, and
its latency.

the maximum throughput is 100ps and the latency is 400ps and the throughput is 10 GIPS

the clock register are between a and b, b and c, c and d, d and e and after f.

## problem 4.29

Suppose we could take the system of Figure 4.32 and divide it into an arbitrary
number of pipeline stages k, each having a delay of 300/k, and with each pipeline
register having a delay of 20 ps

A) What would be the latency and the throughput of the system, as functions
of k?

the latency of the system would be 300 + 20k and the throughput would be 1/ (300/k + 20) = 1000k/300 + 20k

B) What would be the ultimate limit on the throughput?


1000/20 = 50 GIPS

## problem 4.30

Write HCL code for the signal f_stat, providing the provisional status for the
fetched instruction.

```c
word f_stat = [
  imem_error: SADR;
  icode == 0: SHLT;
  instr_valid: SAOK;
  1: SINS
]
```

## problem 4.31

The block labeled “dstE” in the decode stage generates the register ID for the E
port of the register file, based on fields from the fetched instruction in pipeline
register D. The resulting signal is named d_dstE in the HCL description of PIPE.
Write HCL code for this signal, based on the HCL description of the SEQ signal
dstE. (See the decode stage for SEQ in Section 4.3.4.) Do not concern yourself
with the logic to implement conditional moves yet

```c
word d_dstE = [
icode in { IIRMOVQ, IOPQ} : D_rB;
icode in { IPUSHQ, IPOPQ, ICALL, IRET } : RRSP;
1 : RNONE; # Don’t write any register
];
```

## problem 4.32

Suppose the order of the third and fourth cases (the two forwarding sources
from the memory stage) in the HCL code for d_valA were reversed. Describe the
resulting behavior of the rrmovq instruction (line 5) for the following program:

```c
// reversed 3rd and 4th cases.
word d_valA = [
D_icode in { ICALL, IJXX } : D_valP; # Use incremented PC
d_srcA == e_dstE : e_valE; # Forward valE from execute
d_srcA == M_dstE : M_valE; # Forward valE from memory
d_srcA == M_dstM : m_valM; # Forward valM from memory
d_srcA == W_dstM : W_valM; # Forward valM from write back
d_srcA == W_dstE : W_valE; # Forward valE from write back
1 : d_rvalA; # Use value read from register file
];

```

1 irmovq $5, %rdx     #%rdx = 5
2 irmovq $0x100,%rsp  #%rsp = 0x100
3 rmmovq %rdx,0(%rsp) #put 5, in at the top of the stack at address 0x100
4 popq %rsp           # forward 0x108 and 5 in the memory stage, %rsp = 5
5 rrmovq %rsp,%rax    # move 0x108 instead of 5 because the 3rd and 4th cases are reversed into %rax

The result is that %rax = 0x108


## problem 4.33

Suppose the order of the fifth and sixth cases (the two forwarding sources from
the write-back stage) in the HCL code for d_valA were reversed. Write a Y86-64
program that would be executed incorrectly. Describe how the error would occur
and its effect on the program behavior.

```c
// reversed 5th and 6th cases.
word d_valA = [
D_icode in { ICALL, IJXX } : D_valP; # Use incremented PC
d_srcA == e_dstE : e_valE; # Forward valE from execute
d_srcA == M_dstM : m_valM; # Forward valM from memory
d_srcA == M_dstE : M_valE; # Forward valE from memory
d_srcA == W_dstE : W_valE; # Forward valE from write back
d_srcA == W_dstM : W_valM; # Forward valM from write back
1 : d_rvalA; # Use value read from register file
];
```

1 irmovq $5, %rdx     # %rdx = 5
2 irmovq $0x100,%rsp  # %rsp = 0x100
3 rmmovq %rdx,0(%rsp) # put 5, in at the top of the stack at address 0x100
4 popq %rsp           # %rsp = 5 memory stage
5 nop                 # popq %rsp is in the execute stage
6 nop                 # popq %rsp is in the memory stage and will  forward 0x108 and 5 in the write back stage
7 rrmovq %rsp,%rax    # move %rsp 0x108 into %rax

## problem 4.34

Write HCL code for the signal d_valB, giving the value for source operand valB
supplied to pipeline register E.

```c
word d_valA = [
d_srcB == e_dstE : e_valE; # Forward valE from execute
d_srcB == M_dstM : m_valM; # Forward valM from memory
d_srcB == M_dstE : M_valE; # Forward valE from memory
d_srcB == W_dstM : W_valM; # Forward valM from write back
d_srcB == W_dstE : W_valE; # Forward valE from write back
1 : d_rvalB; # Use value read from register file
];
```

## problem 4.35

Our second case in the HCL code for d_valA uses signal e_dstE to see whether
to select the ALU output e_valE as the forwarding source. Suppose instead that
we use signal E_dstE, the destination register ID in pipeline register E for this
selection. Write a Y86-64 program that would give an incorrect result with this
modified forwarding logic.

irmovq $10, %rdx
xorq %rax, %rax
cmovne %rax, %rdx
rrmovq %rdx, %rsp

## problem 4.36

In this stage, we can complete the computation of the status code Stat by detecting
the case of an invalid address for the data memory. Write HCL code for the signal
m_stat.

```c
word m_stat = [
  dmem_error: SADR;
  1: M_stat;
];
```

## problem 4.37

Write a Y86-64 assembly-language program that causes combination A to arise
and determines whether the control logic handles it correctly.

irmovq Stack, $rsp
irmovq rntp, $rdx
pushq rntp
xorq %rax, %rax
jne target
irmovq $10, %rax
halt
target: ret #target
irmovq $5, %rax
rntp: irmovq $6, %rax
halt


The jxx instruction cancel the ret one before it reaches its write stage so it is ok, and the bubbling that the ret trigger won't cause any effect.

## problem 4.38

Write a Y86-64 assembly-language program that causes combination B to arise
and completes with a halt instruction if the pipeline operates correctly.

irmovq Stack , %rsp
irmovq target, %rax
irmovq $0x100,  %rdx
rmmovq %rax,  0(%rdx) 
irmovq $0x200, %rdi
rmmovq %rdx, 0(%rdi)
mrmovq 0(%rdi), %rsp
ret
irmovq $5, %rbx
target: halt

## problem 4.39

Write HCL code for the signal D_stall in the PIPE implementation.

```c
bool D_stall =
# Conditions for a load/use hazard
E_icode in { IMRMOVQ, IPOPQ } &&
E_dstM in { d_srcA, d_srcB };
```

## problem 4.40

Write HCL code for the signal E_bubble in the PIPE implementation.

```c
bool E_bubble = E_icode in { IMRMOVQ, IPOPQ } &&
E_dstM in { d_srcA, d_srcB } ||
(E_code == IJXX && !e_Cnd);
```

## problem 4.41

Write HCL code for the signal set_cc in the PIPE implementation. This should
only occur for OPq instructions, and should consider the effects of program excep-
tions.

```c
bool set_cc = E_icode == IOPQ && !m_stat in {SADR, SINS, SHLT} && !W_stat in {SADR, SINS, SHLT};
```

## problem 4.42

Write HCL code for the signals M_bubble and W_stall in the PIPE implemen-
tation. The latter signal requires modifying the exception condition listed in Fig-
ure 4.64.

```c
bool M_bubble = m_stat in {SADR, SINS, SHLT} || W_stat in {SADR, SINS, SHLT};

bool W_stall = W_stat in {SADR, SINS, SHLT};
```

## problem 4.43

Suppose we use a branch prediction strategy that achieves a success rate of 65%,
such as backward taken, forward not taken (BTFNT), as described in Section
4.5.4. What would be the impact on CPI, assuming all of the other frequencies are
not affected?

The new product for the mispredicted branch is 0,2 * 0,35 * 2 = 0.14

if we add that to the other unchanged products we got a CPI of 0.14 + 0.05 +  0.04 = 1.25 an improvement of arround 8 % compared at the old CPI of 1.27

## problem 4.44

Let us analyze the relative performance of using conditional data transfers versus
conditional control transfers for the programs you wrote for Problems 4.5 and 4.6.
Assume that we are using these programs to compute the sum of the absolute
values of a very long array, and so the overall performance is determined largely by
the number of cycles required by the inner loop. Assume that our jump instructions
are predicted as being taken, and that around 50% of the array values are positive.

A) On average, how many instructions are executed in the inner loops of the
two programs?

12.5 for 4.5 and 12 for 4.6

B) On average, how many instructions are executed in the inner loops of the
two programs?

1 bubble on average for 4.5 and 0 bubble for 4.6.

C) What is the average number of clock cycles required per array element for
the two programs?

12.5 + 1 (bubble) = 13.5 cycles on average for 4.5 and the average cycle is the same as the average of instruction for 4.6 which is 12.

## problem 4.51

Practice Problem 4.3 introduced the iaddq instruction to add immediate data to a
register. Describe the computations performed to implement this instruction. Use
the computations for irmovq and OPq (Figure 4.18) as a guide.

stage         iaddq

Fetch         icode:fun <-M1[PC]
              ra:rb <- M1[PC + 1]
              valC <- M1[PC + 2]
              valP <- PC + 10

Decode        valB <- R[rb]


Execute       valE <- valC + valB

Memory

Write back    R[rb] <- valE

PC update     PC <- valP
