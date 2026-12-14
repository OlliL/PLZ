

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
0008 E837            10 	CASE 1 THEN
000A 5004  0001  
000E EE02  
0010 A931            11 	  inc r3,#2
0012 E832            12 	CASE 2 THEN
0014 5004  0002  
0018 EE02  
001A A932            13 	  inc r3,#3
001C E82D            14 	CASE 3 THEN
001E 5004  0003  
0022 EE02  
0024 A933            15 	  inc r3,#4
0026 E828            16 	CASE 4 THEN
0028 5004  0004  
002C EE02  
002E A934            17 	  inc r3,#5
0030 E823            18 	CASE 5 THEN
0032 5004  0005  
0036 EE02  
0038 A935            19 	  inc r3,#6
003A E81E            20 	CASE 6 THEN
003C 5004  0006  
0040 EE02  
0042 A936            21 	  inc r3,#7
0044 E819            22 	CASE 7 THEN
0046 5004  0007  
004A EE02  
004C A937            23 	  inc r3,#8
004E E814            24 	CASE 1000 2000 %FFFF THEN
0050 5004  03E8  
0054 E606  
0056 5004  07D0  
005A E603  
005C 5004  FFFF  
0060 EE02  
0062 8D07            25 	  nop
0064 E809            26 	CASE K K+1 THEN
0066 5004  0007  
006A E603  
006C 5004  0008  
0070 EE02  
0072 8D07            27 	  nop
0074 E801            28 	ELSE
0076 AB30            29 	  dec r3
                     30 	FI
0078                 31 END tproc
                     32 END t

   0 errors
Assembly complete
