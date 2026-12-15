U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#12
       6  8       LDM    L:65524(R13),R8,#5
       E  2       PUSH   @RR14,R7
      10  2       DEC    R15,#2
      12  8       CP     L:65522(R13),#2
      1A  2       JR     UGE,+%7
      1C  6       LD     R11,L:65522(R13)
      22  6       ST     L:65520(R13),R11
      28  2       JR     TRUE,+%18
      2A          LABEL  LABEL 10
      2A  6       LD     R11,L:65522(R13)
      30  2       DEC    R11,#2
      32  2       LD     R7,R11
      34  6       CALL   P:0
      3A  2       PUSH   @RR14,R2
      3C  6       LD     R11,L:65522(R13)
      42  2       DEC    R11,#1
      44  2       LD     R7,R11
      46  6       CALL   P:0
      4C  2       PUSH   @RR14,R2
      4E  2       POP    R11,@RR14
      50  2       POP    R10,@RR14
      52  2       ADD    R11,R10
      54  6       ST     L:65520(R13),R11
      5A          LABEL  LABEL 23
      5A  6       LD     R2,L:65520(R13)
      60  8       LDM    R8,L:65524(R13),#5
      68  2       LDL    RR14,RR12
      6A  2       POPL   RR12,@RR14
      6C  2       RET    TRUE

Procedure 1

      6E  2       PUSHL  @RR14,RR12
      70  2       LDL    RR12,RR14
      72  2       DEC    R15,#12
      74  8       LDM    L:65524(R13),R8,#5
      7C  2       PUSH   @RR14,R6
      7E  2       PUSH   @RR14,R7
      80  2       DEC    R15,#2
      82  8       CP     L:65520(R13),#0
      8A  2       JR     NE,+%8
      8C  6       LD     R11,L:65522(R13)
      92  2       INC    R11,#1
      94  6       ST     L:65518(R13),R11
      9A  2       JR     TRUE,+%2B
      9C          LABEL  LABEL 37
      9C  8       CP     L:65522(R13),#0
      A4  2       JR     NE,+%D
      A6  6       LD     R11,L:65520(R13)
      AC  2       DEC    R11,#1
      AE  2       LD     R7,R11
      B0  2       LDK    R6,#1
      B2  6       CALL   P:110
      B8  6       ST     L:65518(R13),R2
      BE  2       JR     TRUE,+%19
      C0          LABEL  LABEL 51
      C0  6       LD     R11,L:65522(R13)
      C6  2       DEC    R11,#1
      C8  2       LD     R6,R11
      CA  6       LD     R7,L:65520(R13)
      D0  6       CALL   P:110
      D6  2       PUSH   @RR14,R2
      D8  6       LD     R11,L:65520(R13)
      DE  2       DEC    R11,#1
      E0  2       PUSH   @RR14,R11
      E2  2       POP    R7,@RR14
      E4  2       POP    R6,@RR14
      E6  6       CALL   P:110
      EC  6       ST     L:65518(R13),R2
      F2          LABEL  LABEL 64
      F2  6       LD     R2,L:65518(R13)
      F8  8       LDM    R8,L:65524(R13),#5
     100  2       LDL    RR14,RR12
     102  2       POPL   RR12,@RR14
     104  2       RET    TRUE

Procedure 2

     106  2       PUSHL  @RR14,RR12
     108  2       LDL    RR12,RR14
     10A  2       DEC    R15,#12
     10C  2       LDL    RR14,RR12
     10E  2       POPL   RR12,@RR14
     110  2       RET    TRUE

Procedure 3

     112  2       PUSHL  @RR14,RR12
     114  2       LDL    RR12,RR14
     116  2       DEC    R15,#12
     118  2       LDL    RR14,RR12
     11A  2       POPL   RR12,@RR14
     11C  2       RET    TRUE

Procedure 4

     11E  2       PUSHL  @RR14,RR12
     120  2       LDL    RR12,RR14
     122  2       DEC    R15,#12
     124  6       CALL   P:262
     12A  2       LDL    RR14,RR12
     12C  2       POPL   RR12,@RR14
     12E  2       RET    TRUE

End of Listing
