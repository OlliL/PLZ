U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       CPB    G:133,#20
       C  2       JR     ULT,+%4
       E  4       LDB    RL7,#151
      12  4       CALL   E:0
      16          LABEL  LABEL 13
      16  4       INCB   G:133,#1
      1A  4       LDB    RL7,G:133
      1E  2       DECB   RL7,#1
      20  2       XORB   RH7,RH7
      22  4       SLA    R7,#2
      26  4       LDB    RL6,G:133
      2A  2       XORB   RH6,RH6
      2C  4       SLA    R6,#2
      30  4       LDB    RH7,G:49(R7)
      34  4       STB    G:49(R6),RH7
      38  4       LDB    RL7,G:133
      3C  2       DECB   RL7,#1
      3E  2       XORB   RH7,RH7
      40  4       SLA    R7,#2
      44  4       LDB    RL6,G:133
      48  2       XORB   RH6,RH6
      4A  4       SLA    R6,#2
      4E  4       LDB    RH7,G:49+1(R7)
      52  4       STB    G:49+1(R6),RH7
      56  4       LDB    RL7,G:133
      5A  2       DECB   RL7,#1
      5C  2       XORB   RH7,RH7
      5E  4       SLA    R7,#2
      62  4       LDB    RL6,G:133
      66  2       XORB   RH6,RH6
      68  4       SLA    R6,#2
      6C  4       LDB    RH7,G:49+2(R7)
      70  4       STB    G:49+2(R6),RH7
      74  4       LDB    RL7,G:133
      78  2       DECB   RL7,#1
      7A  2       XORB   RH7,RH7
      7C  4       SLA    R7,#2
      80  4       LDB    RL6,G:133
      84  2       XORB   RH6,RH6
      86  4       SLA    R6,#2
      8A  4       LDB    RH7,G:49+3(R7)
      8E  4       STB    G:49+3(R6),RH7
      92  2       LD     R15,R14
      94  2       POP    R14,@R15
      96  2       RET    TRUE

Procedure 1

      98  2       PUSH   @R15,R14
      9A  2       LD     R14,R15
      9C  2       DEC    R15,#12
      9E  6       CPB    G:133,#0
      A4  2       JR     ULE,+%3
      A6  4       DECB   G:133,#1
      AA  2       JR     TRUE,+%4
      AC          LABEL  LABEL 115
      AC  4       LDB    RL7,#152
      B0  4       CALL   E:0
      B4          LABEL  LABEL 120
      B4  2       LD     R15,R14
      B6  2       POP    R14,@R15
      B8  2       RET    TRUE

Procedure 2

      BA  2       PUSH   @R15,R14
      BC  2       LD     R14,R15
      BE  2       DEC    R15,#12
      C0  6       CPB    G:133,#20
      C6  2       JR     ULT,+%4
      C8  4       LDB    RL7,#151
      CC  4       CALL   E:0
      D0          LABEL  LABEL 134
      D0  4       INCB   G:133,#1
      D4  4       LDB    RL7,G:133
      D8  2       XORB   RH7,RH7
      DA  4       SLA    R7,#2
      DE  4       LDB    RH6,G:49
      E2  4       STB    G:49(R7),RH6
      E6  4       LDB    RL7,G:133
      EA  2       XORB   RH7,RH7
      EC  4       SLA    R7,#2
      F0  4       LDB    RH6,G:50
      F4  4       STB    G:49+1(R7),RH6
      F8  4       LDB    RL7,G:133
      FC  2       XORB   RH7,RH7
      FE  4       SLA    R7,#2
     102  4       LDB    RH6,G:51
     106  4       STB    G:49+2(R7),RH6
     10A  4       LDB    RL7,G:133
     10E  2       XORB   RH7,RH7
     110  4       SLA    R7,#2
     114  4       LDB    RH6,G:52
     118  4       STB    G:49+3(R7),RH6
     11C  2       LD     R15,R14
     11E  2       POP    R14,@R15
     120  2       RET    TRUE

