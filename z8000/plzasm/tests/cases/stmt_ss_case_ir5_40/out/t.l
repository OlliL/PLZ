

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
                     25 	CASE 8 THEN
             **** ERROR   91
0010 A938            26 	  inc r3,#9
                     27 	CASE 9 THEN
             **** ERROR   91
0012 A939            28 	  inc r3,#10
                     29 	CASE 10 THEN
             **** ERROR   91
0014 A93A            30 	  inc r3,#11
                     31 	CASE 11 THEN
             **** ERROR   91
0016 A93B            32 	  inc r3,#12
                     33 	CASE 12 THEN
             **** ERROR   91
0018 A93C            34 	  inc r3,#13
                     35 	CASE 13 THEN
             **** ERROR   91
001A A93D            36 	  inc r3,#14
                     37 	CASE 14 THEN
             **** ERROR   91
001C A93E            38 	  inc r3,#15
                     39 	CASE 15 THEN
             **** ERROR   91
001E A93F            40 	  inc r3,#16
                     41 	CASE 16 THEN
             **** ERROR   91
0020 A930            42 	  inc r3,#1
                     43 	CASE 17 THEN
             **** ERROR   91
0022 A931            44 	  inc r3,#2
                     45 	CASE 18 THEN
             **** ERROR   91
0024 A932            46 	  inc r3,#3
                     47 	CASE 19 THEN
             **** ERROR   91
0026 A933            48 	  inc r3,#4
                     49 	CASE 20 THEN
             **** ERROR   91
0028 A934            50 	  inc r3,#5
                     51 	CASE 21 THEN
             **** ERROR   91
002A A935            52 	  inc r3,#6
                     53 	CASE 22 THEN
             **** ERROR   91
002C A936            54 	  inc r3,#7
                     55 	CASE 23 THEN
             **** ERROR   91
002E A937            56 	  inc r3,#8
                     57 	CASE 24 THEN
             **** ERROR   91
0030 A938            58 	  inc r3,#9
                     59 	CASE 25 THEN
             **** ERROR   91
0032 A939            60 	  inc r3,#10
                     61 	CASE 26 THEN
             **** ERROR   91
0034 A93A            62 	  inc r3,#11
                     63 	CASE 27 THEN
             **** ERROR   91
0036 A93B            64 	  inc r3,#12
                     65 	CASE 28 THEN
             **** ERROR   91
0038 A93C            66 	  inc r3,#13
                     67 	CASE 29 THEN
             **** ERROR   91
003A A93D            68 	  inc r3,#14
                     69 	CASE 30 THEN
             **** ERROR   91
003C A93E            70 	  inc r3,#15
                     71 	CASE 31 THEN
             **** ERROR   91
003E A93F            72 	  inc r3,#16
                     73 	CASE 32 THEN
             **** ERROR   91
0040 A930            74 	  inc r3,#1
                     75 	CASE 33 THEN
             **** ERROR   91
0042 A931            76 	  inc r3,#2
                     77 	CASE 34 THEN
             **** ERROR   91
0044 A932            78 	  inc r3,#3
                     79 	CASE 35 THEN
             **** ERROR   91
0046 A933            80 	  inc r3,#4
                     81 	CASE 36 THEN
             **** ERROR   91
0048 A934            82 	  inc r3,#5
                     83 	CASE 37 THEN
             **** ERROR   91
004A A935            84 	  inc r3,#6
                     85 	CASE 38 THEN
             **** ERROR   91
004C A936            86 	  inc r3,#7
                     87 	CASE 39 THEN
             **** ERROR   91
004E A937            88 	  inc r3,#8
                     89 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0050 8D07            90 	  nop
                     91 	CASE K K+1 THEN
             **** ERROR   91
0052 8D07            92 	  nop
                     93 	ELSE
             **** ERROR   91
0054 AB30            94 	  dec r3
                     95 	FI
             **** ERROR   91
0056                 96 END tproc
                     97 END t

  45 errors
Assembly complete
