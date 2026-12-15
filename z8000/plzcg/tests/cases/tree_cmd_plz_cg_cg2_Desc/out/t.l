U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  4       LD     R13,L:65522(R14)
      12  4       LD     R12,R13(14)
      16  4       CP     R12,#65535
      1A  2       JR     EQ,+%B
      1C  4       LD     R12,L:65522(R14)
      20  4       LD     R11,R12(14)
      24  4       CP     R11,#0
      28  2       JR     EQ,+%4
      2A  4       LDB    RL7,#71
      2E  4       CALL   E:0
      32          LABEL  LABEL 17
      32  6       LDM    R8,L:65524(R14),#5
      38  2       LD     R15,R14
      3A  2       POP    R14,@R15
      3C  2       RET    TRUE

Procedure 1

      3E  2       PUSH   @R15,R14
      40  2       LD     R14,R15
      42  2       DEC    R15,#12
      44  6       LDM    L:65524(R14),R8,#5
      4A  2       PUSH   @R15,R7
      4C  2       DEC    R15,#2
      4E  4       LD     R7,L:65522(R14)
      52  4       CALL   P:0
      56  4       LD     R13,L:65522(R14)
      5A  4       LDB    RH7,R13(1)
      5E  4       STB    L:65521(R14),RH7
      62  4       LDB    RL2,L:65521(R14)
      66  6       LDM    R8,L:65524(R14),#5
      6C  2       LD     R15,R14
      6E  2       POP    R14,@R15
      70  2       RET    TRUE

Procedure 2

      72  2       PUSH   @R15,R14
      74  2       LD     R14,R15
      76  2       DEC    R15,#12
      78  6       LDM    L:65524(R14),R8,#5
      7E  2       PUSH   @R15,R7
      80  2       DEC    R15,#2
      82  4       LD     R7,L:65522(R14)
      86  4       CALL   P:0
      8A  4       LD     R13,L:65522(R14)
      8E  4       LDB    RH7,R13(2)
      92  4       STB    L:65521(R14),RH7
      96  4       LDB    RL2,L:65521(R14)
      9A  6       LDM    R8,L:65524(R14),#5
      A0  2       LD     R15,R14
      A2  2       POP    R14,@R15
      A4  2       RET    TRUE

Procedure 3

      A6  2       PUSH   @R15,R14
      A8  2       LD     R14,R15
      AA  2       DEC    R15,#12
      AC  6       LDM    L:65524(R14),R8,#5
      B2  2       PUSH   @R15,R7
      B4  2       DEC    R15,#2
      B6  4       LD     R7,L:65522(R14)
      BA  4       CALL   P:0
      BE  4       LD     R13,L:65522(R14)
      C2  2       LDB    RH7,@R13
      C4  4       STB    L:65521(R14),RH7
      C8  4       LDB    RL2,L:65521(R14)
      CC  6       LDM    R8,L:65524(R14),#5
      D2  2       LD     R15,R14
      D4  2       POP    R14,@R15
      D6  2       RET    TRUE

Procedure 4

      D8  2       PUSH   @R15,R14
      DA  2       LD     R14,R15
      DC  2       DEC    R15,#12
      DE  6       LDM    L:65524(R14),R8,#5
      E4  2       PUSH   @R15,R7
      E6  2       DEC    R15,#2
      E8  4       LD     R7,L:65522(R14)
      EC  4       CALL   P:0
      F0  4       LD     R13,L:65522(R14)
      F4  4       LDB    RH7,R13(3)
      F8  4       STB    L:65521(R14),RH7
      FC  4       LDB    RL2,L:65521(R14)
     100  6       LDM    R8,L:65524(R14),#5
     106  2       LD     R15,R14
     108  2       POP    R14,@R15
     10A  2       RET    TRUE

