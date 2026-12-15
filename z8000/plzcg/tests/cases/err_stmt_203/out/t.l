U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  2       DEC    R15,#2
      10  4       LD     R13,G:2
      14  4       LDA    R12,G:50
      18  2       LDK    R11,#4
      1A  4       CPIR   R13,@R12,R11,EQ
      1E  4       SLA    R11,#1
      22  4       LD     R12,G:58(R11)
      26  2       JP     TRUE,@R12
      28          LABEL  LABEL 8
      28  6       ST     G:4,#1
      2E  2       JR     TRUE,+%4
      30          LABEL  LABEL 13
      30  6       ST     G:4,#2
      36  2       JR     TRUE,+%0
      38          LABEL  LABEL 18
      38          LABEL  LABEL 31
      38  4       LD     R2,L:65518(R14)
      3C  6       LDM    R8,L:65524(R14),#5
      42  2       LD     R15,R14
      44  2       POP    R14,@R15
      46  2       RET    TRUE

End of Listing
