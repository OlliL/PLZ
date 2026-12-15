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
      10  4       LDA    R13,G:28
      14  4       LDA    R12,G:28
      18  2       LDK    R11,#10
      1A  4       CPSIRB @R13,@R12,R11,NE
      1E  2       JR     EQ,+%3
      20  6       ST     G:4,#1
      26          LABEL  LABEL 15
      26  4       LD     R2,L:65518(R14)
      2A  6       LDM    R8,L:65524(R14),#5
      30  2       LD     R15,R14
      32  2       POP    R14,@R15
      34  2       RET    TRUE

End of Listing
