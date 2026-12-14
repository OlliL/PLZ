

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
0000                  2 $CODE
                $LISTON $TTY
0000 8D07         nop
                $ABS %100
0100 8D07         nop
             **** ERROR    8
                $REL
0002            $EVEN
0002 01           bval 1
0004            $EVEN
0004 8D07         nop
                $IF 1 $THEN
0006 8D07         nop
                $ELSE
                  halt
                $FI
                $DATA
                END t

   1 error 
Assembly complete
