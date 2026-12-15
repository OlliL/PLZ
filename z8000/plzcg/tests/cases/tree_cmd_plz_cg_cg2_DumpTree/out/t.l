U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  2       PUSH   @R15,R7
       8  4       LD     R7,L:65520(R14)
       C  4       CALL   E:0
      10  2       PUSH   @R15,R2
      12  2       POP    R7,@R15
      14  2       XORB   RH7,RH7
      16  4       MULT   RR6,#10
      1A  2       LD     R6,R7
      1C  4       LDA    R7,G:51
      20  4       CALL   E:1
      24  4       ST     L:65522(R14),R2
      28  4       LDB    RL7,#8
      2C  4       LD     R6,L:65522(R14)
      30  4       CALL   E:2
      34  2       LD     R15,R14
      36  2       POP    R14,@R15
      38  2       RET    TRUE

Procedure 1

      3A  2       PUSH   @R15,R14
      3C  2       LD     R14,R15
      3E  2       DEC    R15,#14
      40  2       PUSH   @R15,R7
      42  4       LDB    RL7,#8
      46  4       LDA    R6,G:861
      4A  4       CALL   E:2
      4E  4       LD     R7,L:65520(R14)
      52  4       CALL   E:3
      56  2       PUSH   @R15,R2
      58  2       POP    R7,@R15
      5A  2       XORB   RH7,RH7
      5C  4       MULT   RR6,#10
      60  2       LD     R6,R7
      62  4       LDA    R7,G:51
      66  4       CALL   E:1
      6A  4       ST     L:65522(R14),R2
      6E  4       LDB    RL7,#8
      72  4       LD     R6,L:65522(R14)
      76  4       CALL   E:2
      7A  2       LD     R15,R14
      7C  2       POP    R14,@R15
      7E  2       RET    TRUE

Procedure 2

      80  2       PUSH   @R15,R14
      82  2       LD     R14,R15
      84  2       DEC    R15,#12
      86  2       PUSH   @R15,R7
      88  4       LD     R7,L:65522(R14)
      8C  4       CALL   E:4
      90  4       LDA    R13,G:1028
      94  2       LDK    R12,#11
      96  4       CPIRB  RL2,@R13,R12,EQ
      9A  4       SLA    R12,#1
      9E  4       LD     R13,G:1040(R12)
      A2  2       JP     TRUE,@R13
      A4          LABEL  LABEL 61
      A4  4       LDB    RL7,#8
      A8  4       LDA    R6,G:871
      AC  4       CALL   E:2
      B0  2       JR     TRUE,+%45
      B2          LABEL  LABEL 69
      B2  4       LDB    RL7,#8
      B6  4       LDA    R6,G:882
      BA  4       CALL   E:2
      BE  2       JR     TRUE,+%3E
      C0          LABEL  LABEL 77
      C0  4       LDB    RL7,#8
      C4  4       LDA    R6,G:893
      C8  4       CALL   E:2
      CC  2       JR     TRUE,+%37
      CE          LABEL  LABEL 85
      CE  4       LDB    RL7,#8
      D2  4       LDA    R6,G:904
      D6  4       CALL   E:2
      DA  2       JR     TRUE,+%30
      DC          LABEL  LABEL 93
      DC  4       LDB    RL7,#8
      E0  4       LDA    R6,G:915
      E4  4       CALL   E:2
      E8  2       JR     TRUE,+%29
      EA          LABEL  LABEL 101
      EA  4       LDB    RL7,#8
      EE  4       LDA    R6,G:926
      F2  4       CALL   E:2
      F6  2       JR     TRUE,+%22
      F8          LABEL  LABEL 109
      F8  4       LDB    RL7,#8
      FC  4       LDA    R6,G:937
     100  4       CALL   E:2
     104  2       JR     TRUE,+%1B
     106          LABEL  LABEL 117
     106  4       LDB    RL7,#8
     10A  4       LDA    R6,G:948
     10E  4       CALL   E:2
     112  2       JR     TRUE,+%14
     114          LABEL  LABEL 125
     114  4       LDB    RL7,#8
     118  4       LDA    R6,G:959
     11C  4       CALL   E:2
     120  2       JR     TRUE,+%D
     122          LABEL  LABEL 133
     122  4       LDB    RL7,#8
     126  4       LDA    R6,G:970
     12A  4       CALL   E:2
     12E  2       JR     TRUE,+%6
     130          LABEL  LABEL 141
     130  4       LDB    RL7,#8
     134  4       LDA    R6,G:981
     138  4       CALL   E:2
     13C          LABEL  LABEL 178
     13C  2       LD     R15,R14
     13E  2       POP    R14,@R15
     140  2       RET    TRUE

