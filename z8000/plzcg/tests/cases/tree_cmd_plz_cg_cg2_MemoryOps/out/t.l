U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#16
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  6       STB    L:65517(R14),#0
      10  4       LD     R7,L:65518(R14)
      14  4       CALL   E:0
      18  4       CPB    RL2,#1
      1C  2       JR     NE,+%1B
      1E  4       LD     R7,L:65518(R14)
      22  4       CALL   E:1
      26  4       STB    L:65520(R14),RL2
      2A  4       CPB    RL2,#1
      2E  2       JR     EQ,+%3
      30  4       CPB    RL2,#3
      34  2       JR     NE,+%F
      36          LABEL  LABEL 25
      36  4       LD     R7,L:65518(R14)
      3A  4       CALL   E:2
      3E  4       ST     L:65522(R14),R2
      42  4       CP     R2,#0
      46  2       JR     ULE,+%6
      48  4       CP     R2,#17
      4C  2       JR     UGE,+%3
      4E  6       STB    L:65517(R14),#1
      54          LABEL  LABEL 43
      54  4       LDB    RL2,L:65517(R14)
      58  2       LD     R15,R14
      5A  2       POP    R14,@R15
      5C  2       RET    TRUE

Procedure 1

      5E  2       PUSH   @R15,R14
      60  2       LD     R14,R15
      62  2       DEC    R15,#12
      64  2       PUSH   @R15,R5
      66  2       PUSH   @R15,R6
      68  2       PUSH   @R15,R7
      6A  2       DEC    R15,#2
      6C  6       STB    L:65517(R14),#0
      72  4       LD     R7,L:65522(R14)
      76  4       CALL   E:0
      7A  4       CPB    RL2,#2
      7E  2       JR     NE,+%20
      80  6       CPB    L:65519(R14),#47
      86  2       JR     EQ,+%1C
      88  4       LD     R7,L:65522(R14)
      8C  4       CALL   E:1
      90  2       LDB    RH7,RL2
      92  2       XORB   RL7,RL7
      94  4       LD     R6,L:65522(R14)
      98  4       LD     R5,L:65520(R14)
      9C  4       CALL   E:3
      A0  4       LD     R7,L:65522(R14)
      A4  4       CALL   E:1
      A8  2       LDB    RH7,RL2
      AA  4       LDB    RL7,#32
      AE  4       LD     R6,L:65520(R14)
      B2  4       LD     R5,L:65522(R14)
      B6  4       CALL   E:3
      BA  6       STB    L:65517(R14),#1
      C0          LABEL  LABEL 82
      C0  4       LDB    RL2,L:65517(R14)
      C4  2       LD     R15,R14
      C6  2       POP    R14,@R15
      C8  2       RET    TRUE

End of Listing
