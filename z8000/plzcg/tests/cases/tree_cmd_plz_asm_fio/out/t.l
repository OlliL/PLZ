U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       DEC    R15,#2
       8  4       LDB    RH7,G:0
       C  4       STB    L:65523(R14),RH7
      10  4       LDB    RL2,L:65523(R14)
      14  2       LD     R15,R14
      16  2       POP    R14,@R15
      18  2       RET    TRUE

Procedure 1

      1A  2       PUSH   @R15,R14
      1C  2       LD     R14,R15
      1E  2       DEC    R15,#12
      20  2       LDB    RL1,RH7
      22  2       PUSH   @R15,R1
      24  2       PUSH   @R15,R7
      26  4       LDB    RL7,L:65521(R14)
      2A  4       LDA    R6,L:65523(R14)
      2E  2       LDK    R5,#1
      30  4       CALL   E:0
      34  4       ST     G:2,R2
      38  4       STB    G:0,RL3
      3C  2       LD     R15,R14
      3E  2       POP    R14,@R15
      40  2       RET    TRUE

Procedure 2

      42  2       PUSH   @R15,R14
      44  2       LD     R14,R15
      46  2       DEC    R15,#12
      48  2       PUSH   @R15,R5
      4A  2       PUSH   @R15,R6
      4C  2       PUSH   @R15,R7
      4E  4       LDB    RL7,L:65519(R14)
      52  4       LD     R6,L:65520(R14)
      56  4       LD     R5,L:65522(R14)
      5A  4       CALL   E:0
      5E  4       ST     G:2,R2
      62  4       STB    G:0,RL3
      66  2       LD     R15,R14
      68  2       POP    R14,@R15
      6A  2       RET    TRUE

Procedure 3

      6C  2       PUSH   @R15,R14
      6E  2       LD     R14,R15
      70  2       DEC    R15,#14
      72  2       PUSH   @R15,R5
      74  2       PUSH   @R15,R6
      76  2       PUSH   @R15,R7
      78  6       CPB    G:4,#0
      7E  2       JR     NE,+%F
      80  4       LDB    RL7,L:65521(R14)
      84  2       XORB   RH7,RH7
      86  2       LD     R5,R7
      88  4       LDB    RL7,L:65517(R14)
      8C  4       LD     R6,L:65518(R14)
      90  4       CALL   E:0
      94  4       ST     G:2,R2
      98  4       STB    G:0,RL3
      9C  2       JR     TRUE,+%39
      9E          LABEL  LABEL 53
      9E  4       LDB    RH7,L:65521(R14)
      A2  4       CPB    RH7,G:4
      A6  2       JR     ULE,+%F
      A8  4       LDB    RL6,G:4
      AC  2       XORB   RH6,RH6
      AE  2       LD     R5,R6
      B0  4       LDB    RL7,L:65517(R14)
      B4  4       LDA    R6,G:5
      B8  4       CALL   E:0
      BC  4       ST     G:2,R2
      C0  4       STB    G:0,RL3
      C4  2       JR     TRUE,+%25
      C6          LABEL  LABEL 73
      C6  4       LDB    RH7,G:4
      CA  4       STB    L:65522(R14),RH7
      CE          LABEL  LABEL 77
      CE  4       LDB    RH7,L:65522(R14)
      D2  4       CPB    RH7,L:65521(R14)
      D6  2       JR     ULE,+%E
      D8  4       LDB    RL7,L:65517(R14)
      DC  4       LDA    R6,G:23
      E0  2       LDK    R5,#1
      E2  4       CALL   E:0
      E6  4       ST     G:2,R2
      EA  4       STB    G:0,RL3
      EE  4       DECB   L:65522(R14),#1
      F2  2       JR     TRUE,-%13
      F4          LABEL  LABEL 96
      F4  4       LDB    RL7,L:65521(R14)
      F8  2       XORB   RH7,RH7
      FA  2       LD     R5,R7
      FC  4       LDB    RL7,L:65517(R14)
     100  4       LD     R6,L:65518(R14)
     104  4       CALL   E:0
     108  4       ST     G:2,R2
     10C  4       STB    G:0,RL3
     110          LABEL  LABEL 107
     110  2       LD     R15,R14
     112  2       POP    R14,@R15
     114  2       RET    TRUE

