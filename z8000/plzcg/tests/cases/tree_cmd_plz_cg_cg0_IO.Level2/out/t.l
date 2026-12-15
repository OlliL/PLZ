U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  4       LDB    RH7,L:65523(R14)
       C  4       LDA    R13,G:2114
      10  2       LDK    R12,#4
      12  4       CPIRB  RH7,@R13,R12,EQ
      16  4       SLA    R12,#1
      1A  4       LD     R13,G:2118(R12)
      1E  2       JP     TRUE,@R13
      20          LABEL  LABEL 6
      20  6       CP     G:1596,#0
      26  2       JR     EQ,+%B
      28  4       LDB    RL7,#6
      2C  4       LDA    R6,G:1084
      30  4       LD     R5,G:1596
      34  4       CALL   E:0
      38  6       ST     G:1596,#0
      3E          LABEL  LABEL 24
      3E  6       ST     G:1598,#0
      44  2       JR     TRUE,+%20
      46          LABEL  LABEL 29
      46  6       CP     G:1082,#0
      4C  2       JR     EQ,+%1C
      4E  4       LDB    RL7,#5
      52  4       LDA    R6,G:570
      56  4       LD     R5,G:1082
      5A  4       CALL   E:0
      5E  6       ST     G:1082,#0
      64  2       JR     TRUE,+%10
      66          LABEL  LABEL 49
      66  6       CP     G:2112,#0
      6C  2       JR     EQ,+%C
      6E  4       LDB    RL7,#8
      72  4       LDA    R6,G:1600
      76  4       LD     R5,G:2112
      7A  4       CALL   E:0
      7E  6       ST     G:2112,#0
      84  2       JR     TRUE,+%0
      86          LABEL  LABEL 69
      86          LABEL  LABEL 79
      86  2       LD     R15,R14
      88  2       POP    R14,@R15
      8A  2       RET    TRUE

Procedure 1

      8C  2       PUSH   @R15,R14
      8E  2       LD     R14,R15
      90  2       DEC    R15,#12
      92  6       LDM    L:65524(R14),R8,#5
      98  2       DEC    R15,#2
      9A  4       LD     R13,G:566
      9E  4       CP     R13,G:568
      A2  2       JR     NE,+%D
      A4  4       LDB    RL7,#4
      A8  4       LDA    R6,G:54
      AC  4       LD     R5,#512
      B0  4       CALL   E:1
      B4  4       ST     G:568,R2
      B8  6       ST     G:566,#0
      BE          LABEL  LABEL 105
      BE  4       LD     R13,G:566
      C2  4       LDB    RH7,G:54(R13)
      C6  4       STB    L:65523(R14),RH7
      CA  4       INC    G:566,#1
      CE  4       LDB    RL2,L:65523(R14)
      D2  6       LDM    R8,L:65524(R14),#5
      D8  2       LD     R15,R14
      DA  2       POP    R14,@R15
      DC  2       RET    TRUE

Procedure 2

      DE  2       PUSH   @R15,R14
      E0  2       LD     R14,R15
      E2  2       DEC    R15,#14
      E4  2       DEC    R15,#2
      E6  4       CALL   P:140
      EA  4       STB    L:65523(R14),RL2
      EE  4       CALL   P:140
      F2  4       STB    L:65522(R14),RL2
      F6  2       XORB   RH2,RH2
      F8  4       LDB    RL7,L:65523(R14)
      FC  2       XORB   RH7,RH7
      FE  4       SLL    R7,#8
     102  2       ADD    R2,R7
     104  4       ST     L:65520(R14),R2
     108  4       LD     R2,L:65520(R14)
     10C  2       LD     R15,R14
     10E  2       POP    R14,@R15
     110  2       RET    TRUE

Procedure 3

     112  2       PUSH   @R15,R14
     114  2       LD     R14,R15
     116  2       DEC    R15,#12
     118  6       LDM    L:65524(R14),R8,#5
     11E  2       DEC    R15,#2
     120  4       LD     R13,G:1596
     124  4       CP     R13,G:1598
     128  2       JR     NE,+%D
     12A  4       LDB    RL7,#6
     12E  4       LDA    R6,G:1084
     132  4       LD     R5,#512
     136  4       CALL   E:1
     13A  4       ST     G:1598,R2
     13E  6       ST     G:1596,#0
     144          LABEL  LABEL 166
     144  4       LD     R13,G:1596
     148  4       LDB    RH7,G:1084(R13)
     14C  4       STB    L:65523(R14),RH7
     150  4       INC    G:1596,#1
     154  4       LDB    RL2,L:65523(R14)
     158  6       LDM    R8,L:65524(R14),#5
     15E  2       LD     R15,R14
     160  2       POP    R14,@R15
     162  2       RET    TRUE

