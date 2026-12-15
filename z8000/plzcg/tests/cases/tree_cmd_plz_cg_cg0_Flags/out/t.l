U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  4       LDB    RH7,L:65523(R14)
      12  4       STB    G:48,RH7
      16  4       CPB    RH7,#1
      1A  2       JR     NE,+%28
      1C  6       STB    G:49,#7
      22  6       STB    G:50,#3
      28  6       STB    G:52,#4
      2E  6       STB    G:53,#2
      34  6       ST     G:54,#8
      3A  6       ST     G:56,#772
      40  6       ST     G:58,#774
      46  6       ST     G:60,#780
      4C  6       ST     G:62,#782
      52  6       STB    G:64,#12
      58  6       STB    G:65,#13
      5E  6       STB    G:66,#14
      64  6       STB    G:67,#15
      6A  2       JR     TRUE,+%27
      6C          LABEL  LABEL 58
      6C  6       STB    G:49,#3
      72  6       STB    G:50,#3
      78  6       STB    G:52,#2
      7E  6       STB    G:53,#2
      84  6       ST     G:54,#4
      8A  6       ST     G:56,#778
      90  6       ST     G:58,#778
      96  6       ST     G:60,#782
      9C  6       ST     G:62,#782
      A2  6       STB    G:64,#14
      A8  6       STB    G:65,#14
      AE  6       STB    G:66,#15
      B4  6       STB    G:67,#15
      BA          LABEL  LABEL 105
      BA  6       STB    G:79,#0
      C0  2       LDK    R13,#2
      C2  4       LDA    R12,G:348
      C6  2       LDK    R11,#3
      C8  4       CPIR   R13,@R12,R11,EQ
      CC  4       SLA    R11,#1
      D0  4       LD     R12,G:354(R11)
      D4  2       JP     TRUE,@R12
      D6          LABEL  LABEL 113
      D6  6       STB    G:51,#3
      DC  2       JR     TRUE,+%4
      DE          LABEL  LABEL 118
      DE  6       STB    G:51,#7
      E4  2       JR     TRUE,+%0
      E6          LABEL  LABEL 123
      E6          LABEL  LABEL 132
      E6  6       LDM    R8,L:65524(R14),#5
      EC  2       LD     R15,R14
      EE  2       POP    R14,@R15
      F0  2       RET    TRUE

End of Listing