Procedure 5

     10C  2       PUSH   @R15,R14
     10E  2       LD     R14,R15
     110  2       DEC    R15,#12
     112  6       LDM    L:65524(R14),R8,#5
     118  2       PUSH   @R15,R7
     11A  2       DEC    R15,#2
     11C  4       LD     R7,L:65522(R14)
     120  4       CALL   P:0
     124  4       LD     R13,L:65522(R14)
     128  4       LDB    RH7,R13(3)
     12C  4       CPB    RH7,#0
     130  2       JR     EQ,+%7
     132  4       LD     R12,L:65522(R14)
     136  4       LD     R11,R12(4)
     13A  4       ST     L:65520(R14),R11
     13E  2       JR     TRUE,+%3
     140          LABEL  LABEL 74
     140  6       ST     L:65520(R14),#0
     146          LABEL  LABEL 76
     146  4       LD     R2,L:65520(R14)
     14A  6       LDM    R8,L:65524(R14),#5
     150  2       LD     R15,R14
     152  2       POP    R14,@R15
     154  2       RET    TRUE

Procedure 6

     156  2       PUSH   @R15,R14
     158  2       LD     R14,R15
     15A  2       DEC    R15,#12
     15C  6       LDM    L:65524(R14),R8,#5
     162  2       PUSH   @R15,R7
     164  2       DEC    R15,#2
     166  4       LD     R7,L:65522(R14)
     16A  4       CALL   P:0
     16E  4       LD     R13,L:65522(R14)
     172  4       LDB    RH7,R13(1)
     176  4       LDA    R12,G:448
     17A  2       LDK    R11,#5
     17C  4       CPIRB  RH7,@R12,R11,EQ
     180  4       SLA    R11,#1
     184  4       LD     R12,G:454(R11)
     188  2       JP     TRUE,@R12
     18A          LABEL  LABEL 88
     18A  4       LD     R13,L:65522(R14)
     18E  4       LD     R12,R13(6)
     192  4       ST     L:65520(R14),R12
     196  2       JR     TRUE,+%3
     198          LABEL  LABEL 95
     198  6       ST     L:65520(R14),#0
     19E          LABEL  LABEL 110
     19E  4       LD     R2,L:65520(R14)
     1A2  6       LDM    R8,L:65524(R14),#5
     1A8  2       LD     R15,R14
     1AA  2       POP    R14,@R15
     1AC  2       RET    TRUE

Procedure 7

     1AE  2       PUSH   @R15,R14
     1B0  2       LD     R14,R15
     1B2  2       DEC    R15,#12
     1B4  6       LDM    L:65524(R14),R8,#5
     1BA  2       PUSH   @R15,R7
     1BC  2       DEC    R15,#2
     1BE  4       LD     R7,L:65522(R14)
     1C2  4       CALL   P:0
     1C6  4       LD     R13,L:65522(R14)
     1CA  4       LDB    RH7,R13(1)
     1CE  4       LDA    R12,G:464
     1D2  2       LDK    R11,#2
     1D4  4       CPIRB  RH7,@R12,R11,EQ
     1D8  4       SLA    R11,#1
     1DC  4       LD     R12,G:466(R11)
     1E0  2       JP     TRUE,@R12
     1E2          LABEL  LABEL 122
     1E2  4       LD     R13,L:65522(R14)
     1E6  4       LD     R12,R13(8)
     1EA  4       ST     L:65520(R14),R12
     1EE  2       JR     TRUE,+%3
     1F0          LABEL  LABEL 129
     1F0  6       ST     L:65520(R14),#0
     1F6          LABEL  LABEL 135
     1F6  4       LD     R2,L:65520(R14)
     1FA  6       LDM    R8,L:65524(R14),#5
     200  2       LD     R15,R14
     202  2       POP    R14,@R15
     204  2       RET    TRUE

