

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4 K := 7
                      5 GLOBAL
0000                  6 tproc PROCEDURE
                      7 ENTRY
                      8 	IF @r5
             **** ERROR   90
                      9 	CASE 0 THEN
             **** ERROR   91
0000 A930            10 	  inc r3,#1
                     11 	CASE 1 THEN
             **** ERROR   91
0002 A931            12 	  inc r3,#2
                     13 	CASE 2 THEN
             **** ERROR   91
0004 A932            14 	  inc r3,#3
                     15 	CASE 3 THEN
             **** ERROR   91
0006 A933            16 	  inc r3,#4
                     17 	CASE 4 THEN
             **** ERROR   91
0008 A934            18 	  inc r3,#5
                     19 	CASE 5 THEN
             **** ERROR   91
000A A935            20 	  inc r3,#6
                     21 	CASE 6 THEN
             **** ERROR   91
000C A936            22 	  inc r3,#7
                     23 	CASE 7 THEN
             **** ERROR   91
000E A937            24 	  inc r3,#8
                     25 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0010 8D07            26 	  nop
                     27 	CASE K K+1 THEN
             **** ERROR   91
0012 8D07            28 	  nop
                     29 	ELSE
             **** ERROR   91
0014 AB30            30 	  dec r3
                     31 	FI
             **** ERROR   91
0016                 32 END tproc
                     33 END t

  13 errors
Assembly complete
