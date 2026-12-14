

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
0000 FFFF  FFFF      16   ld r5,#
             **** ERROR   91
0004 FFFF  FFFF      17   ld r5,
             **** ERROR   91
0008 FFFF  FFFF      18   ld r5
             **** ERROR   91
000C FFFF  FFFF      19   ld r5,@
             **** ERROR   92
             **** ERROR   91
0010 2105            20   ld r5,@r0
             **** ERROR   92
0012 FFFF  FFFF      21   ld ,r5
             **** ERROR   91
0016 A165            22   ld r5,r6,r7
             **** ERROR   91
0018 2105  0001      23   ld r5,#1,
001C FFFF  FFFF      24   ld r5,(r3)
             **** ERROR   91
0020 6105  0002'     25   ld r5,arr(r0)
             **** ERROR   92
0024 3135  0002      26   ld r5,r3(#2)
0028 7135  0400      27   ld r5,r3(r4)
002C 6105  0000      28   ld r5,rr3
             **** ERROR   50
0030 5D04  0000      29   ldl rr3,rr4
             **** ERROR   50
0034 6F05  0000      30   ld r16,r5
             **** ERROR   50
0038 2105  0007      31   ld r5,#K K
             **** ERROR   91
003C 9E08            32   ret
003E                 33 END tproc
                     34 END t

  14 errors
Assembly complete
