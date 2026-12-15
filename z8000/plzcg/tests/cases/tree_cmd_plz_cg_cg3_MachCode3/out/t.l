U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       LDB    RL1,RH7
       E  2       PUSH   @R15,R1
      10  2       PUSH   @R15,R7
      12  2       DEC    R15,#4
      14  6       CPB    L:65521(R14),#0
      1A  2       JR     NE,+%3
      1C  6       STB    L:65521(R14),#3
      22          LABEL  LABEL 8
      22  4       LDB    RL7,L:65523(R14)
      26  2       XORB   RH7,RH7
      28  4       SLA    R7,#3
      2C  4       LDB    RH7,G:52(R7)
      30  4       STB    L:65517(R14),RH7
      34  4       LDB    RL7,L:65521(R14)
      38  4       LDA    R13,G:534
      3C  2       LDK    R12,#5
      3E  4       CPIRB  RL7,@R13,R12,EQ
      42  4       SLA    R12,#1
      46  4       LD     R13,G:540(R12)
      4A  2       JP     TRUE,@R13
      4C          LABEL  LABEL 22
      4C  4       LDB    RL7,L:65523(R14)
      50  2       XORB   RH7,RH7
      52  4       SLA    R7,#3
      56  4       LD     R13,G:52+2(R7)
      5A  4       ST     L:65518(R14),R13
      5E  2       JR     TRUE,+%19
      60          LABEL  LABEL 34
      60  4       LDB    RL7,L:65523(R14)
      64  2       XORB   RH7,RH7
      66  4       SLA    R7,#3
      6A  4       LD     R13,G:52+4(R7)
      6E  4       ST     L:65518(R14),R13
      72  2       JR     TRUE,+%F
      74          LABEL  LABEL 46
      74  4       LDB    RL7,L:65523(R14)
      78  2       XORB   RH7,RH7
      7A  4       SLA    R7,#3
      7E  4       LD     R13,G:52+6(R7)
      82  4       ST     L:65518(R14),R13
      86  2       JR     TRUE,+%5
      88          LABEL  LABEL 58
      88  4       LDA    R7,G:504
      8C  4       CALL   E:0
      90  2       JR     TRUE,+%0
      92          LABEL  LABEL 65
      92          LABEL  LABEL 78
      92  4       LDB    RL2,L:65517(R14)
      96  4       LD     R3,L:65518(R14)
      9A  6       LDM    R8,L:65524(R14),#5
      A0  2       LD     R15,R14
      A2  2       POP    R14,@R15
      A4  2       RET    TRUE

Procedure 1

      A6  2       PUSH   @R15,R14
      A8  2       LD     R14,R15
      AA  2       DEC    R15,#12
      AC  6       LDM    L:65524(R14),R8,#5
      B2  2       PUSH   @R15,R6
      B4  2       PUSH   @R15,R7
      B6  2       DEC    R15,#2
      B8  4       LD     R7,L:65520(R14)
      BC  4       CALL   E:1
      C0  2       PUSH   @R15,R2
      C2  2       POP    R7,@R15
      C4  2       XORB   RH7,RH7
      C6  4       SLA    R7,#1
      CA  4       LD     R13,G:476(R7)
      CE  4       ST     L:65518(R14),R13
      D2  4       CP     R13,#65535
      D6  2       JR     NE,+%4
      D8  4       LD     R7,L:65522(R14)
      DC  4       CALL   E:0
      E0          LABEL  LABEL 99
      E0  4       LD     R2,L:65518(R14)
      E4  6       LDM    R8,L:65524(R14),#5
      EA  2       LD     R15,R14
      EC  2       POP    R14,@R15
      EE  2       RET    TRUE

Procedure 2

      F0  2       PUSH   @R15,R14
      F2  2       LD     R14,R15
      F4  2       DEC    R15,#14
      F6  6       LDM    L:65524(R14),R8,#5
      FC  6       CP     E:2,#0
     102  2       JR     ULE,+%25
     104  6       CP     E:2,#1
     10A  2       JR     ULE,+%9
     10C  4       LDB    RL7,#65
     110  4       CALL   E:3
     114  4       LD     R7,E:2
     118  2       LDB    RL7,RL7
     11A  4       CALL   E:3
     11E          LABEL  LABEL 123
     11E  4       LDB    RL7,#33
     122  4       CALL   E:3
     126  6       ST     L:65522(R14),#0
     12C          LABEL  LABEL 129
     12C  4       LD     R13,L:65522(R14)
     130  4       CP     R13,E:2
     134  2       JR     EQ,+%9
     136  4       SLA    R13,#1
     13A  4       LD     R7,E:4(R13)
     13E  4       CALL   E:5
     142  4       INC    L:65522(R14),#1
     146  2       JR     TRUE,-%E
     148          LABEL  LABEL 144
     148  6       ST     E:2,#0
     14E          LABEL  LABEL 146
     14E  6       LDM    R8,L:65524(R14),#5
     154  2       LD     R15,R14
     156  2       POP    R14,@R15
     158  2       RET    TRUE

End of Listing
