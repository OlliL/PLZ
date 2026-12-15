U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       ST     G:96,#0
       C  2       LD     R15,R14
       E  2       POP    R14,@R15
      10  2       RET    TRUE

Procedure 1

      12  2       PUSH   @R15,R14
      14  2       LD     R14,R15
      16  2       DEC    R15,#12
      18  6       LDM    L:65524(R14),R8,#5
      1E  2       PUSH   @R15,R7
      20  4       LD     R13,#20
      24  2       INC    R13,#1
      26  4       CP     R13,G:96
      2A  2       JR     NE,+%2
      2C  4       CALL   E:0
      30          LABEL  LABEL 19
      30  4       LD     R13,G:96
      34  4       SLA    R13,#1
      38  4       LD     R12,L:65522(R14)
      3C  4       ST     G:54(R13),R12
      40  4       INC    G:96,#1
      44  6       LDM    R8,L:65524(R14),#5
      4A  2       LD     R15,R14
      4C  2       POP    R14,@R15
      4E  2       RET    TRUE

Procedure 2

      50  2       PUSH   @R15,R14
      52  2       LD     R14,R15
      54  2       DEC    R15,#12
      56  2       PUSH   @R15,R7
      58  4       CALL   E:0
      5C  4       LDB    RL7,#32
      60  4       CALL   E:1
      64  4       LDB    RL7,L:65523(R14)
      68  4       CALL   E:1
      6C  2       LD     R15,R14
      6E  2       POP    R14,@R15
      70  2       RET    TRUE

Procedure 3

      72  2       PUSH   @R15,R14
      74  2       LD     R14,R15
      76  2       DEC    R15,#12
      78  6       LDM    L:65524(R14),R8,#5
      7E  2       LDB    RL1,RH5
      80  2       PUSH   @R15,R1
      82  2       PUSH   @R15,R5
      84  2       PUSH   @R15,R6
      86  2       PUSH   @R15,R7
      88  6       CPB    E:2,#1
      8E  2       JR     NE,+%33
      90  6       CPB    L:65523(R14),#1
      96  2       JR     NE,+%4
      98  4       LDB    RL7,#72
      9C  4       CALL   E:1
      A0          LABEL  LABEL 55
      A0  4       LDB    RL7,#74
      A4  4       CALL   E:1
      A8  4       LDB    RL7,#37
      AC  4       CALL   E:1
      B0  4       LDB    RL7,L:65521(R14)
      B4  4       CALL   E:1
      B8  2       XOR    R7,R7
      BA  4       CALL   E:3
      BE  6       CPB    L:65523(R14),#1
      C4  2       JR     NE,+%C
      C6  4       LDB    RL7,#32
      CA  4       CALL   E:1
      CE  4       LD     R7,L:65516(R14)
      D2  4       ADD    R7,L:65518(R14)
      D6  2       LDB    RL7,RL7
      D8  4       CALL   E:1
      DC  2       JR     TRUE,+%17
      DE          LABEL  LABEL 86
      DE  4       LDB    RL7,#33
      E2  4       CALL   E:1
      E6  4       LD     R13,L:65516(R14)
      EA  4       ADD    R13,L:65518(R14)
      EE  2       LD     R7,R13
      F0  4       CALL   E:3
      F4  2       JR     TRUE,+%B
      F6          LABEL  LABEL 97
      F6  4       LDB    RL7,#33
      FA  4       CALL   E:1
      FE  4       LD     R13,L:65516(R14)
     102  4       ADD    R13,L:65518(R14)
     106  2       LD     R7,R13
     108  4       CALL   E:3
     10C          LABEL  LABEL 106
     10C  6       LDM    R8,L:65524(R14),#5
     112  2       LD     R15,R14
     114  2       POP    R14,@R15
     116  2       RET    TRUE

