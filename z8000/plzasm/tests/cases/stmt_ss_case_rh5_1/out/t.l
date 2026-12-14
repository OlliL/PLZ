

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4 K := 7
                      5 GLOBAL
0000                  6 tproc PROCEDURE
                      7 ENTRY
                      8 	IF rh5
0000 4A05             9 	CASE 0 THEN
             **** ERROR   92
0002 EE04  
0004 A930            10 	  inc r3,#1
0006 E81B            11 	CASE 1000 2000 %FFFF THEN
0008 4A05  
000A E60C  
000C 4A05  
000E E60A  
0010 4A05  
0012 EE0A  
             **** ERROR   92
0014 8D07            12 	  nop
0016 E813            13 	CASE K K+1 THEN
0018 4A05  0000  
001C 0007  
001E E60C  
0020 4A05  0000  
0024 0008  
0026 EE0A  
0028 8D07            14 	  nop
002A E809            15 	ELSE
002C AB30            16 	  dec r3
                     17 	FI
003E                 18 END tproc
                     19 END t

   2 errors
Assembly complete