Procedure 4

     164  2       PUSH   @R15,R14
     166  2       LD     R14,R15
     168  2       DEC    R15,#14
     16A  2       DEC    R15,#2
     16C  4       CALL   P:274
     170  4       STB    L:65523(R14),RL2
     174  4       CALL   P:274
     178  4       STB    L:65522(R14),RL2
     17C  2       XORB   RH2,RH2
     17E  4       LDB    RL7,L:65523(R14)
     182  2       XORB   RH7,RH7
     184  4       SLL    R7,#8
     188  2       ADD    R2,R7
     18A  4       ST     L:65520(R14),R2
     18E  4       LD     R2,L:65520(R14)
     192  2       LD     R15,R14
     194  2       POP    R14,@R15
     196  2       RET    TRUE

Procedure 5

     198  2       PUSH   @R15,R14
     19A  2       LD     R14,R15
     19C  2       DEC    R15,#12
     19E  6       LDM    L:65524(R14),R8,#5
     1A4  2       PUSH   @R15,R7
     1A6  6       CP     G:1596,#512
     1AC  2       JR     NE,+%B
     1AE  4       LDB    RL7,#6
     1B2  4       LDA    R6,G:1084
     1B6  4       LD     R5,#512
     1BA  4       CALL   E:0
     1BE  6       ST     G:1596,#0
     1C4          LABEL  LABEL 224
     1C4  4       LD     R13,G:1596
     1C8  4       LDB    RH7,L:65523(R14)
     1CC  4       STB    G:1084(R13),RH7
     1D0  4       INC    G:1596,#1
     1D4  6       LDM    R8,L:65524(R14),#5
     1DA  2       LD     R15,R14
     1DC  2       POP    R14,@R15
     1DE  2       RET    TRUE

Procedure 6

     1E0  2       PUSH   @R15,R14
     1E2  2       LD     R14,R15
     1E4  2       DEC    R15,#12
     1E6  2       PUSH   @R15,R7
     1E8  4       LD     R7,L:65522(R14)
     1EC  4       SRL    R7,#8
     1F0  2       LDB    RL7,RL7
     1F2  4       CALL   P:408
     1F6  4       LD     R7,L:65522(R14)
     1FA  2       LDB    RL7,RL7
     1FC  4       CALL   P:408
     200  2       LD     R15,R14
     202  2       POP    R14,@R15
     204  2       RET    TRUE

Procedure 7

     206  2       PUSH   @R15,R14
     208  2       LD     R14,R15
     20A  2       DEC    R15,#12
     20C  6       LDM    L:65524(R14),R8,#5
     212  2       PUSH   @R15,R6
     214  2       PUSH   @R15,R7
     216          LABEL  LABEL 254
     216  6       CP     L:65522(R14),#0
     21C  2       JR     EQ,+%A
     21E  4       LD     R13,L:65520(R14)
     222  2       LDB    RL7,@R13
     224  4       CALL   P:408
     228  4       DEC    L:65522(R14),#1
     22C  4       INC    L:65520(R14),#1
     230  2       JR     TRUE,-%E
     232          LABEL  LABEL 267
     232  6       LDM    R8,L:65524(R14),#5
     238  2       LD     R15,R14
     23A  2       POP    R14,@R15
     23C  2       RET    TRUE

Procedure 8

     23E  2       PUSH   @R15,R14
     240  2       LD     R14,R15
     242  2       DEC    R15,#12
     244  6       LDM    L:65524(R14),R8,#5
     24A  2       PUSH   @R15,R6
     24C  2       PUSH   @R15,R7
     24E          LABEL  LABEL 270
     24E  6       CP     L:65522(R14),#0
     254  2       JR     EQ,+%A
     256  4       CALL   P:274
     25A  4       LD     R13,L:65520(R14)
     25E  2       STB    @R13,RL2
     260  4       INC    L:65522(R14),#1
     264  4       INC    L:65520(R14),#1
     268  2       JR     TRUE,-%E
     26A          LABEL  LABEL 284
     26A  6       LDM    R8,L:65524(R14),#5
     270  2       LD     R15,R14
     272  2       POP    R14,@R15
     274  2       RET    TRUE