Procedure 3

     122  2       PUSH   @R15,R14
     124  2       LD     R14,R15
     126  2       DEC    R15,#12
     128  2       DEC    R15,#2
     12A  4       LDB    RL7,G:133
     12E  2       XORB   RH7,RH7
     130  4       SLA    R7,#2
     134  4       LDB    RH7,G:49(R7)
     138  4       CPB    RH7,G:49
     13C  2       JR     NE,+%22
     13E  4       LDB    RL7,G:133
     142  2       XORB   RH7,RH7
     144  4       SLA    R7,#2
     148  4       LDB    RH7,G:49+1(R7)
     14C  4       CPB    RH7,G:50
     150  2       JR     NE,+%18
     152  4       LDB    RL7,G:133
     156  2       XORB   RH7,RH7
     158  4       SLA    R7,#2
     15C  4       LDB    RH7,G:49+2(R7)
     160  4       CPB    RH7,G:51
     164  2       JR     NE,+%E
     166  4       LDB    RL7,G:133
     16A  2       XORB   RH7,RH7
     16C  4       SLA    R7,#2
     170  4       LDB    RH7,G:49+3(R7)
     174  4       CPB    RH7,G:52
     178  2       JR     NE,+%4
     17A  6       STB    L:65523(R14),#1
     180  2       JR     TRUE,+%3
     182          LABEL  LABEL 246
     182  6       STB    L:65523(R14),#0
     188          LABEL  LABEL 248
     188  4       LDB    RL2,L:65523(R14)
     18C  2       LD     R15,R14
     18E  2       POP    R14,@R15
     190  2       RET    TRUE

Procedure 4

     192  2       PUSH   @R15,R14
     194  2       LD     R14,R15
     196  2       DEC    R15,#12
     198  6       STB    G:133,#0
     19E  6       STB    G:49,#0
     1A4  6       STB    G:50,#0
     1AA  6       STB    G:51,#0
     1B0  6       CPB    E:1,#1
     1B6  2       JR     NE,+%6
     1B8  4       LDB    RH7,#15
     1BC  2       DECB   RH7,#16
     1BE  4       STB    G:52,RH7
     1C2  2       JR     TRUE,+%6
     1C4          LABEL  LABEL 271
     1C4  4       LDB    RH7,#48
     1C8  4       ADDB   RH7,#192
     1CC  4       STB    G:52,RH7
     1D0          LABEL  LABEL 279
     1D0  6       STB    G:134,#0
     1D6  6       STB    G:135,#0
     1DC  6       STB    G:136,#0
     1E2  6       STB    G:137,#0
     1E8  2       LD     R15,R14
     1EA  2       POP    R14,@R15
     1EC  2       RET    TRUE

Procedure 5

     1EE  2       PUSH   @R15,R14
     1F0  2       LD     R14,R15
     1F2  2       DEC    R15,#12
     1F4  6       STB    G:134,#0
     1FA  6       STB    G:135,#0
     200  6       STB    G:136,#0
     206  6       STB    G:137,#0
     20C  2       LD     R15,R14
     20E  2       POP    R14,@R15
     210  2       RET    TRUE

