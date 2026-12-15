U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  6       CP     G:54,#0
      14  2       JR     EQ,+%2B
      16  4       LD     R13,G:54
      1A  4       LDB    RH7,R13(4)
      1E  4       CPB    RH7,G:56
      22  2       JR     UGT,+%C
      24  4       LD     R12,G:54
      28  4       LD     R11,R12(2)
      2C  4       ST     G:54,R11
      30  6       STB    G:56,#0
      36  4       CP     R11,#0
      3A  2       JR     EQ,+%18
      3C          LABEL  LABEL 27
      3C  4       LD     R7,L:65522(R14)
      40  2       XORB   RH7,RH7
      42  4       SLL    R7,#8
      46  4       LD     R13,L:65522(R14)
      4A  4       SRL    R13,#8
      4E  2       ADD    R7,R13
      50  4       ST     L:65522(R14),R7
      54  4       LD     R13,G:54
      58  4       LDB    RL6,G:56
      5C  2       XORB   RH6,RH6
      5E  4       SLA    R6,#2
      62  2       INC    R6,#6
      64  4       ST     R13(R6),R7
      68  4       INCB   G:56,#1
      6C          LABEL  LABEL 58
      6C  6       LDM    R8,L:65524(R14),#5
      72  2       LD     R15,R14
      74  2       POP    R14,@R15
      76  2       RET    TRUE

Procedure 1

      78  2       PUSH   @R15,R14
      7A  2       LD     R14,R15
      7C  2       DEC    R15,#12
      7E  2       PUSH   @R15,R6
      80  2       PUSH   @R15,R7
      82          LABEL  LABEL 61
      82  6       CP     L:65520(R14),#0
      88  2       JR     EQ,+%1D
      8A  4       LD     R7,L:65520(R14)
      8E  4       CALL   E:0
      92  4       CPB    RL2,#45
      96  2       JR     NE,+%4
      98  4       LD     R7,L:65522(R14)
      9C  4       CALL   P:0
      A0          LABEL  LABEL 75
      A0  4       LD     R7,L:65520(R14)
      A4  4       CALL   E:1
      A8  2       PUSH   @R15,R2
      AA  2       POP    R7,@R15
      AC  2       XORB   RH7,RH7
      AE  4       ADD    R7,L:65522(R14)
      B2  4       ST     L:65522(R14),R7
      B6  4       LD     R7,L:65520(R14)
      BA  4       CALL   E:2
      BE  4       ST     L:65520(R14),R2
      C2  2       JR     TRUE,-%21
      C4          LABEL  LABEL 91
      C4  2       LD     R15,R14
      C6  2       POP    R14,@R15
      C8  2       RET    TRUE

End of Listing
