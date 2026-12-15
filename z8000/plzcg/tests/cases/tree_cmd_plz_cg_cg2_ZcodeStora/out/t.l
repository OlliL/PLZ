U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       ST     E:0,#0
       C  6       STB    E:1,#0
      12  2       LD     R15,R14
      14  2       POP    R14,@R15
      16  2       RET    TRUE

Procedure 1

      18  2       PUSH   @R15,R14
      1A  2       LD     R14,R15
      1C  2       DEC    R15,#12
      1E  6       LDM    L:65524(R14),R8,#5
      24  2       DEC    R15,#2
      26  4       LD     R13,E:0
      2A  4       ST     L:65522(R14),R13
      2E  4       LD     R2,L:65522(R14)
      32  6       LDM    R8,L:65524(R14),#5
      38  2       LD     R15,R14
      3A  2       POP    R14,@R15
      3C  2       RET    TRUE

Procedure 2

      3E  2       PUSH   @R15,R14
      40  2       LD     R14,R15
      42  2       DEC    R15,#12
      44  6       LDM    L:65524(R14),R8,#5
      4A  2       PUSH   @R15,R5
      4C  2       PUSH   @R15,R6
      4E  2       PUSH   @R15,R7
      50  2       DEC    R15,#2
      52  2       XOR    R7,R7
      54  4       LDB    RL6,#7
      58  4       CALL   E:2
      5C  4       ST     L:65516(R14),R2
      60  4       LDB    RL7,L:65519(R14)
      64  2       XORB   RH7,RH7
      66  4       MULT   RR6,#7
      6A  4       LD     R13,L:65516(R14)
      6E  4       LDB    RH7,E:3+5(R7)
      72  2       STB    @R13,RH7
      74  4       LDB    RL7,L:65519(R14)
      78  2       XORB   RH7,RH7
      7A  4       MULT   RR6,#7
      7E  4       LD     R13,L:65516(R14)
      82  4       LDB    RH7,E:3+6(R7)
      86  4       STB    R13(1),RH7
      8A  4       LDB    RL7,L:65519(R14)
      8E  2       XORB   RH7,RH7
      90  4       MULT   RR6,#7
      94  4       LD     R13,L:65516(R14)
      98  4       LDB    RH7,E:3+2(R7)
      9C  4       STB    R13(2),RH7
      A0  4       LDB    RL7,L:65519(R14)
      A4  2       XORB   RH7,RH7
      A6  4       MULT   RR6,#7
      AA  4       LD     R13,L:65516(R14)
      AE  4       LDB    RH7,E:3+3(R7)
      B2  4       STB    R13(3),RH7
      B6  4       LDB    RL7,L:65519(R14)
      BA  2       XORB   RH7,RH7
      BC  4       MULT   RR6,#7
      C0  4       LD     R13,L:65516(R14)
      C4  4       LDB    RH7,E:3+4(R7)
      C8  4       STB    R13(4),RH7
      CC  4       LD     R13,L:65516(R14)
      D0  4       LDB    RH7,#255
      D4  4       STB    R13(5),RH7
      D8  4       LD     R13,L:65516(R14)
      DC  4       LD     R12,L:65520(R14)
      E0  4       ST     R13(6),R12
      E4  4       LD     R13,L:65516(R14)
      E8  4       LD     R12,L:65522(R14)
      EC  4       ST     R13(8),R12
      F0  4       LD     R13,L:65516(R14)
      F4  2       XORB   RH7,RH7
      F6  4       STB    R13(19),RH7
      FA  4       LD     R13,L:65516(R14)
      FE  4       LD     R12,#65535
     102  4       ST     R13(12),R12
     106  4       LD     R13,L:65516(R14)
     10A  2       XORB   RH7,RH7
     10C  4       STB    R13(18),RH7
     110  4       LD     R13,L:65516(R14)
     114  2       XOR    R12,R12
     116  4       ST     R13(20),R12
     11A  4       LD     R7,L:65516(R14)
     11E  4       CALL   E:4
     122  4       LD     R13,L:65516(R14)
     126  4       LDB    RL7,R13(19)
     12A  2       XORB   RH7,RH7
     12C  4       SLL    R7,#1
     130  4       ADD    R7,#22
     134  2       LD     R7,R7
     136  2       XORB   RL6,RL6
     138  4       CALL   E:2
     13C  4       ST     L:65516(R14),R2
     140  4       LD     R2,L:65516(R14)
     144  6       LDM    R8,L:65524(R14),#5
     14A  2       LD     R15,R14
     14C  2       POP    R14,@R15
     14E  2       RET    TRUE

