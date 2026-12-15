U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  2       DEC    R15,#2
      10  4       LD     R13,L:65522(R14)
      14  2       LDB    RH7,@R13
      16  4       STB    L:65521(R14),RH7
      1A  4       LDB    RL2,L:65521(R14)
      1E  6       LDM    R8,L:65524(R14),#5
      24  2       LD     R15,R14
      26  2       POP    R14,@R15
      28  2       RET    TRUE

Procedure 1

      2A  2       PUSH   @R15,R14
      2C  2       LD     R14,R15
      2E  2       DEC    R15,#12
      30  6       LDM    L:65524(R14),R8,#5
      36  2       PUSH   @R15,R7
      38  2       DEC    R15,#2
      3A  4       LD     R13,L:65522(R14)
      3E  4       LDB    RH7,R13(1)
      42  4       STB    L:65521(R14),RH7
      46  4       LDB    RL2,L:65521(R14)
      4A  6       LDM    R8,L:65524(R14),#5
      50  2       LD     R15,R14
      52  2       POP    R14,@R15
      54  2       RET    TRUE

Procedure 2

      56  2       PUSH   @R15,R14
      58  2       LD     R14,R15
      5A  2       DEC    R15,#12
      5C  6       LDM    L:65524(R14),R8,#5
      62  2       PUSH   @R15,R7
      64  2       DEC    R15,#2
      66  4       LD     R13,L:65522(R14)
      6A  4       LDB    RH7,R13(2)
      6E  4       STB    L:65521(R14),RH7
      72  4       LDB    RL2,L:65521(R14)
      76  6       LDM    R8,L:65524(R14),#5
      7C  2       LD     R15,R14
      7E  2       POP    R14,@R15
      80  2       RET    TRUE

Procedure 3

      82  2       PUSH   @R15,R14
      84  2       LD     R14,R15
      86  2       DEC    R15,#12
      88  6       LDM    L:65524(R14),R8,#5
      8E  2       PUSH   @R15,R7
      90  2       DEC    R15,#2
      92  4       LD     R13,L:65522(R14)
      96  4       LD     R12,R13(4)
      9A  4       ST     L:65520(R14),R12
      9E  4       LD     R2,L:65520(R14)
      A2  6       LDM    R8,L:65524(R14),#5
      A8  2       LD     R15,R14
      AA  2       POP    R14,@R15
      AC  2       RET    TRUE

Procedure 4

      AE  2       PUSH   @R15,R14
      B0  2       LD     R14,R15
      B2  2       DEC    R15,#12
      B4  6       LDM    L:65524(R14),R8,#5
      BA  2       PUSH   @R15,R7
      BC  2       DEC    R15,#2
      BE  4       LD     R13,L:65522(R14)
      C2  4       LD     R12,R13(8)
      C6  4       ST     L:65520(R14),R12
      CA  4       LD     R2,L:65520(R14)
      CE  6       LDM    R8,L:65524(R14),#5
      D4  2       LD     R15,R14
      D6  2       POP    R14,@R15
      D8  2       RET    TRUE

Procedure 5

      DA  2       PUSH   @R15,R14
      DC  2       LD     R14,R15
      DE  2       DEC    R15,#12
      E0  6       LDM    L:65524(R14),R8,#5
      E6  2       PUSH   @R15,R6
      E8  2       PUSH   @R15,R7
      EA  2       DEC    R15,#2
      EC  4       LD     R13,L:65520(R14)
      F0  2       LDB    RL7,@R13
      F2  4       CALL   E:0
      F6  4       CPB    RL2,L:65523(R14)
      FA  2       JR     ULT,+%E
      FC  4       LD     R13,L:65520(R14)
     100  4       LDB    RL7,L:65523(R14)
     104  2       DECB   RL7,#1
     106  2       XORB   RH7,RH7
     108  4       SLA    R7,#1
     10C  2       INC    R7,#10
     10E  4       LD     R12,R13(R7)
     112  4       ST     L:65518(R14),R12
     116  2       JR     TRUE,+%3
     118          LABEL  LABEL 60
     118  6       ST     L:65518(R14),#0
     11E          LABEL  LABEL 62
     11E  4       LD     R2,L:65518(R14)
     122  6       LDM    R8,L:65524(R14),#5
     128  2       LD     R15,R14
     12A  2       POP    R14,@R15
     12C  2       RET    TRUE

Procedure 6

     12E  2       PUSH   @R15,R14
     130  2       LD     R14,R15
     132  2       DEC    R15,#12
     134  6       LDM    L:65524(R14),R8,#5
     13A  2       PUSH   @R15,R6
     13C  2       PUSH   @R15,R7
     13E  4       LD     R13,L:65520(R14)
     142  4       LDB    RH7,L:65523(R14)
     146  2       STB    @R13,RH7
     148  6       LDM    R8,L:65524(R14),#5
     14E  2       LD     R15,R14
     150  2       POP    R14,@R15
     152  2       RET    TRUE

Procedure 7

     154  2       PUSH   @R15,R14
     156  2       LD     R14,R15
     158  2       DEC    R15,#12
     15A  6       LDM    L:65524(R14),R8,#5
     160  2       PUSH   @R15,R6
     162  2       PUSH   @R15,R7
     164  4       LD     R13,L:65520(R14)
     168  4       LDB    RH7,L:65523(R14)
     16C  4       STB    R13(1),RH7
     170  6       LDM    R8,L:65524(R14),#5
     176  2       LD     R15,R14
     178  2       POP    R14,@R15
     17A  2       RET    TRUE

