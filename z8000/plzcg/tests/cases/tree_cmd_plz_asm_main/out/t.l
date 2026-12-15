U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  6       CPB    E:0,#0
       E  2       JR     NE,+%9
      10  4       LD     R7,L:65522(R14)
      14  4       CALL   E:1
      18  6       STB    E:0,#255
      1E  4       CALL   E:2
      22          LABEL  LABEL 16
      22  4       CALL   E:3
      26  2       LD     R15,R14
      28  2       POP    R14,@R15
      2A  2       RET    TRUE

Procedure 1

      2C  2       PUSH   @R15,R14
      2E  2       LD     R14,R15
      30  2       DEC    R15,#12
      32  6       CPB    E:0,#0
      38  2       JR     EQ,+%2
      3A  4       CALL   E:4
      3E          LABEL  LABEL 28
      3E  2       LD     R15,R14
      40  2       POP    R14,@R15
      42  2       RET    TRUE

End of Listing
