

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
0014 61  62  63      13   s1 ARRAY [3 BYTE] := 'abcdef'
             **** ERROR   81
0017 64  65  66  
001A 6162  ...       14   s2 ARRAY [3 WORD] := 'ab'
0020 6263            15   s3 WORD := 'abc'
0022 62              16   s4 BYTE := 'ab'
             **** ERROR  120
0024 62  62  6162    17   s5 ARRAY [2 REC] := 'ab'
             **** ERROR  120
0028 62  62  6162  
             **** ERROR  120
002C 0000  6162      18   s6 LONG := 'abcde'
0030 FFFF  FFFF  
             **** ERROR   62
                     19 GLOBAL
0000                 20 tproc PROCEDURE
                     21 ENTRY
                     22 
0000 9E08            23   ret
0002                 24 END tproc
                     25 END t

   5 errors
Assembly complete
