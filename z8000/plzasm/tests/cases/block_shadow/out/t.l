

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   kc := 5
                      4 GLOBAL
0000                  5   gw WORD
0002                  6   ga ARRAY [2 WORD]
0000                  7 q1 PROCEDURE
                      8 ENTRY
0000 9E08             9   ret
0002                 10 END q1
                     11 pp1 PROCEDURE
                     12 LOCAL
0006                 13   gw BYTE
0008                 14   q1 WORD
000A                 15   ga LONG
000E                 16   kc WORD
             **** ERROR   99
0010                 17   pp1 WORD
0002                 18 ENTRY
0002 6105  0006'     19   ld r5,gw
0006 6105  0008'     20   ld r5,q1
000A 5404  000A'     21   ldl rr4,ga
000E 6105  0005      22   ld r5,kc
0012 9E08            23   ret
0014                 24 END pp1
0014                 25 pp2 PROCEDURE
                     26 ENTRY
0014 6105  0006'     27   ld r5,gw
0018 5F00  0008'     28   call q1
001C 9E08            29   ret
001E                 30 END pp2
                     31 END t

   1 error 
Assembly complete
