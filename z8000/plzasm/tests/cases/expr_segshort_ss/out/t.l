

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 2105  8000'     16   ld r5,#|SEG back|
0004 2105  0000'     17   ld r5,#|OFFSET back|
0008 2105  00' 00'   18   ld r5,#|back|
000C FF              19   ldb rl5,#|SEG back|
             **** ERROR   93
000D 00CD  FF        20   ldb rl5,#|OFFSET back|
             **** ERROR   93
0010 2105  0000'     21   ld r5,#OFFSET back
0014 FF              22   ldb rl5,#OFFSET back
             **** ERROR   93
0015 0014  FFFF      23   ldl rr4,#|back|
             **** ERROR   92
0019 FFFF  FFFF  
001D FFFF  
001F 0061  00' 00'   24   ld r5,|back|(r3)
0020 0000'           25   wval OFFSET back
0022 FF              26   bval SEG back
             **** ERROR   93
0024 0021  8000'     27   ld r5,#|SEG fwd|
             **** ERROR  255/0000
0028 2105  00FB'     28   ld r5,#|OFFSET fwd|
002C 2105  00' FB'   29   ld r5,#|fwd|
0030 FF              30   ldb rl5,#|SEG fwd|
             **** ERROR   93
0031 00CD  FF        31   ldb rl5,#|OFFSET fwd|
             **** ERROR   93
0034 2105  00FB'     32   ld r5,#OFFSET fwd
0038 FF              33   ldb rl5,#OFFSET fwd
             **** ERROR   93
0039 0014  FFFF      34   ldl rr4,#|fwd|
             **** ERROR   92
003D FFFF  FFFF  
0041 FFFF  
0043 0061  00' FB'   35   ld r5,|fwd|(r3)
0044 00FB'           36   wval OFFSET fwd
0046 FF              37   bval SEG fwd
             **** ERROR   93
0048 0021  0000*     38   ld r5,#|SEG xdat|
             **** ERROR  255/0000
004C 2105  0000*     39   ld r5,#|OFFSET xdat|
0050 2105  0000*     40   ld r5,#|xdat|
0054 FF              41   ldb rl5,#|SEG xdat|
             **** ERROR   93
0055 00CD  FF        42   ldb rl5,#|OFFSET xdat|
             **** ERROR   93
0058 2105  0000*     43   ld r5,#OFFSET xdat
005C FF              44   ldb rl5,#OFFSET xdat
             **** ERROR   93
005D 0014  FFFF      45   ldl rr4,#|xdat|
             **** ERROR   92
0061 FFFF  FFFF  
0065 FFFF  
0067 0061  0000*     46   ld r5,|xdat|(r3)
0068 0000*           47   wval OFFSET xdat
006A FF              48   bval SEG xdat
             **** ERROR   93
006C 0021  8100'     49   ld r5,#|SEG other|
             **** ERROR  255/0000
0070 2105  0000'     50   ld r5,#|OFFSET other|
0074 2105  01' 00'   51   ld r5,#|other|
0078 FF              52   ldb rl5,#|SEG other|
             **** ERROR   93
0079 00CD  FF        53   ldb rl5,#|OFFSET other|
             **** ERROR   93
007C 2105  0000'     54   ld r5,#OFFSET other
0080 FF              55   ldb rl5,#OFFSET other
             **** ERROR   93
0081 0014  FFFF      56   ldl rr4,#|other|
             **** ERROR   92
0085 FFFF  FFFF  
0089 FFFF  
008B 0061  01' 00'   57   ld r5,|other|(r3)
008C 0000'           58   wval OFFSET other
008E FF              59   bval SEG other
             **** ERROR   93
0090 0021            60   ld r5,#|SEG (fwd - back)|
             **** ERROR  255/0000
             **** ERROR   92
0092 2105            61   ld r5,#|OFFSET (fwd - back)|
             **** ERROR   92
0094 2105  00FB      62   ld r5,#|(fwd - back)|
0098 CDFB            63   ldb rl5,#|SEG (fwd - back)|
009A CDFB            64   ldb rl5,#|OFFSET (fwd - back)|
009C 2105            65   ld r5,#OFFSET (fwd - back)
             **** ERROR   92
009E CDFB            66   ldb rl5,#OFFSET (fwd - back)
00A0 1404  0000      67   ldl rr4,#|(fwd - back)|
00A4 00FB  
00A6 6135  0000      68   ld r5,|(fwd - back)|(r3)
00AA 00FB  
00B0                 69   wval OFFSET (fwd - back)
             **** ERROR   92
00B2 00              70   bval SEG (fwd - back)
00B4 2105            71   ld r5,#|SEG 5|
             **** ERROR   92
00B6 2105            72   ld r5,#|OFFSET 5|
             **** ERROR   92
00B8 2105            73   ld r5,#|5|
00BA CD05            74   ldb rl5,#|SEG 5|
00BC CD05            75   ldb rl5,#|OFFSET 5|
00BE 2105            76   ld r5,#OFFSET 5
             **** ERROR   92
00C0 CD05            77   ldb rl5,#OFFSET 5
00C2 1404  FFFF      78   ldl rr4,#|5|
             **** ERROR   92
00C6 FFFF  FFFF  
00CA FFFF  
00CC 6135            79   ld r5,|5|(r3)
00D4                 80   wval OFFSET 5
             **** ERROR   92
00D6 05              81   bval SEG 5
00D8 2105            82   ld r5,#|SEG %123456|
             **** ERROR   92
00DA 2105            83   ld r5,#|OFFSET %123456|
             **** ERROR   92
00DC 2105  FF  56    84   ld r5,#|%123456|
00E0 CD56            85   ldb rl5,#|SEG %123456|
             **** ERROR  120
00E2 CD56            86   ldb rl5,#|OFFSET %123456|
             **** ERROR  120
00E4 2105            87   ld r5,#OFFSET %123456
             **** ERROR   92
00E6 CD56            88   ldb rl5,#OFFSET %123456
             **** ERROR  120
00E8 1404  FFFF      89   ldl rr4,#|%123456|
             **** ERROR   92
00EC FFFF  FFFF  
00F0 FFFF  
00F2 6135  FF  56    90   ld r5,|%123456|(r3)
00F8                 91   wval OFFSET %123456
             **** ERROR   92
00FA 56              92   bval SEG %123456
             **** ERROR  120
                     93 fwd:
00FC 9E08            94   ret
00FE                 95 END tproc
                     96 END t

  42 errors
Assembly complete