Procedure 9

     276  2       PUSH   @R15,R14
     278  2       LD     R14,R15
     27A  2       DEC    R15,#12
     27C  6       LDM    L:65524(R14),R8,#5
     282  2       PUSH   @R15,R7
     284  6       CP     G:1082,#512
     28A  2       JR     NE,+%B
     28C  4       LDB    RL7,#5
     290  4       LDA    R6,G:570
     294  4       LD     R5,#512
     298  4       CALL   E:0
     29C  6       ST     G:1082,#0
     2A2          LABEL  LABEL 307
     2A2  4       LD     R13,G:1082
     2A6  4       LDB    RH7,L:65523(R14)
     2AA  4       STB    G:570(R13),RH7
     2AE  4       INC    G:1082,#1
     2B2  4       INC    G:52,#1
     2B6  6       LDM    R8,L:65524(R14),#5
     2BC  2       LD     R15,R14
     2BE  2       POP    R14,@R15
     2C0  2       RET    TRUE

Procedure 10

     2C2  2       PUSH   @R15,R14
     2C4  2       LD     R14,R15
     2C6  2       DEC    R15,#12
     2C8  2       PUSH   @R15,R7
     2CA  4       LD     R7,L:65522(R14)
     2CE  4       SRL    R7,#8
     2D2  2       LDB    RL7,RL7
     2D4  4       CALL   P:630
     2D8  4       LD     R7,L:65522(R14)
     2DC  2       LDB    RL7,RL7
     2DE  4       CALL   P:630
     2E2  2       LD     R15,R14
     2E4  2       POP    R14,@R15
     2E6  2       RET    TRUE

Procedure 11

     2E8  2       PUSH   @R15,R14
     2EA  2       LD     R14,R15
     2EC  2       DEC    R15,#12
     2EE  6       LDM    L:65524(R14),R8,#5
     2F4  2       PUSH   @R15,R7
     2F6  6       CP     G:2112,#512
     2FC  2       JR     NE,+%B
     2FE  4       LDB    RL7,#8
     302  4       LDA    R6,G:1600
     306  4       LD     R5,#512
     30A  4       CALL   E:0
     30E  6       ST     G:2112,#0
     314          LABEL  LABEL 361
     314  4       LD     R13,G:2112
     318  4       LDB    RH7,L:65523(R14)
     31C  4       STB    G:1600(R13),RH7
     320  4       INC    G:2112,#1
     324  6       LDM    R8,L:65524(R14),#5
     32A  2       LD     R15,R14
     32C  2       POP    R14,@R15
     32E  2       RET    TRUE

Procedure 12

     330  2       PUSH   @R15,R14
     332  2       LD     R14,R15
     334  2       DEC    R15,#12
     336  2       DEC    R15,#2
     338  4       CALL   P:140
     33C  4       STB    L:65523(R14),RL2
     340  4       LDB    RL7,L:65523(R14)
     344  4       CALL   P:630
     348  4       LDB    RL2,L:65523(R14)
     34C  2       LD     R15,R14
     34E  2       POP    R14,@R15
     350  2       RET    TRUE

Procedure 13

     352  2       PUSH   @R15,R14
     354  2       LD     R14,R15
     356  2       DEC    R15,#12
     358  2       DEC    R15,#2
     35A  4       CALL   P:222
     35E  4       ST     L:65522(R14),R2
     362  4       LD     R7,L:65522(R14)
     366  4       CALL   P:706
     36A  4       LD     R2,L:65522(R14)
     36E  2       LD     R15,R14
     370  2       POP    R14,@R15
     372  2       RET    TRUE

Procedure 14

     374  2       PUSH   @R15,R14
     376  2       LD     R14,R15
     378  2       DEC    R15,#12
     37A  2       PUSH   @R15,R7
     37C          LABEL  LABEL 393
     37C  6       CPB    L:65523(R14),#0
     382  2       JR     EQ,+%8
     384  4       CALL   P:140
     388  2       LDB    RL7,RL2
     38A  4       CALL   P:630
     38E  4       DECB   L:65523(R14),#1
     392  2       JR     TRUE,-%C
     394          LABEL  LABEL 405
     394  2       LD     R15,R14
     396  2       POP    R14,@R15
     398  2       RET    TRUE