Procedure 6

     212  2       PUSH   @R15,R14
     214  2       LD     R14,R15
     216  2       DEC    R15,#12
     218  2       PUSH   @R15,R6
     21A  2       LDB    RL1,RH7
     21C  2       PUSH   @R15,R1
     21E  2       PUSH   @R15,R7
     220  2       DEC    R15,#8
     222  4       LDB    RH7,L:65519(R14)
     226  4       LDA    R13,G:298
     22A  2       LDK    R12,#5
     22C  4       CPIRB  RH7,@R13,R12,EQ
     230  4       SLA    R12,#1
     234  4       LD     R13,G:304(R12)
     238  2       JP     TRUE,@R13
     23A          LABEL  LABEL 312
     23A  6       ST     L:65510(R14),#15
     240  6       ST     L:65512(R14),#2
     246  2       JR     TRUE,+%15
     248          LABEL  LABEL 320
     248  6       ST     L:65510(R14),#14
     24E  6       ST     L:65512(R14),#4
     254  2       JR     TRUE,+%E
     256          LABEL  LABEL 328
     256  6       ST     L:65510(R14),#12
     25C  6       ST     L:65512(R14),#8
     262  2       JR     TRUE,+%7
     264          LABEL  LABEL 336
     264  6       ST     L:65510(R14),#8
     26A  6       ST     L:65512(R14),#8
     270  2       JR     TRUE,+%0
     272          LABEL  LABEL 344
     272          LABEL  LABEL 357
     272  6       CPB    L:65521(R14),#1
     278  2       JR     NE,+%4
     27A  6       ST     L:65514(R14),#1
     280  2       JR     TRUE,+%3
     282          LABEL  LABEL 366
     282  6       ST     L:65514(R14),#3
     288          LABEL  LABEL 369
     288  6       CPB    L:65523(R14),#1
     28E  2       JR     NE,+%4
     290  6       STB    L:65517(R14),#3
     296  2       JR     TRUE,+%3
     298          LABEL  LABEL 378
     298  6       STB    L:65517(R14),#0
     29E          LABEL  LABEL 380
     29E  4       LD     R2,L:65510(R14)
     2A2  4       LD     R3,L:65512(R14)
     2A6  4       LD     R4,L:65514(R14)
     2AA  4       LDB    RL5,L:65517(R14)
     2AE  2       LD     R15,R14
     2B0  2       POP    R14,@R15
     2B2  2       RET    TRUE

Procedure 7

     2B4  2       PUSH   @R15,R14
     2B6  2       LD     R14,R15
     2B8  4       SUB    R15,#22
     2BC  6       LDM    L:65524(R14),R8,#5
     2C2  2       PUSH   @R15,R6
     2C4  2       LDB    RL1,RH7
     2C6  2       PUSH   @R15,R1
     2C8  2       PUSH   @R15,R7
     2CA  2       DEC    R15,#2
     2CC  6       STB    L:65522(R14),#1
     2D2          LABEL  LABEL 387
     2D2  4       LDB    RL7,L:65509(R14)
     2D6  4       LDB    RH7,L:65511(R14)
     2DA  4       LDB    RL6,L:65513(R14)
     2DE  4       CALL   P:530
     2E2  4       ST     L:65514(R14),R2
     2E6  4       ST     L:65516(R14),R3
     2EA  4       ST     L:65518(R14),R4
     2EE  4       STB    L:65520(R14),RL5
     2F2          LABEL  LABEL 401
     2F2  4       LD     R13,L:65514(R14)
     2F6  4       ST     L:65506(R14),R13
     2FA  4       LDB    RL7,G:133
     2FE  2       XORB   RH7,RH7
     300  4       SLA    R7,#2
     304  4       ADD    R7,L:65518(R14)
     308  4       LDB    RH7,G:49(R7)
     30C  4       STB    L:65521(R14),RH7
     310  6       CP     L:65518(R14),#0
     316  2       JR     NE,+%4
     318  4       ORB    RH7,L:65520(R14)
     31C  4       STB    L:65521(R14),RH7
     320          LABEL  LABEL 426
     320  6       CPB    L:65522(R14),#1
     326  2       JR     NE,+%8
     328  4       LD     R13,L:65518(R14)
     32C  4       LDB    RH7,G:134(R13)
     330  4       ORB    RH7,L:65521(R14)
     334  4       STB    L:65521(R14),RH7
     338          LABEL  LABEL 440
     338          LABEL  LABEL 440
     338  6       CP     L:65506(R14),#0
     33E  2       JR     LE,+%19
     340  4       LD     R13,L:65506(R14)
     344  4       LDB    RH7,G:138(R13)
     348  4       ANDB   RH7,L:65521(R14)
     34C  4       CPB    RH7,#0
     350  2       JR     NE,+%9
     352  4       LD     R12,L:65518(R14)
     356  4       SLL    R12,#8
     35A  4       ADD    R12,L:65506(R14)
     35E  4       ST     L:65506(R14),R12
     362  2       JR     TRUE,+%19
     364          LABEL  LABEL 468
     364  4       LD     R13,L:65506(R14)
     368  4       SUB    R13,L:65516(R14)
     36C  4       ST     L:65506(R14),R13
     370  2       JR     TRUE,-%1D
     372          LABEL  LABEL 474
     372  6       CP     L:65518(R14),#0
     378  2       JR     ULE,+%3
     37A  4       DEC    L:65518(R14),#1
     37E  2       JR     TRUE,-%47
     380          LABEL  LABEL 482
     380  6       CPB    L:65522(R14),#1
     386  2       JR     NE,+%4
     388  6       STB    L:65522(R14),#0
     38E  2       JR     TRUE,-%5F
     390          LABEL  LABEL 490
     390  6       ST     L:65506(R14),#0
     396          LABEL  LABEL 492
     396  4       LD     R2,L:65506(R14)
     39A  6       LDM    R8,L:65524(R14),#5
     3A0  2       LD     R15,R14
     3A2  2       POP    R14,@R15
     3A4  2       RET    TRUE

