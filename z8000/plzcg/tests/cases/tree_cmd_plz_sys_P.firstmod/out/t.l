U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       LD     R15,R14
       8  2       POP    R14,@R15
       A  2       RET    TRUE

Procedure 1

       C  2       PUSH   @R15,R14
       E  2       LD     R14,R15
      10  2       DEC    R15,#12
      12  6       LDM    L:65524(R14),R8,#5
      18  4       LDA    R13,G:54
      1C  4       ST     E:0,R13
      20  4       LD     R12,#24000
      24  4       SRL    R12,#1
      28  4       SLA    R12,#1
      2C  4       LDA    R12,G:54(R12)
      30  4       ST     E:1,R12
      34  6       LDM    R8,L:65524(R14),#5
      3A  2       LD     R15,R14
      3C  2       POP    R14,@R15
      3E  2       RET    TRUE

End of Listing
