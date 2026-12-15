U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  4       LDA    R13,G:48
      10  4       ST     L:65522(R14),R13
      14          LABEL  LABEL 6
      14  4       LD     R13,L:65522(R14)
      18  4       LDA    R12,G:528
      1C  2       CP     R13,R12
      1E  2       JR     NE,+%6
      20  4       LD     R12,L:65522(R14)
      24  2       XOR    R11,R11
      26  4       ST     R12(14),R11
      2A  2       JR     TRUE,+%A
      2C          LABEL  LABEL 18
      2C  4       LD     R13,L:65522(R14)
      30  4       LD     R12,L:65522(R14)
      34  2       INC    R13,#16
      36  4       ST     R12(14),R13
      3A  4       INC    L:65522(R14),#16
      3E  2       JR     TRUE,-%16
      40          LABEL  LABEL 30
      40  6       LDM    R8,L:65524(R14),#5
      46  2       LD     R15,R14
      48  2       POP    R14,@R15
      4A  2       RET    TRUE

Procedure 1

      4C  2       PUSH   @R15,R14
      4E  2       LD     R14,R15
      50  2       DEC    R15,#12
      52  6       LDM    L:65524(R14),R8,#5
      58  2       PUSH   @R15,R5
      5A  2       LDB    RL1,RH6
      5C  2       PUSH   @R15,R1
      5E  2       PUSH   @R15,R6
      60  2       LDB    RL1,RH7
      62  2       PUSH   @R15,R1
      64  2       PUSH   @R15,R7
      66  2       DEC    R15,#2
      68  4       LD     R13,G:62
      6C  4       ST     L:65512(R14),R13
      70  4       CP     R13,#0
      74  2       JR     NE,+%4
      76  4       LDB    RL7,#175
      7A  4       CALL   E:0
      7E          LABEL  LABEL 46
      7E  4       LD     R13,L:65512(R14)
      82  4       LD     R12,R13(14)
      86  4       ST     G:62,R12
      8A  4       LD     R11,L:65512(R14)
      8E  4       LDB    RH7,L:65515(R14)
      92  2       STB    @R11,RH7
      94  4       LD     R13,L:65512(R14)
      98  4       LDB    RH7,L:65517(R14)
      9C  4       STB    R13(1),RH7
      A0  4       LD     R13,L:65512(R14)
      A4  4       LDB    RH7,L:65519(R14)
      A8  4       STB    R13(2),RH7
      AC  4       LD     R13,L:65512(R14)
      B0  4       LDB    RH7,L:65521(R14)
      B4  4       STB    R13(3),RH7
      B8  4       LD     R13,L:65512(R14)
      BC  4       LDB    RH7,L:65523(R14)
      C0  4       STB    R13(4),RH7
      C4  4       LD     R13,L:65512(R14)
      C8  4       LD     R12,#65535
      CC  4       ST     R13(6),R12
      D0  4       LD     R13,L:65512(R14)
      D4  4       LD     R12,#65535
      D8  4       ST     R13(8),R12
      DC  4       LD     R13,L:65512(R14)
      E0  4       LD     R12,#65535
      E4  4       ST     R13(10),R12
      E8  4       LD     R13,L:65512(R14)
      EC  4       LD     R12,#65535
      F0  4       ST     R13(12),R12
      F4  6       CPB    L:65517(R14),#1
      FA  2       JR     NE,+%6
      FC  4       LD     R13,L:65512(R14)
     100  4       LDB    RH7,#1
     104  4       STB    R13(3),RH7
     108          LABEL  LABEL 94
     108  4       LD     R13,L:65512(R14)
     10C  4       LD     R12,#65535
     110  4       ST     R13(14),R12
     114  4       LD     R2,L:65512(R14)
     118  6       LDM    R8,L:65524(R14),#5
     11E  2       LD     R15,R14
     120  2       POP    R14,@R15
     122  2       RET    TRUE

Procedure 2

     124  2       PUSH   @R15,R14
     126  2       LD     R14,R15
     128  2       DEC    R15,#12
     12A  6       LDM    L:65524(R14),R8,#5
     130  2       PUSH   @R15,R7
     132  6       CP     L:65522(R14),#0
     138  2       JR     EQ,+%11
     13A  4       LD     R13,L:65522(R14)
     13E  4       LD     R12,R13(14)
     142  4       CP     R12,#65535
     146  2       JR     NE,+%A
     148  4       LD     R12,L:65522(R14)
     14C  4       LD     R11,G:62
     150  4       ST     R12(14),R11
     154  4       LD     R13,L:65522(R14)
     158  4       ST     G:62,R13
     15C          LABEL  LABEL 119
     15C  6       LDM    R8,L:65524(R14),#5
     162  2       LD     R15,R14
     164  2       POP    R14,@R15
     166  2       RET    TRUE