Procedure 3

     142  2       PUSH   @R15,R14
     144  2       LD     R14,R15
     146  2       DEC    R15,#12
     148  2       PUSH   @R15,R7
     14A  4       LD     R7,L:65522(R14)
     14E  4       CALL   E:5
     152  4       LDA    R13,G:1062
     156  2       LDK    R12,#5
     158  4       CPIRB  RL2,@R13,R12,EQ
     15C  4       SLA    R12,#1
     160  4       LD     R13,G:1068(R12)
     164  2       JP     TRUE,@R13
     166          LABEL  LABEL 189
     166  4       LDB    RL7,#8
     16A  4       LDA    R6,G:992
     16E  4       CALL   E:2
     172  2       JR     TRUE,+%15
     174          LABEL  LABEL 197
     174  4       LDB    RL7,#8
     178  4       LDA    R6,G:995
     17C  4       CALL   E:2
     180  2       JR     TRUE,+%E
     182          LABEL  LABEL 205
     182  4       LDB    RL7,#8
     186  4       LDA    R6,G:998
     18A  4       CALL   E:2
     18E  2       JR     TRUE,+%7
     190          LABEL  LABEL 213
     190  4       LDB    RL7,#8
     194  4       LDA    R6,G:1001
     198  4       CALL   E:2
     19C  2       JR     TRUE,+%0
     19E          LABEL  LABEL 221
     19E          LABEL  LABEL 234
     19E  2       LD     R15,R14
     1A0  2       POP    R14,@R15
     1A2  2       RET    TRUE

Procedure 4

     1A4  2       PUSH   @R15,R14
     1A6  2       LD     R14,R15
     1A8  2       DEC    R15,#12
     1AA  2       PUSH   @R15,R7
     1AC  4       LD     R7,L:65522(R14)
     1B0  4       CALL   E:6
     1B4  4       LDA    R13,G:1078
     1B8  2       LDK    R12,#3
     1BA  4       CPIRB  RL2,@R13,R12,EQ
     1BE  4       SLA    R12,#1
     1C2  4       LD     R13,G:1082(R12)
     1C6  2       JP     TRUE,@R13
     1C8          LABEL  LABEL 245
     1C8  4       LDB    RL7,#8
     1CC  4       LDA    R6,G:1004
     1D0  4       CALL   E:2
     1D4  2       JR     TRUE,+%7
     1D6          LABEL  LABEL 253
     1D6  4       LDB    RL7,#8
     1DA  4       LDA    R6,G:1007
     1DE  4       CALL   E:2
     1E2  2       JR     TRUE,+%0
     1E4          LABEL  LABEL 261
     1E4          LABEL  LABEL 268
     1E4  2       LD     R15,R14
     1E6  2       POP    R14,@R15
     1E8  2       RET    TRUE

