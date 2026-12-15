U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  4       SUB    R15,#22
       8  6       LDM    L:65524(R14),R8,#5
       E  2       PUSH   @R15,R6
      10  2       PUSH   @R15,R7
      12  6       ST     L:65514(R14),#0
      18  6       STB    L:65518(R14),#0
      1E  6       STB    L:65519(R14),#0
      24          LABEL  LABEL 8
      24  6       CP     L:65514(R14),#1
      2A  2       JR     NE,+%4
      2C  4       LDB    RH7,L:65518(R14)
      30  4       STB    L:65519(R14),RH7
      34          LABEL  LABEL 15
      34  4       LD     R13,L:65514(R14)
      38  4       CP     R13,L:65512(R14)
      3C  2       JR     UGE,+%2D
      3E  4       SLA    R13,#1
      42  4       LD     R12,L:65510(R14)
      46  2       ADD    R12,R13
      48  2       LD     R13,@R12
      4A  4       ST     L:65516(R14),R13
      4E  6       CP     L:65514(R14),#1
      54  2       JR     ULT,+%8
      56  4       LDB    RL7,L:65518(R14)
      5A  2       XORB   RH7,RH7
      5C  6       STB    G:51(R7),#32
      62  4       INCB   L:65518(R14),#1
      66          LABEL  LABEL 37
      66          LABEL  LABEL 37
      66  4       LD     R13,L:65516(R14)
      6A  4       CPB    @R13,#0
      6E  2       JR     EQ,+%11
      70  6       CPB    L:65518(R14),#100
      76  2       JR     UGE,+%10
      78  4       LD     R12,L:65516(R14)
      7C  4       LDB    RL7,L:65518(R14)
      80  2       XORB   RH7,RH7
      82  2       LDB    RH6,@R12
      84  4       STB    G:51(R7),RH6
      88  4       INCB   L:65518(R14),#1
      8C  4       INC    L:65516(R14),#1
      90  2       JR     TRUE,-%16
      92          LABEL  LABEL 60
      92  4       INC    L:65514(R14),#1
      96  2       JR     TRUE,-%3A
      98          LABEL  LABEL 64
      98  4       LDB    RL7,L:65518(R14)
      9C  2       XORB   RH7,RH7
      9E  6       STB    G:51(R7),#13
      A4  4       LDB    RL7,L:65519(R14)
      A8  2       XORB   RH7,RH7
      AA  4       LDA    R7,G:51(R7)
      AE  4       CALL   E:0
      B2  6       LDM    R8,L:65524(R14),#5
      B8  2       LD     R15,R14
      BA  2       POP    R14,@R15
      BC  2       RET    TRUE

End of Listing
