U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       CPB    E:0,#4
       C  2       JR     ULT,+%3
       E  4       CALL   E:1
      12  2       JR     TRUE,+%2
      14          LABEL  LABEL 10
      14  4       INCB   E:0,#1
      18          LABEL  LABEL 12
      18  2       LD     R15,R14
      1A  2       POP    R14,@R15
      1C  2       RET    TRUE

Procedure 1

      1E  2       PUSH   @R15,R14
      20  2       LD     R14,R15
      22  2       DEC    R15,#12
      24  4       LDB    RL7,#4
      28  4       CALL   E:2
      2C  4       CALL   E:3
      30          LABEL  LABEL 19
      30  4       LDB    RH7,E:4
      34  4       LDA    R13,G:50
      38  2       LDK    R12,#6
      3A  4       CPIRB  RH7,@R13,R12,EQ
      3E  4       SLA    R12,#1
      42  4       LD     R13,G:56(R12)
      46  2       JP     TRUE,@R13
      48          LABEL  LABEL 25
      48  2       JR     TRUE,+%3
      4A          LABEL  LABEL 27
      4A  4       CALL   E:1
      4E  2       JR     TRUE,-%10
      50          LABEL  LABEL 47
      50  4       CALL   P:0
      54  2       LD     R15,R14
      56  2       POP    R14,@R15
      58  2       RET    TRUE

Procedure 2

      5A  2       PUSH   @R15,R14
      5C  2       LD     R14,R15
      5E  2       DEC    R15,#12
      60  2       PUSH   @R15,R7
      62  4       LDB    RL7,#5
      66  4       CALL   E:2
      6A  4       CALL   E:3
      6E          LABEL  LABEL 55
      6E  4       LDB    RH7,L:65523(R14)
      72  4       CPB    RH7,E:4
      76  2       JR     EQ,+%3
      78  4       CALL   E:1
      7C  2       JR     TRUE,-%8
      7E          LABEL  LABEL 64
      7E  4       CALL   P:0
      82  2       LD     R15,R14
      84  2       POP    R14,@R15
      86  2       RET    TRUE

Procedure 3

      88  2       PUSH   @R15,R14
      8A  2       LD     R14,R15
      8C  2       DEC    R15,#16
      8E  4       LDB    RL7,#6
      92  4       CALL   E:2
      96  4       CALL   E:3
      9A  4       CALL   P:0
      9E          LABEL  LABEL 75
      9E  4       LDB    RH7,E:4
      A2  4       LDA    R13,G:68
      A6  2       LDK    R12,#15
      A8  4       CPIRB  RH7,@R13,R12,EQ
      AC  4       SLA    R12,#1
      B0  4       LD     R13,G:84(R12)
      B4  2       JP     TRUE,@R13
      B6          LABEL  LABEL 81
      B6  2       JR     TRUE,+%34
      B8          LABEL  LABEL 83
      B8  4       CALL   E:1
      BC  2       JR     TRUE,+%31
      BE          LABEL  LABEL 87
      BE  4       CALL   E:1
      C2  6       CPB    E:4,#1
      C8  2       JR     NE,+%1B
      CA  4       CALL   E:5
      CE  4       ST     L:65520(R14),R2
      D2  4       CP     R2,#0
      D6  2       JR     EQ,+%14
      D8  4       LD     R7,L:65520(R14)
      DC  4       CALL   E:6
      E0  4       CPB    RL2,#10
      E4  2       JR     NE,+%D
      E6  4       CALL   E:1
      EA  6       CPB    E:4,#9
      F0  2       JR     NE,+%17
      F2  4       LDB    RL7,#10
      F6  4       CALL   P:90
      FA  4       CALL   E:1
      FE  2       JR     TRUE,+%10
     100          LABEL  LABEL 123
     100  4       LD     R7,E:7
     104  4       CALL   E:8
     108  4       ST     L:65520(R14),R2
     10C  4       ST     L:65522(R14),R3
     110  4       ST     L:65522(R14),R4
     114  4       ST     L:65522(R14),R5
     118  2       JR     TRUE,+%3
     11A          LABEL  LABEL 139
     11A  4       CALL   E:1
     11E  2       JR     TRUE,-%41
     120          LABEL  LABEL 186
     120  2       LD     R15,R14
     122  2       POP    R14,@R15
     124  2       RET    TRUE

