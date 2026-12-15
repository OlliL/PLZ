U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       LDB    RL1,RH7
       8  2       PUSH   @R15,R1
       A  2       PUSH   @R15,R7
       C  2       DEC    R15,#2
       E  4       LDB    RH7,L:65521(R14)
      12  4       CPB    RH7,L:65523(R14)
      16  2       JR     ULE,+%3
      18  4       STB    L:65519(R14),RH7
      1C  2       JR     TRUE,+%4
      1E          LABEL  LABEL 10
      1E  4       LDB    RH7,L:65523(R14)
      22  4       STB    L:65519(R14),RH7
      26          LABEL  LABEL 13
      26  4       LDB    RL2,L:65519(R14)
      2A  2       LD     R15,R14
      2C  2       POP    R14,@R15
      2E  2       RET    TRUE

Procedure 1

      30  2       PUSH   @R15,R14
      32  2       LD     R14,R15
      34  2       DEC    R15,#12
      36  2       PUSH   @R15,R7
      38  2       DEC    R15,#2
      3A  4       LDB    RH7,L:65523(R14)
      3E  4       LDA    R13,G:48
      42  2       LDK    R12,#4
      44  4       CPIRB  RH7,@R13,R12,EQ
      48  4       SLA    R12,#1
      4C  4       LD     R13,G:52(R12)
      50  2       JP     TRUE,@R13
      52          LABEL  LABEL 21
      52  6       STB    L:65521(R14),#3
      58  2       JR     TRUE,+%C
      5A          LABEL  LABEL 26
      5A  6       STB    L:65521(R14),#7
      60  2       JR     TRUE,+%8
      62          LABEL  LABEL 31
      62  6       STB    L:65521(R14),#15
      68  2       JR     TRUE,+%4
      6A          LABEL  LABEL 36
      6A  4       LDB    RL7,#170
      6E  4       CALL   E:0
      72          LABEL  LABEL 51
      72  4       LDB    RL2,L:65521(R14)
      76  2       LD     R15,R14
      78  2       POP    R14,@R15
      7A  2       RET    TRUE

End of Listing
