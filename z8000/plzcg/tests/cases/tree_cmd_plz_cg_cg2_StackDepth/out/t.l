U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  6       CP     E:0,#0
      14  2       JR     EQ,+%30
      16  4       LD     R13,E:0
      1A  4       LDB    RH7,R13(4)
      1E  4       CPB    RH7,E:1
      22  2       JR     UGT,+%C
      24  4       LD     R12,E:0
      28  4       LD     R11,R12(2)
      2C  4       ST     E:0,R11
      30  6       STB    E:1,#0
      36  4       CP     R11,#0
      3A  2       JR     EQ,+%1D
      3C          LABEL  LABEL 27
      3C  4       LD     R13,E:0
      40  4       LDB    RL7,E:1
      44  2       XORB   RH7,RH7
      46  4       SLA    R7,#2
      4A  2       INC    R7,#6
      4C  4       LD     R12,R13(R7)
      50  4       CP     R12,L:65522(R14)
      54  2       JR     NE,+%10
      56  4       LDA    R7,E:2
      5A  4       LD     R6,L:65522(R14)
      5E  4       CALL   E:3
      62  4       LDB    RL7,#45
      66  2       XORB   RH7,RH7
      68  4       LDA    R6,E:2
      6C  2       XOR    R5,R5
      6E  4       CALL   E:4
      72  4       INCB   E:1,#1
      76          LABEL  LABEL 55
      76  6       LDM    R8,L:65524(R14),#5
      7C  2       LD     R15,R14
      7E  2       POP    R14,@R15
      80  2       RET    TRUE

Procedure 1

      82  2       PUSH   @R15,R14
      84  2       LD     R14,R15
      86  2       DEC    R15,#12
      88  6       LDM    L:65524(R14),R8,#5
      8E  4       LD     R13,E:5
      92  4       ST     E:0,R13
      96  6       STB    E:1,#0
      9C  6       LDM    R8,L:65524(R14),#5
      A2  2       LD     R15,R14
      A4  2       POP    R14,@R15
      A6  2       RET    TRUE

End of Listing
