U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  4       SUB    R15,#66
       8  2       PUSH   @R15,R4
       A  2       PUSH   @R15,R5
       C  2       PUSH   @R15,R6
       E  2       PUSH   @R15,R7
      10  2       DEC    R15,#2
      12  6       CP     L:65462(R14),#1
      18  2       JR     NE,+%4
      1A  6       ST     G:0,#1
      20  2       JR     TRUE,+%13
      22          LABEL  LABEL 12
      22  6       CP     L:65462(R14),#2
      28  2       JR     NE,+%4
      2A  6       ST     G:0,#2
      30  2       JR     TRUE,+%B
      32          LABEL  LABEL 22
      32  6       CP     L:65462(R14),#3
      38  2       JR     NE,+%4
      3A  6       ST     G:0,#3
      40  2       JR     TRUE,+%3
      42          LABEL  LABEL 32
      42  6       ST     G:0,#4
      48          LABEL  LABEL 35
      48  4       LD     R2,L:65460(R14)
      4C  2       LD     R15,R14
      4E  2       POP    R14,@R15
      50  2       RET    TRUE

Procedure 1

      52  2       PUSH   @R15,R14
      54  2       LD     R14,R15
      56  4       SUB    R15,#66
      5A  2       PUSH   @R15,R4
      5C  2       PUSH   @R15,R5
      5E  2       PUSH   @R15,R6
      60  2       PUSH   @R15,R7
      62  2       DEC    R15,#2
      64  6       CP     L:65462(R14),#1
      6A  2       JR     NE,+%0
      6C          LABEL  LABEL 44
      6C  6       CP     L:65462(R14),#1
      72  2       JR     EQ,+%0
      74          LABEL  LABEL 49
      74  6       CP     L:65462(R14),#1
      7A  2       JR     EQ,+%3
      7C  6       ST     G:0,#1
      82          LABEL  LABEL 57
      82  6       CP     L:65462(R14),#1
      88  2       JR     NE,+%3
      8A  6       ST     G:0,#1
      90          LABEL  LABEL 65
      90  4       LD     R2,L:65460(R14)
      94  2       LD     R15,R14
      96  2       POP    R14,@R15
      98  2       RET    TRUE

Procedure 2

      9A  2       PUSH   @R15,R14
      9C  2       LD     R14,R15
      9E  4       SUB    R15,#66
      A2  2       PUSH   @R15,R4
      A4  2       PUSH   @R15,R5
      A6  2       PUSH   @R15,R6
      A8  2       PUSH   @R15,R7
      AA  2       DEC    R15,#2
      AC          LABEL  LABEL 69
      AC  2       JR     TRUE,-%1
      AE  4       LD     R2,L:65460(R14)
      B2  2       LD     R15,R14
      B4  2       POP    R14,@R15
      B6  2       RET    TRUE

Procedure 3

      B8  2       PUSH   @R15,R14
      BA  2       LD     R14,R15
      BC  4       SUB    R15,#66
      C0  2       PUSH   @R15,R4
      C2  2       PUSH   @R15,R5
      C4  2       PUSH   @R15,R6
      C6  2       PUSH   @R15,R7
      C8  2       DEC    R15,#2
      CA          LABEL  LABEL 75
      CA  4       LD     R2,L:65460(R14)
      CE  2       LD     R15,R14
      D0  2       POP    R14,@R15
      D2  2       RET    TRUE

Procedure 4

      D4  2       PUSH   @R15,R14
      D6  2       LD     R14,R15
      D8  4       SUB    R15,#66
      DC  2       PUSH   @R15,R4
      DE  2       PUSH   @R15,R5
      E0  2       PUSH   @R15,R6
      E2  2       PUSH   @R15,R7
      E4  2       DEC    R15,#2
      E6          LABEL  LABEL 79
      E6  4       INC    G:0,#1
      EA  6       CP     G:0,#10
      F0  2       JR     LE,-%6
      F2  4       LD     R2,L:65460(R14)
      F6  2       LD     R15,R14
      F8  2       POP    R14,@R15
      FA  2       RET    TRUE

Procedure 5

      FC  2       PUSH   @R15,R14
      FE  2       LD     R14,R15
     100  4       SUB    R15,#66
     104  2       PUSH   @R15,R4
     106  2       PUSH   @R15,R5
     108  2       PUSH   @R15,R6
     10A  2       PUSH   @R15,R7
     10C  2       DEC    R15,#2
     10E          LABEL  LABEL 90
     10E  4       INC    G:0,#1
     112  6       CP     G:0,#10
     118  2       JR     LE,-%6
     11A  4       LD     R2,L:65460(R14)
     11E  2       LD     R15,R14
     120  2       POP    R14,@R15
     122  2       RET    TRUE

