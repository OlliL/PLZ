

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
0000 6105  0000*     16   ld r5,ext[1]
             **** ERROR  103
             **** ERROR   91
0004 6105  0000*     17   ld r5,ext.a
0008 2105  0000      18   ld r5,#SIZEOF ext
             **** ERROR  101
000C 5E08  0000'     19   jp wv
0010 5F00  0002'     20   call arr
0014 E8F6            21   jr ext
             **** ERROR   94
0016 F38A            22   djnz r3,ext
             **** ERROR   94
0018 D00D            23   calr wv
             **** ERROR   94
001A 3105  FFE5      24   ldr r5,ext
             **** ERROR   94
001E 5F00  0000'     25   callr wv
0022 9E08            26   ret
0024                 27 END tproc
                     28 END t

   7 errors
Assembly complete
