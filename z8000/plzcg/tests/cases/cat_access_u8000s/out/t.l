U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  4       SUB    R15,#28
       8  8       LDM    L:65524(R13),R8,#5
      10  2       PUSHL  @RR14,RR6
      12  6       LD     R11,G:6
      18  6       ST     G:130,R11
      1E  6       LD     R10,G:134
      24  4       SLA    R10,#1
      28  6       LD     R10,G:0(R10)
      2E  6       ST     G:130,R10
      34  6       LDB    RL7,G:136
      3A  2       XORB   RH7,RH7
      3C  4       SLA    R7,#1
      40  6       LD     R9,G:0(R7)
      46  6       ST     G:130,R9
      4C  6       LD     R10,G:134
      52  6       LDB    RH7,G:20(R10)
      58  6       STB    G:132,RH7
      5E  2       LD     R5,R10
      60  4       MULT   RR4,#10
      64  6       LD     R8,G:30+4(R5)
      6A  6       ST     G:130,R8
      70  2       LD     R5,R10
      72  4       MULT   RR4,#10
      76  4       SLA    R10,#1
      7A  2       ADD    R10,R5
      7C  6       LD     R10,G:30(R10)
      82  6       ST     G:130,R10
      88  6       LD     R9,G:72
      8E  6       ST     G:130,R9
      94  6       LDB    RL7,G:70
      9A  6       STB    G:132,RL7
      A0  6       LD     R10,G:134
      A6  4       SLA    R10,#3
      AA  6       LD     R10,G:78+2(R10)
      B0  6       ST     G:130,R10
      B6  6       LDL    RR4,G:118
      BC  4       LD     R8,RR4(2)
      C0  6       ST     G:130,R8
      C6  6       LDL    RR2,L:65504(R13)
      CC  4       LD     R10,RR2(2)
      D0  6       ST     G:130,R10
      D6  6       LDL    RR10,L:65504(R13)
      DC  4       LDL    RR10,RR10(4)
      E0  4       LD     R11,RR10(2)
      E4  6       ST     G:130,R11
      EA  6       LDL    RR10,G:122
      F0  2       LD     R8,@RR10
      F2  6       ST     G:130,R8
      F8  6       LDL    RR10,G:126
      FE  2       LDB    RH7,@RR10
     100  6       STB    G:132,RH7
     106  6       LD     R6,G:134
     10C  4       SLA    R6,#1
     110  6       LDA    RR0,G:0(R6)
     116  6       STL    G:122,RR0
     11C  6       LDL    RR10,G:126
     122  2       INC    R11,#1
     124  6       STL    G:126,RR10
     12A  6       LDL    RR10,G:122
     130  2       INC    R11,#2
     132  6       STL    G:122,RR10
     138  6       LDA    RR0,G:70
     13E  6       STL    G:118,RR0
     144  6       LD     R6,G:134
     14A  4       SLA    R6,#1
     14E  2       ADD    R6,R13
     150  6       LD     R6,L:65508(R6)
     156  6       ST     G:130,R6
     15C  6       LD     R8,L:65518(R13)
     162  6       ST     G:130,R8
     168  6       LD     R6,G:134
     16E  4       SLA    R6,#1
     172  6       ST     G:0(R6),R8
     178  6       LDL    RR10,G:118
     17E  6       LD     R9,G:130
     184  4       ST     RR10(2),R9
     188  8       LDM    R8,L:65524(R13),#5
     190  2       LDL    RR14,RR12
     192  2       POPL   RR12,@RR14
     194  2       RET    TRUE

End of Listing
