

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
0000                 14 tproc PROCEDURE
                     15 ENTRY
0000 2105  0007      16   ld r5,#(3+4
             **** ERROR   40
0004 6135  0002'     17   ld r5,arr(r3
             **** ERROR   40
0008 2105  0001      18   ld r5,#((1)
             **** ERROR   40
000C FFFF  FFFF      19   ld r5,#)
             **** ERROR   91
             **** ERROR   91
0010 6105  0002'     20   ld r5,arr[1
             **** ERROR  114
                     21   ld r5,arr[
             **** ERROR   91
0014 2105  0002'     22   ld r5,#arr[]
             **** ERROR  114
0018 6105  FE90'     23   ld r5,rec.
             **** ERROR  102
001C 6105  FE90'     24   ld r5,rec.zz
             **** ERROR  102
             **** ERROR   91
0020 6105  0000'     25   ld r5,wv[1]
             **** ERROR  103
             **** ERROR   91
0024 6105  0002'     26   ld r5,arr[1 2]
             **** ERROR  114
             **** ERROR   91
0028 6105  000D'     27   ld r5,arr2[1]
             **** ERROR  114
002C 6105  000D'     28   ld r5,arr2[1 2 3]
             **** ERROR  114
             **** ERROR   91
0030 6105  0010'     29   ld r5,rec[1]
             **** ERROR  103
             **** ERROR   91
0034 6105  0002'     30   ld r5,arr.a
0038 9E08            31   ret
003A                 32 END tproc
                     33 END t

  20 errors
Assembly complete
