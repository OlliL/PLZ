

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 EXTERNAL
                      5 ext WORD
                      6 GLOBAL
                      7 tproc PROCEDURE
                      8 ENTRY
                      9 	$LISTOFF
                     12 	$LISTON
0004 8D07            13 	nop
0006 8D07            15 	nop
                     16 	$TTY
             **** ERROR  255/0000
0008 8D07            17 	nop
                     18 	$BEX
             **** ERROR  255/0000
000A 8D07            19 	nop
000C                 20 END tproc
                     21 END t

   2 errors
Assembly complete
