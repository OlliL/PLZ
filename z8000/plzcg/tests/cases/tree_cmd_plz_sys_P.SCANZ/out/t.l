U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  4       LDB    RH7,E:1
       C  2       DECB   RH7,#1
       E  4       STB    E:0,RH7
      12  4       LDB    RL7,L:65523(R14)
      16  4       CALL   E:2
      1A  2       LD     R15,R14
      1C  2       POP    R14,@R15
      1E  2       RET    TRUE

Procedure 1

      20  2       PUSH   @R15,R14
      22  2       LD     R14,R15
      24  2       DEC    R15,#12
      26  4       CALL   E:3
      2A  4       LDB    RL7,E:5
      2E  2       XORB   RH7,RH7
      30  4       LDB    RH7,E:4(R7)
      34  4       LDA    R13,G:50
      38  2       LDK    R12,#6
      3A  4       CPIRB  RH7,@R13,R12,EQ
      3E  4       SLA    R12,#1
      42  4       LD     R13,G:56(R12)
      46  2       JP     TRUE,@R13
      48          LABEL  LABEL 25
      48  4       LDB    RL7,#1
      4C  4       CALL   P:0
      50  2       JR     TRUE,+%0
      52          LABEL  LABEL 29
      52          LABEL  LABEL 45
      52  2       LD     R15,R14
      54  2       POP    R14,@R15
      56  2       RET    TRUE

Procedure 2

      58  2       PUSH   @R15,R14
      5A  2       LD     R14,R15
      5C  4       SUB    R15,#18
      60  6       LDM    L:65524(R14),R8,#5
      66  4       CALL   E:3
      6A  6       STB    E:6,#2
      70  4       LDB    RL7,E:5
      74  4       SUBB   RL7,#48
      78  2       XORB   RH7,RH7
      7A  4       ST     E:7,R7
      7E          LABEL  LABEL 61
      7E  4       CALL   E:8
      82  4       LDB    RL7,E:5
      86  2       XORB   RH7,RH7
      88  6       CPB    E:4(R7),#8
      8E  2       JR     NE,+%3A
      90  6       CP     E:7,#6553
      96  2       JR     ULE,+%10
      98  6       CPB    E:9,#0
      9E  2       JR     NE,+%5
      A0  4       LDB    RL7,#240
      A4  4       CALL   P:0
      A8  2       JR     TRUE,+%4
      AA          LABEL  LABEL 90
      AA  4       LDB    RL7,#10
      AE  4       CALL   P:0
      B2          LABEL  LABEL 92
      B2  6       ST     E:7,#0
      B8          LABEL  LABEL 94
      B8  4       LD     R13,E:7
      BC  4       MULT   RR12,#10
      C0  4       ST     L:65520(R14),R13
      C4  4       LDB    RL7,E:5
      C8  4       SUBB   RL7,#48
      CC  2       XORB   RH7,RH7
      CE  4       ST     L:65518(R14),R7
      D2  4       LD     R12,#65535
      D6  2       SUB    R12,R7
      D8  2       CP     R12,R13
      DA  2       JR     UGE,+%D
      DC  6       CPB    E:9,#0
      E2  2       JR     NE,+%5
      E4  4       LDB    RL7,#240
      E8  4       CALL   P:0
      EC  2       JR     TRUE,+%4
      EE          LABEL  LABEL 130
      EE  4       LDB    RL7,#10
      F2  4       CALL   P:0
      F6          LABEL  LABEL 132
      F6  4       LD     R13,L:65520(R14)
      FA  4       ADD    R13,L:65518(R14)
      FE  4       ST     E:7,R13
     102  2       JR     TRUE,-%43
     104          LABEL  LABEL 139
     104  4       CALL   P:32
     108  6       LDM    R8,L:65524(R14),#5
     10E  2       LD     R15,R14
     110  2       POP    R14,@R15
     112  2       RET    TRUE

