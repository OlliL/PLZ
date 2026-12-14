

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 GLOBAL
0000                  5 tproc PROCEDURE
                      6 ENTRY
                      7 	IF rl5
0000 4A0D  0000       8 	CASE 0 THEN
0004 EE02  
0006 A930             9 	  inc r3,#1
0008 E814            10 	CASE 1000 2000 %FFFF THEN
000A 4A0D  03E8  
000E E606  
0010 4A0D  07D0  
0014 E603  
0016 4A0D  FFFF  
001A EE02  
001C 8D07            11 	  nop
001E E809            12 	CASE K K+1 THEN
0020 4A0D  0007  
0024 E603  
0026 4A0D  0008  
002A EE02  
002C 8D07            13 	  nop
002E E801            14 	ELSE
0030 AB30            15 	  dec r3
                     16 	FI
0032                 17 END tproc
                     18 END t

   0 errors
Assembly complete
