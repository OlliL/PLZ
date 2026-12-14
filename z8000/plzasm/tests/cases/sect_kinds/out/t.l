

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
                     13 $SECTION gd_p
0000 0003            14   gv WORD := 3
                     15 $SECTION gb_b
0000                 16   gb WORD
                     17 GLOBAL
                     18 tproc PROCEDURE
                     19 ENTRY
0000                 20   $SECTION sx_p
0000 2105  0001      21   ld r5,#1
0004 0002            22   wval 2
                     23   $SECTION sy_P
0000 2105  0001      24   ld r5,#1
0004 0002            25   wval 2
                     26   $SECTION sz_b
0000 2105  0001      27   ld r5,#1
             **** ERROR   84
0004 0002            28   wval 2
             **** ERROR   84
                     29   $SECTION sw_B
0000 2105  0001      30   ld r5,#1
             **** ERROR   84
0004 0002            31   wval 2
             **** ERROR   84
                     32   $SECTION s_x
0000 2105  0001      33   ld r5,#1
0004 0002            34   wval 2
                     35   $SECTION _p
0000 2105  0001      36   ld r5,#1
0004 0002            37   wval 2
                     38   $SECTION _b
0000 2105  0001      39   ld r5,#1
             **** ERROR   84
0004 0002            40   wval 2
             **** ERROR   84
                     41   $SECTION p_
0000 2105  0001      42   ld r5,#1
0004 0002            43   wval 2
                     44   $SECTION sp
0000 2105  0001      45   ld r5,#1
0004 0002            46   wval 2
                     47   $SECTION sec_pp
0000 2105  0001      48   ld r5,#1
0004 0002            49   wval 2
                     50   $SECTION long_section_name_p
0000 2105  0001      51   ld r5,#1
0004 0002            52   wval 2
0006 9E08            53   ret
0008                 54 END tproc
                     55 END t

   6 errors
Assembly complete
