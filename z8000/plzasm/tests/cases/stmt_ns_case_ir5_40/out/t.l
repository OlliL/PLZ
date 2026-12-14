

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
                     24 	CASE 8 THEN
             **** ERROR   91
0010 A938            25 	  inc r3,#9
                     26 	CASE 9 THEN
             **** ERROR   91
0012 A939            27 	  inc r3,#10
                     28 	CASE 10 THEN
             **** ERROR   91
0014 A93A            29 	  inc r3,#11
                     30 	CASE 11 THEN
             **** ERROR   91
0016 A93B            31 	  inc r3,#12
                     32 	CASE 12 THEN
             **** ERROR   91
0018 A93C            33 	  inc r3,#13
                     34 	CASE 13 THEN
             **** ERROR   91
001A A93D            35 	  inc r3,#14
                     36 	CASE 14 THEN
             **** ERROR   91
001C A93E            37 	  inc r3,#15
                     38 	CASE 15 THEN
             **** ERROR   91
001E A93F            39 	  inc r3,#16
                     40 	CASE 16 THEN
             **** ERROR   91
0020 A930            41 	  inc r3,#1
                     42 	CASE 17 THEN
             **** ERROR   91
0022 A931            43 	  inc r3,#2
                     44 	CASE 18 THEN
             **** ERROR   91
0024 A932            45 	  inc r3,#3
                     46 	CASE 19 THEN
             **** ERROR   91
0026 A933            47 	  inc r3,#4
                     48 	CASE 20 THEN
             **** ERROR   91
0028 A934            49 	  inc r3,#5
                     50 	CASE 21 THEN
             **** ERROR   91
002A A935            51 	  inc r3,#6
                     52 	CASE 22 THEN
             **** ERROR   91
002C A936            53 	  inc r3,#7
                     54 	CASE 23 THEN
             **** ERROR   91
002E A937            55 	  inc r3,#8
                     56 	CASE 24 THEN
             **** ERROR   91
0030 A938            57 	  inc r3,#9
                     58 	CASE 25 THEN
             **** ERROR   91
0032 A939            59 	  inc r3,#10
                     60 	CASE 26 THEN
             **** ERROR   91
0034 A93A            61 	  inc r3,#11
                     62 	CASE 27 THEN
             **** ERROR   91
0036 A93B            63 	  inc r3,#12
                     64 	CASE 28 THEN
             **** ERROR   91
0038 A93C            65 	  inc r3,#13
                     66 	CASE 29 THEN
             **** ERROR   91
003A A93D            67 	  inc r3,#14
                     68 	CASE 30 THEN
             **** ERROR   91
003C A93E            69 	  inc r3,#15
                     70 	CASE 31 THEN
             **** ERROR   91
003E A93F            71 	  inc r3,#16
                     72 	CASE 32 THEN
             **** ERROR   91
0040 A930            73 	  inc r3,#1
                     74 	CASE 33 THEN
             **** ERROR   91
0042 A931            75 	  inc r3,#2
                     76 	CASE 34 THEN
             **** ERROR   91
0044 A932            77 	  inc r3,#3
                     78 	CASE 35 THEN
             **** ERROR   91
0046 A933            79 	  inc r3,#4
                     80 	CASE 36 THEN
             **** ERROR   91
0048 A934            81 	  inc r3,#5
                     82 	CASE 37 THEN
             **** ERROR   91
004A A935            83 	  inc r3,#6
                     84 	CASE 38 THEN
             **** ERROR   91
004C A936            85 	  inc r3,#7
                     86 	CASE 39 THEN
             **** ERROR   91
004E A937            87 	  inc r3,#8
                     88 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0050 8D07            89 	  nop
                     90 	CASE K K+1 THEN
             **** ERROR   91
0052 8D07            91 	  nop
                     92 	ELSE
             **** ERROR   91
0054 AB30            93 	  dec r3
                     94 	FI
             **** ERROR   91
0056                 95 END tproc
                     96 END t

  45 errors
Assembly complete
