

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4   KN := -3
                      5 TYPE
                      6   REC RECORD [a b BYTE w WORD l LONG]
                      7 EXTERNAL
                      8   xdat WORD
                      9 GLOBAL
0000                 10   other WORD
                     11 GLOBAL
0000                 12 tproc PROCEDURE
                     13 ENTRY
                     14 back:
0000 2105  0000      15   ld r5,#(fwd SHR 1)
             **** ERROR  110
0004 2105  0000      16   ld r5,#(fwd SHR 5)
             **** ERROR  110
0008 2105  0000      17   ld r5,#(fwd2 SHR 1)
             **** ERROR  110
000C 2105  0000      18   ld r5,#(fwd2 SHR 5)
             **** ERROR  110
0010 2105  0000      19   ld r5,#((fwd + 2) SHR 1)
             **** ERROR  110
0014 2105  0000      20   ld r5,#((fwd + 2) SHR 5)
             **** ERROR  110
0018 2105  0000      21   ld r5,#((2 + fwd2) SHR 1)
             **** ERROR  110
001C 2105  0000      22   ld r5,#((2 + fwd2) SHR 5)
             **** ERROR  110
0020 2105  0000      23   ld r5,#((fwd - 2) SHR 1)
             **** ERROR  110
0024 2105  0000      24   ld r5,#((fwd - 2) SHR 5)
             **** ERROR  110
0028 2105  0001      25   ld r5,#((fwd - fwd2) SHR 1)
002C 2105  0000      26   ld r5,#((fwd - fwd2) SHR 5)
0030 2105  0000      27   ld r5,#((fwd2 + 2 - fwd) SHR 1)
0034 2105  0000      28   ld r5,#((fwd2 + 2 - fwd) SHR 5)
0038 2105  0001      29   ld r5,#(3 SHR 1)
003C 2105  0000      30   ld r5,#(3 SHR 5)
0040 2105  0000      31   ld r5,#(xdat SHR 1)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(xdat SHR 5)
             **** ERROR  110
0048 2105  0000      33   ld r5,#((xdat + 1) SHR 1)
             **** ERROR  110
004C 2105  0000      34   ld r5,#((xdat + 1) SHR 5)
             **** ERROR  110
0050 2105  0000      35   ld r5,#(back SHR 1)
             **** ERROR  110
0054 2105  0000      36   ld r5,#(back SHR 5)
             **** ERROR  110
0058 2105  0000      37   ld r5,#((back + 2) SHR 1)
             **** ERROR  110
005C 2105  0000      38   ld r5,#((back + 2) SHR 5)
             **** ERROR  110
0060 8D07            39   fwd2: nop
                     40 fwd:
0062 9E08            41   ret
0064                 42 END tproc
                     43 END t

  18 errors
Assembly complete