Procedure 8

     17C  2       PUSH   @R15,R14
     17E  2       LD     R14,R15
     180  2       DEC    R15,#12
     182  6       LDM    L:65524(R14),R8,#5
     188  2       PUSH   @R15,R6
     18A  2       PUSH   @R15,R7
     18C  4       LD     R13,L:65520(R14)
     190  4       LDB    RH7,L:65523(R14)
     194  4       STB    R13(2),RH7
     198  6       LDM    R8,L:65524(R14),#5
     19E  2       LD     R15,R14
     1A0  2       POP    R14,@R15
     1A2  2       RET    TRUE

Procedure 9

     1A4  2       PUSH   @R15,R14
     1A6  2       LD     R14,R15
     1A8  2       DEC    R15,#12
     1AA  6       LDM    L:65524(R14),R8,#5
     1B0  2       PUSH   @R15,R6
     1B2  2       PUSH   @R15,R7
     1B4  4       LD     R13,L:65520(R14)
     1B8  4       LD     R12,L:65522(R14)
     1BC  4       ST     R13(4),R12
     1C0  6       LDM    R8,L:65524(R14),#5
     1C6  2       LD     R15,R14
     1C8  2       POP    R14,@R15
     1CA  2       RET    TRUE

Procedure 10

     1CC  2       PUSH   @R15,R14
     1CE  2       LD     R14,R15
     1D0  2       DEC    R15,#12
     1D2  6       LDM    L:65524(R14),R8,#5
     1D8  2       PUSH   @R15,R6
     1DA  2       PUSH   @R15,R7
     1DC  4       LD     R13,L:65520(R14)
     1E0  4       LD     R12,L:65522(R14)
     1E4  4       ST     R13(8),R12
     1E8  6       LDM    R8,L:65524(R14),#5
     1EE  2       LD     R15,R14
     1F0  2       POP    R14,@R15
     1F2  2       RET    TRUE

Procedure 11

     1F4  2       PUSH   @R15,R14
     1F6  2       LD     R14,R15
     1F8  2       DEC    R15,#12
     1FA  6       LDM    L:65524(R14),R8,#5
     200  2       PUSH   @R15,R5
     202  2       PUSH   @R15,R6
     204  2       PUSH   @R15,R7
     206  4       LD     R13,L:65518(R14)
     20A  2       LDB    RL7,@R13
     20C  4       CALL   E:0
     210  4       CPB    RL2,L:65521(R14)
     214  2       JR     ULT,+%D
     216  4       LD     R13,L:65518(R14)
     21A  4       LDB    RL7,L:65521(R14)
     21E  2       DECB   RL7,#1
     220  2       XORB   RH7,RH7
     222  4       SLA    R7,#1
     226  4       LD     R12,L:65522(R14)
     22A  2       INC    R7,#10
     22C  4       ST     R13(R7),R12
     230          LABEL  LABEL 116
     230  6       LDM    R8,L:65524(R14),#5
     236  2       LD     R15,R14
     238  2       POP    R14,@R15
     23A  2       RET    TRUE

Procedure 12

     23C  2       PUSH   @R15,R14
     23E  2       LD     R14,R15
     240  2       DEC    R15,#12
     242  2       PUSH   @R15,R7
     244  2       DEC    R15,#2
     246  4       LDB    RL7,L:65523(R14)
     24A  2       XORB   RH7,RH7
     24C  4       SLA    R7,#1
     250  4       LDA    R7,G:98(R7)
     254  4       ST     L:65520(R14),R7
     258  4       LD     R2,L:65520(R14)
     25C  2       LD     R15,R14
     25E  2       POP    R14,@R15
     260  2       RET    TRUE

