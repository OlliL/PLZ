U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  4       LDB    RH7,L:65523(R14)
       E  4       LDA    R13,G:56
      12  2       LDK    R12,#4
      14  4       CPIRB  RH7,@R13,R12,EQ
      18  4       SLA    R12,#1
      1C  4       LD     R13,G:60(R12)
      20  2       JP     TRUE,@R13
      22          LABEL  LABEL 6
      22  6       STB    L:65521(R14),#1
      28  2       JR     TRUE,+%3
      2A          LABEL  LABEL 11
      2A  6       STB    L:65521(R14),#0
      30          LABEL  LABEL 23
      30  4       LDB    RL2,L:65521(R14)
      34  2       LD     R15,R14
      36  2       POP    R14,@R15
      38  2       RET    TRUE

Procedure 1

      3A  2       PUSH   @R15,R14
      3C  2       LD     R14,R15
      3E  2       DEC    R15,#12
      40  2       LDB    RL1,RH7
      42  2       PUSH   @R15,R1
      44  2       PUSH   @R15,R7
      46  6       CPB    L:65523(R14),#128
      4C  2       JR     EQ,+%13
      4E  6       CPB    E:0,#1
      54  2       JR     EQ,+%F
      56  4       LDB    RL7,L:65521(R14)
      5A  2       XORB   RH7,RH7
      5C  4       SLA    R7,#1
      60  4       PUSH   @R15,E:1(R7)
      64  4       LDB    RL7,L:65523(R14)
      68  2       XORB   RH7,RH7
      6A  2       PUSH   @R15,R7
      6C  2       POP    R7,@R15
      6E  2       POP    R6,@R15
      70  4       CALL   E:2
      74          LABEL  LABEL 46
      74  2       LD     R15,R14
      76  2       POP    R14,@R15
      78  2       RET    TRUE

Procedure 2

      7A  2       PUSH   @R15,R14
      7C  2       LD     R14,R15
      7E  2       DEC    R15,#12
      80  2       PUSH   @R15,R6
      82  2       PUSH   @R15,R7
      84  2       DEC    R15,#2
      86  4       LDB    RL7,L:65521(R14)
      8A  4       LD     R6,L:65522(R14)
      8E  2       XORB   RL5,RL5
      90  4       CALL   E:3
      94  4       STB    L:65519(R14),RL2
      98  4       LDB    RL2,L:65519(R14)
      9C  2       LD     R15,R14
      9E  2       POP    R14,@R15
      A0  2       RET    TRUE

Procedure 3

      A2  2       PUSH   @R15,R14
      A4  2       LD     R14,R15
      A6  2       DEC    R15,#14
      A8  2       PUSH   @R15,R6
      AA  2       PUSH   @R15,R7
      AC  4       LDB    RL7,L:65519(R14)
      B0  4       LD     R6,L:65520(R14)
      B4  2       XORB   RL5,RL5
      B6  4       CALL   E:3
      BA  4       STB    L:65522(R14),RL2
      BE  4       CPB    RL2,#128
      C2  2       JR     EQ,+%6
      C4  2       XORB   RH2,RH2
      C6  2       LD     R7,R2
      C8  4       LD     R6,L:65520(R14)
      CC  4       CALL   E:2
      D0          LABEL  LABEL 80
      D0  2       LD     R15,R14
      D2  2       POP    R14,@R15
      D4  2       RET    TRUE

Procedure 4

      D6  2       PUSH   @R15,R14
      D8  2       LD     R14,R15
      DA  2       DEC    R15,#14
      DC  2       PUSH   @R15,R6
      DE  2       PUSH   @R15,R7
      E0  4       LDB    RL7,L:65519(R14)
      E4  4       LD     R6,L:65520(R14)
      E8  4       LDB    RL5,#3
      EC  4       CALL   E:3
      F0  4       STB    L:65522(R14),RL2
      F4  4       CPB    RL2,#128
      F8  2       JR     EQ,+%9
      FA  4       CPB    RL2,#130
      FE  2       JR     EQ,+%6
     100  2       XORB   RH2,RH2
     102  2       LD     R7,R2
     104  4       LD     R6,L:65520(R14)
     108  4       CALL   E:2
     10C          LABEL  LABEL 109
     10C  2       LD     R15,R14
     10E  2       POP    R14,@R15
     110  2       RET    TRUE

Procedure 5

     112  2       PUSH   @R15,R14
     114  2       LD     R14,R15
     116  2       DEC    R15,#14
     118  2       PUSH   @R15,R6
     11A  2       PUSH   @R15,R7
     11C  4       LDB    RL7,L:65519(R14)
     120  4       LD     R6,L:65520(R14)
     124  4       LDB    RL5,#1
     128  4       CALL   E:3
     12C  4       STB    L:65522(R14),RL2
     130  4       CPB    RL2,#128
     134  2       JR     EQ,+%6
     136  2       XORB   RH2,RH2
     138  2       LD     R7,R2
     13A  4       LD     R6,L:65520(R14)
     13E  4       CALL   E:2
     142          LABEL  LABEL 132
     142  2       LD     R15,R14
     144  2       POP    R14,@R15
     146  2       RET    TRUE