Procedure 4

     126  2       PUSH   @R15,R14
     128  2       LD     R14,R15
     12A  2       DEC    R15,#12
     12C  2       DEC    R15,#2
     12E  4       LDB    RL7,#20
     132  4       CALL   E:2
     136  4       CALL   E:3
     13A  4       LDB    RH7,E:4
     13E  4       LDA    R13,G:114
     142  2       LDK    R12,#5
     144  4       CPIRB  RH7,@R13,R12,EQ
     148  4       SLA    R12,#1
     14C  4       LD     R13,G:120(R12)
     150  2       JP     TRUE,@R13
     152          LABEL  LABEL 201
     152  4       CALL   E:9
     156  4       CPB    RL2,#1
     15A  2       JR     NE,+%3
     15C  2       XORB   RL7,RL7
     15E  4       CALL   E:10
     162          LABEL  LABEL 210
     162  4       LDB    RH7,E:4
     166  4       STB    L:65523(R14),RH7
     16A  4       CALL   E:1
     16E  2       JR     TRUE,+%A
     170          LABEL  LABEL 218
     170  4       LDB    RH7,E:4
     174  4       STB    L:65523(R14),RH7
     178  4       CALL   E:1
     17C  2       JR     TRUE,+%3
     17E          LABEL  LABEL 226
     17E  6       STB    L:65523(R14),#255
     184          LABEL  LABEL 244
     184  4       LDB    RL2,L:65523(R14)
     188  2       LD     R15,R14
     18A  2       POP    R14,@R15
     18C  2       RET    TRUE

Procedure 5

     18E  2       PUSH   @R15,R14
     190  2       LD     R14,R15
     192  2       DEC    R15,#12
     194  2       DEC    R15,#2
     196  4       LDB    RL7,#19
     19A  4       CALL   E:2
     19E  4       CALL   E:3
     1A2  4       LDB    RH7,E:4
     1A6  4       LDA    R13,G:130
     1AA  2       LDK    R12,#5
     1AC  4       CPIRB  RH7,@R13,R12,EQ
     1B0  4       SLA    R12,#1
     1B4  4       LD     R13,G:136(R12)
     1B8  2       JP     TRUE,@R13
     1BA          LABEL  LABEL 258
     1BA  4       LDB    RH7,E:4
     1BE  4       STB    L:65523(R14),RH7
     1C2  4       CALL   E:1
     1C6  2       JR     TRUE,+%3
     1C8          LABEL  LABEL 266
     1C8  6       STB    L:65523(R14),#255
     1CE          LABEL  LABEL 284
     1CE  4       LDB    RL2,L:65523(R14)
     1D2  2       LD     R15,R14
     1D4  2       POP    R14,@R15
     1D6  2       RET    TRUE

Procedure 6

     1D8  2       PUSH   @R15,R14
     1DA  2       LD     R14,R15
     1DC  2       DEC    R15,#12
     1DE  2       DEC    R15,#2
     1E0  4       LDB    RL7,#18
     1E4  4       CALL   E:2
     1E8  4       CALL   E:3
     1EC  4       LDB    RH7,E:4
     1F0  4       LDA    R13,G:146
     1F4  2       LDK    R12,#7
     1F6  4       CPIRB  RH7,@R13,R12,EQ
     1FA  4       SLA    R12,#1
     1FE  4       LD     R13,G:154(R12)
     202  2       JP     TRUE,@R13
     204          LABEL  LABEL 298
     204  4       LDB    RH7,E:4
     208  4       STB    L:65523(R14),RH7
     20C  4       CALL   E:1
     210  2       JR     TRUE,+%3
     212          LABEL  LABEL 306
     212  6       STB    L:65523(R14),#255
     218          LABEL  LABEL 330
     218  4       LDB    RL2,L:65523(R14)
     21C  2       LD     R15,R14
     21E  2       POP    R14,@R15
     220  2       RET    TRUE

