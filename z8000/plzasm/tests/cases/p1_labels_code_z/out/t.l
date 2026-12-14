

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
                     11 CONSTANT
                     12 GLOBAL
0002                 13   dA WORD
0004                 14   dB ARRAY [3 WORD]
                     15 GLOBAL
0000                 16 tproc PROCEDURE
                     17 ENTRY
                     18 back:
                     19   $IF fwd - back $THEN
                     20   nop
                     21   $ELSE
0000 A100            22   ld r0,r0
                     23   $FI
0002 2105  0030      24   ld r5,#fwd - back
                     25   $IF back - fwd $THEN
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0006 8D07            26   nop
                     27   $ELSE
                     28   ld r0,r0
                     29   $FI
0008 2105  FFD0      30   ld r5,#back - fwd
                     31   $IF dA - back $THEN
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
000C 8D07            32   nop
                     33   $ELSE
                     34   ld r0,r0
                     35   $FI
000E 2105  0002      36   ld r5,#dA - back
                     37   $IF fwd $THEN
                     38   nop
                     39   $ELSE
0012 A100            40   ld r0,r0
                     41   $FI
0014 2105  0030'     42   ld r5,#fwd
                     43   $IF back $THEN
0018 8D07            44   nop
                     45   $ELSE
                     46   ld r0,r0
                     47   $FI
001A 2105  0000'     48   ld r5,#back
                     49   $IF dB - dA $THEN
                     50   nop
                     51   $ELSE
001E A100            52   ld r0,r0
                     53   $FI
0020 2105  0002      54   ld r5,#dB - dA
                     55   $IF dZ - dA $THEN
                     56   nop
                     57   $ELSE
0024 A100            58   ld r0,r0
                     59   $FI
0026 2105  0008      60   ld r5,#dZ - dA
                     61   $IF xdat $THEN
002A 8D07            62   nop
                     63   $ELSE
                     64   ld r0,r0
                     65   $FI
002C 2105  0000*     66   ld r5,#xdat
                     67 fwd:
0030 9E08            68   ret
0032                 69 END tproc
                     70 GLOBAL
000A                 71   dZ WORD
                     72 END t

   6 errors
Assembly complete