Procedure 8

     3A6  2       PUSH   @R15,R14
     3A8  2       LD     R14,R15
     3AA  2       DEC    R15,#14
     3AC  2       PUSH   @R15,R7
     3AE  2       DEC    R15,#2
     3B0  4       LD     R7,L:65520(R14)
     3B4  4       SRL    R7,#8
     3B8  4       STB    L:65522(R14),RL7
     3BC  4       LD     R6,L:65520(R14)
     3C0  4       STB    L:65523(R14),RL6
     3C4  4       LDB    RL5,G:133
     3C8  2       XORB   RH5,RH5
     3CA  4       SLA    R5,#2
     3CE  2       XORB   RH7,RH7
     3D0  2       ADD    R7,R5
     3D2  2       XORB   RH6,RH6
     3D4  4       LDB    RH7,G:49(R7)
     3D8  4       ANDB   RH7,G:138(R6)
     3DC  4       CPB    RH7,#0
     3E0  2       JR     NE,+%4
     3E2  6       STB    L:65519(R14),#1
     3E8  2       JR     TRUE,+%3
     3EA          LABEL  LABEL 538
     3EA  6       STB    L:65519(R14),#0
     3F0          LABEL  LABEL 540
     3F0  4       LDB    RL2,L:65519(R14)
     3F4  2       LD     R15,R14
     3F6  2       POP    R14,@R15
     3F8  2       RET    TRUE

Procedure 9

     3FA  2       PUSH   @R15,R14
     3FC  2       LD     R14,R15
     3FE  2       DEC    R15,#16
     400  2       PUSH   @R15,R6
     402  2       PUSH   @R15,R7
     404  4       LD     R7,L:65516(R14)
     408  4       SRL    R7,#8
     40C  4       STB    L:65520(R14),RL7
     410  4       LD     R6,L:65516(R14)
     414  4       STB    L:65521(R14),RL6
     418  4       LDB    RH7,G:133
     41C  4       STB    L:65522(R14),RH7
     420  6       CPB    L:65519(R14),#1
     426  2       JR     NE,+%3
     428  2       DECB   RH7,#1
     42A  4       STB    L:65522(R14),RH7
     42E          LABEL  LABEL 573
     42E  4       LDB    RL7,L:65522(R14)
     432  2       XORB   RH7,RH7
     434  4       SLA    R7,#2
     438  4       LDB    RL6,L:65520(R14)
     43C  2       XORB   RH6,RH6
     43E  2       ADD    R6,R7
     440  4       LDB    RL7,L:65521(R14)
     444  2       XORB   RH7,RH7
     446  4       LDB    RH6,G:49(R6)
     44A  4       ORB    RH6,G:138(R7)
     44E  4       LDB    RL5,L:65522(R14)
     452  2       XORB   RH5,RH5
     454  4       SLA    R5,#2
     458  4       LDB    RL4,L:65520(R14)
     45C  2       XORB   RH4,RH4
     45E  2       ADD    R4,R5
     460  4       STB    G:49(R4),RH6
     464  2       LD     R15,R14
     466  2       POP    R14,@R15
     468  2       RET    TRUE

