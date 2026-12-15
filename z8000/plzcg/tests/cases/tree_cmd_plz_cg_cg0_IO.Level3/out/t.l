U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R6
       E  2       PUSH   @R15,R7
      10  6       CP     L:65522(R14),#9
      16  2       JR     ULE,+%A
      18  4       LD     R13,L:65522(R14)
      1C  2       XOR    R12,R12
      1E  2       LDK    R11,#10
      20  2       DIV    RR12,R11
      22  2       LD     R6,R13
      24  4       LDB    RL7,L:65521(R14)
      28  4       CALL   P:0
      2C          LABEL  LABEL 11
      2C  4       LD     R7,L:65522(R14)
      30  2       XOR    R6,R6
      32  2       LDK    R13,#10
      34  2       DIV    RR6,R13
      36  4       ADDB   RL6,#48
      3A  2       LDB    RH7,RL6
      3C  4       LDB    RL7,L:65521(R14)
      40  4       CALL   E:0
      44  6       LDM    R8,L:65524(R14),#5
      4A  2       LD     R15,R14
      4C  2       POP    R14,@R15
      4E  2       RET    TRUE

Procedure 1

      50  2       PUSH   @R15,R14
      52  2       LD     R14,R15
      54  2       DEC    R15,#12
      56  6       LDM    L:65524(R14),R8,#5
      5C  2       PUSH   @R15,R6
      5E  2       PUSH   @R15,R7
      60  6       CP     L:65522(R14),#15
      66  2       JR     ULE,+%9
      68  4       LD     R13,L:65522(R14)
      6C  4       SRL    R13,#4
      70  2       LD     R6,R13
      72  4       LDB    RL7,L:65521(R14)
      76  4       CALL   P:80
      7A          LABEL  LABEL 36
      7A  4       LD     R13,L:65522(R14)
      7E  4       AND    R13,#15
      82  4       ST     L:65522(R14),R13
      86  4       CP     R13,#10
      8A  2       JR     UGE,+%9
      8C  2       LD     R7,R13
      8E  4       ADDB   RL7,#48
      92  2       LDB    RH7,RL7
      94  4       LDB    RL7,L:65521(R14)
      98  4       CALL   E:0
      9C  2       JR     TRUE,+%A
      9E          LABEL  LABEL 57
      9E  4       LD     R7,L:65522(R14)
      A2  2       DEC    R7,#10
      A4  4       ADDB   RL7,#65
      A8  2       LDB    RH7,RL7
      AA  4       LDB    RL7,L:65521(R14)
      AE  4       CALL   E:0
      B2          LABEL  LABEL 68
      B2  6       LDM    R8,L:65524(R14),#5
      B8  2       LD     R15,R14
      BA  2       POP    R14,@R15
      BC  2       RET    TRUE

Procedure 2

      BE  2       PUSH   @R15,R14
      C0  2       LD     R14,R15
      C2  2       DEC    R15,#12
      C4  6       LDM    L:65524(R14),R8,#5
      CA  2       PUSH   @R15,R5
      CC  2       PUSH   @R15,R6
      CE  2       PUSH   @R15,R7
      D0  6       CPB    L:65523(R14),#0
      D6  2       JR     EQ,+%2F
      D8  6       CP     L:65520(R14),#9
      DE  2       JR     ULE,+%17
      E0  4       LD     R13,L:65520(R14)
      E4  2       XOR    R12,R12
      E6  2       LDK    R11,#10
      E8  2       DIV    RR12,R11
      EA  2       PUSH   @R15,R13
      EC  4       LDB    RL7,L:65523(R14)
      F0  2       DECB   RL7,#1
      F2  2       PUSH   @R15,R7
      F4  4       LDB    RL7,L:65519(R14)
      F8  2       PUSH   @R15,R7
      FA  4       LDB    RL7,L:1(R15)
      FE  2       INC    R15,#2
     100  4       LDB    RL5,L:1(R15)
     104  2       INC    R15,#2
     106  2       POP    R6,@R15
     108  4       CALL   P:190
     10C  2       JR     TRUE,+%8
     10E          LABEL  LABEL 90
     10E  4       LDB    RL7,L:65523(R14)
     112  2       DECB   RL7,#1
     114  2       LDB    RH7,RL7
     116  4       LDB    RL7,L:65519(R14)
     11A  4       CALL   E:1
     11E          LABEL  LABEL 96
     11E  4       LD     R7,L:65520(R14)
     122  2       XOR    R6,R6
     124  2       LDK    R13,#10
     126  2       DIV    RR6,R13
     128  4       ADDB   RL6,#48
     12C  2       LDB    RH7,RL6
     12E  4       LDB    RL7,L:65519(R14)
     132  4       CALL   E:0
     136          LABEL  LABEL 108
     136  6       LDM    R8,L:65524(R14),#5
     13C  2       LD     R15,R14
     13E  2       POP    R14,@R15
     140  2       RET    TRUE