Procedure 8

     206  2       PUSH   @R15,R14
     208  2       LD     R14,R15
     20A  2       DEC    R15,#12
     20C  6       LDM    L:65524(R14),R8,#5
     212  2       PUSH   @R15,R7
     214  2       DEC    R15,#2
     216  4       LD     R7,L:65522(R14)
     21A  4       CALL   P:0
     21E  4       LD     R13,L:65522(R14)
     222  4       LDB    RH7,R13(1)
     226  4       LDA    R12,G:470
     22A  2       LDK    R11,#3
     22C  4       CPIRB  RH7,@R12,R11,EQ
     230  4       SLA    R11,#1
     234  4       LD     R12,G:474(R11)
     238  2       JP     TRUE,@R12
     23A          LABEL  LABEL 147
     23A  4       LD     R13,L:65522(R14)
     23E  4       LD     R12,R13(8)
     242  4       ST     L:65520(R14),R12
     246  2       JR     TRUE,+%3
     248          LABEL  LABEL 154
     248  6       ST     L:65520(R14),#0
     24E          LABEL  LABEL 163
     24E  4       LD     R2,L:65520(R14)
     252  6       LDM    R8,L:65524(R14),#5
     258  2       LD     R15,R14
     25A  2       POP    R14,@R15
     25C  2       RET    TRUE

Procedure 9

     25E  2       PUSH   @R15,R14
     260  2       LD     R14,R15
     262  2       DEC    R15,#12
     264  6       LDM    L:65524(R14),R8,#5
     26A  2       PUSH   @R15,R7
     26C  2       DEC    R15,#2
     26E  4       LD     R7,L:65522(R14)
     272  4       CALL   P:0
     276  4       LD     R13,L:65522(R14)
     27A  4       LDB    RH7,R13(10)
     27E  4       STB    L:65521(R14),RH7
     282  4       LDB    RL2,L:65521(R14)
     286  6       LDM    R8,L:65524(R14),#5
     28C  2       LD     R15,R14
     28E  2       POP    R14,@R15
     290  2       RET    TRUE

Procedure 10

     292  2       PUSH   @R15,R14
     294  2       LD     R14,R15
     296  2       DEC    R15,#12
     298  6       LDM    L:65524(R14),R8,#5
     29E  2       PUSH   @R15,R7
     2A0  2       DEC    R15,#2
     2A2  4       LD     R7,L:65522(R14)
     2A6  4       CALL   P:0
     2AA  4       LD     R13,L:65522(R14)
     2AE  4       LDB    RH7,R13(10)
     2B2  4       LDA    R12,G:480
     2B6  2       LDK    R11,#3
     2B8  4       CPIRB  RH7,@R12,R11,EQ
     2BC  4       SLA    R11,#1
     2C0  4       LD     R12,G:484(R11)
     2C4  2       JP     TRUE,@R12
     2C6          LABEL  LABEL 185
     2C6  4       LD     R13,L:65522(R14)
     2CA  4       LD     R12,R13(12)
     2CE  4       ST     L:65520(R14),R12
     2D2  2       JR     TRUE,+%3
     2D4          LABEL  LABEL 192
     2D4  6       ST     L:65520(R14),#0
     2DA          LABEL  LABEL 201
     2DA  4       LD     R2,L:65520(R14)
     2DE  6       LDM    R8,L:65524(R14),#5
     2E4  2       LD     R15,R14
     2E6  2       POP    R14,@R15
     2E8  2       RET    TRUE

