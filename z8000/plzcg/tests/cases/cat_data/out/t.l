U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  4       SUB    R15,#24
       8  6       LDM    L:65524(R14),R8,#5
       E  4       LDA    R7,G:36
      12  4       CALL   E:0
      16  4       LD     R13,E:1
      1A  2       INC    R13,#5
      1C  4       ST     G:26,R13
      20  4       LDB    RH7,G:2
      24  4       STB    G:28,RH7
      28  4       LDA    R12,L:65518(R14)
      2C  4       LDA    R11,L:65512(R14)
      30  2       LDK    R10,#6
      32  4       LDIRB  @R11,@R12,R10
      36  4       LDA    R12,G:8
      3A  4       LDA    R11,L:65512(R14)
      3E  2       LDK    R10,#6
      40  4       LDIRB  @R11,@R12,R10
      44  6       LDM    R8,L:65524(R14),#5
      4A  2       LD     R15,R14
      4C  2       POP    R14,@R15
      4E  2       RET    TRUE

End of Listing