Procedure 3

     168  2       PUSH   @R15,R14
     16A  2       LD     R14,R15
     16C  2       DEC    R15,#12
     16E  6       LDM    L:65524(R14),R8,#5
     174  2       PUSH   @R15,R7
     176  2       DEC    R15,#2
     178  4       LD     R13,L:65522(R14)
     17C  2       LDB    RH7,@R13
     17E  4       STB    L:65521(R14),RH7
     182  4       LDB    RL2,L:65521(R14)
     186  6       LDM    R8,L:65524(R14),#5
     18C  2       LD     R15,R14
     18E  2       POP    R14,@R15
     190  2       RET    TRUE

Procedure 4

     192  2       PUSH   @R15,R14
     194  2       LD     R14,R15
     196  2       DEC    R15,#12
     198  6       LDM    L:65524(R14),R8,#5
     19E  2       PUSH   @R15,R7
     1A0  2       DEC    R15,#2
     1A2  4       LD     R13,L:65522(R14)
     1A6  4       LDB    RH7,R13(1)
     1AA  4       STB    L:65521(R14),RH7
     1AE  4       LDB    RL2,L:65521(R14)
     1B2  6       LDM    R8,L:65524(R14),#5
     1B8  2       LD     R15,R14
     1BA  2       POP    R14,@R15
     1BC  2       RET    TRUE

Procedure 5

     1BE  2       PUSH   @R15,R14
     1C0  2       LD     R14,R15
     1C2  2       DEC    R15,#12
     1C4  6       LDM    L:65524(R14),R8,#5
     1CA  2       PUSH   @R15,R7
     1CC  2       DEC    R15,#2
     1CE  4       LD     R13,L:65522(R14)
     1D2  4       LDB    RH7,R13(2)
     1D6  4       STB    L:65521(R14),RH7
     1DA  4       LDB    RL2,L:65521(R14)
     1DE  6       LDM    R8,L:65524(R14),#5
     1E4  2       LD     R15,R14
     1E6  2       POP    R14,@R15
     1E8  2       RET    TRUE

Procedure 6

     1EA  2       PUSH   @R15,R14
     1EC  2       LD     R14,R15
     1EE  2       DEC    R15,#12
     1F0  6       LDM    L:65524(R14),R8,#5
     1F6  2       PUSH   @R15,R7
     1F8  2       DEC    R15,#2
     1FA  4       LD     R13,L:65522(R14)
     1FE  4       LDB    RH7,R13(3)
     202  4       STB    L:65521(R14),RH7
     206  4       LDB    RL2,L:65521(R14)
     20A  6       LDM    R8,L:65524(R14),#5
     210  2       LD     R15,R14
     212  2       POP    R14,@R15
     214  2       RET    TRUE

Procedure 7

     216  2       PUSH   @R15,R14
     218  2       LD     R14,R15
     21A  2       DEC    R15,#12
     21C  6       LDM    L:65524(R14),R8,#5
     222  2       PUSH   @R15,R7
     224  2       DEC    R15,#2
     226  4       LD     R13,L:65522(R14)
     22A  4       LDB    RH7,R13(4)
     22E  4       STB    L:65521(R14),RH7
     232  4       LDB    RL2,L:65521(R14)
     236  6       LDM    R8,L:65524(R14),#5
     23C  2       LD     R15,R14
     23E  2       POP    R14,@R15
     240  2       RET    TRUE

Procedure 8

     242  2       PUSH   @R15,R14
     244  2       LD     R14,R15
     246  2       DEC    R15,#12
     248  6       LDM    L:65524(R14),R8,#5
     24E  2       PUSH   @R15,R6
     250  2       PUSH   @R15,R7
     252  4       LD     R13,L:65520(R14)
     256  4       LD     R12,L:65522(R14)
     25A  4       ST     R13(6),R12
     25E  6       LDM    R8,L:65524(R14),#5
     264  2       LD     R15,R14
     266  2       POP    R14,@R15
     268  2       RET    TRUE

Procedure 9

     26A  2       PUSH   @R15,R14
     26C  2       LD     R14,R15
     26E  2       DEC    R15,#12
     270  6       LDM    L:65524(R14),R8,#5
     276  2       PUSH   @R15,R6
     278  2       PUSH   @R15,R7
     27A  4       LD     R13,L:65520(R14)
     27E  4       LD     R12,L:65522(R14)
     282  4       ST     R13(8),R12
     286  6       LDM    R8,L:65524(R14),#5
     28C  2       LD     R15,R14
     28E  2       POP    R14,@R15
     290  2       RET    TRUE

