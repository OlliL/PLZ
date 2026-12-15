U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#16
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R6
       E  2       PUSH   @R15,R7
      10  2       DEC    R15,#2
      12  4       LD     R13,L:65516(R14)
      16  4       ADD    R13,L:65518(R14)
      1A  4       ST     L:65520(R14),R13
      1E  4       LD     R12,L:65518(R14)
      22  4       ST     L:65522(R14),R12
      26  4       CP     R13,#10
      2A  2       JR     ULE,+%6
      2C  4       LD     R7,L:65520(R14)
      30  4       CALL   E:0
      34  4       ST     L:65520(R14),R2
      38          LABEL  LABEL 20
      38  4       LD     R13,G:0
      3C  4       ADD    R13,L:65522(R14)
      40  4       ST     G:0,R13
      44  4       LD     R12,L:65520(R14)
      48  4       ST     L:65514(R14),R12
      4C  4       LD     R2,L:65514(R14)
      50  6       LDM    R8,L:65524(R14),#5
      56  2       LD     R15,R14
      58  2       POP    R14,@R15
      5A  2       RET    TRUE

End of Listing
