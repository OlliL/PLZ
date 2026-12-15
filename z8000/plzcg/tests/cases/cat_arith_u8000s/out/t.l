U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSHL  @RR14,RR12
       2  2       LDL    RR12,RR14
       4  2       DEC    R15,#12
       6  8       LDM    L:65524(R13),R8,#5
       E  6       LD     R11,G:2
      14  6       ADD    R11,G:4
      1A  6       ST     G:0,R11
      20  6       LD     R10,G:2
      26  6       SUB    R10,G:4
      2C  6       ST     G:0,R10
      32  6       LD     R9,G:2
      38  6       MULT   RR8,G:4
      3E  6       ST     G:0,R9
      44  6       LD     R11,G:2
      4A  2       XOR    R10,R10
      4C  6       LD     R8,G:4
      52  2       TEST   R8
      54  2       JR     MI,#2
      56  2       DIV    RR10,R8
      58  2       JR     TRUE,#4
      5A  2       CP     R11,R8
      5C  2       JR     ULT,#1
      5E  2       INC    R10,#1
      60  2       LD     R11,R10
      62  6       ST     G:0,R11
      68  6       LD     R9,G:2
      6E  2       XOR    R8,R8
      70  6       LD     R10,G:4
      76  2       TEST   R10
      78  2       JR     MI,#2
      7A  2       DIV    RR8,R10
      7C  2       JR     TRUE,#4
      7E  2       CP     R9,R10
      80  2       JR     ULT,#1
      82  2       SUB    R9,R10
      84  2       LD     R8,R9
      86  6       ST     G:0,R8
      8C  6       LD     R11,G:2
      92  6       AND    R11,G:4
      98  6       ST     G:0,R11
      9E  6       LD     R10,G:2
      A4  6       OR     R10,G:4
      AA  6       ST     G:0,R10
      B0  6       LD     R11,G:2
      B6  6       XOR    R11,G:4
      BC  6       ST     G:0,R11
      C2  6       LD     R10,G:2
      C8  2       COM    R10
      CA  6       ST     G:0,R10
      D0  6       LD     R11,G:2
      D6  2       NEG    R11
      D8  6       ST     G:0,R11
      DE  6       INC    G:0,#1
      E4  6       LD     R11,G:0
      EA  6       SUB    R11,G:4
      F0  6       ST     G:0,R11
      F6  6       LD     R10,G:2
      FC  2       INC    R10,#1
      FE  6       ST     G:0,R10
     104  6       LD     R11,G:2
     10A  4       SLL    R11,#2
     10E  6       ST     G:0,R11
     114  6       LD     R10,G:2
     11A  4       SRL    R10,#1
     11E  6       ST     G:0,R10
     124  8       ST     G:0,#0
     12C  8       LDM    R8,L:65524(R13),#5
     134  2       LDL    RR14,RR12
     136  2       POPL   RR12,@RR14
     138  2       RET    TRUE

Procedure 1

     13A  2       PUSHL  @RR14,RR12
     13C  2       LDL    RR12,RR14
     13E  2       DEC    R15,#12
     140  8       LDM    L:65524(R13),R8,#5
     148  6       LD     R11,G:8
     14E  6       MULT   RR10,G:10
     154  6       ST     G:6,R11
     15A  6       LD     R9,G:8
     160  2       EXTS   RR8
     162  6       DIV    RR8,G:10
     168  6       ST     G:6,R9
     16E  6       LD     R11,G:8
     174  2       EXTS   RR10
     176  6       DIV    RR10,G:10
     17C  6       ST     G:6,R10
     182  6       LD     R11,G:8
     188  2       BIT    R11,#15
     18A  2       JR     EQ,#1
     18C  2       NEG    R11
     18E  6       ST     G:6,R11
     194  6       LD     R10,G:8
     19A  2       NEG    R10
     19C  6       ST     G:6,R10
     1A2  8       LDM    R8,L:65524(R13),#5
     1AA  2       LDL    RR14,RR12
     1AC  2       POPL   RR12,@RR14
     1AE  2       RET    TRUE

