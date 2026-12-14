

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
                     13 CONSTANT
                     14   c9 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))
                     15 GLOBAL
0014                 16   a9 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))) WORD]
                     17 CONSTANT
                     18   c10 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))))
             **** ERROR  236
             **** ERROR  112
                     19 GLOBAL
0028                 20   a10 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))) WORD]
             **** ERROR  236
             **** ERROR   65
                     21 CONSTANT
                     22   c11 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))))
             **** ERROR  236
             **** ERROR  112
                     23 GLOBAL
0028                 24   a11 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))))) WORD]
             **** ERROR  236
             **** ERROR   65
                     25 GLOBAL
0000                 26 tproc PROCEDURE
                     27 ENTRY
                     28 
0000 9E08            29   ret
0002                 30 END tproc
                     31 END t

   8 errors
Assembly complete
