U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R6
       8  2       LDB    RL1,RH7
       A  2       PUSH   @R15,R1
       C  2       PUSH   @R15,R7
       E  4       LDB    RH7,L:65519(R14)
      12  4       STB    E:0,RH7
      16  4       LDB    RL7,L:65521(R14)
      1A  4       STB    E:1,RL7
      1E  4       LDB    RL7,L:65523(R14)
      22  4       CALL   E:2
      26  2       LD     R15,R14
      28  2       POP    R14,@R15
      2A  2       RET    TRUE

Procedure 1

      2C  2       PUSH   @R15,R14
      2E  2       LD     R14,R15
      30  2       DEC    R15,#14
      32  2       PUSH   @R15,R4
      34  2       PUSH   @R15,R5
      36  2       PUSH   @R15,R6
      38  2       PUSH   @R15,R7
      3A  4       LDB    RL7,L:65515(R14)
      3E  4       LD     R6,L:65516(R14)
      42  4       LDB    RL5,L:65519(R14)
      46  4       LD     R4,L:65520(R14)
      4A  4       CALL   E:3
      4E  4       STB    L:65522(R14),RL2
      52  4       CPB    RL2,#128
      56  2       JR     EQ,+%8
      58  4       LDB    RL7,L:65515(R14)
      5C  4       LDB    RH7,L:65522(R14)
      60  4       LDB    RL6,#1
      64  4       CALL   P:0
      68          LABEL  LABEL 33
      68  2       LD     R15,R14
      6A  2       POP    R14,@R15
      6C  2       RET    TRUE

Procedure 2

      6E  2       PUSH   @R15,R14
      70  2       LD     R14,R15
      72  2       DEC    R15,#16
      74  2       PUSH   @R15,R5
      76  2       PUSH   @R15,R6
      78  2       PUSH   @R15,R7
      7A  6       STB    E:4,#0
      80  4       LDB    RL7,L:65515(R14)
      84  4       LD     R6,L:65516(R14)
      88  4       LD     R5,L:65518(R14)
      8C  4       CALL   E:5
      90  4       ST     L:65522(R14),R2
      94  4       STB    L:65520(R14),RL3
      98  4       CPB    RL3,#201
      9C  2       JR     NE,+%4
      9E  6       STB    E:4,#255
      A4  2       JR     TRUE,+%C
      A6          LABEL  LABEL 62
      A6  6       CPB    L:65520(R14),#128
      AC  2       JR     EQ,+%8
      AE  4       LDB    RL7,L:65515(R14)
      B2  4       LDB    RH7,L:65520(R14)
      B6  4       LDB    RL6,#2
      BA  4       CALL   P:0
      BE          LABEL  LABEL 72
      BE  2       LD     R15,R14
      C0  2       POP    R14,@R15
      C2  2       RET    TRUE

Procedure 3

      C4  2       PUSH   @R15,R14
      C6  2       LD     R14,R15
      C8  2       DEC    R15,#16
      CA  2       PUSH   @R15,R5
      CC  2       PUSH   @R15,R6
      CE  2       PUSH   @R15,R7
      D0  4       LDB    RL7,L:65515(R14)
      D4  4       LD     R6,L:65516(R14)
      D8  4       LD     R5,L:65518(R14)
      DC  4       CALL   E:6
      E0  4       ST     L:65522(R14),R2
      E4  4       STB    L:65520(R14),RL3
      E8  4       CPB    RL3,#128
      EC  2       JR     EQ,+%8
      EE  4       LDB    RL7,L:65515(R14)
      F2  4       LDB    RH7,L:65520(R14)
      F6  4       LDB    RL6,#3
      FA  4       CALL   P:0
      FE          LABEL  LABEL 96
      FE  2       LD     R15,R14
     100  2       POP    R14,@R15
     102  2       RET    TRUE

Procedure 4

     104  2       PUSH   @R15,R14
     106  2       LD     R14,R15
     108  2       DEC    R15,#14
     10A  2       PUSH   @R15,R6
     10C  2       PUSH   @R15,R7
     10E  4       LDB    RL7,L:65519(R14)
     112  2       XOR    R6,R6
     114  4       LD     R5,L:65520(R14)
     118  2       XORB   RL4,RL4
     11A  4       CALL   E:7
     11E  4       STB    L:65522(R14),RL2
     122  4       LDA    R13,G:130
     126  2       LDK    R12,#3
     128  4       CPIRB  RL2,@R13,R12,EQ
     12C  4       SLA    R12,#1
     130  4       LD     R13,G:134(R12)
     134  2       JP     TRUE,@R13
     136          LABEL  LABEL 114
     136  2       JR     TRUE,+%8
     138          LABEL  LABEL 116
     138  4       LDB    RL7,L:65519(R14)
     13C  4       LDB    RH7,L:65522(R14)
     140  4       LDB    RL6,#4
     144  4       CALL   P:0
     148          LABEL  LABEL 127
     148  2       LD     R15,R14
     14A  2       POP    R14,@R15
     14C  2       RET    TRUE

