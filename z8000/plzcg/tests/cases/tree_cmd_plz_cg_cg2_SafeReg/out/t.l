U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  4       SUB    R15,#18
       8  6       LDM    L:65524(R14),R8,#5
       E  2       PUSH   @R15,R7
      10  4       LDA    R13,E:0
      14  4       ST     L:65518(R14),R13
      18  4       LD     R7,L:65518(R14)
      1C  4       LD     R6,#514
      20  4       CALL   E:1
      24  4       LDB    RL7,#5
      28  2       XORB   RH7,RH7
      2A  4       CALL   E:2
      2E  4       ST     L:65520(R14),R2
      32  2       LDK    R13,#12
      34  2       NEG    R13
      36  2       LD     R5,R13
      38  4       LD     R7,L:65520(R14)
      3C  4       LDB    RL6,#4
      40  4       CALL   E:3
      44  4       LD     R7,L:65520(R14)
      48  4       LD     R6,E:4
      4C  4       CALL   E:5
      50  4       LDA    R13,E:6
      54  4       ST     L:65522(R14),R13
      58  4       LD     R7,L:65522(R14)
      5C  2       LDK    R6,#5
      5E  4       CALL   E:7
      62  6       CPB    L:65517(R14),#0
      68  2       JR     NE,+%D
      6A  4       LDB    RL7,#19
      6E  2       XORB   RH7,RH7
      70  4       LD     R6,L:65518(R14)
      74  4       LD     R5,L:65520(R14)
      78  4       LD     R4,L:65522(R14)
      7C  2       XOR    R3,R3
      7E  4       CALL   E:8
      82  2       JR     TRUE,+%C
      84          LABEL  LABEL 55
      84  4       LDB    RL7,#51
      88  2       XORB   RH7,RH7
      8A  4       LD     R6,L:65520(R14)
      8E  4       LD     R5,L:65518(R14)
      92  4       LD     R4,L:65522(R14)
      96  2       XOR    R3,R3
      98  4       CALL   E:8
      9C          LABEL  LABEL 64
      9C  4       LD     R7,L:65520(R14)
      A0  4       CALL   E:9
      A4  6       LDM    R8,L:65524(R14),#5
      AA  2       LD     R15,R14
      AC  2       POP    R14,@R15
      AE  2       RET    TRUE

End of Listing