Procedure 6

     124  2       PUSH   @R15,R14
     126  2       LD     R14,R15
     128  4       SUB    R15,#66
     12C  2       PUSH   @R15,R4
     12E  2       PUSH   @R15,R5
     130  2       PUSH   @R15,R6
     132  2       PUSH   @R15,R7
     134  2       DEC    R15,#2
     136          LABEL  LABEL 101
     136  6       CP     G:0,#1
     13C  2       JR     EQ,+%1D
     13E  6       CP     G:0,#2
     144  2       JR     EQ,+%16
     146  6       CP     G:0,#3
     14C  2       JR     EQ,-%C
     14E  6       CP     G:0,#4
     154  2       JR     EQ,-%10
     156  6       CP     G:0,#5
     15C  2       JR     EQ,+%7
     15E  6       CP     G:0,#6
     164  2       JR     EQ,-%18
     166  4       INC    G:0,#1
     16A  2       JR     TRUE,-%1B
     16C          LABEL  LABEL 135
     16C  4       INC    L:65470(R14),#1
     170  2       JR     TRUE,-%1E
     172          LABEL  LABEL 139
     172  4       INC    L:65462(R14),#1
     176  2       JR     TRUE,-%21
     178          LABEL  LABEL 143
     178  4       LD     R2,L:65460(R14)
     17C  2       LD     R15,R14
     17E  2       POP    R14,@R15
     180  2       RET    TRUE

Procedure 7

     182  2       PUSH   @R15,R14
     184  2       LD     R14,R15
     186  4       SUB    R15,#66
     18A  6       LDM    L:65524(R14),R8,#5
     190  2       PUSH   @R15,R4
     192  2       PUSH   @R15,R5
     194  2       PUSH   @R15,R6
     196  2       PUSH   @R15,R7
     198  2       DEC    R15,#2
     19A          LABEL  LABEL 147
     19A  4       LD     R13,G:0
     19E  4       LDA    R12,G:60
     1A2  2       LDK    R11,#4
     1A4  4       CPIR   R13,@R12,R11,EQ
     1A8  4       SLA    R11,#1
     1AC  4       LD     R12,G:68(R11)
     1B0  2       JP     TRUE,@R12
     1B2          LABEL  LABEL 153
     1B2  2       JR     TRUE,+%8
     1B4          LABEL  LABEL 155
     1B4  2       JR     TRUE,-%E
     1B6          LABEL  LABEL 157
     1B6  2       JR     TRUE,+%9
     1B8          LABEL  LABEL 159
     1B8  6       ST     G:0,#0
     1BE  4       INC    G:0,#1
     1C2  2       JR     TRUE,-%15
     1C4          LABEL  LABEL 178
     1C4  6       ST     G:0,#5
     1CA          LABEL  LABEL 181
     1CA  4       LD     R2,L:65460(R14)
     1CE  6       LDM    R8,L:65524(R14),#5
     1D4  2       LD     R15,R14
     1D6  2       POP    R14,@R15
     1D8  2       RET    TRUE

Procedure 8

     1DA  2       PUSH   @R15,R14
     1DC  2       LD     R14,R15
     1DE  4       SUB    R15,#66
     1E2  2       PUSH   @R15,R4
     1E4  2       PUSH   @R15,R5
     1E6  2       PUSH   @R15,R6
     1E8  2       PUSH   @R15,R7
     1EA  2       DEC    R15,#2
     1EC  6       CP     L:65462(R14),#0
     1F2  2       JR     EQ,+%E
     1F4  6       ST     G:0,#1
     1FA  6       CP     G:0,#0
     200  2       JR     NE,+%4
     202  6       ST     L:65460(R14),#1
     208  2       JR     TRUE,+%3
     20A          LABEL  LABEL 203
     20A  6       ST     L:65460(R14),#2
     210          LABEL  LABEL 206
     210  4       LD     R2,L:65460(R14)
     214  2       LD     R15,R14
     216  2       POP    R14,@R15
     218  2       RET    TRUE

