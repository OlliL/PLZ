U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  6       CP     E:0,#0
      12  2       JR     NE,+%7
      14  6       ST     E:1,#0
      1A  6       STB    E:2,#0
      20  2       JR     TRUE,+%3B
      22          LABEL  LABEL 13
      22  4       CALL   E:3
      26  4       STB    L:65522(R14),RL2
      2A  4       CALL   E:3
      2E  4       STB    E:2,RL2
      32  4       CALL   E:3
      36  4       STB    L:65522(R14),RL2
      3A  4       LDB    RL7,E:2
      3E  2       XORB   RH7,RH7
      40  4       SLL    R7,#2
      44  2       LD     R7,R7
      46  4       LDB    RL6,#7
      4A  4       CALL   E:4
      4E  4       ST     E:1,R2
      52  6       STB    L:65523(R14),#0
      58          LABEL  LABEL 42
      58  4       LDB    RH7,L:65523(R14)
      5C  4       CPB    RH7,E:2
      60  2       JR     UGE,+%1B
      62  4       CALL   E:5
      66  2       PUSH   @R15,R2
      68  4       LDB    RL7,L:65523(R14)
      6C  2       XORB   RH7,RH7
      6E  4       SLA    R7,#2
      72  4       LD     R13,E:1
      76  2       ADD    R13,R7
      78  2       POP    @R13,@R15
      7A  4       LDB    RL7,L:65523(R14)
      7E  2       XORB   RH7,RH7
      80  4       SLA    R7,#2
      84  4       LD     R13,E:1
      88  2       ADD    R13,R7
      8A  4       LD     R12,#65535
      8E  4       ST     R13(2),R12
      92  4       INCB   L:65523(R14),#1
      96  2       JR     TRUE,-%20
      98          LABEL  LABEL 70
      98  6       LDM    R8,L:65524(R14),#5
      9E  2       LD     R15,R14
      A0  2       POP    R14,@R15
      A2  2       RET    TRUE

End of Listing
