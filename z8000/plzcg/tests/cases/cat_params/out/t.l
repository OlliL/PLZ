U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  4       CALL   E:0
       A  2       LD     R15,R14
       C  2       POP    R14,@R15
       E  2       RET    TRUE

Procedure 1

      10  2       PUSH   @R15,R14
      12  2       LD     R14,R15
      14  2       DEC    R15,#12
      16  2       PUSH   @R15,R7
      18  4       LDB    RL7,L:65523(R14)
      1C  4       CALL   E:1
      20  2       LD     R15,R14
      22  2       POP    R14,@R15
      24  2       RET    TRUE

Procedure 2

      26  2       PUSH   @R15,R14
      28  2       LD     R14,R15
      2A  2       DEC    R15,#12
      2C  2       PUSH   @R15,R2
      2E  2       PUSH   @R15,R3
      30  2       PUSH   @R15,R4
      32  2       PUSH   @R15,R5
      34  2       PUSH   @R15,R6
      36  2       PUSH   @R15,R7
      38  2       DEC    R15,#2
      3A  4       LD     R7,L:65512(R14)
      3E  4       LD     R6,L:65514(R14)
      42  4       LD     R5,L:65516(R14)
      46  4       LD     R4,L:65518(R14)
      4A  4       LD     R3,L:65520(R14)
      4E  4       LD     R2,L:65522(R14)
      52  4       LD     R0,L:4(R14)
      56  4       ST     L:0(R15),R0
      5A  4       CALL   E:2
      5E  2       INC    R15,#2
      60  2       LD     R15,R14
      62  2       POP    R14,@R15
      64  2       RET    TRUE

Procedure 3

      66  2       PUSH   @R15,R14
      68  2       LD     R14,R15
      6A  2       DEC    R15,#12
      6C  2       PUSH   @R15,R3
      6E  2       PUSHL  @R15,RR4
      70  2       PUSH   @R15,R7
      72  4       LD     R7,L:65516(R14)
      76  4       LDL    RR4,L:65518(R14)
      7A  4       LD     R3,L:65522(R14)
      7E  4       CALL   E:3
      82  2       LD     R15,R14
      84  2       POP    R14,@R15
      86  2       RET    TRUE

Procedure 4

      88  2       PUSH   @R15,R14
      8A  2       LD     R14,R15
      8C  2       DEC    R15,#12
      8E  2       DEC    R15,#4
      90  6       ST     L:65520(R14),#1
      96  6       STB    L:65523(R14),#2
      9C  4       LD     R2,L:65520(R14)
      A0  4       LDB    RL3,L:65523(R14)
      A4  2       LD     R15,R14
      A6  2       POP    R14,@R15
      A8  2       RET    TRUE

Procedure 5

      AA  2       PUSH   @R15,R14
      AC  2       LD     R14,R15
      AE  2       DEC    R15,#12
      B0  4       CALL   E:4
      B4  4       ST     G:0,R2
      B8  4       STB    G:2,RL3
      BC  2       LD     R15,R14
      BE  2       POP    R14,@R15
      C0  2       RET    TRUE

Procedure 6

      C2  2       PUSH   @R15,R14
      C4  2       LD     R14,R15
      C6  2       DEC    R15,#14
      C8  2       PUSH   @R15,R6
      CA  2       PUSH   @R15,R7
      CC  2       DEC    R15,#2
      CE  4       LDB    RH7,L:65519(R14)
      D2  4       STB    L:65522(R14),RH7
      D6  4       STB    L:65517(R14),RH7
      DA  4       LDB    RL2,L:65517(R14)
      DE  2       LD     R15,R14
      E0  2       POP    R14,@R15
      E2  2       RET    TRUE

End of Listing
