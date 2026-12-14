

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 EXTERNAL
                      5 ext WORD
                      6 GLOBAL
0000                  7 tproc PROCEDURE
                      8 ENTRY
0000 01               9 	bval 1
0001 FF              10 	bval %FF
0002 FF              11 	bval -1
0003 00              12 	bval 256
             **** ERROR  120
0004 0001            13 	wval 1
0006 FFFF            14 	wval %FFFF
0008 FFFF            15 	wval -1
000A 0000            16 	wval %10000
000C 0000  0001      17 	lval 1
0010 FFFF  FFFF  
0010 FFFF  FFFF      18 	lval %FFFFFFFF
0014 FFFF  FFFF      19 	lval -1
0018 07              20 	bval K
001A 0000*           21 	wval ext
001C 0000  0002      22 	lval ext
0020 0027'           23 	wval fwd
0022 0000  0027'     24 	lval fwd
0026 00              25 	bval fwd
             **** ERROR   93
                     26 	fwd:
0027                 27 END tproc
                     28 END t

   2 errors
Assembly complete
