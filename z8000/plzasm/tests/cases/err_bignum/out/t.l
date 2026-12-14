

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
0000 1404  0000      16   ldl rr4,#4294967296
0004 0000  
0006 1404  4876      17   ldl rr4,#99999999999
000A E7FF  
000C 1404  2345      18   ldl rr4,#%123456789
0010 6789  
0012 2105  E240      19   ld r5,#123456
0016 9E08            20   ret
0018                 21 END tproc
                     22 END t

   0 errors
Assembly complete
