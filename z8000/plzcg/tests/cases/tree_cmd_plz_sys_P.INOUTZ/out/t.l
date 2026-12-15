U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R6
       E  2       PUSH   @R15,R7
      10  2       DEC    R15,#2
      12  4       LD     R13,L:65518(R14)
      16  4       ST     L:65516(R14),R13
      1A  6       STB    L:65522(R14),#1
      20          LABEL  LABEL 8
      20  4       LDB    RH7,L:65522(R14)
      24  4       CPB    RH7,L:65521(R14)
      28  2       JR     UGT,+%9
      2A  4       LD     R13,L:65516(R14)
      2E  4       STB    @R13,#42
      32  4       INC    L:65516(R14),#1
      36  4       INCB   L:65522(R14),#1
      3A  2       JR     TRUE,-%E
      3C          LABEL  LABEL 22
      3C  4       LD     R2,L:65516(R14)
      40  6       LDM    R8,L:65524(R14),#5
      46  2       LD     R15,R14
      48  2       POP    R14,@R15
      4A  2       RET    TRUE

Procedure 1

      4C  2       PUSH   @R15,R14
      4E  2       LD     R14,R15
      50  2       DEC    R15,#12
      52  6       LDM    L:65524(R14),R8,#5
      58  2       PUSH   @R15,R6
      5A  2       PUSH   @R15,R7
      5C  4       LD     R13,L:65520(R14)
      60  4       AND    R13,#32767
      64  4       ST     L:65520(R14),R13
      68  4       LD     R12,L:65522(R14)
      6C  4       CP     R12,E:0
      70  2       JR     NE,+%7
      72  4       LD     R11,E:1
      76  2       CP     R11,R13
      78  2       JR     ULE,+%12
      7A  4       ST     E:1,R13
      7E  2       JR     TRUE,+%F
      80          LABEL  LABEL 48
      80  4       LD     R13,E:0
      84  2       DEC    R13,#1
      86  4       CP     R13,L:65522(R14)
      8A  2       JR     NE,+%9
      8C  4       LD     R13,E:2
      90  4       CP     R13,L:65520(R14)
      94  2       JR     ULE,+%4
      96  4       LD     R12,L:65520(R14)
      9A  4       ST     E:2,R12
      9E          LABEL  LABEL 63
      9E  6       LDM    R8,L:65524(R14),#5
      A4  2       LD     R15,R14
      A6  2       POP    R14,@R15
      A8  2       RET    TRUE

Procedure 2

      AA  2       PUSH   @R15,R14
      AC  2       LD     R14,R15
      AE  2       DEC    R15,#12
      B0  6       LDM    L:65524(R14),R8,#5
      B6  2       PUSH   @R15,R6
      B8  2       PUSH   @R15,R7
      BA  4       LD     R13,L:65520(R14)
      BE  4       AND    R13,#32767
      C2  4       ST     L:65520(R14),R13
      C6  4       LD     R12,L:65522(R14)
      CA  4       CP     R12,E:0
      CE  2       JR     NE,+%7
      D0  4       CP     R13,E:1
      D4  2       JR     NE,+%12
      D6  6       ST     E:1,#65535
      DC  2       JR     TRUE,+%E
      DE          LABEL  LABEL 89
      DE  4       LD     R13,E:0
      E2  2       DEC    R13,#1
      E4  4       CP     R13,L:65522(R14)
      E8  2       JR     NE,+%8
      EA  4       LD     R13,L:65520(R14)
      EE  4       CP     R13,E:2
      F2  2       JR     NE,+%3
      F4  6       ST     E:2,#65535
      FA          LABEL  LABEL 104
      FA  6       LDM    R8,L:65524(R14),#5
     100  2       LD     R15,R14
     102  2       POP    R14,@R15
     104  2       RET    TRUE

End of Listing
