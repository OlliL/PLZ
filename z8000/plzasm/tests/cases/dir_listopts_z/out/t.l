

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4 TYPE
                      5   REC RECORD [a b BYTE w WORD]
                      6 EXTERNAL
                      7   ext WORD
                      8 GLOBAL
0000                  9   wv WORD
0002                 10   arr ARRAY [4 WORD]
000A                 11   arr2 ARRAY [2 3 BYTE]
0010                 12   rec REC
0014 0001  0002      13   ia ARRAY [6 WORD] := [1 2 3 4 5 6]
0018 0003  0004  
001C 0005  0006  
                     14 GLOBAL
                     15 tproc PROCEDURE
                     16 ENTRY
0000              $LISTON $TTY
0000 2105         ld r5,#1
0002 0001  
0004 1404         ldl rr4,#%12345678
0006 1234  
0008 5678  
000A 4D05         ld r99,#1
             **** ERROR   50
000C 0000  
000E 0001  
0010 1234         lval %12345678
0012 5678  
0014 FFFF  
0016 FFFF  
0014 01           bval 1
0016 0002         wval 2
0018 8D07         nop
                     25   $LISTOFF $TTY
001A 2105  0001      26   ld r5,#1
001E 1404  1234      27   ldl rr4,#%12345678
0022 5678  
0024 4D05  0000      28   ld r99,#1
             **** ERROR   50
0028 0001  
002A 1234  5678      29   lval %12345678
002E FFFF  FFFF  
002E 01              30   bval 1
0030 0002            31   wval 2
0032 8D07            32   nop
                     33   $LISTON $BEX
0034 2105  0001      34   ld r5,#1
0038 1404  1234      35   ldl rr4,#%12345678
003C 5678  
003E 4D05  0000      36   ld r99,#1
             **** ERROR   50
0042 0001  
0044 1234  5678      37   lval %12345678
0048 FFFF  FFFF  
0048 01              38   bval 1
004A 0002            39   wval 2
004C 8D07            40   nop
                     41   $LISTOFF $BEX
004E 2105  0001      42   ld r5,#1
0052 1404  1234      43   ldl rr4,#%12345678
0058 4D05  0000      44   ld r99,#1
             **** ERROR   50
005E 1234  5678      45   lval %12345678
0062 01              46   bval 1
0064 0002            47   wval 2
0066 8D07            48   nop
                  $LISTON $TTY $BEX
0068 2105         ld r5,#1
006A 0001  
006C 1404         ldl rr4,#%12345678
006E 1234  
0070 5678  
0072 4D05         ld r99,#1
             **** ERROR   50
0074 0000  
0076 0001  
0078 1234         lval %12345678
007A 5678  
007C FFFF  
007E FFFF  
007C 01           bval 1
007E 0002         wval 2
0080 8D07         nop
                     57   $LISTOFF $BEX $TTY
0082 2105  0001      58   ld r5,#1
0086 1404  1234      59   ldl rr4,#%12345678
008C 4D05  0000      60   ld r99,#1
             **** ERROR   50
0092 1234  5678      61   lval %12345678
0096 01              62   bval 1
0098 0002            63   wval 2
009A 8D07            64   nop
                     65   $LISTON
009C 2105  0001      66   ld r5,#1
00A0 1404  1234      67   ldl rr4,#%12345678
00A6 4D05  0000      68   ld r99,#1
             **** ERROR   50
00AC 1234  5678      69   lval %12345678
00B0 01              70   bval 1
00B2 0002            71   wval 2
00B4 8D07            72   nop
                     73   $LISTOFF
00B6 2105  0001      74   ld r5,#1
00BA 1404  1234      75   ldl rr4,#%12345678
00C0 4D05  0000      76   ld r99,#1
             **** ERROR   50
00C6 1234  5678      77   lval %12345678
00CA 01              78   bval 1
00CC 0002            79   wval 2
00CE 8D07            80   nop
                  $LISTON $TTY $TTY
00D0 2105         ld r5,#1
00D4 1404         ldl rr4,#%12345678
00DA 4D05         ld r99,#1
             **** ERROR   50
00E0 1234         lval %12345678
00E4 01           bval 1
00E6 0002         wval 2
00E8 8D07         nop
                  $LISTON 5
             **** ERROR  185
             **** ERROR   91
00EA 2105         ld r5,#1
00EE 1404         ldl rr4,#%12345678
00F4 4D05         ld r99,#1
             **** ERROR   50
00FA 1234         lval %12345678
00FE 01           bval 1
0100 0002         wval 2
0102 8D07         nop
  97   $LISTOFF $PAGE
             **** ERROR  185
0104 2105         ld r5,#1
0108 1404         ldl rr4,#%12345678
010E 4D05         ld r99,#1
             **** ERROR   50
0114 1234         lval %12345678
0118 01           bval 1
011A 0002         wval 2
011C 8D07         nop
                  $TTY
             **** ERROR  255/0000
011E 2105         ld r5,#1
0122 1404         ldl rr4,#%12345678
0128 4D05         ld r99,#1
             **** ERROR   50
012E 1234         lval %12345678
0132 01           bval 1
0134 0002         wval 2
0136 8D07         nop
                  $BEX
             **** ERROR  255/0000
0138 2105         ld r5,#1
013C 1404         ldl rr4,#%12345678
0142 4D05         ld r99,#1
             **** ERROR   50
0148 1234         lval %12345678
014C 01           bval 1
014E 0002         wval 2
0150 8D07         nop
0152 9E08         ret
0154            END tproc
                END t

  18 errors
Assembly complete