Procedure 5

     14E  2       PUSH   @R15,R14
     150  2       LD     R14,R15
     152  2       DEC    R15,#12
     154  6       LDM    L:65524(R14),R8,#5
     15A  2       PUSH   @R15,R7
     15C  4       LD     R13,E:9
     160  4       LDB    RH7,L:65523(R14)
     164  4       STB    E:8(R13),RH7
     168  4       INC    E:9,#1
     16C  6       CP     E:9,#256
     172  2       JR     NE,+%E
     174  4       LDB    RL7,#7
     178  4       LDA    R6,E:8
     17C  4       LD     R5,#256
     180  4       CALL   P:196
     184  6       ST     E:9,#0
     18A  6       STB    E:10,#255
     190          LABEL  LABEL 159
     190  6       LDM    R8,L:65524(R14),#5
     196  2       LD     R15,R14
     198  2       POP    R14,@R15
     19A  2       RET    TRUE

Procedure 6

     19C  2       PUSH   @R15,R14
     19E  2       LD     R14,R15
     1A0  2       DEC    R15,#12
     1A2  6       LDM    L:65524(R14),R8,#5
     1A8  2       PUSH   @R15,R7
     1AA  4       LD     R13,G:128
     1AE  4       LDB    RH7,L:65523(R14)
     1B2  4       STB    G:0(R13),RH7
     1B6  4       INC    G:128,#1
     1BA  6       CP     G:128,#128
     1C0  2       JR     NE,+%B
     1C2  4       LDB    RL7,#5
     1C6  4       LDA    R6,G:0
     1CA  4       LD     R5,#128
     1CE  4       CALL   P:196
     1D2  6       ST     G:128,#0
     1D8          LABEL  LABEL 190
     1D8  6       LDM    R8,L:65524(R14),#5
     1DE  2       LD     R15,R14
     1E0  2       POP    R14,@R15
     1E2  2       RET    TRUE

Procedure 7

     1E4  2       PUSH   @R15,R14
     1E6  2       LD     R14,R15
     1E8  2       DEC    R15,#12
     1EA  4       LDB    RL7,#5
     1EE  4       LDA    R6,G:0
     1F2  4       LD     R5,G:128
     1F6  4       CALL   P:196
     1FA  2       LD     R15,R14
     1FC  2       POP    R14,@R15
     1FE  2       RET    TRUE

Procedure 8

     200  2       PUSH   @R15,R14
     202  2       LD     R14,R15
     204  2       DEC    R15,#12
     206  6       LDM    L:65524(R14),R8,#5
     20C  2       DEC    R15,#2
     20E  6       CP     E:9,#256
     214  2       JR     NE,+%B
     216  4       LDB    RL7,#7
     21A  4       LDA    R6,E:8
     21E  4       LD     R5,#256
     222  4       CALL   P:110
     226  6       ST     E:9,#0
     22C          LABEL  LABEL 218
     22C  4       LD     R13,E:9
     230  4       LDB    RH7,E:8(R13)
     234  4       STB    L:65523(R14),RH7
     238  4       INC    E:9,#1
     23C  4       LDB    RL2,L:65523(R14)
     240  6       LDM    R8,L:65524(R14),#5
     246  2       LD     R15,R14
     248  2       POP    R14,@R15
     24A  2       RET    TRUE

Procedure 9

     24C  2       PUSH   @R15,R14
     24E  2       LD     R14,R15
     250  2       DEC    R15,#12
     252  2       DEC    R15,#2
     254  4       CALL   P:512
     258  2       PUSH   @R15,R2
     25A  2       POP    R7,@R15
     25C  2       XORB   RH7,RH7
     25E  4       SLL    R7,#8
     262  4       ST     L:65522(R14),R7
     266  4       CALL   P:512
     26A  2       PUSH   @R15,R2
     26C  2       POP    R7,@R15
     26E  2       XORB   RH7,RH7
     270  4       ADD    R7,L:65522(R14)
     274  4       ST     L:65522(R14),R7
     278  4       LD     R2,L:65522(R14)
     27C  2       LD     R15,R14
     27E  2       POP    R14,@R15
     280  2       RET    TRUE

End of Listing
