U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  4       SUB    R15,#68
       8  2       PUSHL  @RR14,RR2
       A  2       PUSHL  @RR14,RR4
       C  2       PUSH   @RR14,R7
       E  2       DEC    R15,#2
      10  8       CP     L:65458(R13),#1
      18  2       JR     NE,+%5
      1A  8       ST     G:0,#1
      22  2       JR     TRUE,+%18
      24          LABEL  LABEL 12
      24  8       CP     L:65458(R13),#2
      2C  2       JR     NE,+%5
      2E  8       ST     G:0,#2
      36  2       JR     TRUE,+%E
      38          LABEL  LABEL 22
      38  8       CP     L:65458(R13),#3
      40  2       JR     NE,+%5
      42  8       ST     G:0,#3
      4A  2       JR     TRUE,+%4
      4C          LABEL  LABEL 32
      4C  8       ST     G:0,#4
      54          LABEL  LABEL 35
      54  6       LD     R2,L:65456(R13)
      5A  2       LDL    RR14,RR12
      5C  2       POPL   RR12,@RR14
      5E  2       RET    TRUE

Procedure 1

      60  2       PUSHL  @RR14,RR12
      62  2       LDL    RR12,RR14
      64  4       SUB    R15,#68
      68  2       PUSHL  @RR14,RR2
      6A  2       PUSHL  @RR14,RR4
      6C  2       PUSH   @RR14,R7
      6E  2       DEC    R15,#2
      70  8       CP     L:65458(R13),#1
      78  2       JR     NE,+%0
      7A          LABEL  LABEL 44
      7A  8       CP     L:65458(R13),#1
      82  2       JR     EQ,+%0
      84          LABEL  LABEL 49
      84  8       CP     L:65458(R13),#1
      8C  2       JR     EQ,+%4
      8E  8       ST     G:0,#1
      96          LABEL  LABEL 57
      96  8       CP     L:65458(R13),#1
      9E  2       JR     NE,+%4
      A0  8       ST     G:0,#1
      A8          LABEL  LABEL 65
      A8  6       LD     R2,L:65456(R13)
      AE  2       LDL    RR14,RR12
      B0  2       POPL   RR12,@RR14
      B2  2       RET    TRUE

Procedure 2

      B4  2       PUSHL  @RR14,RR12
      B6  2       LDL    RR12,RR14
      B8  4       SUB    R15,#68
      BC  2       PUSHL  @RR14,RR2
      BE  2       PUSHL  @RR14,RR4
      C0  2       PUSH   @RR14,R7
      C2  2       DEC    R15,#2
      C4          LABEL  LABEL 69
      C4  2       JR     TRUE,-%1
      C6  6       LD     R2,L:65456(R13)
      CC  2       LDL    RR14,RR12
      CE  2       POPL   RR12,@RR14
      D0  2       RET    TRUE

Procedure 3

      D2  2       PUSHL  @RR14,RR12
      D4  2       LDL    RR12,RR14
      D6  4       SUB    R15,#68
      DA  2       PUSHL  @RR14,RR2
      DC  2       PUSHL  @RR14,RR4
      DE  2       PUSH   @RR14,R7
      E0  2       DEC    R15,#2
      E2          LABEL  LABEL 75
      E2  6       LD     R2,L:65456(R13)
      E8  2       LDL    RR14,RR12
      EA  2       POPL   RR12,@RR14
      EC  2       RET    TRUE

Procedure 4

      EE  2       PUSHL  @RR14,RR12
      F0  2       LDL    RR12,RR14
      F2  4       SUB    R15,#68
      F6  2       PUSHL  @RR14,RR2
      F8  2       PUSHL  @RR14,RR4
      FA  2       PUSH   @RR14,R7
      FC  2       DEC    R15,#2
      FE          LABEL  LABEL 79
      FE  6       INC    G:0,#1
     104  8       CP     G:0,#10
     10C  2       JR     LE,-%8
     10E  6       LD     R2,L:65456(R13)
     114  2       LDL    RR14,RR12
     116  2       POPL   RR12,@RR14
     118  2       RET    TRUE

Procedure 5

     11A  2       PUSHL  @RR14,RR12
     11C  2       LDL    RR12,RR14
     11E  4       SUB    R15,#68
     122  2       PUSHL  @RR14,RR2
     124  2       PUSHL  @RR14,RR4
     126  2       PUSH   @RR14,R7
     128  2       DEC    R15,#2
     12A          LABEL  LABEL 90
     12A  6       INC    G:0,#1
     130  8       CP     G:0,#10
     138  2       JR     LE,-%8
     13A  6       LD     R2,L:65456(R13)
     140  2       LDL    RR14,RR12
     142  2       POPL   RR12,@RR14
     144  2       RET    TRUE