Procedure 2

     1B0  2       PUSHL  @RR14,RR12
     1B2  2       LDL    RR12,RR14
     1B4  2       DEC    R15,#12
     1B6  6       LDB    RH7,G:13
     1BC  6       ADDB   RH7,G:14
     1C2  6       STB    G:12,RH7
     1C8  6       LDB    RL5,G:13
     1CE  2       XORB   RH5,RH5
     1D0  6       LDB    RL6,G:14
     1D6  2       XORB   RH6,RH6
     1D8  2       MULT   RR4,R6
     1DA  6       STB    G:12,RL5
     1E0  6       LDB    RL3,G:13
     1E6  2       XORB   RH3,RH3
     1E8  2       XOR    R2,R2
     1EA  2       XORB   RH6,RH6
     1EC  2       TEST   R6
     1EE  2       JR     MI,#2
     1F0  2       DIV    RR2,R6
     1F2  2       JR     TRUE,#4
     1F4  2       CP     R3,R6
     1F6  2       JR     ULT,#1
     1F8  2       INC    R2,#1
     1FA  2       LD     R3,R2
     1FC  6       STB    G:12,RL3
     202  6       LDB    RL7,G:16
     208  2       EXTSB  R7
     20A  2       EXTS   RR6
     20C  6       LDB    RL5,G:15
     212  2       EXTSB  R5
     214  2       DIV    RR6,R5
     216  6       STB    G:15,RL7
     21C  8       STB    G:12,#0
     224  6       INCB   G:12,#1
     22A  2       LDL    RR14,RR12
     22C  2       POPL   RR12,@RR14
     22E  2       RET    TRUE

Procedure 3

     230  2       PUSHL  @RR14,RR12
     232  2       LDL    RR12,RR14
     234  2       DEC    R15,#12
     236  8       LDM    L:65524(R13),R8,#5
     23E  6       LDL    RR10,G:22
     244  6       ADDL   RR10,G:26
     24A  6       STL    G:18,RR10
     250  6       LDL    RR6,G:22
     256  6       MULTL  RQ4,G:26
     25C  6       STL    G:18,RR6
     262  6       LDL    RR10,G:22
     268  2       XOR    R8,R8
     26A  2       XOR    R9,R9
     26C  6       LDL    RR4,G:26
     272  2       TESTL  RR4
     274  2       JR     MI,#2
     276  2       DIVL   RQ8,RR4
     278  2       JR     TRUE,#6
     27A  2       CPL    RR10,RR4
     27C  2       JR     ULT,#2
     27E  6       ADDL   RR8,#1
     284  2       LDL    RR10,RR8
     286  6       STL    G:18,RR10
     28C  2       XOR    R8,R8
     28E  2       XOR    R9,R9
     290  6       STL    G:18,RR8
     296  6       LD     R11,G:0
     29C  2       XOR    R10,R10
     29E  6       STL    G:18,RR10
     2A4  8       LDM    R8,L:65524(R13),#5
     2AC  2       LDL    RR14,RR12
     2AE  2       POPL   RR12,@RR14
     2B0  2       RET    TRUE

Procedure 4

     2B2  2       PUSHL  @RR14,RR12
     2B4  2       LDL    RR12,RR14
     2B6  2       DEC    R15,#12
     2B8  6       LDB    RL7,G:12
     2BE  2       XORB   RH7,RH7
     2C0  6       ST     G:0,R7
     2C6  6       LDB    RL6,G:15
     2CC  2       EXTSB  R6
     2CE  6       ST     G:6,R6
     2D4  6       STB    G:12,RL7
     2DA  6       STB    G:15,RL6
     2E0  6       ST     G:6,R7
     2E6  2       LDL    RR14,RR12
     2E8  2       POPL   RR12,@RR14
     2EA  2       RET    TRUE

End of Listing