Procedure 3

     142  2       PUSH   @R15,R14
     144  2       LD     R14,R15
     146  2       DEC    R15,#12
     148  6       LDM    L:65524(R14),R8,#5
     14E  2       PUSH   @R15,R5
     150  2       PUSH   @R15,R6
     152  2       PUSH   @R15,R7
     154  6       CPB    L:65523(R14),#0
     15A  2       JR     EQ,+%3E
     15C  6       CP     L:65520(R14),#15
     162  2       JR     ULE,+%16
     164  4       LD     R13,L:65520(R14)
     168  4       SRL    R13,#4
     16C  2       PUSH   @R15,R13
     16E  4       LDB    RL7,L:65523(R14)
     172  2       DECB   RL7,#1
     174  2       PUSH   @R15,R7
     176  4       LDB    RL7,L:65519(R14)
     17A  2       PUSH   @R15,R7
     17C  4       LDB    RL7,L:1(R15)
     180  2       INC    R15,#2
     182  4       LDB    RL5,L:1(R15)
     186  2       INC    R15,#2
     188  2       POP    R6,@R15
     18A  4       CALL   P:322
     18E  2       JR     TRUE,+%8
     190          LABEL  LABEL 130
     190  4       LDB    RL7,L:65523(R14)
     194  2       DECB   RL7,#1
     196  2       LDB    RH7,RL7
     198  4       LDB    RL7,L:65519(R14)
     19C  4       CALL   E:1
     1A0          LABEL  LABEL 136
     1A0  4       LD     R13,L:65520(R14)
     1A4  4       AND    R13,#15
     1A8  4       ST     L:65520(R14),R13
     1AC  4       CP     R13,#10
     1B0  2       JR     UGE,+%9
     1B2  2       LD     R7,R13
     1B4  4       ADDB   RL7,#48
     1B8  2       LDB    RH7,RL7
     1BA  4       LDB    RL7,L:65519(R14)
     1BE  4       CALL   E:0
     1C2  2       JR     TRUE,+%A
     1C4          LABEL  LABEL 157
     1C4  4       LD     R7,L:65520(R14)
     1C8  2       DEC    R7,#10
     1CA  4       ADDB   RL7,#65
     1CE  2       LDB    RH7,RL7
     1D0  4       LDB    RL7,L:65519(R14)
     1D4  4       CALL   E:0
     1D8          LABEL  LABEL 168
     1D8  6       LDM    R8,L:65524(R14),#5
     1DE  2       LD     R15,R14
     1E0  2       POP    R14,@R15
     1E2  2       RET    TRUE

Procedure 4

     1E4  2       PUSH   @R15,R14
     1E6  2       LD     R14,R15
     1E8  2       DEC    R15,#12
     1EA  6       LDM    L:65524(R14),R8,#5
     1F0  2       PUSH   @R15,R6
     1F2  2       PUSH   @R15,R7
     1F4          LABEL  LABEL 171
     1F4  4       LD     R13,L:65522(R14)
     1F8  4       CPB    @R13,#0
     1FC  2       JR     EQ,+%A
     1FE  4       LD     R12,L:65522(R14)
     202  2       LDB    RH7,@R12
     204  4       LDB    RL7,L:65521(R14)
     208  4       CALL   E:0
     20C  4       INC    L:65522(R14),#1
     210  2       JR     TRUE,-%F
     212          LABEL  LABEL 185
     212  6       LDM    R8,L:65524(R14),#5
     218  2       LD     R15,R14
     21A  2       POP    R14,@R15
     21C  2       RET    TRUE

Procedure 5

     21E  2       PUSH   @R15,R14
     220  2       LD     R14,R15
     222  2       DEC    R15,#12
     224  6       LDM    L:65524(R14),R8,#5
     22A  2       PUSH   @R15,R5
     22C  2       PUSH   @R15,R6
     22E  2       PUSH   @R15,R7
     230  6       CPB    L:65523(R14),#1
     236  2       JR     ULE,+%15
     238  4       LD     R13,L:65520(R14)
     23C  4       SRL    R13,#8
     240  2       PUSH   @R15,R13
     242  4       LDB    RL7,L:65523(R14)
     246  2       DECB   RL7,#1
     248  2       PUSH   @R15,R7
     24A  4       LDB    RL7,L:65519(R14)
     24E  2       PUSH   @R15,R7
     250  4       LDB    RL7,L:1(R15)
     254  2       INC    R15,#2
     256  4       LDB    RL5,L:1(R15)
     25A  2       INC    R15,#2
     25C  2       POP    R6,@R15
     25E  4       CALL   P:542
     262          LABEL  LABEL 203
     262  4       LD     R7,L:65520(R14)
     266  4       SRLB   RL7,#4
     26A  2       XORB   RH7,RH7
     26C  2       LD     R6,R7
     26E  4       LDB    RL7,L:65519(R14)
     272  4       CALL   P:80
     276  4       LD     R7,L:65520(R14)
     27A  4       ANDB   RL7,#15
     27E  2       XORB   RH7,RH7
     280  2       LD     R6,R7
     282  4       LDB    RL7,L:65519(R14)
     286  4       CALL   P:80
     28A  6       LDM    R8,L:65524(R14),#5
     290  2       LD     R15,R14
     292  2       POP    R14,@R15
     294  2       RET    TRUE

Procedure 6

     296  2       PUSH   @R15,R14
     298  2       LD     R14,R15
     29A  2       DEC    R15,#12
     29C  2       PUSH   @R15,R6
     29E  2       PUSH   @R15,R7
     2A0  4       LDB    RL7,L:65521(R14)
     2A4  4       LD     R6,L:65522(R14)
     2A8  4       LDB    RL5,#2
     2AC  4       CALL   P:542
     2B0  2       LD     R15,R14
     2B2  2       POP    R14,@R15
     2B4  2       RET    TRUE

End of Listing
