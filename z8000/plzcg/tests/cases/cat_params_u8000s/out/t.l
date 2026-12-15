U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#12
       6  6       CALL   E:0
       C  2       LDL    RR14,RR12
       E  2       POPL   RR12,@RR14
      10  2       RET    TRUE

Procedure 1

      12  2       PUSHL  @RR14,RR12
      14  2       LDL    RR12,RR14
      16  2       DEC    R15,#12
      18  2       PUSH   @RR14,R7
      1A  6       LDB    RL7,L:65523(R13)
      20  6       CALL   E:1
      26  2       LDL    RR14,RR12
      28  2       POPL   RR12,@RR14
      2A  2       RET    TRUE

Procedure 2

      2C  2       PUSHL  @RR14,RR12
      2E  2       LDL    RR12,RR14
      30  2       DEC    R15,#12
      32  2       PUSH   @RR14,R2
      34  2       PUSH   @RR14,R3
      36  2       PUSH   @RR14,R4
      38  2       PUSH   @RR14,R5
      3A  2       PUSH   @RR14,R6
      3C  2       PUSH   @RR14,R7
      3E  2       DEC    R15,#2
      40  6       LD     R7,L:65512(R13)
      46  6       LD     R6,L:65514(R13)
      4C  6       LD     R5,L:65516(R13)
      52  6       LD     R4,L:65518(R13)
      58  6       LD     R3,L:65520(R13)
      5E  6       LD     R2,L:65522(R13)
      64  4       LD     R0,|L:8|(R13)
      68  4       ST     |L:0|(R15),R0
      6C  6       CALL   E:2
      72  2       INC    R15,#2
      74  2       LDL    RR14,RR12
      76  2       POPL   RR12,@RR14
      78  2       RET    TRUE

Procedure 3

      7A  2       PUSHL  @RR14,RR12
      7C  2       LDL    RR12,RR14
      7E  2       DEC    R15,#12
      80  2       PUSH   @RR14,R3
      82  2       PUSHL  @RR14,RR4
      84  2       PUSH   @RR14,R7
      86  6       LD     R7,L:65516(R13)
      8C  6       LDL    RR4,L:65518(R13)
      92  6       LD     R3,L:65522(R13)
      98  6       CALL   E:3
      9E  2       LDL    RR14,RR12
      A0  2       POPL   RR12,@RR14
      A2  2       RET    TRUE

Procedure 4

      A4  2       PUSHL  @RR14,RR12
      A6  2       LDL    RR12,RR14
      A8  2       DEC    R15,#12
      AA  2       DEC    R15,#4
      AC  8       ST     L:65520(R13),#1
      B4  8       STB    L:65523(R13),#2
      BC  6       LD     R2,L:65520(R13)
      C2  6       LDB    RL3,L:65523(R13)
      C8  2       LDL    RR14,RR12
      CA  2       POPL   RR12,@RR14
      CC  2       RET    TRUE

Procedure 5

      CE  2       PUSHL  @RR14,RR12
      D0  2       LDL    RR12,RR14
      D2  2       DEC    R15,#12
      D4  6       CALL   E:4
      DA  6       ST     G:0,R2
      E0  6       STB    G:2,RL3
      E6  2       LDL    RR14,RR12
      E8  2       POPL   RR12,@RR14
      EA  2       RET    TRUE

Procedure 6

      EC  2       PUSHL  @RR14,RR12
      EE  2       LDL    RR12,RR14
      F0  2       DEC    R15,#14
      F2  2       PUSH   @RR14,R6
      F4  2       PUSH   @RR14,R7
      F6  2       DEC    R15,#2
      F8  6       LDB    RH7,L:65519(R13)
      FE  6       STB    L:65522(R13),RH7
     104  6       STB    L:65517(R13),RH7
     10A  6       LDB    RL2,L:65517(R13)
     110  2       LDL    RR14,RR12
     112  2       POPL   RR12,@RR14
     114  2       RET    TRUE

End of Listing