Procedure 13

     262  2       PUSH   @R15,R14
     264  2       LD     R14,R15
     266  4       SUB    R15,#20
     26A  6       LDM    L:65524(R14),R8,#5
     270  2       PUSH   @R15,R7
     272  2       DEC    R15,#2
     274  4       LDB    RH7,L:65515(R14)
     278  4       LDA    R13,G:130
     27C  2       LDK    R12,#12
     27E  4       CPIRB  RH7,@R13,R12,EQ
     282  4       SLA    R12,#1
     286  4       LD     R13,G:142(R12)
     28A  2       JP     TRUE,@R13
     28C          LABEL  LABEL 136
     28C  2       LDK    R7,#2
     28E  4       LDB    RL6,#3
     292  4       CALL   E:1
     296  4       ST     L:65516(R14),R2
     29A  4       LD     R13,L:65516(R14)
     29E  2       XORB   RH7,RH7
     2A0  4       STB    R13(1),RH7
     2A4  4       LD     R13,L:65516(R14)
     2A8  4       ST     L:65512(R14),R13
     2AC  2       JR     TRUE,+%4A
     2AE          LABEL  LABEL 152
     2AE  2       LDK    R7,#8
     2B0  4       LDB    RL6,#3
     2B4  4       CALL   E:1
     2B8  4       ST     L:65520(R14),R2
     2BC  4       LD     R13,L:65520(R14)
     2C0  2       XORB   RH7,RH7
     2C2  4       STB    R13(1),RH7
     2C6  4       LD     R13,L:65520(R14)
     2CA  2       XORB   RH7,RH7
     2CC  4       STB    R13(4),RH7
     2D0  4       LD     R13,L:65520(R14)
     2D4  4       ST     L:65512(R14),R13
     2D8  2       JR     TRUE,+%34
     2DA          LABEL  LABEL 172
     2DA  2       LDK    R7,#10
     2DC  4       LDB    RL6,#3
     2E0  4       CALL   E:1
     2E4  4       ST     L:65518(R14),R2
     2E8  4       LD     R13,L:65518(R14)
     2EC  2       XORB   RH7,RH7
     2EE  4       STB    R13(1),RH7
     2F2  4       LD     R13,L:65518(R14)
     2F6  2       XORB   RH7,RH7
     2F8  4       STB    R13(2),RH7
     2FC  4       LD     R13,L:65518(R14)
     300  2       XORB   RH7,RH7
     302  4       STB    R13(6),RH7
     306  4       LD     R13,L:65518(R14)
     30A  4       ST     L:65512(R14),R13
     30E  2       JR     TRUE,+%19
     310          LABEL  LABEL 196
     310  2       LDK    R7,#3
     312  4       LDB    RL6,#3
     316  4       CALL   E:1
     31A  4       ST     L:65522(R14),R2
     31E  4       LD     R13,L:65522(R14)
     322  2       XORB   RH7,RH7
     324  4       STB    R13(2),RH7
     328  4       LD     R13,L:65522(R14)
     32C  2       XORB   RH7,RH7
     32E  4       STB    R13(1),RH7
     332  4       LD     R13,L:65522(R14)
     336  4       ST     L:65512(R14),R13
     33A  2       JR     TRUE,+%3
     33C          LABEL  LABEL 216
     33C  6       ST     L:65512(R14),#0
     342          LABEL  LABEL 252
     342  4       LD     R13,L:65512(R14)
     346  4       LDB    RH7,L:65515(R14)
     34A  2       STB    @R13,RH7
     34C  4       LD     R2,L:65512(R14)
     350  6       LDM    R8,L:65524(R14),#5
     356  2       LD     R15,R14
     358  2       POP    R14,@R15
     35A  2       RET    TRUE

Procedure 14

     35C  2       PUSH   @R15,R14
     35E  2       LD     R14,R15
     360  2       DEC    R15,#12
     362  6       LDM    L:65524(R14),R8,#5
     368  2       PUSH   @R15,R7
     36A  2       DEC    R15,#2
     36C  4       LD     R13,L:65522(R14)
     370  2       LDB    RH7,@R13
     372  4       STB    L:65521(R14),RH7
     376  4       LDB    RL2,L:65521(R14)
     37A  6       LDM    R8,L:65524(R14),#5
     380  2       LD     R15,R14
     382  2       POP    R14,@R15
     384  2       RET    TRUE

Procedure 15

     386  2       PUSH   @R15,R14
     388  2       LD     R14,R15
     38A  4       SUB    R15,#18
     38E  6       LDM    L:65524(R14),R8,#5
     394  2       PUSH   @R15,R7
     396  2       DEC    R15,#2
     398  4       LD     R13,L:65516(R14)
     39C  2       LDB    RH7,@R13
     39E  4       LDA    R12,G:166
     3A2  2       LDK    R11,#6
     3A4  4       CPIRB  RH7,@R12,R11,EQ
     3A8  4       SLA    R11,#1
     3AC  4       LD     R12,G:172(R11)
     3B0  2       JP     TRUE,@R12
     3B2          LABEL  LABEL 272
     3B2  4       LD     R13,L:65516(R14)
     3B6  4       ST     L:65518(R14),R13
     3BA  4       LD     R12,L:65518(R14)
     3BE  4       LDB    RH7,R12(1)
     3C2  4       STB    L:65515(R14),RH7
     3C6  2       JR     TRUE,+%19
     3C8          LABEL  LABEL 282
     3C8  4       LD     R13,L:65516(R14)
     3CC  4       ST     L:65520(R14),R13
     3D0  4       LD     R12,L:65520(R14)
     3D4  4       LDB    RH7,R12(1)
     3D8  4       STB    L:65515(R14),RH7
     3DC  2       JR     TRUE,+%E
     3DE          LABEL  LABEL 292
     3DE  4       LD     R13,L:65516(R14)
     3E2  4       ST     L:65522(R14),R13
     3E6  4       LD     R12,L:65522(R14)
     3EA  4       LDB    RH7,R12(2)
     3EE  4       STB    L:65515(R14),RH7
     3F2  2       JR     TRUE,+%3
     3F4          LABEL  LABEL 302
     3F4  6       STB    L:65515(R14),#0
     3FA          LABEL  LABEL 320
     3FA  4       LDB    RL2,L:65515(R14)
     3FE  6       LDM    R8,L:65524(R14),#5
     404  2       LD     R15,R14
     406  2       POP    R14,@R15
     408  2       RET    TRUE

