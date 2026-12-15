U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#14
       6  6       LDM    L:65524(R14),R8,#5
       C  2       PUSH   @R15,R7
       E  2       DEC    R15,#2
      10  4       CALL   E:0
      14  6       CP     L:65520(R14),#0
      1A  2       JR     NE,+%4
      1C  6       ST     L:65518(R14),#0
      22  2       JR     TRUE,+%1D
      24          LABEL  LABEL 12
      24  4       LD     R13,L:65520(R14)
      28  2       LDB    RL7,@R13
      2A  2       XORB   RH7,RH7
      2C  2       INC    R7,#1
      2E  4       ST     L:65522(R14),R7
      32  2       NEG    R7
      34  2       LD     R6,R7
      36  4       LD     R7,G:52
      3A  4       CALL   E:1
      3E  4       ST     G:52,R2
      42  4       CALL   E:2
      46  4       LD     R7,L:65520(R14)
      4A  4       LD     R6,G:52
      4E  4       LD     R5,L:65522(R14)
      52  4       CALL   E:3
      56  4       LD     R13,G:52
      5A  4       ST     L:65518(R14),R13
      5E          LABEL  LABEL 41
      5E  4       LD     R2,L:65518(R14)
      62  6       LDM    R8,L:65524(R14),#5
      68  2       LD     R15,R14
      6A  2       POP    R14,@R15
      6C  2       RET    TRUE

Procedure 1

      6E  2       PUSH   @R15,R14
      70  2       LD     R14,R15
      72  2       DEC    R15,#12
      74  6       LDM    L:65524(R14),R8,#5
      7A  2       PUSH   @R15,R7
      7C  2       DEC    R15,#2
      7E  4       LDB    RL7,#2
      82  4       CALL   E:4
      86  4       CALL   E:0
      8A  6       CP     L:65522(R14),#0
      90  2       JR     EQ,+%4
      92  6       CP     L:65522(R14),#1
      98  2       JR     NE,+%4
      9A          LABEL  LABEL 58
      9A  6       STB    L:65521(R14),#255
      A0  2       JR     TRUE,+%14
      A2          LABEL  LABEL 65
      A2          LABEL  LABEL 65
      A2  4       LD     R13,L:65522(R14)
      A6  4       LD     R12,R13(4)
      AA  4       CP     R12,#0
      AE  2       JR     EQ,+%7
      B0  4       LD     R12,L:65522(R14)
      B4  4       LD     R11,R12(4)
      B8  4       ST     L:65522(R14),R11
      BC  2       JR     TRUE,-%E
      BE          LABEL  LABEL 78
      BE  4       LD     R13,L:65522(R14)
      C2  4       LD     R7,R13(8)
      C6  4       STB    L:65521(R14),RL7
      CA          LABEL  LABEL 85
      CA  4       LDB    RL2,L:65521(R14)
      CE  6       LDM    R8,L:65524(R14),#5
      D4  2       LD     R15,R14
      D6  2       POP    R14,@R15
      D8  2       RET    TRUE

Procedure 2

      DA  2       PUSH   @R15,R14
      DC  2       LD     R14,R15
      DE  2       DEC    R15,#12
      E0  6       LDM    L:65524(R14),R8,#5
      E6  2       PUSH   @R15,R7
      E8  2       DEC    R15,#2
      EA  4       LDB    RL7,#3
      EE  4       CALL   E:4
      F2  4       CALL   E:0
      F6  4       LD     R13,L:65522(R14)
      FA  4       ST     L:65520(R14),R13
      FE  4       CP     R13,#0
     102  2       JR     EQ,+%17
     104  4       LD     R12,L:65520(R14)
     108  4       LD     R11,R12(4)
     10C  4       CP     R11,#0
     110  2       JR     EQ,+%10
     112          LABEL  LABEL 106
     112  4       LD     R13,L:65520(R14)
     116  4       LD     R12,R13(4)
     11A  4       ST     L:65522(R14),R12
     11E  4       LD     R11,L:65522(R14)
     122  4       LD     R10,R11(4)
     126  4       CP     R10,#0
     12A  2       JR     EQ,+%3
     12C  4       ST     L:65520(R14),R12
     130  2       JR     TRUE,-%10
     132          LABEL  LABEL 122
     132  4       LD     R2,L:65520(R14)
     136  6       LDM    R8,L:65524(R14),#5
     13C  2       LD     R15,R14
     13E  2       POP    R14,@R15
     140  2       RET    TRUE