Procedure 7

     222  2       PUSH   @R15,R14
     224  2       LD     R14,R15
     226  2       DEC    R15,#12
     228  2       DEC    R15,#2
     22A  4       LDB    RL7,#17
     22E  4       CALL   E:2
     232  4       CALL   E:3
     236  4       LDB    RH7,E:4
     23A  4       LDA    R13,G:168
     23E  2       LDK    R12,#7
     240  4       CPIRB  RH7,@R13,R12,EQ
     244  4       SLA    R12,#1
     248  4       LD     R13,G:176(R12)
     24C  2       JP     TRUE,@R13
     24E          LABEL  LABEL 344
     24E  4       LDB    RH7,E:4
     252  4       STB    L:65523(R14),RH7
     256  4       CALL   E:1
     25A  2       JR     TRUE,+%3
     25C          LABEL  LABEL 352
     25C  6       STB    L:65523(R14),#255
     262          LABEL  LABEL 376
     262  4       LDB    RL2,L:65523(R14)
     266  2       LD     R15,R14
     268  2       POP    R14,@R15
     26A  2       RET    TRUE

Procedure 8

     26C  2       PUSH   @R15,R14
     26E  2       LD     R14,R15
     270  2       DEC    R15,#16
     272  6       LDM    L:65524(R14),R8,#5
     278  2       DEC    R15,#4
     27A  4       LDB    RL7,#13
     27E  4       CALL   E:2
     282  4       CALL   E:3
     286  4       CALL   E:11
     28A  4       STB    L:65517(R14),RL2
     28E  4       ST     L:65518(R14),R3
     292  4       CPB    RL2,#255
     296  2       JR     EQ,+%3E
     298          LABEL  LABEL 397
     298  4       CALL   P:294
     29C  4       STB    L:65520(R14),RL2
     2A0  4       CPB    RL2,#255
     2A4  2       JR     EQ,+%37
     2A6  4       CALL   E:11
     2AA  4       STB    L:65517(R14),RL2
     2AE  4       ST     L:65522(R14),R3
     2B2  4       CPB    RL2,#255
     2B6  2       JR     EQ,+%29
     2B8  4       LDB    RH7,L:65520(R14)
     2BC  4       LDA    R13,G:190
     2C0  2       LDK    R12,#5
     2C2  4       CPIRB  RH7,@R13,R12,EQ
     2C6  4       SLA    R12,#1
     2CA  4       LD     R13,G:196(R12)
     2CE  2       JP     TRUE,@R13
     2D0          LABEL  LABEL 425
     2D0  4       LD     R13,L:65518(R14)
     2D4  4       ADD    R13,L:65522(R14)
     2D8  4       ST     L:65518(R14),R13
     2DC  2       JR     TRUE,-%23
     2DE          LABEL  LABEL 431
     2DE  4       LD     R13,L:65518(R14)
     2E2  4       SUB    R13,L:65522(R14)
     2E6  4       ST     L:65518(R14),R13
     2EA  2       JR     TRUE,-%2A
     2EC          LABEL  LABEL 437
     2EC  4       LD     R13,L:65518(R14)
     2F0  4       OR     R13,L:65522(R14)
     2F4  4       ST     L:65518(R14),R13
     2F8  2       JR     TRUE,-%31
     2FA          LABEL  LABEL 445
     2FA  4       LD     R13,L:65518(R14)
     2FE  4       XOR    R13,L:65522(R14)
     302  4       ST     L:65518(R14),R13
     306  2       JR     TRUE,-%38
     308          LABEL  LABEL 453
     308  2       JR     TRUE,-%39
     30A          LABEL  LABEL 468
     30A  4       LDB    RL7,#112
     30E  4       CALL   E:12
     312  2       JR     TRUE,-%3E
     314          LABEL  LABEL 474
     314  4       LDB    RL2,L:65517(R14)
     318  4       LD     R3,L:65518(R14)
     31C  6       LDM    R8,L:65524(R14),#5
     322  2       LD     R15,R14
     324  2       POP    R14,@R15
     326  2       RET    TRUE

End of Listing