Procedure 4

     116  2       PUSH   @R15,R14
     118  2       LD     R14,R15
     11A  2       DEC    R15,#16
     11C  6       LDM    L:65524(R14),R8,#5
     122  2       PUSH   @R15,R6
     124  2       PUSH   @R15,R7
     126  2       DEC    R15,#4
     128  6       STB    L:65515(R14),#0
     12E  4       LDA    R13,G:42
     132  4       ST     L:65512(R14),R13
     136  4       LDB    RL7,L:65519(R14)
     13A  2       XORB   RH7,RH7
     13C  4       ST     L:65522(R14),R7
     140  4       CP     R7,#1
     144  2       JR     ULE,+%3B
     146          LABEL  LABEL 125
     146  4       LD     R7,L:65516(R14)
     14A  2       XOR    R6,R6
     14C  4       LD     R13,L:65522(R14)
     150  2       TEST   R13
     152  2       JR     MI,#2
     154  2       DIV    RR6,R13
     156  2       JR     TRUE,#4
     158  2       CP     R7,R13
     15A  2       JR     ULT,#1
     15C  2       SUB    R7,R13
     15E  2       LD     R6,R7
     160  4       STB    L:65520(R14),RL6
     164  4       CPB    RL6,#10
     168  2       JR     ULT,+%7
     16A  4       LDB    RH7,L:65520(R14)
     16E  4       ADDB   RH7,#55
     172  4       STB    L:65520(R14),RH7
     176  2       JR     TRUE,+%6
     178          LABEL  LABEL 144
     178  4       LDB    RH7,L:65520(R14)
     17C  4       ADDB   RH7,#48
     180  4       STB    L:65520(R14),RH7
     184          LABEL  LABEL 149
     184  4       LD     R13,L:65512(R14)
     188  4       LDB    RH7,L:65520(R14)
     18C  2       STB    @R13,RH7
     18E  4       INCB   L:65515(R14),#1
     192  4       LD     R13,L:65516(R14)
     196  2       XOR    R12,R12
     198  4       LD     R11,L:65522(R14)
     19C  2       TEST   R11
     19E  2       JR     MI,#2
     1A0  2       DIV    RR12,R11
     1A2  2       JR     TRUE,#4
     1A4  2       CP     R13,R11
     1A6  2       JR     ULT,#1
     1A8  2       INC    R12,#1
     1AA  2       LD     R13,R12
     1AC  4       ST     L:65516(R14),R13
     1B0  4       CP     R13,#0
     1B4  2       JR     EQ,+%3
     1B6  4       DEC    L:65512(R14),#1
     1BA  2       JR     TRUE,-%3B
     1BC          LABEL  LABEL 168
     1BC  4       LD     R2,L:65512(R14)
     1C0  4       LDB    RL3,L:65515(R14)
     1C4  6       LDM    R8,L:65524(R14),#5
     1CA  2       LD     R15,R14
     1CC  2       POP    R14,@R15
     1CE  2       RET    TRUE

Procedure 5

     1D0  2       PUSH   @R15,R14
     1D2  2       LD     R14,R15
     1D4  4       SUB    R15,#18
     1D8  6       LDM    L:65524(R14),R8,#5
     1DE  2       PUSH   @R15,R6
     1E0  2       PUSH   @R15,R7
     1E2  4       LD     R13,L:65516(R14)
     1E6  2       BIT    R13,#15
     1E8  2       JR     EQ,#1
     1EA  2       NEG    R13
     1EC  4       ST     L:65520(R14),R13
     1F0  4       LD     R7,L:65520(R14)
     1F4  4       LDB    RL6,#10
     1F8  4       CALL   P:278
     1FC  4       ST     L:65518(R14),R2
     200  4       STB    L:65522(R14),RL3
     204  6       CP     L:65516(R14),#0
     20A  2       JR     GE,+%8
     20C  4       DEC    L:65518(R14),#1
     210  4       LD     R13,L:65518(R14)
     214  4       STB    @R13,#45
     218  4       INCB   L:65522(R14),#1
     21C          LABEL  LABEL 197
     21C  4       LDB    RL7,L:65515(R14)
     220  4       LD     R6,L:65518(R14)
     224  4       LDB    RL5,L:65522(R14)
     228  4       CALL   P:108
     22C  6       LDM    R8,L:65524(R14),#5
     232  2       LD     R15,R14
     234  2       POP    R14,@R15
     236  2       RET    TRUE

Procedure 6

     238  2       PUSH   @R15,R14
     23A  2       LD     R14,R15
     23C  2       DEC    R15,#16
     23E  2       PUSH   @R15,R6
     240  2       PUSH   @R15,R7
     242  4       LD     R7,L:65518(R14)
     246  4       LDB    RL6,#16
     24A  4       CALL   P:278
     24E  4       ST     L:65520(R14),R2
     252  4       STB    L:65522(R14),RL3
     256  4       LDB    RL7,L:65517(R14)
     25A  4       LD     R6,L:65520(R14)
     25E  4       LDB    RL5,L:65522(R14)
     262  4       CALL   P:108
     266  2       LD     R15,R14
     268  2       POP    R14,@R15
     26A  2       RET    TRUE

End of Listing