Procedure 10

     46A  2       PUSH   @R15,R14
     46C  2       LD     R14,R15
     46E  2       DEC    R15,#14
     470  2       PUSH   @R15,R7
     472  4       LD     R7,L:65520(R14)
     476  4       SRL    R7,#8
     47A  4       STB    L:65522(R14),RL7
     47E  4       CPB    RL7,#2
     482  2       JR     EQ,+%3
     484  4       CPB    RL7,#3
     488  2       JR     NE,+%6
     48A          LABEL  LABEL 621
     48A  4       LDB    RL7,E:3
     48E  2       XORB   RH7,RH7
     490  6       STB    E:2(R7),#1
     496          LABEL  LABEL 628
     496  2       LD     R15,R14
     498  2       POP    R14,@R15
     49A  2       RET    TRUE

Procedure 11

     49C  2       PUSH   @R15,R14
     49E  2       LD     R14,R15
     4A0  2       DEC    R15,#14
     4A2  2       PUSH   @R15,R7
     4A4  4       LD     R7,L:65520(R14)
     4A8  4       SRL    R7,#8
     4AC  4       STB    L:65522(R14),RL7
     4B0  4       LD     R6,L:65520(R14)
     4B4  4       STB    L:65523(R14),RL6
     4B8  4       LDB    RL5,G:133
     4BC  2       XORB   RH5,RH5
     4BE  4       SLA    R5,#2
     4C2  2       XORB   RH7,RH7
     4C4  2       ADD    R7,R5
     4C6  2       XORB   RH6,RH6
     4C8  4       LDB    RH6,G:138(R6)
     4CC  2       COMB   RH6
     4CE  4       LDB    RH7,G:49(R7)
     4D2  2       ANDB   RH7,RH6
     4D4  4       LDB    RL5,G:133
     4D8  2       XORB   RH5,RH5
     4DA  4       SLA    R5,#2
     4DE  4       LDB    RL4,L:65522(R14)
     4E2  2       XORB   RH4,RH4
     4E4  2       ADD    R4,R5
     4E6  4       STB    G:49(R4),RH7
     4EA  2       LD     R15,R14
     4EC  2       POP    R14,@R15
     4EE  2       RET    TRUE

Procedure 12

     4F0  2       PUSH   @R15,R14
     4F2  2       LD     R14,R15
     4F4  2       DEC    R15,#14
     4F6  2       PUSH   @R15,R7
     4F8  4       LD     R7,L:65520(R14)
     4FC  4       SRL    R7,#8
     500  4       STB    L:65522(R14),RL7
     504  4       LD     R6,L:65520(R14)
     508  4       STB    L:65523(R14),RL6
     50C  2       XORB   RH7,RH7
     50E  2       XORB   RH6,RH6
     510  4       LDB    RH7,G:134(R7)
     514  4       ORB    RH7,G:138(R6)
     518  2       LDB    RL5,RL7
     51A  2       XORB   RH5,RH5
     51C  4       STB    G:134(R5),RH7
     520  2       LD     R15,R14
     522  2       POP    R14,@R15
     524  2       RET    TRUE

