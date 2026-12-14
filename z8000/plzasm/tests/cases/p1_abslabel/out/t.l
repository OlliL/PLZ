

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 pp1 PROCEDURE
                      4 ENTRY
0000 5E08  1006       5   jpr l2
                      6 $ABS %1000
1000 8D07             7 l1: nop
             **** ERROR    8
1002 FFFF  FFFF       8   jpr l1
             **** ERROR   92
1006 8D07             9 l2: nop
                     10 $REL
0004 9E08            11   ret
0006                 12 END pp1
                     13 CONSTANT
                     14   c1 := l1
                     15   c2 := l2 - l1
                     16   c3 := l2 + 4
                     17 GLOBAL
0000                 18   da ARRAY [l2 - l1 BYTE]
0006 1006            19   db WORD := l2
                     20 $ABS %2000
2000                 21   dx WORD
                     22 $REL
                     23 CONSTANT
                     24   c4 := dx
                     25   c5 := dx - l1
                     26 GLOBAL
0006                 27 pp2 PROCEDURE
                     28 ENTRY
0006 1404  0000      29   ldl rr4,#c1
000A 1000  
000C 1404  0000      30   ldl rr4,#c2
0010 0006  
0012 1404  0000      31   ldl rr4,#c3
0016 100A  
0018 1404  0000      32   ldl rr4,#c4
001C 2000  
001E 1404  0000      33   ldl rr4,#c5
0022 1000  
0024 2105  0006      34   ld r5,#SIZEOF da
0028 9E08            35   ret
002A                 36 END pp2
                     37 END t

   2 errors
Assembly complete
