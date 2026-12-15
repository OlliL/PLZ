U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  4       LD     R13,G:0
      10  4       CP     R13,G:2
      14  2       JR     NE,+%2
      16  4       CALL   E:0
      1A          LABEL  LABEL 9
      1A  4       LD     R13,G:0
      1E  4       CP     R13,G:2
      22  2       JR     UGE,+%3
      24  4       CALL   E:0
      28  2       JR     TRUE,+%4
      2A          LABEL  LABEL 19
      2A  4       LD     R7,G:0
      2E  4       CALL   E:1
      32          LABEL  LABEL 23
      32  4       LD     R13,G:4
      36  4       CP     R13,G:6
      3A  2       JR     GE,+%2
      3C  4       CALL   E:0
      40          LABEL  LABEL 31
      40  6       CP     G:0,#0
      46  2       JR     ULE,+%6
      48  6       CP     G:2,#1
      4E  2       JR     EQ,+%2
      50  4       CALL   E:0
      54          LABEL  LABEL 43
      54  6       CP     G:0,#0
      5A  2       JR     EQ,+%4
      5C  6       CP     G:2,#0
      62  2       JR     NE,+%2
      64          LABEL  LABEL 53
      64  4       CALL   E:0
      68          LABEL  LABEL 55
      68  6       CP     G:10,#0
      6E  2       JR     NE,+%2
      70  4       CALL   E:0
      74          LABEL  LABEL 62
      74  6       CPB    G:8,#65
      7A  2       JR     NE,+%2
      7C  4       CALL   E:0
      80          LABEL  LABEL 70
      80  6       LDM    R8,L:65524(R14),#5
      86  2       LD     R15,R14
      88  2       POP    R14,@R15
      8A  2       RET    TRUE

Procedure 1

      8C  2       PUSH   @R15,R14
      8E  2       LD     R14,R15
      90  2       DEC    R15,#12
      92          LABEL  LABEL 72
      92  6       CP     G:0,#0
      98  2       JR     EQ,+%3
      9A  4       DEC    G:0,#1
      9E  2       JR     TRUE,-%7
      A0          LABEL  LABEL 81
      A0          LABEL  LABEL 81
      A0          LABEL  LABEL 81
      A0  6       CP     G:0,#1
      A6  2       JR     EQ,+%B
      A8  6       CP     G:2,#1
      AE  2       JR     EQ,-%8
      B0  6       CP     G:2,#2
      B6  2       JR     EQ,+%3
      B8  4       CALL   E:0
      BC  2       JR     TRUE,-%F
      BE          LABEL  LABEL 100
      BE  2       LD     R15,R14
      C0  2       POP    R14,@R15
      C2  2       RET    TRUE

Procedure 2

      C4  2       PUSH   @R15,R14
      C6  2       LD     R14,R15
      C8  2       DEC    R15,#12
      CA  6       LDM    L:65524(R14),R8,#5
      D0  4       LD     R13,G:0
      D4  4       LDA    R12,G:12
      D8  2       LDK    R11,#5
      DA  4       CPIR   R13,@R12,R11,EQ
      DE  4       SLA    R11,#1
      E2  4       LD     R12,G:22(R11)
      E6  2       JP     TRUE,@R12
      E8          LABEL  LABEL 108
      E8  4       CALL   E:0
      EC  2       JR     TRUE,+%B
      EE          LABEL  LABEL 112
      EE  2       LDK    R7,#1
      F0  4       CALL   E:1
      F4  2       JR     TRUE,+%7
      F6          LABEL  LABEL 117
      F6  2       LDK    R7,#2
      F8  4       CALL   E:1
      FC  2       JR     TRUE,+%3
      FE          LABEL  LABEL 122
      FE  2       LDK    R7,#3
     100  4       CALL   E:1
     104          LABEL  LABEL 142
     104  4       LDB    RH7,G:8
     108  4       LDA    R13,G:32
     10C  2       LDK    R12,#3
     10E  4       CPIRB  RH7,@R13,R12,EQ
     112  4       SLA    R12,#1
     116  4       LD     R13,G:36(R12)
     11A  2       JP     TRUE,@R13
     11C          LABEL  LABEL 148
     11C  4       CALL   E:0
     120  2       JR     TRUE,+%4
     122          LABEL  LABEL 152
     122  2       LDK    R7,#1
     124  4       CALL   E:1
     128  2       JR     TRUE,+%0
     12A          LABEL  LABEL 157
     12A          LABEL  LABEL 164
     12A  6       LDM    R8,L:65524(R14),#5
     130  2       LD     R15,R14
     132  2       POP    R14,@R15
     134  2       RET    TRUE

End of Listing