Procedure 3

     142  2       PUSH   @R15,R14
     144  2       LD     R14,R15
     146  2       DEC    R15,#12
     148  6       LDM    L:65524(R14),R8,#5
     14E  2       PUSH   @R15,R7
     150  2       DEC    R15,#2
     152  4       LD     R7,L:65522(R14)
     156  4       CALL   P:218
     15A  4       ST     L:65522(R14),R2
     15E  4       CP     R2,#0
     162  2       JR     NE,+%4
     164  6       STB    L:65521(R14),#255
     16A  2       JR     TRUE,+%16
     16C          LABEL  LABEL 141
     16C  4       LD     R13,L:65522(R14)
     170  4       LD     R12,R13(4)
     174  4       CP     R12,#0
     178  2       JR     NE,+%7
     17A  4       LD     R12,L:65522(R14)
     17E  4       LD     R7,R12(2)
     182  4       STB    L:65521(R14),RL7
     186  2       JR     TRUE,+%8
     188          LABEL  LABEL 156
     188  4       LD     R13,L:65522(R14)
     18C  4       LD     R13,R13(4)
     190  4       LD     R7,R13(2)
     194  4       STB    L:65521(R14),RL7
     198          LABEL  LABEL 165
     198  4       LDB    RL2,L:65521(R14)
     19C  6       LDM    R8,L:65524(R14),#5
     1A2  2       LD     R15,R14
     1A4  2       POP    R14,@R15
     1A6  2       RET    TRUE

Procedure 4

     1A8  2       PUSH   @R15,R14
     1AA  2       LD     R14,R15
     1AC  2       DEC    R15,#12
     1AE  6       LDM    L:65524(R14),R8,#5
     1B4  4       CALL   E:0
     1B8  4       LD     R13,E:6
     1BC  2       INC    R13,#10
     1BE  4       ST     E:5,R13
     1C2  4       LD     R12,G:52
     1C6  4       ST     E:7,R12
     1CA  6       LDM    R8,L:65524(R14),#5
     1D0  2       LD     R15,R14
     1D2  2       POP    R14,@R15
     1D4  2       RET    TRUE

Procedure 5

     1D6  2       PUSH   @R15,R14
     1D8  2       LD     R14,R15
     1DA  2       DEC    R15,#12
     1DC  6       LDM    L:65524(R14),R8,#5
     1E2  4       CALL   E:0
     1E6  4       LD     R13,E:6
     1EA  4       ST     E:8,R13
     1EE  6       LDM    R8,L:65524(R14),#5
     1F4  2       LD     R15,R14
     1F6  2       POP    R14,@R15
     1F8  2       RET    TRUE

Procedure 6

     1FA  2       PUSH   @R15,R14
     1FC  2       LD     R14,R15
     1FE  2       DEC    R15,#12
     200  6       LDM    L:65524(R14),R8,#5
     206  4       CALL   E:0
     20A  4       LD     R13,E:8
     20E  4       ST     E:6,R13
     212  4       LD     R12,E:9
     216  4       ST     E:5,R12
     21A  4       LD     R11,E:7
     21E  4       ST     G:52,R11
     222  6       LDM    R8,L:65524(R14),#5
     228  2       LD     R15,R14
     22A  2       POP    R14,@R15
     22C  2       RET    TRUE

Procedure 7

     22E  2       PUSH   @R15,R14
     230  2       LD     R14,R15
     232  2       DEC    R15,#14
     234  6       LDM    L:65524(R14),R8,#5
     23A  2       PUSH   @R15,R7
     23C  4       CALL   E:0
     240  4       LD     R13,L:65520(R14)
     244  4       LD     R12,R13(8)
     248  4       ST     L:65522(R14),R12
     24C          LABEL  LABEL 214
     24C  6       CP     L:65522(R14),#0
     252  2       JR     EQ,+%C
     254  4       LD     R13,L:65522(R14)
     258  2       XOR    R12,R12
     25A  4       ST     R13(6),R12
     25E  4       LD     R13,L:65522(R14)
     262  4       LD     R12,R13(8)
     266  4       ST     L:65522(R14),R12
     26A  2       JR     TRUE,-%10
     26C          LABEL  LABEL 229
     26C  6       LDM    R8,L:65524(R14),#5
     272  2       LD     R15,R14
     274  2       POP    R14,@R15
     276  2       RET    TRUE

End of Listing