Procedure 16

     40A  2       PUSH   @R15,R14
     40C  2       LD     R14,R15
     40E  2       DEC    R15,#16
     410  6       LDM    L:65524(R14),R8,#5
     416  2       PUSH   @R15,R7
     418  2       DEC    R15,#2
     41A  4       LD     R13,L:65518(R14)
     41E  2       LDB    RH7,@R13
     420  4       LDA    R12,G:184
     424  2       LDK    R11,#3
     426  4       CPIRB  RH7,@R12,R11,EQ
     42A  4       SLA    R11,#1
     42E  4       LD     R12,G:188(R11)
     432  2       JP     TRUE,@R12
     434          LABEL  LABEL 330
     434  4       LD     R13,L:65518(R14)
     438  4       ST     L:65520(R14),R13
     43C  4       LD     R12,L:65520(R14)
     440  4       LDB    RH7,R12(1)
     444  4       STB    L:65517(R14),RH7
     448  2       JR     TRUE,+%E
     44A          LABEL  LABEL 340
     44A  4       LD     R13,L:65518(R14)
     44E  4       ST     L:65522(R14),R13
     452  4       LD     R12,L:65522(R14)
     456  4       LDB    RH7,R12(1)
     45A  4       STB    L:65517(R14),RH7
     45E  2       JR     TRUE,+%3
     460          LABEL  LABEL 350
     460  6       STB    L:65517(R14),#0
     466          LABEL  LABEL 359
     466  4       LDB    RL2,L:65517(R14)
     46A  6       LDM    R8,L:65524(R14),#5
     470  2       LD     R15,R14
     472  2       POP    R14,@R15
     474  2       RET    TRUE

Procedure 17

     476  2       PUSH   @R15,R14
     478  2       LD     R14,R15
     47A  2       DEC    R15,#16
     47C  6       LDM    L:65524(R14),R8,#5
     482  2       PUSH   @R15,R7
     484  2       DEC    R15,#4
     486  4       LD     R13,L:65518(R14)
     48A  2       LDB    RH7,@R13
     48C  4       LDA    R12,G:194
     490  2       LDK    R11,#8
     492  4       CPIRB  RH7,@R12,R11,EQ
     496  4       SLA    R11,#1
     49A  4       LD     R12,G:202(R11)
     49E  2       JP     TRUE,@R12
     4A0          LABEL  LABEL 369
     4A0  4       LD     R13,L:65518(R14)
     4A4  4       ST     L:65520(R14),R13
     4A8  4       LD     R12,L:65520(R14)
     4AC  4       LDB    RH7,R12(1)
     4B0  4       STB    L:65515(R14),RH7
     4B4  4       CPB    RH7,#0
     4B8  2       JR     EQ,+%7
     4BA  4       LD     R11,L:65520(R14)
     4BE  4       LD     R10,R11(2)
     4C2  4       ST     L:65516(R14),R10
     4C6  2       JR     TRUE,+%22
     4C8          LABEL  LABEL 388
     4C8  6       ST     L:65516(R14),#0
     4CE  2       JR     TRUE,+%1E
     4D0          LABEL  LABEL 392
     4D0  4       LD     R13,L:65518(R14)
     4D4  4       ST     L:65522(R14),R13
     4D8  4       LD     R12,L:65522(R14)
     4DC  4       LDB    RH7,R12(2)
     4E0  4       STB    L:65515(R14),RH7
     4E4  4       CPB    RH7,#0
     4E8  2       JR     EQ,+%7
     4EA  4       LD     R11,L:65522(R14)
     4EE  4       LD     R10,R11(4)
     4F2  4       ST     L:65516(R14),R10
     4F6  2       JR     TRUE,+%A
     4F8          LABEL  LABEL 411
     4F8  6       ST     L:65516(R14),#0
     4FE  2       JR     TRUE,+%6
     500          LABEL  LABEL 415
     500  6       STB    L:65515(R14),#0
     506  6       ST     L:65516(R14),#0
     50C          LABEL  LABEL 441
     50C  4       LDB    RL2,L:65515(R14)
     510  4       LD     R3,L:65516(R14)
     514  6       LDM    R8,L:65524(R14),#5
     51A  2       LD     R15,R14
     51C  2       POP    R14,@R15
     51E  2       RET    TRUE

