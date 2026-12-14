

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
                     13 GLOBAL
                     14 tproc PROCEDURE
                     15 ENTRY
0000                 16   $SECTION s00
0000 8D07            17   nop
                     18   $SECTION s01
0000 8D07            19   nop
                     20   $SECTION s02
0000 8D07            21   nop
                     22   $SECTION s03
0000 8D07            23   nop
                     24   $SECTION s04
0000 8D07            25   nop
                     26   $SECTION s05
0000 8D07            27   nop
                     28   $SECTION s06
0000 8D07            29   nop
                     30   $SECTION s07
0000 8D07            31   nop
                     32   $SECTION s08
0000 8D07            33   nop
                     34   $SECTION s09
0000 8D07            35   nop
                     36   $SECTION s10
0000 8D07            37   nop
                     38   $SECTION s11
0000 8D07            39   nop
                     40   $SECTION s12
0000 8D07            41   nop
                     42   $SECTION s13
             **** ERROR  186
0002 8D07            43   nop
                     44   $SECTION s14
             **** ERROR  186
0004 8D07            45   nop
                     46   $SECTION s15
             **** ERROR  186
0006 8D07            47   nop
0008 9E08            48   ret
000A                 49 END tproc
                     50 END t

   3 errors
Assembly complete
