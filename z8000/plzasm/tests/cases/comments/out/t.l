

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
                     16   ! a comment !
0000 2105  0001      17   ld r5,#1 ! after !
0004 2105  0002      18   ld ! between ! r5,#2
0008 2105  0003      19   ld r5,! in ! #3
                     20   ! over
                     21   lines !
000C 2105  0021      22   ld r5,#'!' ! a string with ! !
                     23   ld r5,#4 // to the end
                     24   // alone
                     25   ld r5,#5 / 2 // with a division
                     26   !!
                     27   ! ! nop
                     28   ld r5,#6 !! nop
                     29   ld r5,#7 ! // ! nop
0010 2105  0008      30   ld r5,#8 // ! nop
0014 9E08            31   ret
0016                 32 END tproc
                     33 END t

   0 errors
Assembly complete
