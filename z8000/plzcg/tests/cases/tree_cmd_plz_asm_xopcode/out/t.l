U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  4       CALL   E:0
      10  4       LD     R13,E:1
      14  4       LDA    R12,G:0
      18  2       LDK    R11,#4
      1A  4       CPIR   R13,@R12,R11,EQ
      1E  4       SLA    R11,#1
      22  4       LD     R12,G:8(R11)
      26  2       JP     TRUE,@R12
      28          LABEL  LABEL 9
      28  4       CALL   E:2
      2C  2       LDK    R7,#1
      2E  4       CALL   E:3
      32  4       LDB    RL7,#29
      36  4       CALL   E:4
      3A  2       JR     TRUE,+%2D
      3C          LABEL  LABEL 20
      3C  4       LD     R7,E:5
      40  4       LD     R6,#116
      44  4       CALL   E:6
      48  4       ST     E:5,R2
      4C  4       CALL   E:7
      50  4       CALL   E:2
      54  2       LDK    R7,#2
      56  4       CALL   E:3
      5A  4       LDB    RL7,#30
      5E  4       CALL   E:4
      62  2       JR     TRUE,+%19
      64          LABEL  LABEL 42
      64  4       LD     R7,E:5
      68  4       LD     R6,#117
      6C  4       CALL   E:6
      70  4       ST     E:5,R2
      74  4       CALL   E:7
      78  4       CALL   E:2
      7C  2       LDK    R7,#4
      7E  4       CALL   E:3
      82  4       LDB    RL7,#31
      86  4       CALL   E:4
      8A  2       JR     TRUE,+%5
      8C          LABEL  LABEL 64
      8C  4       LDB    RL7,#229
      90  4       CALL   E:8
      94  2       JR     TRUE,+%E
      96          LABEL  LABEL 84
      96  4       CALL   E:9
      9A  4       CALL   E:10
      9E  4       CPB    RL2,#1
      A2  2       JR     EQ,+%5
      A4  4       LDB    RL7,#112
      A8  4       CALL   E:11
      AC  2       JR     TRUE,+%2
      AE          LABEL  LABEL 98
      AE  4       CALL   E:12
      B2          LABEL  LABEL 100
      B2  6       LDM    R8,L:65524(R14),#5
      B8  2       LD     R15,R14
      BA  2       POP    R14,@R15
      BC  2       RET    TRUE

End of Listing