Procedure 13

     526  2       PUSH   @R15,R14
     528  2       LD     R14,R15
     52A  2       DEC    R15,#14
     52C  2       PUSH   @R15,R7
     52E  4       LD     R7,L:65520(R14)
     532  4       SRL    R7,#8
     536  4       STB    L:65522(R14),RL7
     53A  4       LD     R6,L:65520(R14)
     53E  4       STB    L:65523(R14),RL6
     542  2       XORB   RH7,RH7
     544  2       XORB   RH6,RH6
     546  4       LDB    RH6,G:138(R6)
     54A  2       COMB   RH6
     54C  4       LDB    RH7,G:134(R7)
     550  2       ANDB   RH7,RH6
     552  2       LDB    RL5,RL7
     554  2       XORB   RH5,RH5
     556  4       STB    G:134(R5),RH7
     55A  2       LD     R15,R14
     55C  2       POP    R14,@R15
     55E  2       RET    TRUE

Procedure 14

     560  2       PUSH   @R15,R14
     562  2       LD     R14,R15
     564  2       DEC    R15,#16
     566  6       LDM    L:65524(R14),R8,#5
     56C  2       PUSH   @R15,R6
     56E  2       PUSH   @R15,R7
     570  2       DEC    R15,#2
     572  4       LD     R13,L:65516(R14)
     576  4       AND    R13,#65280
     57A  4       ST     L:65520(R14),R13
     57E  4       LD     R7,L:65516(R14)
     582  4       STB    L:65522(R14),RL7
     586  4       ADDB   RL7,L:65519(R14)
     58A  2       XORB   RH7,RH7
     58C  4       LDB    RL7,G:154(R7)
     590  2       XORB   RH7,RH7
     592  4       ST     L:65514(R14),R7
     596  4       CP     R7,#0
     59A  2       JR     EQ,+%4
     59C  4       ADD    R13,L:65514(R14)
     5A0  4       ST     L:65514(R14),R13
     5A4          LABEL  LABEL 795
     5A4  4       LD     R2,L:65514(R14)
     5A8  6       LDM    R8,L:65524(R14),#5
     5AE  2       LD     R15,R14
     5B0  2       POP    R14,@R15
     5B2  2       RET    TRUE

Procedure 15

     5B4  2       PUSH   @R15,R14
     5B6  2       LD     R14,R15
     5B8  2       DEC    R15,#14
     5BA  2       PUSH   @R15,R7
     5BC  2       DEC    R15,#2
     5BE  4       LD     R7,L:65520(R14)
     5C2  4       SRL    R7,#8
     5C6  4       STB    L:65522(R14),RL7
     5CA  4       LD     R6,L:65520(R14)
     5CE  4       STB    L:65523(R14),RL6
     5D2  2       XORB   RH6,RH6
     5D4  4       LDB    RH7,G:234(R6)
     5D8  4       STB    L:65519(R14),RH7
     5DC  4       LDB    RL2,L:65519(R14)
     5E0  2       LD     R15,R14
     5E2  2       POP    R14,@R15
     5E4  2       RET    TRUE

Procedure 16

     5E6  2       PUSH   @R15,R14
     5E8  2       LD     R14,R15
     5EA  2       DEC    R15,#14
     5EC  2       PUSH   @R15,R7
     5EE  2       DEC    R15,#2
     5F0  4       LD     R7,L:65520(R14)
     5F4  4       SRL    R7,#8
     5F8  4       STB    L:65522(R14),RL7
     5FC  4       LD     R6,L:65520(R14)
     600  4       STB    L:65523(R14),RL6
     604  2       XORB   RH6,RH6
     606  2       LDB    RL5,RL7
     608  2       XORB   RH5,RH5
     60A  4       LDB    RL4,#4
     60E  2       XORB   RH4,RH4
     610  2       MULT   RR4,R4
     612  4       LDB    RH7,G:250(R6)
     616  2       ADDB   RH7,RL5
     618  4       STB    L:65519(R14),RH7
     61C  4       LDB    RL2,L:65519(R14)
     620  2       LD     R15,R14
     622  2       POP    R14,@R15
     624  2       RET    TRUE

