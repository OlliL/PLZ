U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  4       LD     R13,L:65522(R14)
      12  4       ST     E:0,R13
      16  4       CALL   E:1
      1A  4       CALL   E:2
      1E  4       CALL   E:3
      22  4       CALL   E:4
      26  4       LDB    RL7,#3
      2A  4       CALL   E:5
      2E  4       LDB    RL7,#7
      32  4       LDA    R6,E:8
      36  4       LD     R5,E:9
      3A  4       CALL   E:10
      3E  4       ST     E:6,R2
      42  4       STB    E:7,RL3
      46  6       CPB    E:11,#255
      4C  2       JR     NE,+%C
      4E  4       LDB    RL7,#2
      52  4       LDA    R6,G:2
      56  4       LD     R5,#16
      5A  4       CALL   E:12
      5E  4       ST     E:6,R2
      62  4       STB    E:7,RL3
      66          LABEL  LABEL 45
      66  6       LDM    R8,L:65524(R14),#5
      6C  2       LD     R15,R14
      6E  2       POP    R14,@R15
      70  2       RET    TRUE

End of Listing
