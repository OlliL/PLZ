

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
                     12   c000 := 0
                     13 GLOBAL
0002                 14   dA WORD
0004                 15   dB ARRAY [3 WORD]
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 back:
                     20   $IF 0 $THEN
                     21   nop
                     22   $ELSE
0000 A100            23   ld r0,r0
                     24   $FI
                     25   $IF 1 $THEN
0002 8D07            26   nop
                     27   $ELSE
                     28   ld r0,r0
                     29   $FI
                     30   $IF 5 $THEN
0004 8D07            31   nop
                     32   $ELSE
                     33   ld r0,r0
                     34   $FI
                     35   $IF -5 $THEN
             **** ERROR  183
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0006 8D07            36   nop
                     37   $ELSE
             **** ERROR  182
0008 A100            38   ld r0,r0
                     39   $FI
             **** ERROR  182
                     40   $IF %7F $THEN
000A 8D07            41   nop
                     42   $ELSE
                     43   ld r0,r0
                     44   $FI
                     45   $IF %FF $THEN
000C 8D07            46   nop
                     47   $ELSE
                     48   ld r0,r0
                     49   $FI
                     50   $IF %7FFF $THEN
000E 8D07            51   nop
                     52   $ELSE
                     53   ld r0,r0
                     54   $FI
                     55   $IF %FFFF $THEN
0010 8D07            56   nop
                     57   $ELSE
                     58   ld r0,r0
                     59   $FI
                     60   $IF %8000 $THEN
0012 8D07            61   nop
                     62   $ELSE
                     63   ld r0,r0
                     64   $FI
                     65   $IF %12345678 $THEN
0014 8D07            66   nop
                     67   $ELSE
                     68   ld r0,r0
                     69   $FI
                     70   $IF %FFFFFFFF $THEN
0016 8D07            71   nop
                     72   $ELSE
                     73   ld r0,r0
                     74   $FI
                     75   $IF 'A' $THEN
0018 8D07            76   nop
                     77   $ELSE
                     78   ld r0,r0
                     79   $FI
                     80   $IF 'AB' $THEN
001A 8D07            81   nop
                     82   $ELSE
                     83   ld r0,r0
                     84   $FI
                     85   $IF K $THEN
001C 8D07            86   nop
                     87   $ELSE
                     88   ld r0,r0
                     89   $FI
                     90   $IF KN $THEN
001E 8D07            91   nop
                     92   $ELSE
                     93   ld r0,r0
                     94   $FI
                     95   $IF SIZEOF REC $THEN
             **** ERROR  183
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0020 8D07            96   nop
                     97   $ELSE
             **** ERROR  182
0022 A100            98   ld r0,r0
                     99   $FI
             **** ERROR  182
                    100   $IF xdat $THEN
0024 8D07           101   nop
                    102   $ELSE
                    103   ld r0,r0
                    104   $FI
                    105   $IF other $THEN
0026 8D07           106   nop
                    107   $ELSE
                    108   ld r0,r0
                    109   $FI
                    110   $IF 33 $THEN
0028 8D07           111   nop
                    112   $ELSE
                    113   ld r0,r0
                    114   $FI
                    115   $IF 16 $THEN
002A 8D07           116   nop
                    117   $ELSE
                    118   ld r0,r0
                    119   $FI
                    120   $IF 32 $THEN
002C 8D07           121   nop
                    122   $ELSE
                    123   ld r0,r0
                    124   $FI
                    125   $IF dA $THEN
002E 8D07           126   nop
                    127   $ELSE
                    128   ld r0,r0
                    129   $FI
                    130   $IF dB $THEN
                    131   nop
                    132   $ELSE
0030 A100           133   ld r0,r0
                    134   $FI
                    135   $IF dZ $THEN
                    136   nop
                    137   $ELSE
0032 A100           138   ld r0,r0
                    139   $FI
                    140   $IF SIZEOF dB $THEN
             **** ERROR  183
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0034 8D07           141   nop
                    142   $ELSE
             **** ERROR  182
0036 A100           143   ld r0,r0
                    144   $FI
             **** ERROR  182
                    145   $IF 1 + 1 $THEN
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0038 8D07           146   nop
                    147   $ELSE
                    148   ld r0,r0
                    149   $FI
                    150   $IF c000 $THEN
                    151   nop
                    152   $ELSE
003A A100           153   ld r0,r0
                    154   $FI
                    155 fwd:
003C 9E08           156   ret
003E                157 END tproc
                    158 GLOBAL
000A                159   dZ WORD
                    160 END t

  21 errors
Assembly complete
