U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  4       SUB    R15,#24
       8  8       LDM    L:65524(R13),R8,#5
      10  6       LDA    RR6,G:38
      16  6       CALL   E:0
      1C  6       LD     R11,E:1
      22  2       INC    R11,#5
      24  6       ST     G:28,R11
      2A  6       LDB    RH7,G:2
      30  6       STB    G:30,RH7
      36  6       LDA    RR8,L:65518(R13)
      3C  6       LDA    RR4,L:65512(R13)
      42  2       LDK    R10,#6
      44  4       LDIRB  @RR4,@RR8,R10
      48  6       LDA    RR8,G:8
      4E  6       LDA    RR4,L:65512(R13)
      54  2       LDK    R10,#6
      56  4       LDIRB  @RR4,@RR8,R10
      5A  8       LDM    R8,L:65524(R13),#5
      62  2       LDL    RR14,RR12
      64  2       POPL   RR12,@RR14
      66  2       RET    TRUE

End of Listing
