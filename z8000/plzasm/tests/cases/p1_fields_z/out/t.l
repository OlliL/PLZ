

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 TYPE
                      3   TRR RECORD [fa BYTE fb WORD fc LONG fd ARRAY [3 WORD] fe BYTE]
                      4   TRN RECORD [na BYTE nb TRR nc WORD]
             **** ERROR   42
             **** ERROR   62
                      5 GLOBAL
0000                  6   rv TRR
0010                  7   rn TRN
                      8 CONSTANT
                      9   c1 := fb
                     10   c2 := fc + 1
                     11   c3 := fc - fb
                     12   c4 := fe * 2
                     13   c5 := nc - nb
             **** ERROR   62
                     14   c6 := fd + SIZEOF TRR
                     15 GLOBAL
0022                 16   af ARRAY [fc BYTE]
0026                 17   ag ARRAY [fe - fa WORD]
                     18 pp1 PROCEDURE
                     19 LOCAL
0042                 20   lr RECORD [ga BYTE gb LONG gc WORD]
0000                 21 ENTRY
0000 1404  0000      22   ldl rr4,#c1
0004 0002  
0006 1404  0000      23   ldl rr4,#c2
000A 0005  
000C 1404  0000      24   ldl rr4,#c3
0010 0002  
0012 1404  0000      25   ldl rr4,#c4
0016 001C  
0018 FFFF  FFFF      26   ldl rr4,#c5
             **** ERROR   91
             **** ERROR   91
001C 1404  0000      27   ldl rr4,#c6
             **** ERROR   50
0020 0000  FFFF  
0024 FFFF  
0026 2105  0004      28   ld r5,#fc
002A 2105  0002      29   ld r5,#gb
002E 2105  0006      30   ld r5,#gc - ga
0032 6135  0002      31   ld r5,fb(r3)
0036 6135  0000'     32   ld r5,rv(r3)
003A 6105  000A'     33   ld r5,rv.fd[1]
003E 2105  0000      34   ld r5,#SIZEOF fc
             **** ERROR  101
0042 2105  0004      35   ld r5,#SIZEOF af
0046 2105  001C      36   ld r5,#SIZEOF ag
004A 6105  0048'     37   ld r5,lr.gc
004E 6105  0016'     38   ld r5,rn.nb.fc
                     39   $IF fb $THEN
0052 8D07            40   nop
                     41   $FI
                     42   $IF fa $THEN
0054 8D07            43   nop
                     44   $ELSE
                     45   halt
                     46   $FI
0056 9E08            47   ret
0054                 48 END pp1
                     49 END t

   7 errors
Assembly complete
