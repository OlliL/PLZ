

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 GLOBAL
0000                  5 tproc PROCEDURE
                      6 ENTRY
                      7 	IF @r5
             **** ERROR   90
                      8 	CASE 0 THEN
             **** ERROR   91
0000 A930             9 	  inc r3,#1
                     10 	CASE 1 THEN
             **** ERROR   91
0002 A931            11 	  inc r3,#2
                     12 	CASE 2 THEN
             **** ERROR   91
0004 A932            13 	  inc r3,#3
                     14 	CASE 3 THEN
             **** ERROR   91
0006 A933            15 	  inc r3,#4
                     16 	CASE 4 THEN
             **** ERROR   91
0008 A934            17 	  inc r3,#5
                     18 	CASE 5 THEN
             **** ERROR   91
000A A935            19 	  inc r3,#6
                     20 	CASE 6 THEN
             **** ERROR   91
000C A936            21 	  inc r3,#7
                     22 	CASE 7 THEN
             **** ERROR   91
000E A937            23 	  inc r3,#8
                     24 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0010 8D07            25 	  nop
                     26 	CASE K K+1 THEN
             **** ERROR   91
0012 8D07            27 	  nop
                     28 	ELSE
             **** ERROR   91
0014 AB30            29 	  dec r3
                     30 	FI
             **** ERROR   91
0016                 31 END tproc
                     32 END t

  13 errors
Assembly complete
