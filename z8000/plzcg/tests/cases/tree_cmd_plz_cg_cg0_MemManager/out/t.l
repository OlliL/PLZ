U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  4       CALL   E:0
       A  4       ST     G:62,R2
       E  4       ST     L:65522(R14),R3
      12  4       LD     R7,G:62
      16  4       LD     R6,L:65522(R14)
      1A  4       CALL   E:1
      1E  4       CPB    RL2,#1
      22  2       JR     NE,+%7
      24  4       LD     R7,G:62
      28  4       CALL   E:2
      2C  4       ST     G:66,R2
      30  2       JR     TRUE,+%8
      32          LABEL  LABEL 27
      32  4       LD     R7,G:62
      36  4       LD     R6,L:65522(R14)
      3A  4       CALL   E:3
      3E  4       ST     G:66,R2
      42          LABEL  LABEL 35
      42  2       LD     R15,R14
      44  2       POP    R14,@R15
      46  2       RET    TRUE

Procedure 1

      48  2       PUSH   @R15,R14
      4A  2       LD     R14,R15
      4C  2       DEC    R15,#12
      4E  4       CALL   E:4
      52  2       LD     R15,R14
      54  2       POP    R14,@R15
      56  2       RET    TRUE

Procedure 2

      58  2       PUSH   @R15,R14
      5A  2       LD     R14,R15
      5C  2       DEC    R15,#12
      5E  2       PUSH   @R15,R6
      60  2       PUSH   @R15,R7
      62  2       DEC    R15,#2
      64  4       LD     R7,G:62
      68  4       LDB    RL6,L:65523(R14)
      6C  4       CALL   E:5
      70  4       ST     G:62,R2
      74  4       ST     L:65518(R14),R2
      78  4       LD     R7,G:66
      7C  4       LD     R6,L:65520(R14)
      80  4       CALL   E:6
      84  4       CP     R2,G:62
      88  2       JR     ULT,+%4
      8A  6       CP     G:62,#0
      90  2       JR     NE,+%4
      92          LABEL  LABEL 69
      92  4       LDB    RL7,#5
      96  4       CALL   E:7
      9A          LABEL  LABEL 72
      9A  4       LD     R7,G:62
      9E  4       LD     R6,L:65520(R14)
      A2  4       CALL   E:3
      A6  4       ST     G:62,R2
      AA  4       LD     R2,L:65518(R14)
      AE  2       LD     R15,R14
      B0  2       POP    R14,@R15
      B2  2       RET    TRUE

Procedure 3

      B4  2       PUSH   @R15,R14
      B6  2       LD     R14,R15
      B8  2       DEC    R15,#12
      BA  6       LDM    L:65524(R14),R8,#5
      C0  4       LD     R13,G:62
      C4  4       ST     G:64,R13
      C8  6       LDM    R8,L:65524(R14),#5
      CE  2       LD     R15,R14
      D0  2       POP    R14,@R15
      D2  2       RET    TRUE

Procedure 4

      D4  2       PUSH   @R15,R14
      D6  2       LD     R14,R15
      D8  2       DEC    R15,#12
      DA  6       LDM    L:65524(R14),R8,#5
      E0  4       LD     R13,G:64
      E4  4       ST     G:62,R13
      E8  6       LDM    R8,L:65524(R14),#5
      EE  2       LD     R15,R14
      F0  2       POP    R14,@R15
      F2  2       RET    TRUE

End of Listing
