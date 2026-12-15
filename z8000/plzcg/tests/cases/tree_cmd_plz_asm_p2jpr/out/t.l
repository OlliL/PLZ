U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#16
       6  6       LDM    L:65524(R14),R8,#5
       C  2       DEC    R15,#2
       E  4       CALL   E:0
      12  4       ST     L:65518(R14),R2
      16  4       CALL   E:1
      1A  4       STB    L:65522(R14),RL2
      1E  4       LD     R7,L:65518(R14)
      22  4       CALL   E:2
      26  4       ST     L:65520(R14),R2
      2A  4       LD     R13,L:65520(R14)
      2E  4       LDB    RH7,R13(1)
      32  4       ANDB   RH7,#128
      36  4       CPB    RH7,#0
      3A  2       JR     EQ,+%37
      3C  4       LD     R12,L:65520(R14)
      40  4       LD     R7,R12(2)
      44  4       CALL   E:2
      48  4       ST     L:65520(R14),R2
      4C  4       LD     R13,L:65520(R14)
      50  4       LDB    RL7,R13(6)
      54  2       XORB   RH7,RH7
      56  4       LD     R12,L:65520(R14)
      5A  4       LDB    RL6,R12(6)
      5E  2       XORB   RH6,RH6
      60  4       LDB    RL7,E:5(R7)
      64  4       SUBB   RL7,E:6(R6)
      68  2       XORB   RH7,RH7
      6A  4       LDB    RL5,E:4
      6E  2       XORB   RH5,RH5
      70  4       MULT   RR4,#14
      74  4       ADD    R7,E:3+12(R5)
      78  4       ST     E:3+12(R5),R7
      7C  4       LD     R13,L:65520(R14)
      80  4       LDB    RH7,R13(1)
      84  4       CPB    RH7,#218
      88  2       JR     NE,+%C
      8A  6       CPB    L:65522(R14),#1
      90  2       JR     NE,+%4
      92  6       ST     L:65518(R14),#184
      98  2       JR     TRUE,+%26
      9A          LABEL  LABEL 82
      9A  6       ST     L:65518(R14),#181
      A0  2       JR     TRUE,+%22
      A2          LABEL  LABEL 89
      A2  6       ST     L:65518(R14),#39
      A8  2       JR     TRUE,+%1E
      AA          LABEL  LABEL 95
      AA  4       LD     R13,L:65520(R14)
      AE  4       LD     R7,R13(2)
      B2  4       CALL   E:2
      B6  4       ST     L:65520(R14),R2
      BA  4       LD     R13,L:65520(R14)
      BE  4       LDB    RH7,R13(1)
      C2  4       CPB    RH7,#218
      C6  2       JR     NE,+%C
      C8  6       CPB    L:65522(R14),#1
      CE  2       JR     NE,+%4
      D0  6       ST     L:65518(R14),#187
      D6  2       JR     TRUE,+%7
      D8          LABEL  LABEL 122
      D8  6       ST     L:65518(R14),#186
      DE  2       JR     TRUE,+%3
      E0          LABEL  LABEL 129
      E0  6       ST     L:65518(R14),#41
      E6          LABEL  LABEL 133
      E6  4       LD     R2,L:65518(R14)
      EA  6       LDM    R8,L:65524(R14),#5
      F0  2       LD     R15,R14
      F2  2       POP    R14,@R15
      F4  2       RET    TRUE

End of Listing