Procedure 3

     150  2       PUSH   @R15,R14
     152  2       LD     R14,R15
     154  2       DEC    R15,#12
     156  6       LDM    L:65524(R14),R8,#5
     15C  2       PUSH   @R15,R6
     15E  2       PUSH   @R15,R7
     160  4       LD     R13,L:65520(R14)
     164  4       LD     R12,L:65520(R14)
     168  4       LDB    RL7,R12(19)
     16C  2       XORB   RH7,RH7
     16E  4       SLA    R7,#1
     172  4       LD     R11,L:65522(R14)
     176  4       ADD    R7,#22
     17A  4       ST     R13(R7),R11
     17E  4       LD     R13,L:65522(R14)
     182  4       LD     R12,L:65520(R14)
     186  4       ST     R13(20),R12
     18A  4       LD     R13,L:65520(R14)
     18E  4       LDA    R13,R13(19)
     192  2       INCB   @R13,#1
     194  6       LDM    R8,L:65524(R14),#5
     19A  2       LD     R15,R14
     19C  2       POP    R14,@R15
     19E  2       RET    TRUE

Procedure 4

     1A0  2       PUSH   @R15,R14
     1A2  2       LD     R14,R15
     1A4  2       DEC    R15,#12
     1A6  6       LDM    L:65524(R14),R8,#5
     1AC  2       PUSH   @R15,R7
     1AE  2       DEC    R15,#2
     1B0  4       LD     R13,L:65522(R14)
     1B4  2       LDB    RH7,@R13
     1B6  4       STB    L:65521(R14),RH7
     1BA  4       LDB    RL2,L:65521(R14)
     1BE  6       LDM    R8,L:65524(R14),#5
     1C4  2       LD     R15,R14
     1C6  2       POP    R14,@R15
     1C8  2       RET    TRUE

Procedure 5

     1CA  2       PUSH   @R15,R14
     1CC  2       LD     R14,R15
     1CE  2       DEC    R15,#12
     1D0  6       LDM    L:65524(R14),R8,#5
     1D6  2       PUSH   @R15,R7
     1D8  2       DEC    R15,#2
     1DA  4       LD     R13,L:65522(R14)
     1DE  4       LDB    RH7,R13(1)
     1E2  4       STB    L:65521(R14),RH7
     1E6  4       LDB    RL2,L:65521(R14)
     1EA  6       LDM    R8,L:65524(R14),#5
     1F0  2       LD     R15,R14
     1F2  2       POP    R14,@R15
     1F4  2       RET    TRUE

Procedure 6

     1F6  2       PUSH   @R15,R14
     1F8  2       LD     R14,R15
     1FA  2       DEC    R15,#12
     1FC  6       LDM    L:65524(R14),R8,#5
     202  2       PUSH   @R15,R7
     204  2       DEC    R15,#2
     206  4       LD     R13,L:65522(R14)
     20A  4       LDB    RH7,R13(2)
     20E  4       STB    L:65521(R14),RH7
     212  4       LDB    RL2,L:65521(R14)
     216  6       LDM    R8,L:65524(R14),#5
     21C  2       LD     R15,R14
     21E  2       POP    R14,@R15
     220  2       RET    TRUE

Procedure 7

     222  2       PUSH   @R15,R14
     224  2       LD     R14,R15
     226  2       DEC    R15,#12
     228  6       LDM    L:65524(R14),R8,#5
     22E  2       PUSH   @R15,R7
     230  2       DEC    R15,#2
     232  4       LD     R13,L:65522(R14)
     236  4       LDB    RH7,R13(3)
     23A  4       STB    L:65521(R14),RH7
     23E  4       LDB    RL2,L:65521(R14)
     242  6       LDM    R8,L:65524(R14),#5
     248  2       LD     R15,R14
     24A  2       POP    R14,@R15
     24C  2       RET    TRUE

Procedure 8

     24E  2       PUSH   @R15,R14
     250  2       LD     R14,R15
     252  2       DEC    R15,#12
     254  6       LDM    L:65524(R14),R8,#5
     25A  2       PUSH   @R15,R7
     25C  2       DEC    R15,#2
     25E  4       LD     R13,L:65522(R14)
     262  4       LDB    RH7,R13(4)
     266  4       STB    L:65521(R14),RH7
     26A  4       LDB    RL2,L:65521(R14)
     26E  6       LDM    R8,L:65524(R14),#5
     274  2       LD     R15,R14
     276  2       POP    R14,@R15
     278  2       RET    TRUE

