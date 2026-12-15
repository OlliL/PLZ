U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  4       CALL   E:0
       A  4       CALL   E:1
       E  4       CALL   E:2
      12  4       CALL   E:3
      16  4       LD     R7,E:4
      1A  4       LDA    R6,G:21
      1E  4       CALL   E:5
      22  6       CP     E:4,#1
      28  2       JR     NE,+%3
      2A  6       STB    G:31,#32
      30          LABEL  LABEL 24
      30  6       CPB    E:6,#0
      36  2       JR     NE,+%4
      38  6       CP     E:4,#0
      3E  2       JR     EQ,+%B
      40          LABEL  LABEL 34
      40  4       LDB    RL7,#2
      44  4       LDA    R6,G:20
      48  2       LDK    R5,#13
      4A  4       CALL   E:9
      4E  4       ST     E:7,R2
      52  4       STB    E:8,RL3
      56          LABEL  LABEL 45
      56  6       CPB    E:6,#0
      5C  2       JR     EQ,+%C
      5E  4       LDB    RL7,#2
      62  4       LDA    R6,G:2
      66  4       LD     R5,#18
      6A  4       CALL   E:9
      6E  4       ST     E:7,R2
      72  4       STB    E:8,RL3
      76          LABEL  LABEL 62
      76  6       CPB    E:10,#0
      7C  2       JR     EQ,+%17
      7E  4       LDB    RL7,#5
      82  4       LDA    R6,G:20
      86  2       LDK    R5,#13
      88  4       CALL   E:9
      8C  4       ST     E:7,R2
      90  4       STB    E:8,RL3
      94  4       LDB    RL7,#5
      98  4       LDA    R6,G:2
      9C  4       LD     R5,#18
      A0  4       CALL   E:9
      A4  4       ST     E:7,R2
      A8  4       STB    E:8,RL3
      AC          LABEL  LABEL 90
      AC  4       CALL   E:11
      B0  4       LD     R7,E:4
      B4  4       CALL   E:12
      B8  2       LD     R15,R14
      BA  2       POP    R14,@R15
      BC  2       RET    TRUE

Procedure 1

      BE  2       PUSH   @R15,R14
      C0  2       LD     R14,R15
      C2  2       DEC    R15,#12
      C4  4       LDB    RH7,#1
      C8  4       CPB    RH7,#0
      CC  2       JR     NE,+%4
      CE  6       CP     E:13,#0
      D4  2       JR     EQ,+%C
      D6          LABEL  LABEL 109
      D6  4       LDB    RL7,#6
      DA  4       LDA    R6,E:14
      DE  4       LD     R5,E:15
      E2  4       CALL   E:16
      E6  4       ST     E:7,R2
      EA  4       STB    E:8,RL3
      EE          LABEL  LABEL 121
      EE  2       LD     R15,R14
      F0  2       POP    R14,@R15
      F2  2       RET    TRUE

End of Listing
