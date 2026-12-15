U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       LD     R15,R14
       8  2       POP    R14,@R15
       A  2       RET    TRUE

Procedure 1

       C  2       PUSH   @R15,R14
       E  2       LD     R14,R15
      10  2       DEC    R15,#12
      12  2       LD     R15,R14
      14  2       POP    R14,@R15
      16  2       RET    TRUE

Procedure 2

      18  2       PUSH   @R15,R14
      1A  2       LD     R14,R15
      1C  2       DEC    R15,#12
      1E  2       LDB    RL1,RH7
      20  2       PUSH   @R15,R1
      22  2       PUSH   @R15,R7
      24  2       LD     R15,R14
      26  2       POP    R14,@R15
      28  2       RET    TRUE

Procedure 3

      2A  2       PUSH   @R15,R14
      2C  2       LD     R14,R15
      2E  2       DEC    R15,#12
      30  2       PUSH   @R15,R7
      32  6       STB    E:0,#255
      38  4       LDB    RL7,#93
      3C  4       CALL   E:1
      40  2       XOR    R7,R7
      42  4       LDB    RL6,#1
      46  4       CALL   E:2
      4A  2       LD     R15,R14
      4C  2       POP    R14,@R15
      4E  2       RET    TRUE

Procedure 4

      50  2       PUSH   @R15,R14
      52  2       LD     R14,R15
      54  2       DEC    R15,#12
      56  6       LDM    L:65524(R14),R8,#5
      5C  2       PUSH   @R15,R7
      5E  2       DEC    R15,#2
      60  4       LD     R13,L:65522(R14)
      64  4       ST     L:65520(R14),R13
      68  6       CPB    E:3,#255
      6E  2       JR     NE,+%13
      70  4       LDB    RL7,#52
      74  2       XORB   RH7,RH7
      76  4       LD     R6,L:65522(R14)
      7A  4       CALL   E:4
      7E  4       LDB    RL7,#52
      82  4       LD     R6,L:65522(R14)
      86  4       CALL   E:5
      8A  6       STB    E:3,#15
      90  6       ST     L:65520(R14),#0
      96          LABEL  LABEL 50
      96  4       LD     R2,L:65520(R14)
      9A  6       LDM    R8,L:65524(R14),#5
      A0  2       LD     R15,R14
      A2  2       POP    R14,@R15
      A4  2       RET    TRUE

Procedure 5

      A6  2       PUSH   @R15,R14
      A8  2       LD     R14,R15
      AA  2       DEC    R15,#12
      AC  2       LD     R15,R14
      AE  2       POP    R14,@R15
      B0  2       RET    TRUE

Procedure 6

      B2  2       PUSH   @R15,R14
      B4  2       LD     R14,R15
      B6  2       DEC    R15,#12
      B8  6       STB    E:6,#15
      BE  2       LD     R15,R14
      C0  2       POP    R14,@R15
      C2  2       RET    TRUE

End of Listing
