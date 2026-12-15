U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       DEC    R15,#4
       E  4       LDA    R13,L:4(R14)
      12  4       LDA    R12,G:0
      16  2       LDK    R11,#10
      18  4       LDIRB  @R12,@R13,R11
      1C  4       LDL    RR12,L:8(R14)
      20  4       STL    G:0,RR12
      24  4       LD     R11,L:6(R14)
      28  4       ST     G:0,R11
      2C  4       LDL    RR8,L:4(R14)
      30  4       STL    L:65520(R14),RR8
      34  4       LD     R10,L:16(R14)
      38  4       ST     L:65520(R14),R10
      3C  4       LDL    RR2,L:65520(R14)
      40  6       LDM    R8,L:65524(R14),#5
      46  2       LD     R15,R14
      48  2       POP    R14,@R15
      4A  2       RET    TRUE

Procedure 1

      4C  2       PUSH   @R15,R14
      4E  2       LD     R14,R15
      50  4       SUB    R15,#72
      54  6       LDM    L:65524(R14),R8,#5
      5A  4       SUB    R15,#26
      5E  4       LDA    R13,G:0
      62  2       LDK    R12,#10
      64  2       LD     R11,R15
      66  4       LDIRB  @R11,@R13,R12
      6A  4       LDA    R13,G:20
      6E  4       LD     R12,#16
      72  2       LD     R11,R15
      74  2       INC    R11,#10
      76  4       LDIRB  @R11,@R13,R12
      7A  4       CALL   P:0
      7E  4       ADD    R15,#26
      82  4       STL    L:65464(R14),RR2
      86  4       LDA    R13,G:10
      8A  4       LDA    R12,G:0
      8E  2       LDK    R11,#10
      90  4       LDIRB  @R12,@R13,R11
      94  4       STL    G:14,RR2
      98  6       STB    G:20,#1
      9E  6       ST     G:22,#2
      A4  4       LDB    RH7,G:20
      A8  4       STB    G:24,RH7
      AC  2       XOR    R12,R12
      AE  2       LDK    R13,#3
      B0  4       STL    G:26,RR12
      B4  4       LD     R11,G:204
      B8  4       LDB    RL7,G:31(R11)
      BC  4       STB    G:30,RL7
      C0  6       ST     G:34,#16
      C6  4       MULT   RR10,#56
      CA  4       ST     G:36+22(R11),R2
      CE  4       LDA    R13,G:92
      D2  4       LDA    R12,L:65468(R14)
      D6  4       LD     R11,#56
      DA  4       LDIRB  @R12,@R13,R11
      DE  4       LD     R13,G:204
      E2  4       MULT   RR12,#56
      E6  4       LDA    R13,G:36+40(R13)
      EA  4       LDA    R12,L:65508(R14)
      EE  4       LD     R11,#16
      F2  4       LDIRB  @R13,@R12,R11
      F6  4       LD     R13,G:204
      FA  4       MULT   RR12,#10
      FE  2       ADD    R13,R14
     100  4       LDB    RH7,G:54
     104  4       STB    L:65468+8(R13),RH7
     108  6       STB    L:65521(R14),#9
     10E  6       LDM    R8,L:65524(R14),#5
     114  2       LD     R15,R14
     116  2       POP    R14,@R15
     118  2       RET    TRUE

End of Listing