Procedure 9

     27A  2       PUSH   @R15,R14
     27C  2       LD     R14,R15
     27E  2       DEC    R15,#12
     280  6       LDM    L:65524(R14),R8,#5
     286  2       PUSH   @R15,R7
     288  2       DEC    R15,#2
     28A  4       LD     R13,L:65522(R14)
     28E  4       LDB    RH7,R13(5)
     292  4       STB    L:65521(R14),RH7
     296  4       LDB    RL2,L:65521(R14)
     29A  6       LDM    R8,L:65524(R14),#5
     2A0  2       LD     R15,R14
     2A2  2       POP    R14,@R15
     2A4  2       RET    TRUE

Procedure 10

     2A6  2       PUSH   @R15,R14
     2A8  2       LD     R14,R15
     2AA  2       DEC    R15,#12
     2AC  6       LDM    L:65524(R14),R8,#5
     2B2  2       PUSH   @R15,R7
     2B4  2       DEC    R15,#2
     2B6  4       LD     R13,L:65522(R14)
     2BA  4       LD     R12,R13(6)
     2BE  4       ST     L:65520(R14),R12
     2C2  4       LD     R2,L:65520(R14)
     2C6  6       LDM    R8,L:65524(R14),#5
     2CC  2       LD     R15,R14
     2CE  2       POP    R14,@R15
     2D0  2       RET    TRUE

Procedure 11

     2D2  2       PUSH   @R15,R14
     2D4  2       LD     R14,R15
     2D6  2       DEC    R15,#12
     2D8  6       LDM    L:65524(R14),R8,#5
     2DE  2       PUSH   @R15,R7
     2E0  2       DEC    R15,#2
     2E2  4       LD     R13,L:65522(R14)
     2E6  4       LD     R12,R13(8)
     2EA  4       ST     L:65520(R14),R12
     2EE  4       LD     R2,L:65520(R14)
     2F2  6       LDM    R8,L:65524(R14),#5
     2F8  2       LD     R15,R14
     2FA  2       POP    R14,@R15
     2FC  2       RET    TRUE

Procedure 12

     2FE  2       PUSH   @R15,R14
     300  2       LD     R14,R15
     302  2       DEC    R15,#12
     304  6       LDM    L:65524(R14),R8,#5
     30A  2       PUSH   @R15,R6
     30C  2       PUSH   @R15,R7
     30E  2       DEC    R15,#2
     310  4       LD     R13,L:65520(R14)
     314  4       LDB    RH7,R13(19)
     318  4       SUBB   RH7,L:65523(R14)
     31C  2       DECB   RH7,#1
     31E  4       STB    L:65523(R14),RH7
     322  4       CPB    RH7,#0
     326  2       JR     GE,+%4
     328  6       ST     L:65518(R14),#0
     32E  2       JR     TRUE,+%D
     330          LABEL  LABEL 229
     330  4       LD     R13,L:65520(R14)
     334  4       LDB    RL7,L:65523(R14)
     338  2       XORB   RH7,RH7
     33A  4       SLA    R7,#1
     33E  4       ADD    R7,#22
     342  4       LD     R12,R13(R7)
     346  4       ST     L:65518(R14),R12
     34A          LABEL  LABEL 237
     34A  4       LD     R2,L:65518(R14)
     34E  6       LDM    R8,L:65524(R14),#5
     354  2       LD     R15,R14
     356  2       POP    R14,@R15
     358  2       RET    TRUE

Procedure 13

     35A  2       PUSH   @R15,R14
     35C  2       LD     R14,R15
     35E  2       DEC    R15,#12
     360  6       LDM    L:65524(R14),R8,#5
     366  2       PUSH   @R15,R7
     368  2       DEC    R15,#2
     36A  4       LD     R13,L:65522(R14)
     36E  4       LD     R12,R13(10)
     372  4       ST     L:65520(R14),R12
     376  4       LD     R2,L:65520(R14)
     37A  6       LDM    R8,L:65524(R14),#5
     380  2       LD     R15,R14
     382  2       POP    R14,@R15
     384  2       RET    TRUE