Procedure 4

     118  2       PUSH   @R15,R14
     11A  2       LD     R14,R15
     11C  2       DEC    R15,#12
     11E  2       PUSH   @R15,R5
     120  2       PUSH   @R15,R6
     122  2       PUSH   @R15,R7
     124  4       CALL   E:0
     128  6       CPB    L:65523(R14),#2
     12E  2       JR     NE,+%A
     130  4       LD     R7,L:65518(R14)
     134  4       LD     R6,L:65520(R14)
     138  4       LDB    RL5,L:65523(R14)
     13C  2       XORB   RH5,RH5
     13E  4       CALL   P:114
     142  2       JR     TRUE,+%29
     144          LABEL  LABEL 122
     144  6       CP     L:65518(R14),#0
     14A  2       JR     EQ,+%8
     14C  4       LDB    RL7,#69
     150  4       CALL   E:1
     154  4       LD     R7,L:65518(R14)
     158  4       CALL   E:3
     15C          LABEL  LABEL 133
     15C  6       CPB    E:2,#1
     162  2       JR     NE,+%9
     164  4       LDB    RL7,#37
     168  4       CALL   E:1
     16C  4       LDB    RL7,L:65523(R14)
     170  4       CALL   E:1
     174  2       JR     TRUE,+%C
     176          LABEL  LABEL 147
     176  4       LDB    RL7,#66
     17A  4       CALL   E:1
     17E  4       LDB    RL7,L:65523(R14)
     182  4       CALL   E:1
     186  4       LDB    RL7,#33
     18A  4       CALL   E:1
     18E          LABEL  LABEL 158
     18E  4       LD     R7,L:65520(R14)
     192  4       CALL   E:3
     196          LABEL  LABEL 161
     196  2       LD     R15,R14
     198  2       POP    R14,@R15
     19A  2       RET    TRUE

Procedure 5

     19C  2       PUSH   @R15,R14
     19E  2       LD     R14,R15
     1A0  2       DEC    R15,#12
     1A2  2       PUSH   @R15,R5
     1A4  2       PUSH   @R15,R6
     1A6  2       PUSH   @R15,R7
     1A8  4       CALL   E:0
     1AC  6       CPB    L:65523(R14),#2
     1B2  2       JR     NE,+%B
     1B4  4       LD     R7,L:65518(R14)
     1B8  4       LD     R6,L:65520(R14)
     1BC  4       LDB    RL5,L:65523(R14)
     1C0  4       LDB    RH5,#1
     1C4  4       CALL   P:114
     1C8  2       JR     TRUE,+%10
     1CA          LABEL  LABEL 177
     1CA  6       CPB    E:2,#1
     1D0  2       JR     NE,+%4
     1D2  4       LDB    RL7,#72
     1D6  4       CALL   E:1
     1DA          LABEL  LABEL 186
     1DA  4       LD     R7,L:65518(R14)
     1DE  4       LD     R6,L:65520(R14)
     1E2  4       LDB    RL5,L:65523(R14)
     1E6  4       CALL   P:280
     1EA          LABEL  LABEL 190
     1EA  2       LD     R15,R14
     1EC  2       POP    R14,@R15
     1EE  2       RET    TRUE

Procedure 6

     1F0  2       PUSH   @R15,R14
     1F2  2       LD     R14,R15
     1F4  2       DEC    R15,#12
     1F6  2       PUSH   @R15,R6
     1F8  2       PUSH   @R15,R7
     1FA  4       CALL   E:0
     1FE  6       CP     L:65520(R14),#0
     204  2       JR     EQ,+%8
     206  4       LDB    RL7,#69
     20A  4       CALL   E:1
     20E  4       LD     R7,L:65520(R14)
     212  4       CALL   E:3
     216          LABEL  LABEL 206
     216  4       LDB    RL7,#35
     21A  4       CALL   E:1
     21E  4       LD     R7,L:65522(R14)
     222  4       CALL   E:3
     226  2       LD     R15,R14
     228  2       POP    R14,@R15
     22A  2       RET    TRUE

Procedure 7

     22C  2       PUSH   @R15,R14
     22E  2       LD     R14,R15
     230  2       DEC    R15,#12
     232  2       PUSH   @R15,R7
     234  2       DEC    R15,#2
     236  6       CPB    L:65523(R14),#51
     23C  2       JR     EQ,+%4
     23E  6       CPB    L:65523(R14),#52
     244  2       JR     NE,+%4
     246          LABEL  LABEL 226
     246  6       STB    L:65521(R14),#3
     24C  2       JR     TRUE,+%7
     24E          LABEL  LABEL 231
     24E  4       LDB    RL7,L:65523(R14)
     252  2       XORB   RH7,RH7
     254  4       LDB    RH7,E:4(R7)
     258  4       STB    L:65521(R14),RH7
     25C          LABEL  LABEL 238
     25C  4       LDB    RL2,L:65521(R14)
     260  2       LD     R15,R14
     262  2       POP    R14,@R15
     264  2       RET    TRUE

End of Listing