Procedure 15

     39A  2       PUSH   @R15,R14
     39C  2       LD     R14,R15
     39E  2       DEC    R15,#12
     3A0  6       LDM    L:65524(R14),R8,#5
     3A6  2       PUSH   @R15,R6
     3A8  2       PUSH   @R15,R7
     3AA          LABEL  LABEL 408
     3AA  6       CPB    L:65523(R14),#0
     3B0  2       JR     EQ,+%A
     3B2  4       CALL   P:140
     3B6  4       LD     R13,L:65520(R14)
     3BA  2       STB    @R13,RL2
     3BC  4       INC    L:65520(R14),#1
     3C0  4       DECB   L:65523(R14),#1
     3C4  2       JR     TRUE,-%E
     3C6          LABEL  LABEL 422
     3C6  6       LDM    R8,L:65524(R14),#5
     3CC  2       LD     R15,R14
     3CE  2       POP    R14,@R15
     3D0  2       RET    TRUE

Procedure 16

     3D2  2       PUSH   @R15,R14
     3D4  2       LD     R14,R15
     3D6  2       DEC    R15,#12
     3D8  6       LDM    L:65524(R14),R8,#5
     3DE  2       PUSH   @R15,R6
     3E0  2       PUSH   @R15,R7
     3E2          LABEL  LABEL 425
     3E2  6       CPB    L:65523(R14),#0
     3E8  2       JR     EQ,+%A
     3EA  4       LD     R13,L:65520(R14)
     3EE  2       LDB    RL7,@R13
     3F0  4       CALL   P:630
     3F4  4       INC    L:65520(R14),#1
     3F8  4       DECB   L:65523(R14),#1
     3FC  2       JR     TRUE,-%E
     3FE          LABEL  LABEL 439
     3FE  6       LDM    R8,L:65524(R14),#5
     404  2       LD     R15,R14
     406  2       POP    R14,@R15
     408  2       RET    TRUE

Procedure 17

     40A  2       PUSH   @R15,R14
     40C  2       LD     R14,R15
     40E  2       DEC    R15,#12
     410  6       LDM    L:65524(R14),R8,#5
     416  2       DEC    R15,#2
     418  4       LD     R13,G:52
     41C  4       ST     L:65522(R14),R13
     420  4       LD     R2,L:65522(R14)
     424  6       LDM    R8,L:65524(R14),#5
     42A  2       LD     R15,R14
     42C  2       POP    R14,@R15
     42E  2       RET    TRUE

Procedure 18

     430  2       PUSH   @R15,R14
     432  2       LD     R14,R15
     434  2       DEC    R15,#12
     436  6       ST     G:52,#0
     43C  6       ST     G:566,#0
     442  6       ST     G:568,#0
     448  6       ST     G:1596,#0
     44E  6       ST     G:1598,#0
     454  6       ST     G:1082,#0
     45A  6       ST     G:2112,#0
     460  2       LD     R15,R14
     462  2       POP    R14,@R15
     464  2       RET    TRUE

Procedure 19

     466  2       PUSH   @R15,R14
     468  2       LD     R14,R15
     46A  2       DEC    R15,#12
     46C  2       LDB    RL1,RH7
     46E  2       PUSH   @R15,R1
     470  2       PUSH   @R15,R7
     472  6       CPB    L:65521(R14),#8
     478  2       JR     NE,+%5
     47A  4       LDB    RL7,L:65523(R14)
     47E  4       CALL   P:744
     482  2       JR     TRUE,+%7
     484          LABEL  LABEL 479
     484  4       LDB    RL7,L:65521(R14)
     488  4       LDA    R6,L:65523(R14)
     48C  2       LDK    R5,#1
     48E  4       CALL   E:2
     492          LABEL  LABEL 485
     492  2       LD     R15,R14
     494  2       POP    R14,@R15
     496  2       RET    TRUE

Procedure 20

     498  2       PUSH   @R15,R14
     49A  2       LD     R14,R15
     49C  2       DEC    R15,#12
     49E  2       LDB    RL1,RH7
     4A0  2       PUSH   @R15,R1
     4A2  2       PUSH   @R15,R7
     4A4          LABEL  LABEL 488
     4A4  6       CPB    L:65523(R14),#0
     4AA  2       JR     EQ,+%9
     4AC  4       LDB    RL7,L:65521(R14)
     4B0  4       LDB    RH7,#32
     4B4  4       CALL   P:1126
     4B8  4       DECB   L:65523(R14),#1
     4BC  2       JR     TRUE,-%D
     4BE          LABEL  LABEL 501
     4BE  2       LD     R15,R14
     4C0  2       POP    R14,@R15
     4C2  2       RET    TRUE

End of Listing
