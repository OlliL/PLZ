

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 GLOBAL
0000                  5 tproc PROCEDURE
                      6 ENTRY
                      7 	IF rr4
0000 5004  0000       8 	CASE 0 THEN
0004 EE02  
0006 A930             9 	  inc r3,#1
0008 E819            10 	CASE 1 THEN
000A 5004  0001  
000E EE02  
0010 A931            11 	  inc r3,#2
0012 E814            12 	CASE 1000 2000 %FFFF THEN
0014 5004  03E8  
0018 E606  
001A 5004  07D0  
001E E603  
0020 5004  FFFF  
0024 EE02  
0026 8D07            13 	  nop
0028 E809            14 	CASE K K+1 THEN
002A 5004  0007  
002E E603  
0030 5004  0008  
0034 EE02  
0036 8D07            15 	  nop
0038 E801            16 	ELSE
003A AB30            17 	  dec r3
                     18 	FI
003C                 19 END tproc
                     20 END t

   0 errors
Assembly complete
