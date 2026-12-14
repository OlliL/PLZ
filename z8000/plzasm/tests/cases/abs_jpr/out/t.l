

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
                     13 $ABS %2000
2000                 14   ab ARRAY [4 WORD]
                     15 $REL
                     16 $SECTION sd
0000                 17   sv ARRAY [3 REC]
                     18 GLOBAL
000C                 19 tproc PROCEDURE
                     20 ENTRY
000C E802            21   jpr fw1
000E 2105  0001      22   ld r5,#1
0012 8D07            23   fw1: nop
                     24   $ABS %1000
1000 E802            25   jpr fw2
             **** ERROR    8
1002 2105  0002      26   ld r5,#2
1006 6105  0006'     27   fw2: ld r5,arr[2]
100A 6105  0012'     28   ld r5,rec.w
100E 6105  2002      29   ld r5,ab[1]
1012 6105  2002      30   ld r5,ab.w
1016 2105  2002      31   ld r5,#ab[1]
101A 7605  0012'     32   lda r5,rec.w
101E 5E08  0012'     33   jpr fw1
                     34   $REL
0014 E802            35   jpr fw3
0016 6105  2006      36   ld r5,ab[3]
001A 8D07            37   fw3: nop
001C 6105  0006'     38   ld r5,sv[1].w
0020 2105  0008'     39   ld r5,#sv[2].a
0024 7605  0004'     40   lda r5,sv[1]
0028 9E08            41   ret
002A                 42 END tproc
                     43 END t

   1 error 
Assembly complete
