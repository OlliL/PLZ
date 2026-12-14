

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
                     13   a1 ARRAY [4 WORD
001C                 14   a2 ARRAY [4 * WORD]
             **** ERROR   42
             **** ERROR   65
001C                 15   a3 ARRAY [* ARRAY [* BYTE]] := ['ab']
             **** ERROR   66
             **** ERROR   63
             **** ERROR   65
             **** ERROR   42
             **** ERROR  100
             **** ERROR   62
                     16   a4 RECORD [f ARRAY [* BYTE]] := ['ab']
                     17   a5 ARRAY [0 WORD]
                     18   a6 ARRAY [-1 WORD]
                     19   a7 ARRAY [ext WORD]
                     20   a8 ARRAY [4]
                     21   a9 RECORD [f WORD
                     22   a10 RECORD []
                     23   a11 ARRAY [* WORD]
                     24   a12 ARRAY [70000 WORD]
                     25   a13 ARRAY [2 2 2 2 2 2 2 2 2 BYTE]
                     26 GLOBAL
0000                 27 tproc PROCEDURE
                     28 ENTRY
                     29 
0000 9E08            30   ret
0002                 31 END tproc
                     32 END t

   8 errors
Assembly complete
