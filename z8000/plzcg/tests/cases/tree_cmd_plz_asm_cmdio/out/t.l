U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R5
       8  2       PUSH   @R15,R6
       A  2       PUSH   @R15,R7
       C  6       CP     L:65522(R14),#0
      12  2       JR     EQ,+%17
      14  4       LDB    RH7,L:65519(R14)
      18  4       STB    E:0,RH7
      1C  4       LDB    RL7,L:65519(R14)
      20  4       LD     R6,L:65520(R14)
      24  4       LD     R5,L:65522(R14)
      28  4       CALL   E:2
      2C  4       ST     G:308,R2
      30  4       STB    E:1,RL3
      34  4       CPB    RL3,#128
      38  2       JR     EQ,+%4
      3A  4       LDB    RL7,#3
      3E  4       CALL   E:3
      42          LABEL  LABEL 29
      42  2       LD     R15,R14
      44  2       POP    R14,@R15
      46  2       RET    TRUE

Procedure 1

      48  2       PUSH   @R15,R14
      4A  2       LD     R14,R15
      4C  2       DEC    R15,#12
      4E  6       LDM    L:65524(R14),R8,#5
      54  2       DEC    R15,#2
      56  6       CP     G:822,#0
      5C  2       JR     NE,+%34
      5E  6       STB    E:0,#4
      64  4       LDA    R13,G:310
      68  4       ST     G:824,R13
      6C  4       LDB    RL7,#4
      70  4       LD     R6,G:824
      74  4       LD     R5,#512
      78  4       CALL   E:4
      7C  4       ST     G:822,R2
      80  4       STB    E:1,RL3
      84  4       CPB    RL3,#128
      88  2       JR     EQ,+%1E
      8A  4       CPB    RL3,#201
      8E  2       JR     NE,+%17
      90  4       CP     R2,#0
      94  2       JR     NE,+%18
      96  4       INCB   G:288,#1
      9A  6       CPB    G:288,#3
      A0  2       JR     UGE,+%4
      A2  6       STB    L:65523(R14),#127
      A8  2       JR     TRUE,+%17
      AA          LABEL  LABEL 97
      AA  4       LDB    RL7,#2
      AE  4       LDA    R6,G:826
      B2  2       LDK    R5,#8
      B4  4       CALL   P:0
      B8  4       CALL   E:5
      BC  2       JR     TRUE,+%4
      BE          LABEL  LABEL 107
      BE  4       LDB    RL7,#2
      C2  4       CALL   E:3
      C6          LABEL  LABEL 110
      C6  4       LD     R13,G:824
      CA  2       LDB    RH7,@R13
      CC  4       STB    L:65523(R14),RH7
      D0  4       INC    G:824,#1
      D4  4       DEC    G:822,#1
      D8          LABEL  LABEL 122
      D8  4       LDB    RL2,L:65523(R14)
      DC  6       LDM    R8,L:65524(R14),#5
      E2  2       LD     R15,R14
      E4  2       POP    R14,@R15
      E6  2       RET    TRUE

Procedure 2

      E8  2       PUSH   @R15,R14
      EA  2       LD     R14,R15
      EC  2       DEC    R15,#12
      EE  6       LDM    L:65524(R14),R8,#5
      F4  2       PUSH   @R15,R5
      F6  2       PUSH   @R15,R6
      F8  2       PUSH   @R15,R7
      FA  4       LDB    RH7,L:65519(R14)
      FE  4       STB    E:0,RH7
     102  4       LDB    RL7,L:65519(R14)
     106  4       LD     R6,L:65520(R14)
     10A  4       LDB    RL5,L:65523(R14)
     10E  4       CALL   E:6
     112  4       STB    E:1,RL2
     116  4       LDA    R13,G:834
     11A  2       LDK    R12,#4
     11C  4       CPIRB  RL2,@R13,R12,EQ
     120  4       SLA    R12,#1
     124  4       LD     R13,G:838(R12)
     128  2       JP     TRUE,@R13
     12A          LABEL  LABEL 141
     12A  2       JR     TRUE,+%39
     12C          LABEL  LABEL 143
     12C  6       CPB    L:65519(R14),#7
     132  2       JR     EQ,+%35
     134  6       CPB    L:65519(R14),#8
     13A  2       JR     EQ,+%31
     13C  6       CPB    L:65519(R14),#9
     142  2       JR     EQ,+%2D
     144  4       LDB    RL7,#1
     148  4       CALL   E:3
     14C  2       JR     TRUE,+%28
     14E          LABEL  LABEL 160
     14E  4       LDB    RL7,#2
     152  4       LDA    R6,G:289
     156  4       LD     R5,#17
     15A  4       CALL   P:0
     15E  6       ST     G:286,#0
     164  4       LD     R13,L:65520(R14)
     168  4       ST     G:306,R13
     16C          LABEL  LABEL 174
     16C  4       LD     R13,G:306
     170  4       CPB    @R13,#13
     174  2       JR     EQ,+%5
     176  4       INC    G:286,#1
     17A  4       INC    G:306,#1
     17E  2       JR     TRUE,-%A
     180          LABEL  LABEL 189
     180  4       LDB    RL7,#2
     184  4       LD     R6,L:65520(R14)
     188  4       LD     R5,G:286
     18C  4       CALL   P:0
     190  4       CALL   E:5
     194  2       JR     TRUE,+%4
     196          LABEL  LABEL 199
     196  4       LDB    RL7,#1
     19A  4       CALL   E:3
     19E          LABEL  LABEL 212
     19E  6       LDM    R8,L:65524(R14),#5
     1A4  2       LD     R15,R14
     1A6  2       POP    R14,@R15
     1A8  2       RET    TRUE

End of Listing