Procedure 6

     148  2       PUSH   @R15,R14
     14A  2       LD     R14,R15
     14C  2       DEC    R15,#14
     14E  2       PUSH   @R15,R7
     150  4       LDB    RL7,L:65521(R14)
     154  4       CALL   E:4
     158  4       STB    L:65522(R14),RL2
     15C  2       LD     R15,R14
     15E  2       POP    R14,@R15
     160  2       RET    TRUE

Procedure 7

     162  2       PUSH   @R15,R14
     164  2       LD     R14,R15
     166  2       DEC    R15,#12
     168  2       PUSH   @R15,R5
     16A  2       PUSH   @R15,R6
     16C  2       PUSH   @R15,R7
     16E  4       LDB    RL7,L:65519(R14)
     172  4       CALL   P:0
     176  4       CPB    RL2,#1
     17A  2       JR     NE,+%D
     17C  4       LDB    RL7,L:65519(R14)
     180  4       LD     R6,L:65520(R14)
     184  4       LD     R5,L:65522(R14)
     188  4       CALL   E:5
     18C  4       ST     G:54,R2
     190  4       STB    G:52,RL3
     194  2       JR     TRUE,+%C
     196          LABEL  LABEL 163
     196  4       LDB    RL7,L:65519(R14)
     19A  4       LD     R6,L:65520(R14)
     19E  4       LD     R5,L:65522(R14)
     1A2  4       CALL   E:6
     1A6  4       ST     G:54,R2
     1AA  4       STB    G:52,RL3
     1AE          LABEL  LABEL 173
     1AE  6       CPB    G:52,#128
     1B4  2       JR     EQ,+%6
     1B6  4       LDB    RL7,L:65519(R14)
     1BA  4       LDB    RH7,G:52
     1BE  4       CALL   P:58
     1C2          LABEL  LABEL 184
     1C2  2       LD     R15,R14
     1C4  2       POP    R14,@R15
     1C6  2       RET    TRUE

Procedure 8

     1C8  2       PUSH   @R15,R14
     1CA  2       LD     R14,R15
     1CC  2       DEC    R15,#12
     1CE  2       PUSH   @R15,R5
     1D0  2       PUSH   @R15,R6
     1D2  2       PUSH   @R15,R7
     1D4  4       LDB    RL7,L:65519(R14)
     1D8  4       CALL   P:0
     1DC  4       CPB    RL2,#1
     1E0  2       JR     NE,+%D
     1E2  4       LDB    RL7,L:65519(R14)
     1E6  4       LD     R6,L:65520(R14)
     1EA  4       LD     R5,L:65522(R14)
     1EE  4       CALL   E:7
     1F2  4       ST     G:54,R2
     1F6  4       STB    G:52,RL3
     1FA  2       JR     TRUE,+%C
     1FC          LABEL  LABEL 205
     1FC  4       LDB    RL7,L:65519(R14)
     200  4       LD     R6,L:65520(R14)
     204  4       LD     R5,L:65522(R14)
     208  4       CALL   E:8
     20C  4       ST     G:54,R2
     210  4       STB    G:52,RL3
     214          LABEL  LABEL 215
     214  6       CPB    G:52,#128
     21A  2       JR     EQ,+%6
     21C  4       LDB    RL7,L:65519(R14)
     220  4       LDB    RH7,G:52
     224  4       CALL   P:58
     228          LABEL  LABEL 226
     228  2       LD     R15,R14
     22A  2       POP    R14,@R15
     22C  2       RET    TRUE

