

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                $LISTON $TTY
                t MODULE
                CONSTANT
                  K := 7
                TYPE
                  REC RECORD [a b BYTE w WORD]
                EXTERNAL
                  ext WORD
                GLOBAL
                $LISTON $BEX
0000 0007         wv WORD := 7
0002              arr ARRAY [4 WORD]
000A              arr2 ARRAY [2 3 BYTE]
0010              rec REC
                GLOBAL
0000            tproc PROCEDURE
                ENTRY
0000 8D07         nop
0002 9E08         ret
0004            END tproc
                END t

   0 errors
Assembly complete
