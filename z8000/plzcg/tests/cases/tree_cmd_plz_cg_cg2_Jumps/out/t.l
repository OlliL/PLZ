U8000 PLZ Code Generator 2.3
Symbolic Listing of file t.out
Generated on Thu Jan  1 00:00:00 1970


Procedure 0

       0  2       PUSH   @R15,R14
       2  2       LD     R14,R15
       4  2       DEC    R15,#12
       6  2       PUSH   @R15,R7
       8  2       DEC    R15,#2
       A  4       LDB    RH7,L:65523(R14)
       E  4       SUBB   RH7,#36
      12  4       STB    L:65523(R14),RH7
      16  2       LDB    RL6,RH7
      18  2       XORB   RH6,RH6
      1A  4       LDB    RL7,G:48(R6)
      1E  4       STB    L:65521(R14),RL7
      22  4       LDB    RL2,L:65521(R14)
      26  2       LD     R15,R14
      28  2       POP    R14,@R15
      2A  2       RET    TRUE

End of Listing
