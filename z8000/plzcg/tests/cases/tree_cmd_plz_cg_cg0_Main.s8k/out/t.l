U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#16
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  4       LD     R13,G:52
      12  4       LDA    R12,G:146
      16  2       LDK    R11,#4
      18  4       CPIR   R13,@R12,R11,EQ
      1C  4       SLA    R11,#1
      20  4       LD     R12,G:154(R11)
      24  2       JP     TRUE,@R12
      26          LABEL  LABEL 8
      26  4       LD     R7,L:65518(R14)
      2A  4       CALL   E:0
      2E  6       CPB    E:1,#1
      34  2       JR     NE,+%6
      36  4       LDB    RL7,#2
      3A  4       LDA    R6,E:2
      3E  4       CALL   E:3
      42          LABEL  LABEL 21
      42  4       CALL   E:4
      46  4       CALL   E:5
      4A  4       CALL   E:6
      4E  6       CPB    E:1,#1
      54  2       JR     NE,+%6
      56  4       LDB    RL7,#2
      5A  4       LDA    R6,G:54
      5E  4       CALL   E:3
      62          LABEL  LABEL 37
      62  4       CALL   E:7
      66  4       CALL   E:8
      6A  4       CALL   E:9
      6E  4       LD     R13,G:52
      72  2       INC    R13,#1
      74  4       ST     G:52,R13
      78  4       CALL   E:10
      7C  2       JR     TRUE,+%3B
      7E          LABEL  LABEL 53
      7E  6       CPB    E:1,#1
      84  2       JR     NE,+%6
      86  4       LDB    RL7,#2
      8A  4       LDA    R6,G:76
      8E  4       CALL   E:3
      92          LABEL  LABEL 63
      92  4       CALL   E:11
      96  4       LD     R13,G:52
      9A  2       INC    R13,#1
      9C  4       ST     G:52,R13
      A0  4       CALL   E:10
      A4  2       JR     TRUE,+%27
      A6          LABEL  LABEL 75
      A6  4       CALL   E:12
      AA  4       ST     L:65520(R14),R2
      AE  4       ST     L:65522(R14),R3
      B2  6       CPB    E:1,#1
      B8  2       JR     NE,+%18
      BA  4       LDB    RL7,#2
      BE  4       LD     R6,L:65520(R14)
      C2  4       CALL   E:13
      C6  4       LDB    RL7,#2
      CA  4       LDA    R6,G:101
      CE  4       CALL   E:3
      D2  4       LDB    RL7,#2
      D6  4       LD     R6,L:65522(R14)
      DA  4       CALL   E:13
      DE  4       LDB    RL7,#2
      E2  4       LDA    R6,G:123
      E6  4       CALL   E:3
      EA          LABEL  LABEL 105
      EA  4       CALL   E:14
      EE  4       CALL   E:15
      F2  2       JR     TRUE,+%0
      F4          LABEL  LABEL 111
      F4          LABEL  LABEL 124
      F4  6       LDM    R8,L:65524(R14),#5
      FA  2       LD     R15,R14
      FC  2       POP    R14,@R15
      FE  2       RET    TRUE

End of Listing
