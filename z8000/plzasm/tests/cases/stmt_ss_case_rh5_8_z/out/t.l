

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
0006 E845            11 	CASE 1 THEN
0008 4A05  
000A EE06  
             **** ERROR   92
000C A931            12 	  inc r3,#2
000E E841            13 	CASE 2 THEN
0010 4A05  
0012 EE08  
             **** ERROR   92
0014 A932            14 	  inc r3,#3
0016 E83D            15 	CASE 3 THEN
0018 4A05  
001A EE0A  
             **** ERROR   92
001C A933            16 	  inc r3,#4
001E E839            17 	CASE 4 THEN
0020 4A05  
0022 EE0C  
             **** ERROR   92
0024 A934            18 	  inc r3,#5
0026 E835            19 	CASE 5 THEN
0028 4A05  
002A EE0E  
             **** ERROR   92
002C A935            20 	  inc r3,#6
002E E831            21 	CASE 6 THEN
0030 4A05  
0032 EE10  
             **** ERROR   92
0034 A936            22 	  inc r3,#7
0036 E82D            23 	CASE 7 THEN
0038 4A05  
003A EE12  
             **** ERROR   92
003C A937            24 	  inc r3,#8
003E E829            25 	CASE 1000 2000 %FFFF THEN
0040 4A05  
0042 E61A  
0044 4A05  
0046 E618  
0048 4A05  
004A EE18  
             **** ERROR   92
004C 8D07            26 	  nop
004E E821            27 	CASE K K+1 THEN
0050 4A05  0000  
0054 0007  
0056 E61A  
0058 4A05  0000  
005C 0008  
005E EE18  
0060 8D07            28 	  nop
0062 E817            29 	ELSE
0064 AB30            30 	  dec r3
                     31 	FI
0092                 32 END tproc
                     33 END t

   9 errors
Assembly complete