Procedure 11

     2EA  2       PUSH   @R15,R14
     2EC  2       LD     R14,R15
     2EE  2       DEC    R15,#12
     2F0  6       LDM    L:65524(R14),R8,#5
     2F6  2       PUSH   @R15,R6
     2F8  2       PUSH   @R15,R7
     2FA  4       LD     R7,L:65520(R14)
     2FE  4       CALL   P:0
     302  4       LDB    RH7,L:65523(R14)
     306  4       LDA    R13,G:490
     30A  2       LDK    R12,#8
     30C  4       CPIRB  RH7,@R13,R12,EQ
     310  4       SLA    R12,#1
     314  4       LD     R13,G:498(R12)
     318  2       JP     TRUE,@R13
     31A          LABEL  LABEL 211
     31A  4       LD     R13,L:65520(R14)
     31E  2       XOR    R12,R12
     320  4       ST     R13(8),R12
     324  4       LD     R13,L:65520(R14)
     328  2       XOR    R12,R12
     32A  4       ST     R13(6),R12
     32E  2       JR     TRUE,+%1D
     330          LABEL  LABEL 221
     330  4       LD     R13,L:65520(R14)
     334  2       XOR    R12,R12
     336  4       ST     R13(8),R12
     33A  4       LD     R13,L:65520(R14)
     33E  2       XORB   RH7,RH7
     340  4       STB    R13(3),RH7
     344  4       LD     R13,L:65520(R14)
     348  2       XORB   RH7,RH7
     34A  4       STB    R13(10),RH7
     34E  2       JR     TRUE,+%D
     350          LABEL  LABEL 235
     350  4       LD     R13,L:65520(R14)
     354  2       XOR    R12,R12
     356  4       ST     R13(6),R12
     35A  2       JR     TRUE,+%7
     35C          LABEL  LABEL 241
     35C  4       LD     R13,L:65520(R14)
     360  2       XOR    R12,R12
     362  4       ST     R13(8),R12
     366  2       JR     TRUE,+%1
     368          LABEL  LABEL 247
     368  2       JR     TRUE,+%0
     36A          LABEL  LABEL 249
     36A          LABEL  LABEL 271
     36A  4       LD     R13,L:65520(R14)
     36E  4       LDB    RH7,L:65523(R14)
     372  4       STB    R13(1),RH7
     376  6       LDM    R8,L:65524(R14),#5
     37C  2       LD     R15,R14
     37E  2       POP    R14,@R15
     380  2       RET    TRUE

Procedure 12

     382  2       PUSH   @R15,R14
     384  2       LD     R14,R15
     386  2       DEC    R15,#12
     388  6       LDM    L:65524(R14),R8,#5
     38E  2       PUSH   @R15,R6
     390  2       PUSH   @R15,R7
     392  4       LD     R7,L:65520(R14)
     396  4       CALL   P:0
     39A  4       LD     R13,L:65520(R14)
     39E  4       LDB    RH7,L:65523(R14)
     3A2  4       STB    R13(2),RH7
     3A6  6       LDM    R8,L:65524(R14),#5
     3AC  2       LD     R15,R14
     3AE  2       POP    R14,@R15
     3B0  2       RET    TRUE

Procedure 13

     3B2  2       PUSH   @R15,R14
     3B4  2       LD     R14,R15
     3B6  2       DEC    R15,#12
     3B8  6       LDM    L:65524(R14),R8,#5
     3BE  2       PUSH   @R15,R6
     3C0  2       PUSH   @R15,R7
     3C2  4       LD     R7,L:65520(R14)
     3C6  4       CALL   P:0
     3CA  4       LD     R13,L:65520(R14)
     3CE  4       LDB    RH7,L:65523(R14)
     3D2  2       STB    @R13,RH7
     3D4  6       LDM    R8,L:65524(R14),#5
     3DA  2       LD     R15,R14
     3DC  2       POP    R14,@R15
     3DE  2       RET    TRUE

Procedure 14

     3E0  2       PUSH   @R15,R14
     3E2  2       LD     R14,R15
     3E4  2       DEC    R15,#12
     3E6  6       LDM    L:65524(R14),R8,#5
     3EC  2       PUSH   @R15,R5
     3EE  2       PUSH   @R15,R6
     3F0  2       PUSH   @R15,R7
     3F2  4       LD     R7,L:65518(R14)
     3F6  4       CALL   P:0
     3FA  4       LD     R13,L:65518(R14)
     3FE  4       LDB    RH7,L:65521(R14)
     402  4       STB    R13(3),RH7
     406  4       LD     R13,L:65518(R14)
     40A  4       LD     R12,L:65522(R14)
     40E  4       ST     R13(4),R12
     412  6       LDM    R8,L:65524(R14),#5
     418  2       LD     R15,R14
     41A  2       POP    R14,@R15
     41C  2       RET    TRUE

