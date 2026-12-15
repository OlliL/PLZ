U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  6       STB    L:65519(R14),#0
      10  4       LD     R7,L:65520(R14)
      14  4       CALL   E:0
      18  4       STB    L:65522(R14),RL2
      1C  4       LDA    R13,G:6
      20  2       LDK    R12,#4
      22  4       CPIRB  RL2,@R13,R12,EQ
      26  4       SLA    R12,#1
      2A  4       LD     R13,G:10(R12)
      2E  2       JP     TRUE,@R13
      30          LABEL  LABEL 15
      30  6       STB    L:65519(R14),#255
      36  2       JR     TRUE,+%0
      38          LABEL  LABEL 22
      38          LABEL  LABEL 32
      38  4       LDB    RL2,L:65519(R14)
      3C  2       LD     R15,R14
      3E  2       POP    R14,@R15
      40  2       RET    TRUE

Procedure 1

      42  2       PUSH   @R15,R14
      44  2       LD     R14,R15
      46  2       DEC    R15,#12
      48  6       LDM    L:65524(R14),R8,#5
      4E  2       PUSH   @R15,R6
      50  2       PUSH   @R15,R7
      52  2       DEC    R15,#2
      54  4       LD     R13,L:65520(R14)
      58  4       ST     L:65518(R14),R13
      5C  4       AND    R13,#1
      60  4       CP     R13,#0
      64  2       JR     EQ,+%9
      66  4       LD     R7,L:65522(R14)
      6A  4       CALL   P:0
      6E  4       CPB    RL2,#0
      72  2       JR     EQ,+%2
      74  4       INC    L:65518(R14),#1
      78          LABEL  LABEL 53
      78  4       LD     R2,L:65518(R14)
      7C  6       LDM    R8,L:65524(R14),#5
      82  2       LD     R15,R14
      84  2       POP    R14,@R15
      86  2       RET    TRUE

Procedure 2

      88  2       PUSH   @R15,R14
      8A  2       LD     R14,R15
      8C  2       DEC    R15,#16
      8E  6       LDM    L:65524(R14),R8,#5
      94  2       PUSH   @R15,R7
      96  2       LDK    R13,#6
      98  2       DEC    R13,#2
      9A  2       LD     R5,R13
      9C  4       LDB    RL7,L:65519(R14)
      A0  4       LDA    R6,G:0
      A4  4       CALL   E:1
      A8  4       ST     L:65520(R14),R2
      AC  4       STB    L:65522(R14),RL3
      B0  6       LDM    R8,L:65524(R14),#5
      B6  2       LD     R15,R14
      B8  2       POP    R14,@R15
      BA  2       RET    TRUE

End of Listing
