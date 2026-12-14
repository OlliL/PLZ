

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
0000 2105  0017      16   ld r5,#%(17)10
             **** ERROR   10
0004 2105  0002      17   ld r5,#%(2)102
             **** ERROR   91
0008 2105  0000      18   ld r5,#%(1)0
000C 2105  00FF      19   ld r5,#%(0)0
             **** ERROR   13
             **** ERROR   91
0010 2105  0159      20   ld r5,#%(16)FF
             **** ERROR   10
0014 2105  01FF      21   ld r5,#%(8)777
0018 2105  00FF      22   ld r5,#%(36)Z
             **** ERROR   10
             **** ERROR   13
             **** ERROR   91
001C 2105  0001      23   ld r5,#%()1
             **** ERROR   13
             **** ERROR   10
0020 2105  00FF      24   ld r5,#%(2
             **** ERROR   40
             **** ERROR   13
0024 2105  00FF  
             **** ERROR   13
             **** ERROR   91
0028 9E08            25   ld r5,#%G
002A                 26   ret
                     27 END tproc

  14 errors
Assembly complete