Procedure 14

     386  2       PUSH   @R15,R14
     388  2       LD     R14,R15
     38A  2       DEC    R15,#12
     38C  6       LDM    L:65524(R14),R8,#5
     392  2       PUSH   @R15,R7
     394  2       DEC    R15,#2
     396  4       LD     R13,L:65522(R14)
     39A  4       LD     R12,R13(12)
     39E  4       ST     L:65520(R14),R12
     3A2  4       LD     R2,L:65520(R14)
     3A6  6       LDM    R8,L:65524(R14),#5
     3AC  2       LD     R15,R14
     3AE  2       POP    R14,@R15
     3B0  2       RET    TRUE

Procedure 15

     3B2  2       PUSH   @R15,R14
     3B4  2       LD     R14,R15
     3B6  2       DEC    R15,#12
     3B8  6       LDM    L:65524(R14),R8,#5
     3BE  2       PUSH   @R15,R7
     3C0  2       DEC    R15,#2
     3C2  4       LD     R13,L:65522(R14)
     3C6  4       LDB    RH7,R13(14)
     3CA  4       STB    L:65521(R14),RH7
     3CE  4       LDB    RL2,L:65521(R14)
     3D2  6       LDM    R8,L:65524(R14),#5
     3D8  2       LD     R15,R14
     3DA  2       POP    R14,@R15
     3DC  2       RET    TRUE

Procedure 16

     3DE  2       PUSH   @R15,R14
     3E0  2       LD     R14,R15
     3E2  2       DEC    R15,#12
     3E4  6       LDM    L:65524(R14),R8,#5
     3EA  2       PUSH   @R15,R7
     3EC  2       DEC    R15,#2
     3EE  4       LD     R13,L:65522(R14)
     3F2  4       LD     R12,R13(16)
     3F6  4       ST     L:65520(R14),R12
     3FA  4       LD     R2,L:65520(R14)
     3FE  6       LDM    R8,L:65524(R14),#5
     404  2       LD     R15,R14
     406  2       POP    R14,@R15
     408  2       RET    TRUE

Procedure 17

     40A  2       PUSH   @R15,R14
     40C  2       LD     R14,R15
     40E  2       DEC    R15,#12
     410  6       LDM    L:65524(R14),R8,#5
     416  2       PUSH   @R15,R7
     418  2       DEC    R15,#2
     41A  4       LD     R13,L:65522(R14)
     41E  4       LDB    RH7,R13(19)
     422  4       STB    L:65521(R14),RH7
     426  4       LDB    RL2,L:65521(R14)
     42A  6       LDM    R8,L:65524(R14),#5
     430  2       LD     R15,R14
     432  2       POP    R14,@R15
     434  2       RET    TRUE

Procedure 18

     436  2       PUSH   @R15,R14
     438  2       LD     R14,R15
     43A  2       DEC    R15,#12
     43C  6       LDM    L:65524(R14),R8,#5
     442  2       PUSH   @R15,R7
     444  2       DEC    R15,#2
     446  4       LD     R13,L:65522(R14)
     44A  4       LDB    RH7,R13(18)
     44E  4       STB    L:65521(R14),RH7
     452  4       LDB    RL2,L:65521(R14)
     456  6       LDM    R8,L:65524(R14),#5
     45C  2       LD     R15,R14
     45E  2       POP    R14,@R15
     460  2       RET    TRUE

Procedure 19

     462  2       PUSH   @R15,R14
     464  2       LD     R14,R15
     466  2       DEC    R15,#12
     468  6       LDM    L:65524(R14),R8,#5
     46E  2       PUSH   @R15,R7
     470  2       DEC    R15,#2
     472  4       LD     R13,L:65522(R14)
     476  4       LD     R12,R13(20)
     47A  4       ST     L:65520(R14),R12
     47E  4       LD     R2,L:65520(R14)
     482  6       LDM    R8,L:65524(R14),#5
     488  2       LD     R15,R14
     48A  2       POP    R14,@R15
     48C  2       RET    TRUE

Procedure 20

     48E  2       PUSH   @R15,R14
     490  2       LD     R14,R15
     492  2       DEC    R15,#12
     494  6       LDM    L:65524(R14),R8,#5
     49A  2       PUSH   @R15,R6
     49C  2       PUSH   @R15,R7
     49E  4       LD     R13,L:65520(R14)
     4A2  4       LDB    RH7,L:65523(R14)
     4A6  2       STB    @R13,RH7
     4A8  6       LDM    R8,L:65524(R14),#5
     4AE  2       LD     R15,R14
     4B0  2       POP    R14,@R15
     4B2  2       RET    TRUE

