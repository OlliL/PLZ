U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  4       LD     R7,L:65522(R14)
       E  4       CALL   E:0
      12  4       CPB    RL2,#0
      16  2       JR     NE,+%4
      18  6       STB    L:65521(R14),#1
      1E  2       JR     TRUE,+%3
      20          LABEL  LABEL 13
      20  6       STB    L:65521(R14),#0
      26          LABEL  LABEL 15
      26  4       LDB    RL2,L:65521(R14)
      2A  2       LD     R15,R14
      2C  2       POP    R14,@R15
      2E  2       RET    TRUE

Procedure 1

      30  2       PUSH   @R15,R14
      32  2       LD     R14,R15
      34  2       DEC    R15,#12
      36  2       PUSH   @R15,R7
      38  2       DEC    R15,#2
      3A  4       LD     R7,L:65522(R14)
      3E  4       CALL   P:0
      42  4       CPB    RL2,#1
      46  2       JR     NE,+%B
      48  4       LD     R7,L:65522(R14)
      4C  4       CALL   E:1
      50  4       CP     R2,#0
      54  2       JR     NE,+%4
      56  6       STB    L:65521(R14),#1
      5C  2       JR     TRUE,+%3
      5E          LABEL  LABEL 36
      5E  6       STB    L:65521(R14),#0
      64          LABEL  LABEL 38
      64  4       LDB    RL2,L:65521(R14)
      68  2       LD     R15,R14
      6A  2       POP    R14,@R15
      6C  2       RET    TRUE

Procedure 2

      6E  2       PUSH   @R15,R14
      70  2       LD     R14,R15
      72  2       DEC    R15,#12
      74  2       PUSH   @R15,R7
      76  2       DEC    R15,#2
      78  4       LD     R7,L:65522(R14)
      7C  4       CALL   P:0
      80  4       CPB    RL2,#1
      84  2       JR     NE,+%B
      86  4       LD     R7,L:65522(R14)
      8A  4       CALL   E:1
      8E  4       CP     R2,#1
      92  2       JR     NE,+%4
      94  6       STB    L:65521(R14),#1
      9A  2       JR     TRUE,+%3
      9C          LABEL  LABEL 59
      9C  6       STB    L:65521(R14),#0
      A2          LABEL  LABEL 61
      A2  4       LDB    RL2,L:65521(R14)
      A6  2       LD     R15,R14
      A8  2       POP    R14,@R15
      AA  2       RET    TRUE

End of Listing
