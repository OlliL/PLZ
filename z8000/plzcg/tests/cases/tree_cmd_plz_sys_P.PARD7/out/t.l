U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  2       DEC    R15,#12
       E  4       CALL   E:0
      12  4       ST     L:65512(R14),R2
      16  4       CP     R2,#0
      1A  2       JR     NE,+%A
      1C  6       CPB    E:1,#15
      22  2       JR     EQ,+%6
      24  4       LDB    RL7,#9
      28  4       CALL   E:2
      2C  4       ST     L:65512(R14),R2
      30          LABEL  LABEL 22
      30  6       CP     L:65512(R14),#0
      36  2       JR     NE,+%A
      38  4       LDB    RL7,#80
      3C  4       CALL   E:3
      40  6       STB    L:65521(R14),#1
      46  4       CALL   E:4
      4A  2       JR     TRUE,+%3F
      4C          LABEL  LABEL 37
      4C  4       CALL   E:5
      50  4       STB    L:65511(R14),RL2
      54  4       ST     L:65522(R14),R3
      58  4       ST     L:65514(R14),R4
      5C  4       ST     L:65516(R14),R5
      60  4       STB    L:65519(R14),RL6
      64  4       STB    L:65521(R14),RH6
      68  4       CPB    RH6,#1
      6C  2       JR     EQ,+%2E
      6E  4       LDA    R13,G:50
      72  2       LDK    R12,#3
      74  4       CPIRB  RL2,@R13,R12,EQ
      78  4       SLA    R12,#1
      7C  4       LD     R13,G:54(R12)
      80  2       JP     TRUE,@R13
      82          LABEL  LABEL 62
      82  6       STB    L:65511(R14),#147
      88  2       JR     TRUE,+%3
      8A          LABEL  LABEL 69
      8A  6       STB    L:65511(R14),#81
      90          LABEL  LABEL 80
      90  6       CPB    L:65511(R14),#147
      96  2       JR     EQ,+%19
      98  4       LD     R7,L:65512(R14)
      9C  4       CALL   E:6
      A0  4       LDA    R13,G:60
      A4  2       LDK    R12,#3
      A6  4       CPIRB  RL2,@R13,R12,EQ
      AA  4       SLA    R12,#1
      AE  4       LD     R13,G:64(R12)
      B2  2       JP     TRUE,@R13
      B4          LABEL  LABEL 94
      B4  4       LD     R7,L:65514(R14)
      B8  2       XORB   RH7,RH7
      BA  4       ST     L:65514(R14),R7
      BE  2       JR     TRUE,+%5
      C0          LABEL  LABEL 102
      C0  4       LD     R13,L:65514(R14)
      C4  4       ST     L:65514(R14),R13
      C8  2       JR     TRUE,+%0
      CA          LABEL  LABEL 107
      CA          LABEL  LABEL 114
      CA  4       LDB    RL2,L:65511(R14)
      CE  4       LD     R3,L:65512(R14)
      D2  4       LD     R4,L:65514(R14)
      D6  4       LD     R5,L:65516(R14)
      DA  4       LDB    RL6,L:65519(R14)
      DE  4       LDB    RH6,L:65521(R14)
      E2  6       LDM    R8,L:65524(R14),#5
      E8  2       LD     R15,R14
      EA  2       POP    R14,@R15
      EC  2       RET    TRUE

End of Listing