Procedure 21

     4B4  2       PUSH   @R15,R14
     4B6  2       LD     R14,R15
     4B8  2       DEC    R15,#12
     4BA  6       LDM    L:65524(R14),R8,#5
     4C0  2       PUSH   @R15,R6
     4C2  2       PUSH   @R15,R7
     4C4  4       LD     R13,L:65520(R14)
     4C8  4       LDB    RH7,L:65523(R14)
     4CC  4       STB    R13(1),RH7
     4D0  6       LDM    R8,L:65524(R14),#5
     4D6  2       LD     R15,R14
     4D8  2       POP    R14,@R15
     4DA  2       RET    TRUE

Procedure 22

     4DC  2       PUSH   @R15,R14
     4DE  2       LD     R14,R15
     4E0  2       DEC    R15,#12
     4E2  6       LDM    L:65524(R14),R8,#5
     4E8  2       PUSH   @R15,R6
     4EA  2       PUSH   @R15,R7
     4EC  4       LD     R13,L:65520(R14)
     4F0  4       LDB    RH7,L:65523(R14)
     4F4  4       STB    R13(2),RH7
     4F8  6       LDM    R8,L:65524(R14),#5
     4FE  2       LD     R15,R14
     500  2       POP    R14,@R15
     502  2       RET    TRUE

Procedure 23

     504  2       PUSH   @R15,R14
     506  2       LD     R14,R15
     508  2       DEC    R15,#12
     50A  6       LDM    L:65524(R14),R8,#5
     510  2       PUSH   @R15,R6
     512  2       PUSH   @R15,R7
     514  4       LD     R13,L:65520(R14)
     518  4       LDB    RH7,L:65523(R14)
     51C  4       STB    R13(3),RH7
     520  6       LDM    R8,L:65524(R14),#5
     526  2       LD     R15,R14
     528  2       POP    R14,@R15
     52A  2       RET    TRUE

Procedure 24

     52C  2       PUSH   @R15,R14
     52E  2       LD     R14,R15
     530  2       DEC    R15,#12
     532  6       LDM    L:65524(R14),R8,#5
     538  2       PUSH   @R15,R6
     53A  2       PUSH   @R15,R7
     53C  4       LD     R13,L:65520(R14)
     540  4       LDB    RH7,L:65523(R14)
     544  4       STB    R13(4),RH7
     548  6       LDM    R8,L:65524(R14),#5
     54E  2       LD     R15,R14
     550  2       POP    R14,@R15
     552  2       RET    TRUE

Procedure 25

     554  2       PUSH   @R15,R14
     556  2       LD     R14,R15
     558  2       DEC    R15,#12
     55A  6       LDM    L:65524(R14),R8,#5
     560  2       PUSH   @R15,R6
     562  2       PUSH   @R15,R7
     564  4       LD     R13,L:65520(R14)
     568  4       LDB    RH7,L:65523(R14)
     56C  4       STB    R13(5),RH7
     570  6       LDM    R8,L:65524(R14),#5
     576  2       LD     R15,R14
     578  2       POP    R14,@R15
     57A  2       RET    TRUE

Procedure 26

     57C  2       PUSH   @R15,R14
     57E  2       LD     R14,R15
     580  2       DEC    R15,#12
     582  6       LDM    L:65524(R14),R8,#5
     588  2       PUSH   @R15,R6
     58A  2       PUSH   @R15,R7
     58C  4       LD     R13,L:65520(R14)
     590  4       LD     R12,L:65522(R14)
     594  4       ST     R13(6),R12
     598  6       LDM    R8,L:65524(R14),#5
     59E  2       LD     R15,R14
     5A0  2       POP    R14,@R15
     5A2  2       RET    TRUE

Procedure 27

     5A4  2       PUSH   @R15,R14
     5A6  2       LD     R14,R15
     5A8  2       DEC    R15,#12
     5AA  6       LDM    L:65524(R14),R8,#5
     5B0  2       PUSH   @R15,R6
     5B2  2       PUSH   @R15,R7
     5B4  4       LD     R13,L:65520(R14)
     5B8  4       LD     R12,L:65522(R14)
     5BC  4       ST     R13(8),R12
     5C0  6       LDM    R8,L:65524(R14),#5
     5C6  2       LD     R15,R14
     5C8  2       POP    R14,@R15
     5CA  2       RET    TRUE

