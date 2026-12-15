U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#12
       6  8       LDM    L:65524(R13),R8,#5
       E  2       DEC    R15,#4
      10  4       LDA    RR10,|L:8|(R13)
      14  6       LDA    RR8,G:0
      1A  2       LDK    R7,#10
      1C  4       LDIRB  @RR8,@RR10,R7
      20  4       LDL    RR10,|L:12|(R13)
      24  6       STL    G:0,RR10
      2A  4       LD     R9,|L:10|(R13)
      2E  6       ST     G:0,R9
      34  4       LDL    RR6,|L:8|(R13)
      38  6       STL    L:65520(R13),RR6
      3E  4       LD     R8,|L:20|(R13)
      42  6       ST     L:65520(R13),R8
      48  6       LDL    RR2,L:65520(R13)
      4E  8       LDM    R8,L:65524(R13),#5
      56  2       LDL    RR14,RR12
      58  2       POPL   RR12,@RR14
      5A  2       RET    TRUE

Procedure 1

      5C  2       PUSHL  @RR14,RR12
      5E  2       LDL    RR12,RR14
      60  4       SUB    R15,#72
      64  8       LDM    L:65524(R13),R8,#5
      6C  4       SUB    R15,#26
      70  6       LDA    RR10,G:0
      76  2       LDK    R9,#10
      78  2       LDL    RR6,RR14
      7A  4       LDIRB  @RR6,@RR10,R9
      7E  6       LDA    RR10,G:20
      84  4       LD     R9,#16
      88  2       LDL    RR6,RR14
      8A  2       INC    R7,#10
      8C  4       LDIRB  @RR6,@RR10,R9
      90  6       CALL   P:0
      96  4       ADD    R15,#26
      9A  6       STL    L:65464(R13),RR2
      A0  6       LDA    RR10,G:10
      A6  6       LDA    RR8,G:0
      AC  2       LDK    R7,#10
      AE  4       LDIRB  @RR8,@RR10,R7
      B2  6       STL    G:14,RR2
      B8  8       STB    G:20,#1
      C0  8       ST     G:22,#2
      C8  6       LDB    RH7,G:20
      CE  6       STB    G:24,RH7
      D4  2       XOR    R10,R10
      D6  2       LDK    R11,#3
      D8  6       STL    G:26,RR10
      DE  6       LD     R9,G:204
      E4  6       LDB    RL7,G:31(R9)
      EA  6       STB    G:30,RL7
      F0  8       ST     G:34,#16
      F8  4       MULT   RR8,#56
      FC  6       ST     G:36+22(R9),R2
     102  6       LDA    RR10,G:92
     108  6       LDA    RR8,L:65468(R13)
     10E  4       LD     R7,#56
     112  4       LDIRB  @RR8,@RR10,R7
     116  6       LD     R11,G:204
     11C  4       MULT   RR10,#56
     120  6       LDA    RR10,G:36+40(R11)
     126  6       LDA    RR8,L:65508(R13)
     12C  4       LD     R7,#16
     130  4       LDIRB  @RR10,@RR8,R7
     134  6       LD     R11,G:204
     13A  4       MULT   RR10,#10
     13E  2       ADD    R11,R13
     140  6       LDB    RH7,G:54
     146  6       STB    L:65468+8(R11),RH7
     14C  8       STB    L:65521(R13),#9
     154  8       LDM    R8,L:65524(R13),#5
     15C  2       LDL    RR14,RR12
     15E  2       POPL   RR12,@RR14
     160  2       RET    TRUE

End of Listing