Procedure 6

     146  2       PUSHL  @RR14,RR12
     148  2       LDL    RR12,RR14
     14A  4       SUB    R15,#68
     14E  2       PUSHL  @RR14,RR2
     150  2       PUSHL  @RR14,RR4
     152  2       PUSH   @RR14,R7
     154  2       DEC    R15,#2
     156          LABEL  LABEL 101
     156  8       CP     G:0,#1
     15E  2       JR     EQ,+%25
     160  8       CP     G:0,#2
     168  2       JR     EQ,+%1C
     16A  8       CP     G:0,#3
     172  2       JR     EQ,-%F
     174  8       CP     G:0,#4
     17C  2       JR     EQ,-%14
     17E  8       CP     G:0,#5
     186  2       JR     EQ,+%9
     188  8       CP     G:0,#6
     190  2       JR     EQ,-%1E
     192  6       INC    G:0,#1
     198  2       JR     TRUE,-%22
     19A          LABEL  LABEL 135
     19A  6       INC    L:65468(R13),#1
     1A0  2       JR     TRUE,-%26
     1A2          LABEL  LABEL 139
     1A2  6       INC    L:65458(R13),#1
     1A8  2       JR     TRUE,-%2A
     1AA          LABEL  LABEL 143
     1AA  6       LD     R2,L:65456(R13)
     1B0  2       LDL    RR14,RR12
     1B2  2       POPL   RR12,@RR14
     1B4  2       RET    TRUE

Procedure 7

     1B6  2       PUSHL  @RR14,RR12
     1B8  2       LDL    RR12,RR14
     1BA  4       SUB    R15,#68
     1BE  8       LDM    L:65524(R13),R8,#5
     1C6  2       PUSHL  @RR14,RR2
     1C8  2       PUSHL  @RR14,RR4
     1CA  2       PUSH   @RR14,R7
     1CC  2       DEC    R15,#2
     1CE          LABEL  LABEL 147
     1CE  6       LD     R11,G:0
     1D4  6       LDA    RR8,G:62
     1DA  2       LDK    R10,#4
     1DC  4       CPIR   R11,@RR8,R10,EQ
     1E0  4       SLA    R10,#2
     1E4  6       LDL    RR8,G:70(R10)
     1EA  2       JP     TRUE,@RR8
     1EC          LABEL  LABEL 153
     1EC  2       JR     TRUE,+%A
     1EE          LABEL  LABEL 155
     1EE  2       JR     TRUE,-%11
     1F0          LABEL  LABEL 157
     1F0  2       JR     TRUE,+%C
     1F2          LABEL  LABEL 159
     1F2  8       ST     G:0,#0
     1FA  6       INC    G:0,#1
     200  2       JR     TRUE,-%1A
     202          LABEL  LABEL 178
     202  8       ST     G:0,#5
     20A          LABEL  LABEL 181
     20A  6       LD     R2,L:65456(R13)
     210  8       LDM    R8,L:65524(R13),#5
     218  2       LDL    RR14,RR12
     21A  2       POPL   RR12,@RR14
     21C  2       RET    TRUE

Procedure 8

     21E  2       PUSHL  @RR14,RR12
     220  2       LDL    RR12,RR14
     222  4       SUB    R15,#68
     226  2       PUSHL  @RR14,RR2
     228  2       PUSHL  @RR14,RR4
     22A  2       PUSH   @RR14,R7
     22C  2       DEC    R15,#2
     22E  8       CP     L:65458(R13),#0
     236  2       JR     EQ,+%12
     238  8       ST     G:0,#1
     240  8       CP     G:0,#0
     248  2       JR     NE,+%5
     24A  8       ST     L:65456(R13),#1
     252  2       JR     TRUE,+%4
     254          LABEL  LABEL 203
     254  8       ST     L:65456(R13),#2
     25C          LABEL  LABEL 206
     25C  6       LD     R2,L:65456(R13)
     262  2       LDL    RR14,RR12
     264  2       POPL   RR12,@RR14
     266  2       RET    TRUE