Procedure 18

     520  2       PUSH   @R15,R14
     522  2       LD     R14,R15
     524  4       SUB    R15,#18
     528  6       LDM    L:65524(R14),R8,#5
     52E  2       PUSH   @R15,R7
     530  2       DEC    R15,#2
     532  4       LD     R13,L:65516(R14)
     536  2       LDB    RH7,@R13
     538  4       LDA    R12,G:218
     53C  2       LDK    R11,#8
     53E  4       CPIRB  RH7,@R12,R11,EQ
     542  4       SLA    R11,#1
     546  4       LD     R12,G:226(R11)
     54A  2       JP     TRUE,@R12
     54C          LABEL  LABEL 451
     54C  4       LD     R13,L:65516(R14)
     550  4       ST     L:65518(R14),R13
     554  4       LD     R12,L:65518(R14)
     558  4       LDB    RH7,R12(1)
     55C  4       STB    L:65522(R14),RH7
     560  4       CPB    RH7,#0
     564  2       JR     EQ,+%7
     566  4       LD     R11,L:65518(R14)
     56A  4       LD     R10,R11(2)
     56E  4       ST     L:65514(R14),R10
     572  2       JR     TRUE,+%1F
     574          LABEL  LABEL 470
     574  6       ST     L:65514(R14),#0
     57A  2       JR     TRUE,+%1B
     57C          LABEL  LABEL 474
     57C  4       LD     R13,L:65516(R14)
     580  4       ST     L:65520(R14),R13
     584  4       LD     R12,L:65520(R14)
     588  4       LDB    RH7,R12(2)
     58C  4       STB    L:65522(R14),RH7
     590  4       CPB    RH7,#0
     594  2       JR     EQ,+%7
     596  4       LD     R11,L:65520(R14)
     59A  4       LD     R10,R11(4)
     59E  4       ST     L:65514(R14),R10
     5A2  2       JR     TRUE,+%7
     5A4          LABEL  LABEL 493
     5A4  6       ST     L:65514(R14),#0
     5AA  2       JR     TRUE,+%3
     5AC          LABEL  LABEL 497
     5AC  6       ST     L:65514(R14),#0
     5B2          LABEL  LABEL 521
     5B2  4       LD     R2,L:65514(R14)
     5B6  6       LDM    R8,L:65524(R14),#5
     5BC  2       LD     R15,R14
     5BE  2       POP    R14,@R15
     5C0  2       RET    TRUE

Procedure 19

     5C2  2       PUSH   @R15,R14
     5C4  2       LD     R14,R15
     5C6  2       DEC    R15,#16
     5C8  6       LDM    L:65524(R14),R8,#5
     5CE  2       PUSH   @R15,R7
     5D0  2       DEC    R15,#4
     5D2  4       LD     R13,L:65518(R14)
     5D6  2       LDB    RH7,@R13
     5D8  4       LDA    R12,G:242
     5DC  2       LDK    R11,#10
     5DE  4       CPIRB  RH7,@R12,R11,EQ
     5E2  4       SLA    R11,#1
     5E6  4       LD     R12,G:252(R11)
     5EA  2       JP     TRUE,@R12
     5EC          LABEL  LABEL 531
     5EC  4       LD     R13,L:65518(R14)
     5F0  4       ST     L:65520(R14),R13
     5F4  4       LD     R12,L:65520(R14)
     5F8  4       LDB    RH7,R12(4)
     5FC  4       STB    L:65515(R14),RH7
     600  4       CPB    RH7,#0
     604  2       JR     EQ,+%7
     606  4       LD     R11,L:65520(R14)
     60A  4       LD     R10,R11(6)
     60E  4       ST     L:65516(R14),R10
     612  2       JR     TRUE,+%22
     614          LABEL  LABEL 550
     614  6       ST     L:65516(R14),#0
     61A  2       JR     TRUE,+%1E
     61C          LABEL  LABEL 554
     61C  4       LD     R13,L:65518(R14)
     620  4       ST     L:65522(R14),R13
     624  4       LD     R12,L:65522(R14)
     628  4       LDB    RH7,R12(6)
     62C  4       STB    L:65515(R14),RH7
     630  4       CPB    RH7,#0
     634  2       JR     EQ,+%7
     636  4       LD     R11,L:65522(R14)
     63A  4       LD     R10,R11(8)
     63E  4       ST     L:65516(R14),R10
     642  2       JR     TRUE,+%A
     644          LABEL  LABEL 573
     644  6       ST     L:65516(R14),#0
     64A  2       JR     TRUE,+%6
     64C          LABEL  LABEL 577
     64C  6       STB    L:65515(R14),#0
     652  6       ST     L:65516(R14),#0
     658          LABEL  LABEL 609
     658  4       LDB    RL2,L:65515(R14)
     65C  4       LD     R3,L:65516(R14)
     660  6       LDM    R8,L:65524(R14),#5
     666  2       LD     R15,R14
     668  2       POP    R14,@R15
     66A  2       RET    TRUE

Procedure 20

     66C  2       PUSH   @R15,R14
     66E  2       LD     R14,R15
     670  4       SUB    R15,#18
     674  6       LDM    L:65524(R14),R8,#5
     67A  2       PUSH   @R15,R7
     67C  2       DEC    R15,#2
     67E  4       LD     R13,L:65516(R14)
     682  2       LDB    RH7,@R13
     684  4       LDA    R12,G:272
     688  2       LDK    R11,#10
     68A  4       CPIRB  RH7,@R12,R11,EQ
     68E  4       SLA    R11,#1
     692  4       LD     R12,G:282(R11)
     696  2       JP     TRUE,@R12
     698          LABEL  LABEL 619
     698  4       LD     R13,L:65516(R14)
     69C  4       ST     L:65518(R14),R13
     6A0  4       LD     R12,L:65518(R14)
     6A4  4       LDB    RH7,R12(4)
     6A8  4       STB    L:65522(R14),RH7
     6AC  4       CPB    RH7,#0
     6B0  2       JR     EQ,+%7
     6B2  4       LD     R11,L:65518(R14)
     6B6  4       LD     R10,R11(6)
     6BA  4       ST     L:65514(R14),R10
     6BE  2       JR     TRUE,+%1F
     6C0          LABEL  LABEL 638
     6C0  6       ST     L:65514(R14),#0
     6C6  2       JR     TRUE,+%1B
     6C8          LABEL  LABEL 642
     6C8  4       LD     R13,L:65516(R14)
     6CC  4       ST     L:65520(R14),R13
     6D0  4       LD     R12,L:65520(R14)
     6D4  4       LDB    RH7,R12(6)
     6D8  4       STB    L:65522(R14),RH7
     6DC  4       CPB    RH7,#0
     6E0  2       JR     EQ,+%7
     6E2  4       LD     R11,L:65520(R14)
     6E6  4       LD     R10,R11(8)
     6EA  4       ST     L:65514(R14),R10
     6EE  2       JR     TRUE,+%7
     6F0          LABEL  LABEL 661
     6F0  6       ST     L:65514(R14),#0
     6F6  2       JR     TRUE,+%3
     6F8          LABEL  LABEL 665
     6F8  6       ST     L:65514(R14),#0
     6FE          LABEL  LABEL 695
     6FE  4       LD     R2,L:65514(R14)
     702  6       LDM    R8,L:65524(R14),#5
     708  2       LD     R15,R14
     70A  2       POP    R14,@R15
     70C  2       RET    TRUE