Procedure 15

     41E  2       PUSH   @R15,R14
     420  2       LD     R14,R15
     422  2       DEC    R15,#12
     424  6       LDM    L:65524(R14),R8,#5
     42A  2       PUSH   @R15,R6
     42C  2       PUSH   @R15,R7
     42E  4       LD     R7,L:65520(R14)
     432  4       CALL   P:0
     436  4       LD     R13,L:65520(R14)
     43A  4       LD     R12,L:65522(R14)
     43E  4       ST     R13(8),R12
     442  6       LDM    R8,L:65524(R14),#5
     448  2       LD     R15,R14
     44A  2       POP    R14,@R15
     44C  2       RET    TRUE

Procedure 16

     44E  2       PUSH   @R15,R14
     450  2       LD     R14,R15
     452  2       DEC    R15,#12
     454  6       LDM    L:65524(R14),R8,#5
     45A  2       PUSH   @R15,R6
     45C  2       PUSH   @R15,R7
     45E  4       LD     R7,L:65520(R14)
     462  4       CALL   P:0
     466  4       LD     R13,L:65520(R14)
     46A  4       LD     R12,L:65522(R14)
     46E  4       ST     R13(6),R12
     472  6       LDM    R8,L:65524(R14),#5
     478  2       LD     R15,R14
     47A  2       POP    R14,@R15
     47C  2       RET    TRUE

Procedure 17

     47E  2       PUSH   @R15,R14
     480  2       LD     R14,R15
     482  2       DEC    R15,#12
     484  6       LDM    L:65524(R14),R8,#5
     48A  2       PUSH   @R15,R6
     48C  2       PUSH   @R15,R7
     48E  4       LD     R7,L:65520(R14)
     492  4       CALL   P:0
     496  4       LD     R13,L:65520(R14)
     49A  4       LD     R12,L:65522(R14)
     49E  4       ST     R13(8),R12
     4A2  6       LDM    R8,L:65524(R14),#5
     4A8  2       LD     R15,R14
     4AA  2       POP    R14,@R15
     4AC  2       RET    TRUE

Procedure 18

     4AE  2       PUSH   @R15,R14
     4B0  2       LD     R14,R15
     4B2  2       DEC    R15,#12
     4B4  6       LDM    L:65524(R14),R8,#5
     4BA  2       PUSH   @R15,R6
     4BC  2       PUSH   @R15,R7
     4BE  4       LD     R7,L:65520(R14)
     4C2  4       CALL   P:0
     4C6  4       LD     R13,L:65520(R14)
     4CA  4       LDB    RH7,L:65523(R14)
     4CE  4       STB    R13(10),RH7
     4D2  6       LDM    R8,L:65524(R14),#5
     4D8  2       LD     R15,R14
     4DA  2       POP    R14,@R15
     4DC  2       RET    TRUE

Procedure 19

     4DE  2       PUSH   @R15,R14
     4E0  2       LD     R14,R15
     4E2  2       DEC    R15,#12
     4E4  6       LDM    L:65524(R14),R8,#5
     4EA  2       PUSH   @R15,R6
     4EC  2       PUSH   @R15,R7
     4EE  4       LD     R7,L:65520(R14)
     4F2  4       CALL   P:0
     4F6  4       LD     R13,L:65520(R14)
     4FA  4       LDB    RH7,R13(1)
     4FE  4       LDA    R12,G:514
     502  2       LDK    R11,#9
     504  4       CPIRB  RH7,@R12,R11,EQ
     508  4       SLA    R11,#1
     50C  4       LD     R12,G:524(R11)
     510  2       JP     TRUE,@R12
     512          LABEL  LABEL 353
     512  4       LD     R13,L:65520(R14)
     516  4       LDB    RH7,#1
     51A  4       STB    R13(10),RH7
     51E  4       LD     R13,L:65520(R14)
     522  4       LD     R12,L:65522(R14)
     526  4       ST     R13(12),R12
     52A  2       JR     TRUE,+%29
     52C          LABEL  LABEL 363
     52C  4       LD     R13,L:65520(R14)
     530  4       LDB    RH7,#6
     534  4       STB    R13(1),RH7
     538  4       LD     R13,L:65520(R14)
     53C  2       XORB   RH7,RH7
     53E  4       STB    R13(3),RH7
     542  4       LD     R13,L:65520(R14)
     546  4       LDB    RH7,#1
     54A  4       STB    R13(10),RH7
     54E  4       LD     R13,L:65520(R14)
     552  4       LD     R12,L:65522(R14)
     556  4       ST     R13(12),R12
     55A  2       JR     TRUE,+%11
     55C          LABEL  LABEL 381
     55C  4       LD     R13,L:65520(R14)
     560  4       LDB    RH7,#5
     564  4       STB    R13(10),RH7
     568  4       LD     R13,L:65520(R14)
     56C  4       LD     R12,L:65522(R14)
     570  4       ST     R13(12),R12
     574  2       JR     TRUE,+%4
     576          LABEL  LABEL 391
     576  4       LDB    RL7,#72
     57A  4       CALL   E:0
     57E          LABEL  LABEL 420
     57E  6       LDM    R8,L:65524(R14),#5
     584  2       LD     R15,R14
     586  2       POP    R14,@R15
     588  2       RET    TRUE