Procedure 10

     292  2       PUSH   @R15,R14
     294  2       LD     R14,R15
     296  2       DEC    R15,#12
     298  6       LDM    L:65524(R14),R8,#5
     29E  2       PUSH   @R15,R6
     2A0  2       PUSH   @R15,R7
     2A2  4       LD     R13,L:65520(R14)
     2A6  4       LD     R12,L:65522(R14)
     2AA  4       ST     R13(10),R12
     2AE  6       LDM    R8,L:65524(R14),#5
     2B4  2       LD     R15,R14
     2B6  2       POP    R14,@R15
     2B8  2       RET    TRUE

Procedure 11

     2BA  2       PUSH   @R15,R14
     2BC  2       LD     R14,R15
     2BE  2       DEC    R15,#12
     2C0  6       LDM    L:65524(R14),R8,#5
     2C6  2       PUSH   @R15,R6
     2C8  2       PUSH   @R15,R7
     2CA  4       LD     R13,L:65520(R14)
     2CE  4       LD     R12,L:65522(R14)
     2D2  4       ST     R13(12),R12
     2D6  6       LDM    R8,L:65524(R14),#5
     2DC  2       LD     R15,R14
     2DE  2       POP    R14,@R15
     2E0  2       RET    TRUE

Procedure 12

     2E2  2       PUSH   @R15,R14
     2E4  2       LD     R14,R15
     2E6  2       DEC    R15,#12
     2E8  6       LDM    L:65524(R14),R8,#5
     2EE  2       PUSH   @R15,R7
     2F0  2       DEC    R15,#2
     2F2  4       LD     R13,L:65522(R14)
     2F6  4       LD     R12,R13(6)
     2FA  4       ST     L:65520(R14),R12
     2FE  4       LD     R2,L:65520(R14)
     302  6       LDM    R8,L:65524(R14),#5
     308  2       LD     R15,R14
     30A  2       POP    R14,@R15
     30C  2       RET    TRUE

Procedure 13

     30E  2       PUSH   @R15,R14
     310  2       LD     R14,R15
     312  2       DEC    R15,#12
     314  6       LDM    L:65524(R14),R8,#5
     31A  2       PUSH   @R15,R7
     31C  2       DEC    R15,#2
     31E  4       LD     R13,L:65522(R14)
     322  4       LD     R12,R13(8)
     326  4       ST     L:65520(R14),R12
     32A  4       LD     R2,L:65520(R14)
     32E  6       LDM    R8,L:65524(R14),#5
     334  2       LD     R15,R14
     336  2       POP    R14,@R15
     338  2       RET    TRUE

Procedure 14

     33A  2       PUSH   @R15,R14
     33C  2       LD     R14,R15
     33E  2       DEC    R15,#12
     340  6       LDM    L:65524(R14),R8,#5
     346  2       PUSH   @R15,R7
     348  2       DEC    R15,#2
     34A  4       LD     R13,L:65522(R14)
     34E  4       LD     R12,R13(10)
     352  4       ST     L:65520(R14),R12
     356  4       LD     R2,L:65520(R14)
     35A  6       LDM    R8,L:65524(R14),#5
     360  2       LD     R15,R14
     362  2       POP    R14,@R15
     364  2       RET    TRUE

Procedure 15

     366  2       PUSH   @R15,R14
     368  2       LD     R14,R15
     36A  2       DEC    R15,#12
     36C  6       LDM    L:65524(R14),R8,#5
     372  2       PUSH   @R15,R7
     374  2       DEC    R15,#2
     376  4       LD     R13,L:65522(R14)
     37A  4       LD     R12,R13(12)
     37E  4       ST     L:65520(R14),R12
     382  4       LD     R2,L:65520(R14)
     386  6       LDM    R8,L:65524(R14),#5
     38C  2       LD     R15,R14
     38E  2       POP    R14,@R15
     390  2       RET    TRUE

Procedure 16

     392  2       PUSH   @R15,R14
     394  2       LD     R14,R15
     396  2       DEC    R15,#12
     398  6       STB    E:1,#0
     39E  6       ST     E:2,#0
     3A4  2       LD     R15,R14
     3A6  2       POP    R14,@R15
     3A8  2       RET    TRUE