Procedure 21

     70E  2       PUSH   @R15,R14
     710  2       LD     R14,R15
     712  2       DEC    R15,#12
     714  6       LDM    L:65524(R14),R8,#5
     71A  2       PUSH   @R15,R6
     71C  2       PUSH   @R15,R7
     71E  4       LD     R13,L:65520(R14)
     722  4       LDB    RH7,L:65523(R14)
     726  2       STB    @R13,RH7
     728  6       LDM    R8,L:65524(R14),#5
     72E  2       LD     R15,R14
     730  2       POP    R14,@R15
     732  2       RET    TRUE

Procedure 22

     734  2       PUSH   @R15,R14
     736  2       LD     R14,R15
     738  4       SUB    R15,#18
     73C  6       LDM    L:65524(R14),R8,#5
     742  2       PUSH   @R15,R6
     744  2       PUSH   @R15,R7
     746  4       LD     R13,L:65514(R14)
     74A  2       LDB    RH7,@R13
     74C  4       LDA    R12,G:302
     750  2       LDK    R11,#5
     752  4       CPIRB  RH7,@R12,R11,EQ
     756  4       SLA    R11,#1
     75A  4       LD     R12,G:308(R11)
     75E  2       JP     TRUE,@R12
     760          LABEL  LABEL 711
     760  4       LD     R13,L:65514(R14)
     764  4       ST     L:65518(R14),R13
     768  4       LD     R12,L:65518(R14)
     76C  4       LDB    RH7,L:65517(R14)
     770  4       STB    R12(1),RH7
     774  2       JR     TRUE,+%16
     776          LABEL  LABEL 720
     776  4       LD     R13,L:65514(R14)
     77A  4       ST     L:65520(R14),R13
     77E  4       LD     R12,L:65520(R14)
     782  4       LDB    RH7,L:65517(R14)
     786  4       STB    R12(1),RH7
     78A  2       JR     TRUE,+%B
     78C          LABEL  LABEL 729
     78C  4       LD     R13,L:65514(R14)
     790  4       ST     L:65522(R14),R13
     794  4       LD     R12,L:65522(R14)
     798  4       LDB    RH7,L:65517(R14)
     79C  4       STB    R12(2),RH7
     7A0  2       JR     TRUE,+%0
     7A2          LABEL  LABEL 738
     7A2          LABEL  LABEL 751
     7A2  6       LDM    R8,L:65524(R14),#5
     7A8  2       LD     R15,R14
     7AA  2       POP    R14,@R15
     7AC  2       RET    TRUE

Procedure 23

     7AE  2       PUSH   @R15,R14
     7B0  2       LD     R14,R15
     7B2  2       DEC    R15,#16
     7B4  6       LDM    L:65524(R14),R8,#5
     7BA  2       PUSH   @R15,R6
     7BC  2       PUSH   @R15,R7
     7BE  4       LD     R13,L:65516(R14)
     7C2  2       LDB    RH7,@R13
     7C4  4       LDA    R12,G:318
     7C8  2       LDK    R11,#3
     7CA  4       CPIRB  RH7,@R12,R11,EQ
     7CE  4       SLA    R11,#1
     7D2  4       LD     R12,G:322(R11)
     7D6  2       JP     TRUE,@R12
     7D8          LABEL  LABEL 761
     7D8  4       LD     R13,L:65516(R14)
     7DC  4       ST     L:65520(R14),R13
     7E0  4       LD     R12,L:65520(R14)
     7E4  4       LDB    RH7,L:65519(R14)
     7E8  4       STB    R12(1),RH7
     7EC  2       JR     TRUE,+%B
     7EE          LABEL  LABEL 770
     7EE  4       LD     R13,L:65516(R14)
     7F2  4       ST     L:65522(R14),R13
     7F6  4       LD     R12,L:65522(R14)
     7FA  4       LDB    RH7,L:65519(R14)
     7FE  4       STB    R12(1),RH7
     802  2       JR     TRUE,+%0
     804          LABEL  LABEL 779
     804          LABEL  LABEL 786
     804  6       LDM    R8,L:65524(R14),#5
     80A  2       LD     R15,R14
     80C  2       POP    R14,@R15
     80E  2       RET    TRUE