Procedure 20

     58A  2       PUSH   @R15,R14
     58C  2       LD     R14,R15
     58E  2       DEC    R15,#12
     590  6       LDM    L:65524(R14),R8,#5
     596  2       PUSH   @R15,R6
     598  2       PUSH   @R15,R7
     59A  4       LD     R7,L:65520(R14)
     59E  4       CALL   P:0
     5A2  4       LD     R13,L:65520(R14)
     5A6  4       LDB    RH7,R13(1)
     5AA  4       LDA    R12,G:542
     5AE  2       LDK    R11,#7
     5B0  4       CPIRB  RH7,@R12,R11,EQ
     5B4  4       SLA    R11,#1
     5B8  4       LD     R12,G:550(R11)
     5BC  2       JP     TRUE,@R12
     5BE          LABEL  LABEL 432
     5BE  2       JR     TRUE,+%15
     5C0          LABEL  LABEL 434
     5C0  4       LD     R13,L:65520(R14)
     5C4  4       LDB    RH7,#6
     5C8  4       STB    R13(1),RH7
     5CC  4       LD     R13,L:65520(R14)
     5D0  2       XORB   RH7,RH7
     5D2  4       STB    R13(10),RH7
     5D6  4       LD     R13,L:65520(R14)
     5DA  2       XORB   RH7,RH7
     5DC  4       STB    R13(3),RH7
     5E0  2       JR     TRUE,+%4
     5E2          LABEL  LABEL 448
     5E2  4       LDB    RL7,#73
     5E6  4       CALL   E:0
     5EA          LABEL  LABEL 471
     5EA  4       LD     R13,L:65520(R14)
     5EE  4       LDB    RH7,R13(10)
     5F2  4       CPB    RH7,#0
     5F6  2       JR     EQ,+%8
     5F8  4       LD     R12,L:65520(R14)
     5FC  2       INC    R12,#12
     5FE  2       LD     R11,@R12
     600  4       ADD    R11,L:65522(R14)
     604  2       ST     @R12,R11
     606  2       JR     TRUE,+%10
     608          LABEL  LABEL 484
     608  6       CP     L:65522(R14),#0
     60E  2       JR     EQ,+%C
     610  4       LD     R13,L:65520(R14)
     614  4       LDB    RH7,#1
     618  4       STB    R13(10),RH7
     61C  4       LD     R13,L:65520(R14)
     620  4       LD     R12,L:65522(R14)
     624  4       ST     R13(12),R12
     628          LABEL  LABEL 496
     628  6       LDM    R8,L:65524(R14),#5
     62E  2       LD     R15,R14
     630  2       POP    R14,@R15
     632  2       RET    TRUE

