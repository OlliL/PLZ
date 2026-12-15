U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  4       SUB    R15,#26
       8  6       LDM    L:65524(R14),R8,#5
       E  2       PUSH   @R15,R7
      10  4       LD     R13,G:6
      14  4       ST     G:112,R13
      18  4       LD     R12,G:116
      1C  4       SLA    R12,#1
      20  4       LD     R12,G:0(R12)
      24  4       ST     G:112,R12
      28  4       LDB    RL7,G:118
      2C  2       XORB   RH7,RH7
      2E  4       SLA    R7,#1
      32  4       LD     R11,G:0(R7)
      36  4       ST     G:112,R11
      3A  4       LD     R12,G:116
      3E  4       LDB    RH7,G:20(R12)
      42  4       STB    G:114,RH7
      46  2       LD     R9,R12
      48  4       MULT   RR8,#10
      4C  4       LD     R10,G:30+4(R9)
      50  4       ST     G:112,R10
      54  2       LD     R9,R12
      56  4       MULT   RR8,#10
      5A  4       SLA    R12,#1
      5E  2       ADD    R12,R9
      60  4       LD     R12,G:30(R12)
      64  4       ST     G:112,R12
      68  4       LD     R11,G:72
      6C  4       ST     G:112,R11
      70  4       LDB    RL7,G:70
      74  4       STB    G:114,RL7
      78  4       LD     R9,G:116
      7C  4       MULT   RR8,#6
      80  4       LD     R12,G:76+2(R9)
      84  4       ST     G:112,R12
      88  4       LD     R10,G:106
      8C  4       LD     R9,R10(2)
      90  4       ST     G:112,R9
      94  4       LD     R12,L:65508(R14)
      98  4       LD     R8,R12(2)
      9C  4       ST     G:112,R8
      A0  4       LD     R9,L:65508(R14)
      A4  4       LD     R9,R9(4)
      A8  4       LD     R9,R9(2)
      AC  4       ST     G:112,R9
      B0  4       LD     R8,G:108
      B4  2       LD     R6,@R8
      B6  4       ST     G:112,R6
      BA  4       LD     R9,G:110
      BE  2       LDB    RH7,@R9
      C0  4       STB    G:114,RH7
      C4  4       LD     R5,G:116
      C8  4       SLA    R5,#1
      CC  4       LDA    R5,G:0(R5)
      D0  4       ST     G:108,R5
      D4  4       INC    G:110,#1
      D8  4       INC    G:108,#2
      DC  4       LDA    R9,G:70
      E0  4       ST     G:106,R9
      E4  4       LD     R10,G:116
      E8  4       SLA    R10,#1
      EC  2       ADD    R10,R14
      EE  4       LD     R10,L:65510(R10)
      F2  4       ST     G:112,R10
      F6  4       LD     R8,L:65520(R14)
      FA  4       ST     G:112,R8
      FE  4       LD     R10,G:116
     102  4       SLA    R10,#1
     106  4       ST     G:0(R10),R8
     10A  4       LD     R13,G:106
     10E  4       LD     R12,G:112
     112  4       ST     R13(2),R12
     116  6       LDM    R8,L:65524(R14),#5
     11C  2       LD     R15,R14
     11E  2       POP    R14,@R15
     120  2       RET    TRUE

End of Listing