Procedure 24

     810  2       PUSH   @R15,R14
     812  2       LD     R14,R15
     814  2       DEC    R15,#16
     816  6       LDM    L:65524(R14),R8,#5
     81C  2       PUSH   @R15,R5
     81E  2       PUSH   @R15,R6
     820  2       PUSH   @R15,R7
     822  4       LD     R13,L:65514(R14)
     826  2       LDB    RH7,@R13
     828  4       LDA    R12,G:328
     82C  2       LDK    R11,#8
     82E  4       CPIRB  RH7,@R12,R11,EQ
     832  4       SLA    R11,#1
     836  4       LD     R12,G:336(R11)
     83A  2       JP     TRUE,@R12
     83C          LABEL  LABEL 796
     83C  4       LD     R13,L:65514(R14)
     840  4       ST     L:65520(R14),R13
     844  4       LD     R12,L:65520(R14)
     848  4       LDB    RH7,L:65517(R14)
     84C  4       STB    R12(1),RH7
     850  4       LD     R13,L:65520(R14)
     854  4       LD     R12,L:65518(R14)
     858  4       ST     R13(2),R12
     85C  2       JR     TRUE,+%11
     85E          LABEL  LABEL 809
     85E  4       LD     R13,L:65514(R14)
     862  4       ST     L:65522(R14),R13
     866  4       LD     R12,L:65522(R14)
     86A  4       LDB    RH7,L:65517(R14)
     86E  4       STB    R12(2),RH7
     872  4       LD     R13,L:65522(R14)
     876  4       LD     R12,L:65518(R14)
     87A  4       ST     R13(4),R12
     87E  2       JR     TRUE,+%0
     880          LABEL  LABEL 822
     880          LABEL  LABEL 844
     880  6       LDM    R8,L:65524(R14),#5
     886  2       LD     R15,R14
     888  2       POP    R14,@R15
     88A  2       RET    TRUE

Procedure 25

     88C  2       PUSH   @R15,R14
     88E  2       LD     R14,R15
     890  2       DEC    R15,#16
     892  6       LDM    L:65524(R14),R8,#5
     898  2       PUSH   @R15,R5
     89A  2       PUSH   @R15,R6
     89C  2       PUSH   @R15,R7
     89E  4       LD     R13,L:65514(R14)
     8A2  2       LDB    RH7,@R13
     8A4  4       LDA    R12,G:352
     8A8  2       LDK    R11,#10
     8AA  4       CPIRB  RH7,@R12,R11,EQ
     8AE  4       SLA    R11,#1
     8B2  4       LD     R12,G:362(R11)
     8B6  2       JP     TRUE,@R12
     8B8          LABEL  LABEL 854
     8B8  4       LD     R13,L:65514(R14)
     8BC  4       ST     L:65520(R14),R13
     8C0  4       LD     R12,L:65520(R14)
     8C4  4       LDB    RH7,L:65517(R14)
     8C8  4       STB    R12(4),RH7
     8CC  4       LD     R13,L:65520(R14)
     8D0  4       LD     R12,L:65518(R14)
     8D4  4       ST     R13(6),R12
     8D8  2       JR     TRUE,+%11
     8DA          LABEL  LABEL 867
     8DA  4       LD     R13,L:65514(R14)
     8DE  4       ST     L:65522(R14),R13
     8E2  4       LD     R12,L:65522(R14)
     8E6  4       LDB    RH7,L:65517(R14)
     8EA  4       STB    R12(6),RH7
     8EE  4       LD     R13,L:65522(R14)
     8F2  4       LD     R12,L:65518(R14)
     8F6  4       ST     R13(8),R12
     8FA  2       JR     TRUE,+%0
     8FC          LABEL  LABEL 880
     8FC          LABEL  LABEL 908
     8FC  6       LDM    R8,L:65524(R14),#5
     902  2       LD     R15,R14
     904  2       POP    R14,@R15
     906  2       RET    TRUE

Procedure 26

     908  2       PUSH   @R15,R14
     90A  2       LD     R14,R15
     90C  2       DEC    R15,#12
     90E  6       LDM    L:65524(R14),R8,#5
     914  2       PUSH   @R15,R6
     916  2       PUSH   @R15,R7
     918  2       DEC    R15,#2
     91A  4       LDB    RH7,L:65521(R14)
     91E  4       LDA    R13,G:382
     922  2       LDK    R12,#4
     924  4       CPIRB  RH7,@R13,R12,EQ
     928  4       SLA    R12,#1
     92C  4       LD     R13,G:386(R12)
     930  2       JP     TRUE,@R13
     932          LABEL  LABEL 916
     932  4       LD     R13,L:65522(R14)
     936  4       MULT   RR12,#4
     93A  4       ST     L:65518(R14),R13
     93E  2       JR     TRUE,+%E
     940          LABEL  LABEL 924
     940  4       LD     R13,L:65522(R14)
     944  4       MULT   RR12,#4
     948  4       ST     L:65518(R14),R13
     94C  2       JR     TRUE,+%7
     94E          LABEL  LABEL 932
     94E  4       LD     R13,L:65522(R14)
     952  4       MULT   RR12,#6
     956  4       ST     L:65518(R14),R13
     95A  2       JR     TRUE,+%0
     95C          LABEL  LABEL 940
     95C          LABEL  LABEL 950
     95C  4       LD     R2,L:65518(R14)
     960  6       LDM    R8,L:65524(R14),#5
     966  2       LD     R15,R14
     968  2       POP    R14,@R15
     96A  2       RET    TRUE