Procedure 3

     114  2       PUSH   @R15,R14
     116  2       LD     R14,R15
     118  2       DEC    R15,#12
     11A  2       DEC    R15,#4
     11C  4       CALL   E:3
     120  6       STB    L:65523(R14),#0
     126  4       LDB    RL7,E:5
     12A  2       XORB   RH7,RH7
     12C  6       CPB    E:4(R7),#8
     132  2       JR     NE,+%5
     134  4       SUBB   RL7,#48
     138  4       STB    L:65521(R14),RL7
     13C  2       JR     TRUE,+%11
     13E          LABEL  LABEL 165
     13E  4       LDB    RL7,E:5
     142  2       XORB   RH7,RH7
     144  6       CPB    E:4(R7),#6
     14A  2       JR     NE,+%7
     14C  4       ANDB   RL7,#79
     150  4       SUBB   RL7,#55
     154  4       STB    L:65521(R14),RL7
     158  2       JR     TRUE,+%3
     15A          LABEL  LABEL 187
     15A  6       STB    L:65523(R14),#1
     160          LABEL  LABEL 190
     160  4       LDB    RL2,L:65521(R14)
     164  4       LDB    RH2,L:65523(R14)
     168  2       LD     R15,R14
     16A  2       POP    R14,@R15
     16C  2       RET    TRUE

Procedure 4

     16E  2       PUSH   @R15,R14
     170  2       LD     R14,R15
     172  2       DEC    R15,#14
     174  6       LDM    L:65524(R14),R8,#5
     17A  4       CALL   E:3
     17E  6       STB    E:6,#2
     184  4       CALL   E:8
     188  4       CALL   P:276
     18C  4       STB    L:65522(R14),RL2
     190  4       STB    L:65523(R14),RH2
     194  4       CPB    RH2,#1
     198  2       JR     NE,+%5
     19A  4       LDB    RL7,#13
     19E  4       CALL   P:0
     1A2  2       JR     TRUE,+%2F
     1A4          LABEL  LABEL 214
     1A4  4       LDB    RL7,L:65522(R14)
     1A8  2       XORB   RH7,RH7
     1AA  4       ST     E:7,R7
     1AE          LABEL  LABEL 218
     1AE  4       CALL   E:8
     1B2  4       CALL   P:276
     1B6  4       STB    L:65522(R14),RL2
     1BA  4       STB    L:65523(R14),RH2
     1BE  4       CPB    RH2,#1
     1C2  2       JR     EQ,+%1F
     1C4  6       CP     E:7,#4095
     1CA  2       JR     ULE,+%10
     1CC  6       CPB    E:9,#0
     1D2  2       JR     NE,+%5
     1D4  4       LDB    RL7,#240
     1D8  4       CALL   P:0
     1DC  2       JR     TRUE,+%4
     1DE          LABEL  LABEL 248
     1DE  4       LDB    RL7,#16
     1E2  4       CALL   P:0
     1E6          LABEL  LABEL 250
     1E6  6       ST     E:7,#0
     1EC          LABEL  LABEL 252
     1EC  4       LD     R13,E:7
     1F0  4       SLL    R13,#4
     1F4  4       LDB    RL7,L:65522(R14)
     1F8  2       XORB   RH7,RH7
     1FA  2       ADD    R13,R7
     1FC  4       ST     E:7,R13
     200  2       JR     TRUE,-%2A
     202          LABEL  LABEL 264
     202  4       CALL   P:32
     206  6       LDM    R8,L:65524(R14),#5
     20C  2       LD     R15,R14
     20E  2       POP    R14,@R15
     210  2       RET    TRUE

Procedure 5

     212  2       PUSH   @R15,R14
     214  2       LD     R14,R15
     216  2       DEC    R15,#12
     218  2       DEC    R15,#2
     21A  4       LDB    RL7,E:10
     21E  2       XORB   RH7,RH7
     220  6       CPB    E:4(R7),#4
     226  2       JR     NE,+%B
     228  4       LDB    RL6,E:5
     22C  2       XORB   RH6,RH6
     22E  6       CPB    E:4(R6),#4
     234  2       JR     EQ,+%4
     236  6       STB    L:65523(R14),#1
     23C  2       JR     TRUE,+%3
     23E          LABEL  LABEL 291
     23E  6       STB    L:65523(R14),#0
     244          LABEL  LABEL 293
     244  4       LDB    RL2,L:65523(R14)
     248  2       LD     R15,R14
     24A  2       POP    R14,@R15
     24C  2       RET    TRUE

End of Listing