Procedure 9

     268  2       PUSHL  @RR14,RR12
     26A  2       LDL    RR12,RR14
     26C  4       SUB    R15,#68
     270  2       PUSHL  @RR14,RR2
     272  2       PUSHL  @RR14,RR4
     274  2       PUSH   @RR14,R7
     276  2       DEC    R15,#2
     278          LABEL  LABEL 210
     278  8       CP     G:0,#1
     280  2       JR     NE,+%A
     282  8       CP     L:65468(R13),#2
     28A  2       JR     EQ,+%B
     28C  8       CP     L:65458(R13),#3
     294  2       JR     EQ,+%6
     296          LABEL  LABEL 224
     296          LABEL  LABEL 224
     296  8       CP     G:0,#4
     29E  2       JR     NE,-%5
     2A0  2       JR     TRUE,-%15
     2A2          LABEL  LABEL 231
     2A2  6       LD     R2,L:65456(R13)
     2A8  2       LDL    RR14,RR12
     2AA  2       POPL   RR12,@RR14
     2AC  2       RET    TRUE

Procedure 10

     2AE  2       PUSHL  @RR14,RR12
     2B0  2       LDL    RR12,RR14
     2B2  4       SUB    R15,#68
     2B6  2       PUSHL  @RR14,RR2
     2B8  2       PUSHL  @RR14,RR4
     2BA  2       PUSH   @RR14,R7
     2BC  2       DEC    R15,#2
     2BE  8       CP     G:0,#0
     2C6  2       JR     NE,+%18
     2C8  8       CP     G:0,#1
     2D0  2       JR     NE,+%13
     2D2  8       CP     G:0,#2
     2DA  2       JR     NE,+%E
     2DC  8       CP     G:0,#3
     2E4  2       JR     NE,+%9
     2E6  8       CP     G:0,#4
     2EE  2       JR     NE,+%4
     2F0  8       ST     L:65468(R13),#1
     2F8          LABEL  LABEL 263
     2F8  6       LD     R2,L:65456(R13)
     2FE  2       LDL    RR14,RR12
     300  2       POPL   RR12,@RR14
     302  2       RET    TRUE

Procedure 11

     304  2       PUSHL  @RR14,RR12
     306  2       LDL    RR12,RR14
     308  4       SUB    R15,#68
     30C  2       PUSHL  @RR14,RR2
     30E  2       PUSHL  @RR14,RR4
     310  2       PUSH   @RR14,R7
     312  2       DEC    R15,#2
     314          LABEL  LABEL 267
     314  8       CP     G:0,#1
     31C  2       JR     EQ,+%0
     31E          LABEL  LABEL 272
     31E  6       LD     R2,L:65456(R13)
     324  2       LDL    RR14,RR12
     326  2       POPL   RR12,@RR14
     328  2       RET    TRUE

Procedure 12

     32A  2       PUSHL  @RR14,RR12
     32C  2       LDL    RR12,RR14
     32E  4       SUB    R15,#68
     332  2       PUSHL  @RR14,RR2
     334  2       PUSHL  @RR14,RR4
     336  2       PUSH   @RR14,R7
     338  2       DEC    R15,#2
     33A  8       CP     G:0,#0
     342  2       JR     NE,+%3B
     344  8       CP     G:0,#1
     34C  2       JR     NE,+%36
     34E  8       CP     G:0,#2
     356  2       JR     NE,+%31
     358  8       CP     G:0,#3
     360  2       JR     NE,+%2C
     362  8       CP     G:0,#4
     36A  2       JR     NE,+%27
     36C  8       CP     G:0,#5
     374  2       JR     NE,+%22
     376  8       CP     G:0,#6
     37E  2       JR     NE,+%1D
     380  8       CP     G:0,#7
     388  2       JR     NE,+%18
     38A  8       CP     G:0,#8
     392  2       JR     NE,+%13
     394  8       CP     G:0,#9
     39C  2       JR     NE,+%E
     39E  8       CP     G:0,#10
     3A6  2       JR     NE,+%9
     3A8  8       CP     G:0,#11
     3B0  2       JR     NE,+%4
     3B2  8       ST     L:65468(R13),#1
     3BA          LABEL  LABEL 339
     3BA  6       LD     R2,L:65456(R13)
     3C0  2       LDL    RR14,RR12
     3C2  2       POPL   RR12,@RR14
     3C4  2       RET    TRUE

Procedure 13

     3C6  2       PUSHL  @RR14,RR12
     3C8  2       LDL    RR12,RR14
     3CA  4       SUB    R15,#68
     3CE  2       PUSHL  @RR14,RR2
     3D0  2       PUSHL  @RR14,RR4
     3D2  2       PUSH   @RR14,R7
     3D4  2       DEC    R15,#2
     3D6          LABEL  LABEL 343
     3D6  8       CP     G:0,#1
     3DE  2       JR     EQ,+%0
     3E0          LABEL  LABEL 348
     3E0  6       LD     R2,L:65456(R13)
     3E6  2       LDL    RR14,RR12
     3E8  2       POPL   RR12,@RR14
     3EA  2       RET    TRUE

End of Listing