Procedure 27

     96C  2       PUSH   @R15,R14
     96E  2       LD     R14,R15
     970  2       DEC    R15,#14
     972  2       PUSH   @R15,R6
     974  2       PUSH   @R15,R7
     976  2       DEC    R15,#2
     978  4       LDB    RL7,L:65519(R14)
     97C  4       LD     R6,L:65520(R14)
     980  4       CALL   P:2312
     984  2       LD     R7,R2
     986  4       LDB    RL6,#3
     98A  4       CALL   E:1
     98E  4       ST     L:65516(R14),R2
     992  4       LD     R2,L:65516(R14)
     996  2       LD     R15,R14
     998  2       POP    R14,@R15
     99A  2       RET    TRUE

Procedure 28

     99C  2       PUSH   @R15,R14
     99E  2       LD     R14,R15
     9A0  2       DEC    R15,#12
     9A2  6       LDM    L:65524(R14),R8,#5
     9A8  2       PUSH   @R15,R7
     9AA  2       DEC    R15,#2
     9AC  4       LD     R13,L:65522(R14)
     9B0  4       ST     L:65520(R14),R13
     9B4  4       LD     R2,L:65520(R14)
     9B8  6       LDM    R8,L:65524(R14),#5
     9BE  2       LD     R15,R14
     9C0  2       POP    R14,@R15
     9C2  2       RET    TRUE

Procedure 29

     9C4  2       PUSH   @R15,R14
     9C6  2       LD     R14,R15
     9C8  2       DEC    R15,#16
     9CA  6       LDM    L:65524(R14),R8,#5
     9D0  2       PUSH   @R15,R6
     9D2  2       PUSH   @R15,R7
     9D4  4       LD     R13,L:65516(R14)
     9D8  4       LD     R12,R13(8)
     9DC  4       ST     L:65520(R14),R12
     9E0  4       LD     R11,L:65516(R14)
     9E4  4       LD     R10,R11(4)
     9E8  4       ST     L:65522(R14),R10
     9EC  4       LD     R9,L:65520(R14)
     9F0  4       LD     R8,L:65518(R14)
     9F4  4       ST     R9(4),R8
     9F8  4       LD     R13,L:65518(R14)
     9FC  4       LD     R12,L:65520(R14)
     A00  4       ST     R13(8),R12
     A04          LABEL  LABEL 993
     A04  4       LD     R13,L:65518(R14)
     A08  4       LD     R12,R13(4)
     A0C  4       CP     R12,#0
     A10  2       JR     EQ,+%7
     A12  4       LD     R12,L:65518(R14)
     A16  4       LD     R11,R12(4)
     A1A  4       ST     L:65518(R14),R11
     A1E  2       JR     TRUE,-%E
     A20          LABEL  LABEL 1006
     A20  4       LD     R13,L:65518(R14)
     A24  4       LD     R12,L:65522(R14)
     A28  4       ST     R13(4),R12
     A2C  4       LD     R13,L:65522(R14)
     A30  4       LD     R12,L:65518(R14)
     A34  4       ST     R13(8),R12
     A38  6       LDM    R8,L:65524(R14),#5
     A3E  2       LD     R15,R14
     A40  2       POP    R14,@R15
     A42  2       RET    TRUE

Procedure 30

     A44  2       PUSH   @R15,R14
     A46  2       LD     R14,R15
     A48  2       DEC    R15,#14
     A4A  6       LDM    L:65524(R14),R8,#5
     A50  2       PUSH   @R15,R7
     A52  2       DEC    R15,#2
     A54  4       LD     R13,L:65520(R14)
     A58  4       LD     R12,R13(8)
     A5C  4       ST     L:65518(R14),R12
     A60  4       LD     R11,L:65520(R14)
     A64  4       LD     R10,R11(4)
     A68  4       ST     L:65522(R14),R10
     A6C  4       LD     R9,L:65518(R14)
     A70  4       ST     R9(4),R10
     A74  4       LD     R13,L:65522(R14)
     A78  4       LD     R12,L:65518(R14)
     A7C  4       ST     R13(8),R12
     A80  4       LD     R2,L:65518(R14)
     A84  6       LDM    R8,L:65524(R14),#5
     A8A  2       LD     R15,R14
     A8C  2       POP    R14,@R15
     A8E  2       RET    TRUE

Procedure 31

     A90  2       PUSH   @R15,R14
     A92  2       LD     R14,R15
     A94  2       DEC    R15,#12
     A96  6       LDM    L:65524(R14),R8,#5
     A9C  2       PUSH   @R15,R6
     A9E  2       PUSH   @R15,R7
     AA0  4       LD     R13,L:65520(R14)
     AA4  4       LD     R12,L:65522(R14)
     AA8  4       ST     R13(4),R12
     AAC  4       LD     R13,L:65522(R14)
     AB0  4       LD     R12,L:65520(R14)
     AB4  4       ST     R13(8),R12
     AB8  6       LDM    R8,L:65524(R14),#5
     ABE  2       LD     R15,R14
     AC0  2       POP    R14,@R15
     AC2  2       RET    TRUE

End of Listing
