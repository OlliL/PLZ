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
      16  4       ADD    R13,L:65522(R14)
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
      34  6       LDM    L:65524(R14),R8,#5
      3A  2       PUSH   @R15,R6
      3C  2       PUSH   @R15,R7
      3E  2       DEC    R15,#2
      40  4       LD     R13,L:65520(R14)
      44  4       SUB    R13,L:65522(R14)
      48  4       ST     L:65518(R14),R13
      4C  4       LD     R2,L:65518(R14)
      50  6       LDM    R8,L:65524(R14),#5
      56  2       LD     R15,R14
      58  2       POP    R14,@R15
      5A  2       RET    TRUE

Procedure 2

      5C  2       PUSH   @R15,R14
      5E  2       LD     R14,R15
      60  2       DEC    R15,#12
      62  6       LDM    L:65524(R14),R8,#5
      68  2       PUSH   @R15,R6
      6A  2       PUSH   @R15,R7
      6C  2       DEC    R15,#2
      6E  4       LD     R13,L:65520(R14)
      72  4       ADD    R13,L:65522(R14)
      76  4       CP     R13,L:65520(R14)
      7A  2       JR     UGE,+%4
      7C  6       STB    L:65519(R14),#1
      82  2       JR     TRUE,+%3
      84          LABEL  LABEL 28
      84  6       STB    L:65519(R14),#0
      8A          LABEL  LABEL 30
      8A  4       LDB    RL2,L:65519(R14)
      8E  6       LDM    R8,L:65524(R14),#5
      94  2       LD     R15,R14
      96  2       POP    R14,@R15
      98  2       RET    TRUE

Procedure 3

      9A  2       PUSH   @R15,R14
      9C  2       LD     R14,R15
      9E  2       DEC    R15,#12
      A0  2       PUSH   @R15,R7
      A2  2       DEC    R15,#2
      A4  6       ST     L:65520(R14),#65535
      AA  4       LD     R2,L:65520(R14)
      AE  2       LD     R15,R14
      B0  2       POP    R14,@R15
      B2  2       RET    TRUE

Procedure 4

      B4  2       PUSH   @R15,R14
      B6  2       LD     R14,R15
      B8  2       DEC    R15,#12
      BA  6       LDM    L:65524(R14),R8,#5
      C0  2       PUSH   @R15,R6
      C2  2       PUSH   @R15,R7
      C4  2       DEC    R15,#2
      C6  4       LDB    RH7,L:65523(R14)
      CA  4       LDA    R13,G:52
      CE  2       LDK    R12,#5
      D0  4       CPIRB  RH7,@R13,R12,EQ
      D4  4       SLA    R12,#1
      D8  4       LD     R13,G:58(R12)
      DC  2       JP     TRUE,@R13
      DE          LABEL  LABEL 48
      DE  4       LD     R13,L:65520(R14)
      E2  4       ST     L:65518(R14),R13
      E6  2       JR     TRUE,+%17
      E8          LABEL  LABEL 53
      E8  4       LD     R13,L:65520(R14)
      EC  2       XOR    R12,R12
      EE  6       LDL    RR10,#1
      F4  2       AND    R13,R11
      F6  2       AND    R12,R10
      F8  6       CPL    RR12,#1
      FE  2       JR     NE,+%6
     100  4       LD     R13,L:65520(R14)
     104  2       INC    R13,#1
     106  4       ST     L:65518(R14),R13
     10A  2       JR     TRUE,+%5
     10C          LABEL  LABEL 72
     10C  4       LD     R13,L:65520(R14)
     110  4       ST     L:65518(R14),R13
     114  2       JR     TRUE,+%0
     116          LABEL  LABEL 77
     116          LABEL  LABEL 90
     116  4       LD     R2,L:65518(R14)
     11A  6       LDM    R8,L:65524(R14),#5
     120  2       LD     R15,R14
     122  2       POP    R14,@R15
     124  2       RET    TRUE

End of Listing