Procedure 9

     22E  2       PUSH   @R15,R14
     230  2       LD     R14,R15
     232  2       DEC    R15,#12
     234  2       PUSH   @R15,R5
     236  2       PUSH   @R15,R6
     238  2       PUSH   @R15,R7
     23A  2       DEC    R15,#2
     23C  4       LDB    RL7,L:65519(R14)
     240  4       CALL   P:0
     244  4       CPB    RL2,#1
     248  2       JR     NE,+%D
     24A  4       LDB    RL7,L:65519(R14)
     24E  4       LD     R6,L:65520(R14)
     252  4       LD     R5,L:65522(R14)
     256  4       CALL   E:7
     25A  4       ST     L:65516(R14),R2
     25E  4       STB    G:52,RL3
     262  2       JR     TRUE,+%C
     264          LABEL  LABEL 247
     264  4       LDB    RL7,L:65519(R14)
     268  4       LD     R6,L:65520(R14)
     26C  4       LD     R5,L:65522(R14)
     270  4       CALL   E:8
     274  4       ST     L:65516(R14),R2
     278  4       STB    G:52,RL3
     27C          LABEL  LABEL 257
     27C  6       CPB    G:52,#128
     282  2       JR     EQ,+%E
     284  6       CPB    G:52,#201
     28A  2       JR     NE,+%4
     28C  6       CP     L:65516(R14),#0
     292  2       JR     UGT,+%6
     294          LABEL  LABEL 275
     294  4       LDB    RL7,L:65519(R14)
     298  4       LDB    RH7,G:52
     29C  4       CALL   P:58
     2A0          LABEL  LABEL 279
     2A0  4       LD     R2,L:65516(R14)
     2A4  2       LD     R15,R14
     2A6  2       POP    R14,@R15
     2A8  2       RET    TRUE

Procedure 10

     2AA  2       PUSH   @R15,R14
     2AC  2       LD     R14,R15
     2AE  2       DEC    R15,#12
     2B0  2       PUSH   @R15,R7
     2B2  4       LDB    RL7,L:65523(R14)
     2B6  2       XOR    R6,R6
     2B8  2       XOR    R5,R5
     2BA  2       XORB   RL4,RL4
     2BC  4       CALL   E:9
     2C0  4       STB    G:52,RL2
     2C4  4       CPB    RL2,#128
     2C8  2       JR     EQ,+%6
     2CA  4       LDB    RL7,L:65523(R14)
     2CE  4       LDB    RH7,G:52
     2D2  4       CALL   P:58
     2D6          LABEL  LABEL 302
     2D6  2       LD     R15,R14
     2D8  2       POP    R14,@R15
     2DA  2       RET    TRUE

Procedure 11

     2DC  2       PUSH   @R15,R14
     2DE  2       LD     R14,R15
     2E0  2       DEC    R15,#12
     2E2  2       PUSH   @R15,R4
     2E4  2       PUSH   @R15,R5
     2E6  2       PUSH   @R15,R6
     2E8  2       PUSH   @R15,R7
     2EA  4       LDB    RL4,L:65523(R14)
     2EE  4       LDB    RL7,L:65517(R14)
     2F2  4       LD     R6,L:65518(R14)
     2F6  4       LD     R5,L:65520(R14)
     2FA  4       CALL   E:9
     2FE  4       STB    G:52,RL2
     302  4       CPB    RL2,#128
     306  2       JR     EQ,+%6
     308  4       LDB    RL7,L:65517(R14)
     30C  4       LDB    RH7,G:52
     310  4       CALL   P:58
     314          LABEL  LABEL 329
     314  2       LD     R15,R14
     316  2       POP    R14,@R15
     318  2       RET    TRUE

Procedure 12

     31A  2       PUSH   @R15,R14
     31C  2       LD     R14,R15
     31E  2       DEC    R15,#12
     320  2       PUSH   @R15,R7
     322  4       LDB    RL7,L:65523(R14)
     326  4       CALL   E:10
     32A  4       STB    G:52,RL2
     32E  4       CPB    RL2,#128
     332  2       JR     EQ,+%6
     334  4       LDB    RL7,L:65523(R14)
     338  4       LDB    RH7,G:52
     33C  4       CALL   P:58
     340          LABEL  LABEL 349
     340  2       LD     R15,R14
     342  2       POP    R14,@R15
     344  2       RET    TRUE

Procedure 13

     346  2       PUSH   @R15,R14
     348  2       LD     R14,R15
     34A  2       DEC    R15,#12
     34C  2       PUSH   @R15,R5
     34E  2       PUSH   @R15,R6
     350  2       PUSH   @R15,R7
     352  2       DEC    R15,#2
     354  4       LDB    RL7,L:65519(R14)
     358  4       LD     R6,L:65520(R14)
     35C  4       LD     R5,L:65522(R14)
     360  4       CALL   P:558
     364  4       ST     L:65516(R14),R2
     368  4       LD     R2,L:65516(R14)
     36C  2       LD     R15,R14
     36E  2       POP    R14,@R15
     370  2       RET    TRUE

Procedure 14

     372  2       PUSH   @R15,R14
     374  2       LD     R14,R15
     376  2       DEC    R15,#12
     378  2       PUSH   @R15,R5
     37A  2       PUSH   @R15,R6
     37C  2       PUSH   @R15,R7
     37E  4       LDB    RL7,L:65519(R14)
     382  4       LD     R6,L:65520(R14)
     386  4       LD     R5,L:65522(R14)
     38A  4       CALL   P:354
     38E  2       LD     R15,R14
     390  2       POP    R14,@R15
     392  2       RET    TRUE

End of Listing
