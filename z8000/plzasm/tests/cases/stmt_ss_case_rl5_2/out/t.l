

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4 K := 7
                      5 GLOBAL
0000                  6 tproc PROCEDURE
                      7 ENTRY
                      8 	IF rl5
0000 4A0D             9 	CASE 0 THEN
             **** ERROR   92
0002 EE04  
0004 A930            10 	  inc r3,#1
0006 E821            11 	CASE 1 THEN
0008 4A0D  
000A EE06  
             **** ERROR   92
000C A931            12 	  inc r3,#2
000E E81D            13 	CASE 1000 2000 %FFFF THEN
0010 4A0D  
0012 E60E  
0014 4A0D  
0016 E60C  
0018 4A0D  
001A EE0C  
             **** ERROR   92
001C 8D07            14 	  nop
001E E815            15 	CASE K K+1 THEN
0020 4A0D  0000  
0024 0007  
0026 E60E  
0028 4A0D  0000  
002C 0008  
002E EE0C  
0030 8D07            16 	  nop
0032 E80B            17 	ELSE
0034 AB30            18 	  dec r3
                     19 	FI
004A                 20 END tproc
                     21 END t

   3 errors
Assembly complete
