U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R6
       E  2       PUSH   @R15,R7
      10  2       DEC    R15,#2
      12  4       LD     R13,L:65520(R14)
      16  4       SUB    R13,L:65522(R14)
      1A  4       ST     L:65518(R14),R13
      1E  4       LD     R2,L:65518(R14)
      22  6       LDM    R8,L:65524(R14),#5
      28  2       LD     R15,R14
      2A  2       POP    R14,@R15
      2C  2       RET    TRUE

Procedure 1

      2E  2       PUSH   @R15,R14
      30  2       LD     R14,R15
      32  2       DEC    R15,#12
      34  2       PUSH   @R15,R7
      36  2       DEC    R15,#2
      38  4       LD     R7,L:65522(R14)
      3C  4       CALL   E:0
      40  4       STB    L:65521(R14),RL2
      44  4       LDB    RL2,L:65521(R14)
      48  2       LD     R15,R14
      4A  2       POP    R14,@R15
      4C  2       RET    TRUE

End of Listing
