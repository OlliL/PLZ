U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#12
       6  8       LDM    L:65524(R13),R8,#5
       E  6       LD     R11,G:0
      14  6       CP     R11,G:2
      1A  2       JR     NE,+%3
      1C  6       CALL   E:0
      22          LABEL  LABEL 9
      22  6       LD     R11,G:0
      28  6       CP     R11,G:2
      2E  2       JR     UGE,+%4
      30  6       CALL   E:0
      36  2       JR     TRUE,+%6
      38          LABEL  LABEL 19
      38  6       LD     R7,G:0
      3E  6       CALL   E:1
      44          LABEL  LABEL 23
      44  6       LD     R11,G:4
      4A  6       CP     R11,G:6
      50  2       JR     GE,+%3
      52  6       CALL   E:0
      58          LABEL  LABEL 31
      58  8       CP     G:0,#0
      60  2       JR     ULE,+%8
      62  8       CP     G:2,#1
      6A  2       JR     EQ,+%3
      6C  6       CALL   E:0
      72          LABEL  LABEL 43
      72  8       CP     G:0,#0
      7A  2       JR     EQ,+%5
      7C  8       CP     G:2,#0
      84  2       JR     NE,+%3
      86          LABEL  LABEL 53
      86  6       CALL   E:0
      8C          LABEL  LABEL 55
      8C  6       LDL    RR6,G:10
      92  2       XORB   RL6,RL6
      94  6       CPL    RR6,#0
      9A  2       JR     NE,+%3
      9C  6       CALL   E:0
      A2          LABEL  LABEL 66
      A2  8       CPB    G:8,#65
      AA  2       JR     NE,+%3
      AC  6       CALL   E:0
      B2          LABEL  LABEL 74
      B2  8       LDM    R8,L:65524(R13),#5
      BA  2       LDL    RR14,RR12
      BC  2       POPL   RR12,@RR14
      BE  2       RET    TRUE

Procedure 1

      C0  2       PUSHL  @RR14,RR12
      C2  2       LDL    RR12,RR14
      C4  2       DEC    R15,#12
      C6          LABEL  LABEL 76
      C6  8       CP     G:0,#0
      CE  2       JR     EQ,+%4
      D0  6       DEC    G:0,#1
      D6  2       JR     TRUE,-%9
      D8          LABEL  LABEL 85
      D8          LABEL  LABEL 85
      D8          LABEL  LABEL 85
      D8  8       CP     G:0,#1
      E0  2       JR     EQ,+%E
      E2  8       CP     G:2,#1
      EA  2       JR     EQ,-%A
      EC  8       CP     G:2,#2
      F4  2       JR     EQ,+%4
      F6  6       CALL   E:0
      FC  2       JR     TRUE,-%13
      FE          LABEL  LABEL 104
      FE  2       LDL    RR14,RR12
     100  2       POPL   RR12,@RR14
     102  2       RET    TRUE

Procedure 2

     104  2       PUSHL  @RR14,RR12
     106  2       LDL    RR12,RR14
     108  2       DEC    R15,#12
     10A  8       LDM    L:65524(R13),R8,#5
     112  6       LD     R11,G:0
     118  6       LDA    RR8,G:14
     11E  2       LDK    R10,#5
     120  4       CPIR   R11,@RR8,R10,EQ
     124  4       SLA    R10,#2
     128  6       LDL    RR8,G:24(R10)
     12E  2       JP     TRUE,@RR8
     130          LABEL  LABEL 112
     130  6       CALL   E:0
     136  2       JR     TRUE,+%E
     138          LABEL  LABEL 116
     138  2       LDK    R7,#1
     13A  6       CALL   E:1
     140  2       JR     TRUE,+%9
     142          LABEL  LABEL 121
     142  2       LDK    R7,#2
     144  6       CALL   E:1
     14A  2       JR     TRUE,+%4
     14C          LABEL  LABEL 126
     14C  2       LDK    R7,#3
     14E  6       CALL   E:1
     154          LABEL  LABEL 146
     154  6       LDB    RH7,G:8
     15A  6       LDA    RR10,G:44
     160  2       LDK    R9,#3
     162  4       CPIRB  RH7,@RR10,R9,EQ
     166  4       SLA    R9,#2
     16A  6       LDL    RR10,G:48(R9)
     170  2       JP     TRUE,@RR10
     172          LABEL  LABEL 152
     172  6       CALL   E:0
     178  2       JR     TRUE,+%5
     17A          LABEL  LABEL 156
     17A  2       LDK    R7,#1
     17C  6       CALL   E:1
     182  2       JR     TRUE,+%0
     184          LABEL  LABEL 161
     184          LABEL  LABEL 168
     184  8       LDM    R8,L:65524(R13),#5
     18C  2       LDL    RR14,RR12
     18E  2       POPL   RR12,@RR14
     190  2       RET    TRUE

End of Listing
