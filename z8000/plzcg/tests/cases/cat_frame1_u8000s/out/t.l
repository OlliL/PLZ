U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#16
       6  8       LDM    L:65524(R13),R8,#5
       E  2       PUSH   @RR14,R6
      10  2       PUSH   @RR14,R7
      12  2       DEC    R15,#2
      14  6       LD     R11,L:65516(R13)
      1A  6       ADD    R11,L:65518(R13)
      20  6       ST     L:65520(R13),R11
      26  6       LD     R10,L:65518(R13)
      2C  6       ST     L:65522(R13),R10
      32  4       CP     R11,#10
      36  2       JR     ULE,+%9
      38  6       LD     R7,L:65520(R13)
      3E  6       CALL   E:0
      44  6       ST     L:65520(R13),R2
      4A          LABEL  LABEL 20
      4A  6       LD     R11,G:0
      50  6       ADD    R11,L:65522(R13)
      56  6       ST     G:0,R11
      5C  6       LD     R10,L:65520(R13)
      62  6       ST     L:65514(R13),R10
      68  6       LD     R2,L:65514(R13)
      6E  8       LDM    R8,L:65524(R13),#5
      76  2       LDL    RR14,RR12
      78  2       POPL   RR12,@RR14
      7A  2       RET    TRUE

End of Listing