Procedure 17

     626  2       PUSH   @R15,R14
     628  2       LD     R14,R15
     62A  2       DEC    R15,#16
     62C  2       PUSH   @R15,R6
     62E  2       PUSH   @R15,R7
     630  2       DEC    R15,#2
     632  6       STB    L:65515(R14),#0
     638  4       LD     R7,L:65516(R14)
     63C  4       SRL    R7,#8
     640  4       STB    L:65520(R14),RL7
     644  4       LD     R6,L:65518(R14)
     648  4       SRL    R6,#8
     64C  4       STB    L:65521(R14),RL6
     650  2       CPB    RL7,RL6
     652  2       JR     NE,+%14
     654  4       LD     R5,L:65516(R14)
     658  4       STB    L:65522(R14),RL5
     65C  4       LD     R4,L:65518(R14)
     660  4       STB    L:65523(R14),RL4
     664  2       XORB   RH5,RH5
     666  2       XORB   RH4,RH4
     668  4       LDB    RH7,G:138(R5)
     66C  4       ANDB   RH7,G:138(R4)
     670  4       CPB    RH7,#0
     674  2       JR     EQ,+%3
     676  6       STB    L:65515(R14),#1
     67C          LABEL  LABEL 914
     67C  4       LDB    RL2,L:65515(R14)
     680  2       LD     R15,R14
     682  2       POP    R14,@R15
     684  2       RET    TRUE

Procedure 18

     686  2       PUSH   @R15,R14
     688  2       LD     R14,R15
     68A  2       DEC    R15,#14
     68C  6       LDM    L:65524(R14),R8,#5
     692  2       PUSH   @R15,R7
     694  2       DEC    R15,#2
     696  4       LD     R7,L:65520(R14)
     69A  4       STB    L:65522(R14),RL7
     69E  4       SRL    R7,#8
     6A2  4       STB    L:65523(R14),RL7
     6A6  4       LDB    RL6,L:65522(R14)
     6AA  2       XORB   RH6,RH6
     6AC  4       SLA    R6,#1
     6B0  4       LD     R13,G:266(R6)
     6B4  4       ST     L:65518(R14),R13
     6B8  2       XORB   RH7,RH7
     6BA  4       SLL    R7,#8
     6BE  4       ADD    R7,L:65518(R14)
     6C2  4       ST     L:65518(R14),R7
     6C6  4       LD     R2,L:65518(R14)
     6CA  6       LDM    R8,L:65524(R14),#5
     6D0  2       LD     R15,R14
     6D2  2       POP    R14,@R15
     6D4  2       RET    TRUE

Procedure 19

     6D6  2       PUSH   @R15,R14
     6D8  2       LD     R14,R15
     6DA  2       DEC    R15,#14
     6DC  2       PUSH   @R15,R7
     6DE  2       DEC    R15,#2
     6E0  6       STB    L:65519(R14),#0
     6E6  4       LD     R7,L:65520(R14)
     6EA  4       STB    L:65522(R14),RL7
     6EE  4       SRLB   RL7,#2
     6F2  4       SLLB   RL7,#2
     6F6  4       LDB    RH6,L:65522(R14)
     6FA  2       SUBB   RH6,RL7
     6FC  4       STB    L:65522(R14),RH6
     700  4       CPB    RH6,#3
     704  2       JR     NE,+%3
     706  6       STB    L:65519(R14),#1
     70C          LABEL  LABEL 979
     70C  4       LDB    RL2,L:65519(R14)
     710  2       LD     R15,R14
     712  2       POP    R14,@R15
     714  2       RET    TRUE

End of Listing
