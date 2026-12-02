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