Procedure 5

     1EA  2       PUSH   @R15,R14
     1EC  2       LD     R14,R15
     1EE  2       DEC    R15,#12
     1F0  2       PUSH   @R15,R7
     1F2  4       LD     R7,L:65522(R14)
     1F6  4       CALL   E:7
     1FA  4       LDA    R13,G:1088
     1FE  2       LDK    R12,#4
     200  4       CPIRB  RL2,@R13,R12,EQ
     204  4       SLA    R12,#1
     208  4       LD     R13,G:1092(R12)
     20C  2       JP     TRUE,@R13
     20E          LABEL  LABEL 279
     20E  4       LDB    RL7,#8
     212  4       LDA    R6,G:1010
     216  4       CALL   E:2
     21A  2       JR     TRUE,+%E
     21C          LABEL  LABEL 287
     21C  4       LDB    RL7,#8
     220  4       LDA    R6,G:1015
     224  4       CALL   E:2
     228  2       JR     TRUE,+%7
     22A          LABEL  LABEL 295
     22A  4       LDB    RL7,#8
     22E  4       LDA    R6,G:1020
     232  4       CALL   E:2
     236  2       JR     TRUE,+%0
     238          LABEL  LABEL 303
     238          LABEL  LABEL 313
     238  2       LD     R15,R14
     23A  2       POP    R14,@R15
     23C  2       RET    TRUE

Procedure 6

     23E  2       PUSH   @R15,R14
     240  2       LD     R14,R15
     242  2       DEC    R15,#12
     244  2       PUSH   @R15,R7
     246  4       LD     R7,L:65522(R14)
     24A  4       CALL   E:8
     24E  2       LD     R6,R2
     250  4       LDB    RL7,#8
     254  4       CALL   E:9
     258  4       LDB    RL7,#8
     25C  4       LDB    RH7,#32
     260  4       CALL   E:10
     264  4       LD     R7,L:65522(R14)
     268  4       CALL   E:11
     26C  2       LD     R6,R2
     26E  4       LDB    RL7,#8
     272  4       CALL   E:9
     276  2       LD     R15,R14
     278  2       POP    R14,@R15
     27A  2       RET    TRUE

Procedure 7

     27C  2       PUSH   @R15,R14
     27E  2       LD     R14,R15
     280  2       DEC    R15,#12
     282  2       PUSH   @R15,R7
     284          LABEL  LABEL 338
     284  6       CPB    L:65523(R14),#0
     28A  2       JR     EQ,+%F
     28C  4       LDB    RL7,#8
     290  4       LDB    RH7,#32
     294  4       CALL   E:10
     298  4       LDB    RL7,#8
     29C  4       LDB    RH7,#32
     2A0  4       CALL   E:10
     2A4  4       DECB   L:65523(R14),#1
     2A8  2       JR     TRUE,-%13
     2AA          LABEL  LABEL 356
     2AA  2       LD     R15,R14
     2AC  2       POP    R14,@R15
     2AE  2       RET    TRUE

Procedure 8

     2B0  2       PUSH   @R15,R14
     2B2  2       LD     R14,R15
     2B4  2       DEC    R15,#12
     2B6  2       PUSH   @R15,R6
     2B8  2       PUSH   @R15,R7
     2BA  4       LDB    RL7,#8
     2BE  4       LD     R6,L:65520(R14)
     2C2  4       CALL   E:12
     2C6  4       LDB    RL7,#8
     2CA  4       LDA    R6,G:1025
     2CE  4       CALL   E:2
     2D2  4       LDB    RL7,L:65523(R14)
     2D6  4       CALL   P:636
     2DA  4       LD     R7,L:65520(R14)
     2DE  4       CALL   P:0
     2E2  4       LD     R7,L:65520(R14)
     2E6  4       CALL   P:58
     2EA  4       LD     R7,L:65520(R14)
     2EE  4       CALL   P:128
     2F2  4       LD     R7,L:65520(R14)
     2F6  4       CALL   P:322
     2FA  4       LD     R7,L:65520(R14)
     2FE  4       CALL   P:420
     302  4       LD     R7,L:65520(R14)
     306  4       CALL   P:490
     30A  4       LD     R7,L:65520(R14)
     30E  4       CALL   P:574
     312  4       LDB    RL7,#8
     316  4       LDB    RH7,#13
     31A  4       CALL   E:10
     31E  2       LD     R15,R14
     320  2       POP    R14,@R15
     322  2       RET    TRUE

End of Listing
