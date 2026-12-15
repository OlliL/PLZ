U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#16
       6  2       PUSH   @R15,R6
       8  2       PUSH   @R15,R7
       A  4       LD     R7,L:65518(R14)
       E  4       LDA    R6,G:68
      12  4       LDB    RL5,#10
      16  4       LDB    RH5,G:51
      1A  4       CALL   E:0
      1E  4       ST     L:65520(R14),R2
      22  4       STB    L:65522(R14),RL3
      26  2       XORB   RH3,RH3
      28  2       LD     R5,R3
      2A  4       LDB    RL7,L:65517(R14)
      2E  4       LDA    R6,G:68
      32  4       CALL   E:1
      36  2       LD     R15,R14
      38  2       POP    R14,@R15
      3A  2       RET    TRUE

Procedure 1

      3C  2       PUSH   @R15,R14
      3E  2       LD     R14,R15
      40  2       DEC    R15,#16
      42  2       PUSH   @R15,R6
      44  2       PUSH   @R15,R7
      46  4       LD     R7,L:65518(R14)
      4A  4       LDA    R6,G:68
      4E  4       LDB    RL5,#16
      52  4       LDB    RH5,G:51
      56  4       CALL   E:0
      5A  4       ST     L:65520(R14),R2
      5E  4       STB    L:65522(R14),RL3
      62  2       XORB   RH3,RH3
      64  2       LD     R5,R3
      66  4       LDB    RL7,L:65517(R14)
      6A  4       LDA    R6,G:68
      6E  4       CALL   E:1
      72  2       LD     R15,R14
      74  2       POP    R14,@R15
      76  2       RET    TRUE

Procedure 2

      78  2       PUSH   @R15,R14
      7A  2       LD     R14,R15
      7C  2       DEC    R15,#14
      7E  6       LDM    L:65524(R14),R8,#5
      84  2       PUSH   @R15,R6
      86  2       PUSH   @R15,R7
      88  4       LD     R13,L:65520(R14)
      8C  2       LDB    RL7,@R13
      8E  2       XORB   RH7,RH7
      90  4       ST     L:65522(R14),R7
      94  4       LD     R12,L:65520(R14)
      98  4       LDA    R6,R12(1)
      9C  4       LDB    RL7,L:65519(R14)
      A0  4       LD     R5,L:65522(R14)
      A4  4       CALL   E:2
      A8  6       LDM    R8,L:65524(R14),#5
      AE  2       LD     R15,R14
      B0  2       POP    R14,@R15
      B2  2       RET    TRUE

Procedure 3

      B4  2       PUSH   @R15,R14
      B6  2       LD     R14,R15
      B8  2       DEC    R15,#14
      BA  6       LDM    L:65524(R14),R8,#5
      C0  6       CPB    E:3,#0
      C6  2       JR     EQ,+%78
      C8  4       LDB    RL7,#5
      CC  4       LDA    R6,G:86
      D0  4       CALL   E:4
      D4  4       LD     R13,E:5
      D8  4       ST     L:65522(R14),R13
      DC          LABEL  LABEL 79
      DC  4       LD     R13,L:65522(R14)
      E0  4       CP     R13,E:6
      E4  2       JR     UGT,+%69
      E6  4       LDB    RL7,#5
      EA  4       LDA    R6,G:105
      EE  4       CALL   E:4
      F2  4       LDB    RL7,#5
      F6  4       LD     R6,L:65522(R14)
      FA  4       CALL   P:60
      FE  4       LDB    RL7,#5
     102  4       LDA    R6,G:108
     106  4       CALL   E:4
     10A  4       LD     R13,L:65522(R14)
     10E  4       LD     R6,R13(4)
     112  4       LDB    RL7,#5
     116  4       CALL   P:60
     11A  4       LDB    RL7,#5
     11E  4       LDA    R6,G:112
     122  4       CALL   E:4
     126  4       LD     R13,L:65522(R14)
     12A  2       LDB    RL7,@R13
     12C  2       XORB   RH7,RH7
     12E  4       LDB    RH7,G:53(R7)
     132  4       LDB    RL7,#5
     136  4       CALL   E:7
     13A  4       LDB    RL7,#5
     13E  4       LDA    R6,G:116
     142  4       CALL   E:4
     146  4       LD     R13,L:65522(R14)
     14A  4       LD     R6,R13(2)
     14E  4       LDB    RL7,#5
     152  4       CALL   P:60
     156  4       LDB    RL7,#5
     15A  4       LDA    R6,G:120
     15E  4       CALL   E:4
     162  4       LD     R13,L:65522(R14)
     166  4       LD     R6,R13(8)
     16A  4       LDB    RL7,#5
     16E  4       CALL   P:60
     172  4       LD     R13,L:65522(R14)
     176  4       CPB    @R13,#11
     17A  2       JR     EQ,+%15
     17C  4       LDB    RL7,#5
     180  4       LDA    R6,G:124
     184  4       CALL   E:4
     188  4       LD     R13,L:65522(R14)
     18C  4       LD     R12,R13(6)
     190  4       CP     R12,#0
     194  2       JR     EQ,+%8
     196  4       LD     R12,L:65522(R14)
     19A  4       LD     R6,R12(6)
     19E  4       LDB    RL7,#5
     1A2  4       CALL   P:120
     1A6          LABEL  LABEL 157
     1A6  4       LDB    RL7,#5
     1AA  4       LDB    RH7,#13
     1AE  4       CALL   E:7
     1B2  4       INC    L:65522(R14),#10
     1B6  2       JR     TRUE,-%6E
     1B8          LABEL  LABEL 167
     1B8  6       LDM    R8,L:65524(R14),#5
     1BE  2       LD     R15,R14
     1C0  2       POP    R14,@R15
     1C2  2       RET    TRUE

Procedure 4

     1C4  2       PUSH   @R15,R14
     1C6  2       LD     R14,R15
     1C8  2       DEC    R15,#12
     1CA  6       LDM    L:65524(R14),R8,#5
     1D0  2       PUSH   @R15,R6
     1D2  2       PUSH   @R15,R7
     1D4  2       DEC    R15,#2
     1D6  4       LD     R13,L:65520(R14)
     1DA  4       ADD    R13,L:65522(R14)
     1DE  4       ST     L:65518(R14),R13
     1E2  4       LD     R2,L:65518(R14)
     1E6  6       LDM    R8,L:65524(R14),#5
     1EC  2       LD     R15,R14
     1EE  2       POP    R14,@R15
     1F0  2       RET    TRUE

End of Listing