Procedure 28

     5CC  2       PUSH   @R15,R14
     5CE  2       LD     R14,R15
     5D0  2       DEC    R15,#12
     5D2  6       LDM    L:65524(R14),R8,#5
     5D8  2       PUSH   @R15,R5
     5DA  2       PUSH   @R15,R6
     5DC  2       PUSH   @R15,R7
     5DE  4       LD     R13,L:65518(R14)
     5E2  4       LDB    RH7,R13(19)
     5E6  4       SUBB   RH7,L:65521(R14)
     5EA  2       DECB   RH7,#1
     5EC  4       STB    L:65521(R14),RH7
     5F0  4       CPB    RH7,#0
     5F4  2       JR     LT,+%C
     5F6  4       LD     R12,L:65518(R14)
     5FA  2       LDB    RL6,RH7
     5FC  2       XORB   RH6,RH6
     5FE  4       SLA    R6,#1
     602  4       LD     R11,L:65522(R14)
     606  4       ADD    R6,#22
     60A  4       ST     R12(R6),R11
     60E          LABEL  LABEL 373
     60E  6       LDM    R8,L:65524(R14),#5
     614  2       LD     R15,R14
     616  2       POP    R14,@R15
     618  2       RET    TRUE

Procedure 29

     61A  2       PUSH   @R15,R14
     61C  2       LD     R14,R15
     61E  2       DEC    R15,#12
     620  6       LDM    L:65524(R14),R8,#5
     626  2       PUSH   @R15,R6
     628  2       PUSH   @R15,R7
     62A  4       LD     R13,L:65520(R14)
     62E  4       LD     R12,L:65522(R14)
     632  4       ST     R13(10),R12
     636  6       LDM    R8,L:65524(R14),#5
     63C  2       LD     R15,R14
     63E  2       POP    R14,@R15
     640  2       RET    TRUE

Procedure 30

     642  2       PUSH   @R15,R14
     644  2       LD     R14,R15
     646  2       DEC    R15,#12
     648  6       LDM    L:65524(R14),R8,#5
     64E  2       PUSH   @R15,R6
     650  2       PUSH   @R15,R7
     652  4       LD     R13,L:65520(R14)
     656  4       LD     R12,L:65522(R14)
     65A  4       ST     R13(12),R12
     65E  6       LDM    R8,L:65524(R14),#5
     664  2       LD     R15,R14
     666  2       POP    R14,@R15
     668  2       RET    TRUE

Procedure 31

     66A  2       PUSH   @R15,R14
     66C  2       LD     R14,R15
     66E  2       DEC    R15,#12
     670  6       LDM    L:65524(R14),R8,#5
     676  2       PUSH   @R15,R6
     678  2       PUSH   @R15,R7
     67A  4       LD     R13,L:65520(R14)
     67E  4       LDB    RH7,L:65523(R14)
     682  4       STB    R13(14),RH7
     686  6       LDM    R8,L:65524(R14),#5
     68C  2       LD     R15,R14
     68E  2       POP    R14,@R15
     690  2       RET    TRUE

Procedure 32

     692  2       PUSH   @R15,R14
     694  2       LD     R14,R15
     696  2       DEC    R15,#12
     698  6       LDM    L:65524(R14),R8,#5
     69E  2       PUSH   @R15,R6
     6A0  2       PUSH   @R15,R7
     6A2  4       LD     R13,L:65520(R14)
     6A6  4       LD     R12,L:65522(R14)
     6AA  4       ST     R13(16),R12
     6AE  6       LDM    R8,L:65524(R14),#5
     6B4  2       LD     R15,R14
     6B6  2       POP    R14,@R15
     6B8  2       RET    TRUE

Procedure 33

     6BA  2       PUSH   @R15,R14
     6BC  2       LD     R14,R15
     6BE  2       DEC    R15,#12
     6C0  6       LDM    L:65524(R14),R8,#5
     6C6  2       PUSH   @R15,R6
     6C8  2       PUSH   @R15,R7
     6CA  4       LD     R13,L:65520(R14)
     6CE  4       LDB    RH7,R13(18)
     6D2  4       ORB    RH7,L:65523(R14)
     6D6  4       LD     R12,L:65520(R14)
     6DA  4       STB    R12(18),RH7
     6DE  6       LDM    R8,L:65524(R14),#5
     6E4  2       LD     R15,R14
     6E6  2       POP    R14,@R15
     6E8  2       RET    TRUE

End of Listing