Procedure 17

     3AA  2       PUSH   @R15,R14
     3AC  2       LD     R14,R15
     3AE  2       DEC    R15,#12
     3B0  6       LDM    L:65524(R14),R8,#5
     3B6  2       DEC    R15,#2
     3B8  4       LDB    RL7,E:1
     3BC  2       XORB   RH7,RH7
     3BE  4       SLA    R7,#1
     3C2  4       LD     R13,E:2(R7)
     3C6  4       ST     L:65522(R14),R13
     3CA  4       LD     R2,L:65522(R14)
     3CE  6       LDM    R8,L:65524(R14),#5
     3D4  2       LD     R15,R14
     3D6  2       POP    R14,@R15
     3D8  2       RET    TRUE

Procedure 18

     3DA  2       PUSH   @R15,R14
     3DC  2       LD     R14,R15
     3DE  2       DEC    R15,#12
     3E0  6       LDM    L:65524(R14),R8,#5
     3E6  2       PUSH   @R15,R7
     3E8  4       LDB    RL7,E:1
     3EC  2       XORB   RH7,RH7
     3EE  4       SLA    R7,#1
     3F2  4       LD     R13,E:2(R7)
     3F6  4       ADD    R13,L:65522(R14)
     3FA  4       ST     E:2(R7),R13
     3FE  4       LDB    RL7,E:1
     402  2       XORB   RH7,RH7
     404  4       SLA    R7,#1
     408  6       CP     E:2(R7),#0
     40E  2       JR     GE,+%4
     410  4       LDB    RL7,#182
     414  4       CALL   E:0
     418          LABEL  LABEL 260
     418  6       LDM    R8,L:65524(R14),#5
     41E  2       LD     R15,R14
     420  2       POP    R14,@R15
     422  2       RET    TRUE

Procedure 19

     424  2       PUSH   @R15,R14
     426  2       LD     R14,R15
     428  2       DEC    R15,#12
     42A  6       LDM    L:65524(R14),R8,#5
     430  2       PUSH   @R15,R7
     432  4       LDB    RL7,E:1
     436  2       DECB   RL7,#1
     438  2       XORB   RH7,RH7
     43A  4       SLA    R7,#1
     43E  4       LD     R13,E:2(R7)
     442  4       ADD    R13,L:65522(R14)
     446  4       ST     E:2(R7),R13
     44A  4       LDB    RL7,E:1
     44E  2       DECB   RL7,#1
     450  2       XORB   RH7,RH7
     452  4       SLA    R7,#1
     456  6       CP     E:2(R7),#0
     45C  2       JR     GE,+%4
     45E  4       LDB    RL7,#182
     462  4       CALL   E:0
     466          LABEL  LABEL 290
     466  6       LDM    R8,L:65524(R14),#5
     46C  2       LD     R15,R14
     46E  2       POP    R14,@R15
     470  2       RET    TRUE

Procedure 20

     472  2       PUSH   @R15,R14
     474  2       LD     R14,R15
     476  2       DEC    R15,#12
     478  6       LDM    L:65524(R14),R8,#5
     47E  6       CPB    E:1,#19
     484  2       JR     UGE,+%12
     486  4       INCB   E:1,#1
     48A  4       LDB    RL7,E:1
     48E  2       DECB   RL7,#1
     490  2       XORB   RH7,RH7
     492  4       SLA    R7,#1
     496  4       LDB    RL6,E:1
     49A  2       XORB   RH6,RH6
     49C  4       SLA    R6,#1
     4A0  4       LD     R13,E:2(R7)
     4A4  4       ST     E:2(R6),R13
     4A8  2       JR     TRUE,+%4
     4AA          LABEL  LABEL 317
     4AA  4       LDB    RL7,#180
     4AE  4       CALL   E:0
     4B2          LABEL  LABEL 322
     4B2  6       LDM    R8,L:65524(R14),#5
     4B8  2       LD     R15,R14
     4BA  2       POP    R14,@R15
     4BC  2       RET    TRUE

Procedure 21

     4BE  2       PUSH   @R15,R14
     4C0  2       LD     R14,R15
     4C2  2       DEC    R15,#12
     4C4  6       CPB    E:1,#0
     4CA  2       JR     ULE,+%3
     4CC  4       DECB   E:1,#1
     4D0  2       JR     TRUE,+%4
     4D2          LABEL  LABEL 333
     4D2  4       LDB    RL7,#181
     4D6  4       CALL   E:0
     4DA          LABEL  LABEL 338
     4DA  2       LD     R15,R14
     4DC  2       POP    R14,@R15
     4DE  2       RET    TRUE

End of Listing
