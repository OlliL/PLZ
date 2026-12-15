U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  6       LDM    L:65524(R14),R8,#5
       C  4       LD     R13,G:2
      10  4       ADD    R13,G:4
      14  4       ST     G:0,R13
      18  4       LD     R12,G:2
      1C  4       SUB    R12,G:4
      20  4       ST     G:0,R12
      24  4       LD     R11,G:2
      28  4       MULT   RR10,G:4
      2C  4       ST     G:0,R11
      30  4       LD     R13,G:2
      34  2       XOR    R12,R12
      36  4       LD     R10,G:4
      3A  2       TEST   R10
      3C  2       JR     MI,#2
      3E  2       DIV    RR12,R10
      40  2       JR     TRUE,#4
      42  2       CP     R13,R10
      44  2       JR     ULT,#1
      46  2       INC    R12,#1
      48  2       LD     R13,R12
      4A  4       ST     G:0,R13
      4E  4       LD     R11,G:2
      52  2       XOR    R10,R10
      54  4       LD     R12,G:4
      58  2       TEST   R12
      5A  2       JR     MI,#2
      5C  2       DIV    RR10,R12
      5E  2       JR     TRUE,#4
      60  2       CP     R11,R12
      62  2       JR     ULT,#1
      64  2       SUB    R11,R12
      66  2       LD     R10,R11
      68  4       ST     G:0,R10
      6C  4       LD     R13,G:2
      70  4       AND    R13,G:4
      74  4       ST     G:0,R13
      78  4       LD     R12,G:2
      7C  4       OR     R12,G:4
      80  4       ST     G:0,R12
      84  4       LD     R13,G:2
      88  4       XOR    R13,G:4
      8C  4       ST     G:0,R13
      90  4       LD     R12,G:2
      94  2       COM    R12
      96  4       ST     G:0,R12
      9A  4       LD     R13,G:2
      9E  2       NEG    R13
      A0  4       ST     G:0,R13
      A4  4       INC    G:0,#1
      A8  4       LD     R13,G:0
      AC  4       SUB    R13,G:4
      B0  4       ST     G:0,R13
      B4  4       LD     R12,G:2
      B8  2       INC    R12,#1
      BA  4       ST     G:0,R12
      BE  4       LD     R13,G:2
      C2  4       SLL    R13,#2
      C6  4       ST     G:0,R13
      CA  4       LD     R12,G:2
      CE  4       SRL    R12,#1
      D2  4       ST     G:0,R12
      D6  6       ST     G:0,#0
      DC  6       LDM    R8,L:65524(R14),#5
      E2  2       LD     R15,R14
      E4  2       POP    R14,@R15
      E6  2       RET    TRUE

Procedure 1

      E8  2       PUSH   @R15,R14
      EA  2       LD     R14,R15
      EC  2       DEC    R15,#12
      EE  6       LDM    L:65524(R14),R8,#5
      F4  4       LD     R13,G:8
      F8  4       MULT   RR12,G:10
      FC  4       ST     G:6,R13
     100  4       LD     R11,G:8
     104  2       EXTS   RR10
     106  4       DIV    RR10,G:10
     10A  4       ST     G:6,R11
     10E  4       LD     R13,G:8
     112  2       EXTS   RR12
     114  4       DIV    RR12,G:10
     118  4       ST     G:6,R12
     11C  4       LD     R13,G:8
     120  2       BIT    R13,#15
     122  2       JR     EQ,#1
     124  2       NEG    R13
     126  4       ST     G:6,R13
     12A  4       LD     R12,G:8
     12E  2       NEG    R12
     130  4       ST     G:6,R12
     134  6       LDM    R8,L:65524(R14),#5
     13A  2       LD     R15,R14
     13C  2       POP    R14,@R15
     13E  2       RET    TRUE

Procedure 2

     140  2       PUSH   @R15,R14
     142  2       LD     R14,R15
     144  2       DEC    R15,#12
     146  4       LDB    RH7,G:13
     14A  4       ADDB   RH7,G:14
     14E  4       STB    G:12,RH7
     152  4       LDB    RL5,G:13
     156  2       XORB   RH5,RH5
     158  4       LDB    RL6,G:14
     15C  2       XORB   RH6,RH6
     15E  2       MULT   RR4,R6
     160  4       STB    G:12,RL5
     164  4       LDB    RL3,G:13
     168  2       XORB   RH3,RH3
     16A  2       XOR    R2,R2
     16C  2       XORB   RH6,RH6
     16E  2       TEST   R6
     170  2       JR     MI,#2
     172  2       DIV    RR2,R6
     174  2       JR     TRUE,#4
     176  2       CP     R3,R6
     178  2       JR     ULT,#1
     17A  2       INC    R2,#1
     17C  2       LD     R3,R2
     17E  4       STB    G:12,RL3
     182  4       LDB    RL7,G:16
     186  2       EXTSB  R7
     188  2       EXTS   RR6
     18A  4       LDB    RL5,G:15
     18E  2       EXTSB  R5
     190  2       DIV    RR6,R5
     192  4       STB    G:15,RL7
     196  6       STB    G:12,#0
     19C  4       INCB   G:12,#1
     1A0  2       LD     R15,R14
     1A2  2       POP    R14,@R15
     1A4  2       RET    TRUE

Procedure 3

     1A6  2       PUSH   @R15,R14
     1A8  2       LD     R14,R15
     1AA  2       DEC    R15,#12
     1AC  6       LDM    L:65524(R14),R8,#5
     1B2  4       LDL    RR12,G:22
     1B6  4       ADDL   RR12,G:26
     1BA  4       STL    G:18,RR12
     1BE  4       LDL    RR10,G:22
     1C2  4       MULTL  RQ8,G:26
     1C6  4       STL    G:18,RR10
     1CA  4       LDL    RR6,G:22
     1CE  2       XOR    R4,R4
     1D0  2       XOR    R5,R5
     1D2  4       LDL    RR12,G:26
     1D6  2       TESTL  RR12
     1D8  2       JR     MI,#2
     1DA  2       DIVL   RQ4,RR12
     1DC  2       JR     TRUE,#6
     1DE  2       CPL    RR6,RR12
     1E0  2       JR     ULT,#2
     1E2  6       ADDL   RR4,#1
     1E8  2       LDL    RR6,RR4
     1EA  4       STL    G:18,RR6
     1EE  2       XOR    R12,R12
     1F0  2       XOR    R13,R13
     1F2  4       STL    G:18,RR12
     1F6  4       LD     R11,G:0
     1FA  2       XOR    R10,R10
     1FC  4       STL    G:18,RR10
     200  6       LDM    R8,L:65524(R14),#5
     206  2       LD     R15,R14
     208  2       POP    R14,@R15
     20A  2       RET    TRUE

Procedure 4

     20C  2       PUSH   @R15,R14
     20E  2       LD     R14,R15
     210  2       DEC    R15,#12
     212  4       LDB    RL7,G:12
     216  2       XORB   RH7,RH7
     218  4       ST     G:0,R7
     21C  4       LDB    RL6,G:15
     220  2       EXTSB  R6
     222  4       ST     G:6,R6
     226  4       STB    G:12,RL7
     22A  4       STB    G:15,RL6
     22E  4       ST     G:6,R7
     232  2       LD     R15,R14
     234  2       POP    R14,@R15
     236  2       RET    TRUE

End of Listing