Procedure 9

     21A  2       PUSH   @R15,R14
     21C  2       LD     R14,R15
     21E  4       SUB    R15,#66
     222  2       PUSH   @R15,R4
     224  2       PUSH   @R15,R5
     226  2       PUSH   @R15,R6
     228  2       PUSH   @R15,R7
     22A  2       DEC    R15,#2
     22C          LABEL  LABEL 210
     22C  6       CP     G:0,#1
     232  2       JR     NE,+%8
     234  6       CP     L:65470(R14),#2
     23A  2       JR     EQ,+%9
     23C  6       CP     L:65462(R14),#3
     242  2       JR     EQ,+%5
     244          LABEL  LABEL 224
     244          LABEL  LABEL 224
     244  6       CP     G:0,#4
     24A  2       JR     NE,-%4
     24C  2       JR     TRUE,-%11
     24E          LABEL  LABEL 231
     24E  4       LD     R2,L:65460(R14)
     252  2       LD     R15,R14
     254  2       POP    R14,@R15
     256  2       RET    TRUE

Procedure 10

     258  2       PUSH   @R15,R14
     25A  2       LD     R14,R15
     25C  4       SUB    R15,#66
     260  2       PUSH   @R15,R4
     262  2       PUSH   @R15,R5
     264  2       PUSH   @R15,R6
     266  2       PUSH   @R15,R7
     268  2       DEC    R15,#2
     26A  6       CP     G:0,#0
     270  2       JR     NE,+%13
     272  6       CP     G:0,#1
     278  2       JR     NE,+%F
     27A  6       CP     G:0,#2
     280  2       JR     NE,+%B
     282  6       CP     G:0,#3
     288  2       JR     NE,+%7
     28A  6       CP     G:0,#4
     290  2       JR     NE,+%3
     292  6       ST     L:65470(R14),#1
     298          LABEL  LABEL 263
     298  4       LD     R2,L:65460(R14)
     29C  2       LD     R15,R14
     29E  2       POP    R14,@R15
     2A0  2       RET    TRUE

Procedure 11

     2A2  2       PUSH   @R15,R14
     2A4  2       LD     R14,R15
     2A6  4       SUB    R15,#66
     2AA  2       PUSH   @R15,R4
     2AC  2       PUSH   @R15,R5
     2AE  2       PUSH   @R15,R6
     2B0  2       PUSH   @R15,R7
     2B2  2       DEC    R15,#2
     2B4          LABEL  LABEL 267
     2B4  6       CP     G:0,#1
     2BA  2       JR     EQ,+%0
     2BC          LABEL  LABEL 272
     2BC  4       LD     R2,L:65460(R14)
     2C0  2       LD     R15,R14
     2C2  2       POP    R14,@R15
     2C4  2       RET    TRUE

Procedure 12

     2C6  2       PUSH   @R15,R14
     2C8  2       LD     R14,R15
     2CA  4       SUB    R15,#66
     2CE  2       PUSH   @R15,R4
     2D0  2       PUSH   @R15,R5
     2D2  2       PUSH   @R15,R6
     2D4  2       PUSH   @R15,R7
     2D6  2       DEC    R15,#2
     2D8  6       CP     G:0,#0
     2DE  2       JR     NE,+%2F
     2E0  6       CP     G:0,#1
     2E6  2       JR     NE,+%2B
     2E8  6       CP     G:0,#2
     2EE  2       JR     NE,+%27
     2F0  6       CP     G:0,#3
     2F6  2       JR     NE,+%23
     2F8  6       CP     G:0,#4
     2FE  2       JR     NE,+%1F
     300  6       CP     G:0,#5
     306  2       JR     NE,+%1B
     308  6       CP     G:0,#6
     30E  2       JR     NE,+%17
     310  6       CP     G:0,#7
     316  2       JR     NE,+%13
     318  6       CP     G:0,#8
     31E  2       JR     NE,+%F
     320  6       CP     G:0,#9
     326  2       JR     NE,+%B
     328  6       CP     G:0,#10
     32E  2       JR     NE,+%7
     330  6       CP     G:0,#11
     336  2       JR     NE,+%3
     338  6       ST     L:65470(R14),#1
     33E          LABEL  LABEL 339
     33E  4       LD     R2,L:65460(R14)
     342  2       LD     R15,R14
     344  2       POP    R14,@R15
     346  2       RET    TRUE

Procedure 13

     348  2       PUSH   @R15,R14
     34A  2       LD     R14,R15
     34C  4       SUB    R15,#66
     350  2       PUSH   @R15,R4
     352  2       PUSH   @R15,R5
     354  2       PUSH   @R15,R6
     356  2       PUSH   @R15,R7
     358  2       DEC    R15,#2
     35A          LABEL  LABEL 343
     35A  6       CP     G:0,#1
     360  2       JR     EQ,+%0
     362          LABEL  LABEL 348
     362  4       LD     R2,L:65460(R14)
     366  2       LD     R15,R14
     368  2       POP    R14,@R15
     36A  2       RET    TRUE

End of Listing