Procedure 21

     634  2       PUSH   @R15,R14
     636  2       LD     R14,R15
     638  2       DEC    R15,#14
     63A  6       LDM    L:65524(R14),R8,#5
     640  4       LDA    R13,G:48
     644  4       ST     L:65522(R14),R13
     648          LABEL  LABEL 504
     648  4       LD     R13,L:65522(R14)
     64C  4       LDA    R12,G:432
     650  2       CP     R13,R12
     652  2       JR     NE,+%6
     654  4       LD     R12,L:65522(R14)
     658  2       XOR    R11,R11
     65A  4       ST     R12(14),R11
     65E  2       JR     TRUE,+%A
     660          LABEL  LABEL 516
     660  4       LD     R13,L:65522(R14)
     664  4       LD     R12,L:65522(R14)
     668  2       INC    R13,#16
     66A  4       ST     R12(14),R13
     66E  4       INC    L:65522(R14),#16
     672  2       JR     TRUE,-%16
     674          LABEL  LABEL 528
     674  6       LDM    R8,L:65524(R14),#5
     67A  2       LD     R15,R14
     67C  2       POP    R14,@R15
     67E  2       RET    TRUE

Procedure 22

     680  2       PUSH   @R15,R14
     682  2       LD     R14,R15
     684  2       DEC    R15,#12
     686  6       LDM    L:65524(R14),R8,#5
     68C  2       LDB    RL1,RH7
     68E  2       PUSH   @R15,R1
     690  2       PUSH   @R15,R7
     692  2       DEC    R15,#2
     694  4       LD     R13,G:62
     698  4       ST     L:65518(R14),R13
     69C  4       CP     R13,#0
     6A0  2       JR     NE,+%4
     6A2  4       LDB    RL7,#70
     6A6  4       CALL   E:0
     6AA          LABEL  LABEL 543
     6AA  4       LD     R13,L:65518(R14)
     6AE  4       LD     R12,R13(14)
     6B2  4       ST     G:62,R12
     6B6  4       LD     R11,L:65518(R14)
     6BA  4       STB    @R11,#0
     6BE  4       LD     R13,L:65518(R14)
     6C2  4       LDB    RH7,L:65521(R14)
     6C6  4       STB    R13(1),RH7
     6CA  4       LD     R13,L:65518(R14)
     6CE  4       LDB    RH7,L:65523(R14)
     6D2  4       STB    R13(2),RH7
     6D6  4       LD     R13,L:65518(R14)
     6DA  2       XOR    R12,R12
     6DC  4       ST     R13(6),R12
     6E0  4       LD     R13,L:65518(R14)
     6E4  2       XOR    R12,R12
     6E6  4       ST     R13(8),R12
     6EA  4       LD     R13,L:65518(R14)
     6EE  2       XORB   RH7,RH7
     6F0  4       STB    R13(3),RH7
     6F4  4       LD     R13,L:65518(R14)
     6F8  2       XORB   RH7,RH7
     6FA  4       STB    R13(10),RH7
     6FE  4       LD     R13,L:65518(R14)
     702  4       LD     R12,#65535
     706  4       ST     R13(14),R12
     70A  4       LD     R2,L:65518(R14)
     70E  6       LDM    R8,L:65524(R14),#5
     714  2       LD     R15,R14
     716  2       POP    R14,@R15
     718  2       RET    TRUE

Procedure 23

     71A  2       PUSH   @R15,R14
     71C  2       LD     R14,R15
     71E  2       DEC    R15,#12
     720  6       LDM    L:65524(R14),R8,#5
     726  2       PUSH   @R15,R7
     728  6       CP     L:65522(R14),#0
     72E  2       JR     EQ,+%11
     730  4       LD     R13,L:65522(R14)
     734  4       LD     R12,R13(14)
     738  4       CP     R12,#65535
     73C  2       JR     NE,+%A
     73E  4       LD     R12,L:65522(R14)
     742  4       LD     R11,G:62
     746  4       ST     R12(14),R11
     74A  4       LD     R13,L:65522(R14)
     74E  4       ST     G:62,R13
     752          LABEL  LABEL 600
     752  6       LDM    R8,L:65524(R14),#5
     758  2       LD     R15,R14
     75A  2       POP    R14,@R15
     75C  2       RET    TRUE

End of Listing
