U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  4       LDB    RH7,G:8
       E  4       LDA    R13,G:50
      12  2       LDK    R12,#2
      14  4       CPIRB  RH7,@R13,R12,EQ
      18  4       SLA    R12,#1
      1C  4       LD     R13,G:52(R12)
      20  2       JP     TRUE,@R13
      22          LABEL  LABEL 10
      22  6       ST     G:4,#1
      28  2       JR     TRUE,+%0
      2A          LABEL  LABEL 15
      2A          LABEL  LABEL 19
      2A  4       LD     R2,L:65518(R14)
      2E  2       LD     R15,R14
      30  2       POP    R14,@R15
      32  2       RET    TRUE

End of Listing
