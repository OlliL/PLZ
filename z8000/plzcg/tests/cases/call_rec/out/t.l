U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  2       DEC    R15,#2
      10  6       CP     L:65522(R14),#2
      16  2       JR     UGE,+%5
      18  4       LD     R13,L:65522(R14)
      1C  4       ST     L:65520(R14),R13
      20  2       JR     TRUE,+%13
      22          LABEL  LABEL 10
      22  4       LD     R13,L:65522(R14)
      26  2       DEC    R13,#2
      28  2       LD     R7,R13
      2A  4       CALL   P:0
      2E  2       PUSH   @R15,R2
      30  4       LD     R13,L:65522(R14)
      34  2       DEC    R13,#1
      36  2       LD     R7,R13
      38  4       CALL   P:0
      3C  2       PUSH   @R15,R2
      3E  2       POP    R13,@R15
      40  2       POP    R12,@R15
      42  2       ADD    R13,R12
      44  4       ST     L:65520(R14),R13
      48          LABEL  LABEL 23
      48  4       LD     R2,L:65520(R14)
      4C  6       LDM    R8,L:65524(R14),#5
      52  2       LD     R15,R14
      54  2       POP    R14,@R15
      56  2       RET    TRUE

Procedure 1

      58  2       PUSH   @R15,R14
      5A  2       LD     R14,R15
      5C  2       DEC    R15,#12
      5E  6       LDM    L:65524(R14),R8,#5
      64  2       PUSH   @R15,R6
      66  2       PUSH   @R15,R7
      68  2       DEC    R15,#2
      6A  6       CP     L:65520(R14),#0
      70  2       JR     NE,+%6
      72  4       LD     R13,L:65522(R14)
      76  2       INC    R13,#1
      78  4       ST     L:65518(R14),R13
      7C  2       JR     TRUE,+%21
      7E          LABEL  LABEL 37
      7E  6       CP     L:65522(R14),#0
      84  2       JR     NE,+%A
      86  4       LD     R13,L:65520(R14)
      8A  2       DEC    R13,#1
      8C  2       LD     R7,R13
      8E  2       LDK    R6,#1
      90  4       CALL   P:88
      94  4       ST     L:65518(R14),R2
      98  2       JR     TRUE,+%13
      9A          LABEL  LABEL 51
      9A  4       LD     R13,L:65522(R14)
      9E  2       DEC    R13,#1
      A0  2       LD     R6,R13
      A2  4       LD     R7,L:65520(R14)
      A6  4       CALL   P:88
      AA  2       PUSH   @R15,R2
      AC  4       LD     R13,L:65520(R14)
      B0  2       DEC    R13,#1
      B2  2       PUSH   @R15,R13
      B4  2       POP    R7,@R15
      B6  2       POP    R6,@R15
      B8  4       CALL   P:88
      BC  4       ST     L:65518(R14),R2
      C0          LABEL  LABEL 64
      C0  4       LD     R2,L:65518(R14)
      C4  6       LDM    R8,L:65524(R14),#5
      CA  2       LD     R15,R14
      CC  2       POP    R14,@R15
      CE  2       RET    TRUE

Procedure 2

      D0  2       PUSH   @R15,R14
      D2  2       LD     R14,R15
      D4  2       DEC    R15,#12
      D6  2       LD     R15,R14
      D8  2       POP    R14,@R15
      DA  2       RET    TRUE

Procedure 3

      DC  2       PUSH   @R15,R14
      DE  2       LD     R14,R15
      E0  2       DEC    R15,#12
      E2  2       LD     R15,R14
      E4  2       POP    R14,@R15
      E6  2       RET    TRUE

Procedure 4

      E8  2       PUSH   @R15,R14
      EA  2       LD     R14,R15
      EC  2       DEC    R15,#12
      EE  4       CALL   P:208
      F2  2       LD     R15,R14
      F4  2       POP    R14,@R15
      F6  2       RET    TRUE

End of Listing
