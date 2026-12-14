

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4 K := 7
                      5 GLOBAL
0000                  6 tproc PROCEDURE
                      7 ENTRY
                      8 	IF rr4
0000 5004             9 	CASE 0 THEN
             **** ERROR   92
0002 EE06  
0004 A930            10 	  inc r3,#1
0006 5E08  8000'     11 	CASE 1 THEN
000A 026A' 
000C 5004  
000E EE08  
             **** ERROR   92
0010 A931            12 	  inc r3,#2
0012 5E08  8000'     13 	CASE 2 THEN
0016 026A' 
0018 5004  
001A EE0A  
             **** ERROR   92
001C A932            14 	  inc r3,#3
001E 5E08  8000'     15 	CASE 3 THEN
0022 026A' 
0024 5004  
0026 EE0C  
             **** ERROR   92
0028 A933            16 	  inc r3,#4
002A 5E08  8000'     17 	CASE 4 THEN
002E 026A' 
0030 5004  
0032 EE0E  
             **** ERROR   92
0034 A934            18 	  inc r3,#5
0036 5E08  8000'     19 	CASE 5 THEN
003A 026A' 
003C 5004  
003E EE10  
             **** ERROR   92
0040 A935            20 	  inc r3,#6
0042 5E08  8000'     21 	CASE 6 THEN
0046 026A' 
0048 5004  
004A EE12  
             **** ERROR   92
004C A936            22 	  inc r3,#7
004E 5E08  8000'     23 	CASE 7 THEN
0052 026A' 
0054 5004  
0056 EE14  
             **** ERROR   92
0058 A937            24 	  inc r3,#8
005A 5E08  8000'     25 	CASE 8 THEN
005E 026A' 
0060 5004  
0062 EE16  
             **** ERROR   92
0064 A938            26 	  inc r3,#9
0066 5E08  8000'     27 	CASE 9 THEN
006A 026A' 
006C 5004  
006E EE18  
             **** ERROR   92
0070 A939            28 	  inc r3,#10
0072 5E08  8000'     29 	CASE 10 THEN
0076 026A' 
0078 5004  
007A EE1A  
             **** ERROR   92
007C A93A            30 	  inc r3,#11
007E 5E08  8000'     31 	CASE 11 THEN
0082 026A' 
0084 5004  
0086 EE1C  
             **** ERROR   92
0088 A93B            32 	  inc r3,#12
008A 5E08  8000'     33 	CASE 12 THEN
008E 026A' 
0090 5004  
0092 EE1E  
             **** ERROR   92
0094 A93C            34 	  inc r3,#13
0096 5E08  8000'     35 	CASE 13 THEN
009A 026A' 
009C 5004  
009E EE20  
             **** ERROR   92
00A0 A93D            36 	  inc r3,#14
00A2 5E08  8000'     37 	CASE 14 THEN
00A6 026A' 
00A8 5004  
00AA EE22  
             **** ERROR   92
00AC A93E            38 	  inc r3,#15
00AE 5E08  8000'     39 	CASE 15 THEN
00B2 026A' 
00B4 5004  
00B6 EE24  
             **** ERROR   92
00B8 A93F            40 	  inc r3,#16
00BA 5E08  8000'     41 	CASE 16 THEN
00BE 026A' 
00C0 5004  
00C2 EE26  
             **** ERROR   92
00C4 A930            42 	  inc r3,#1
00C6 5E08  8000'     43 	CASE 17 THEN
00CA 026A' 
00CC 5004  
00CE EE28  
             **** ERROR   92
00D0 A931            44 	  inc r3,#2
00D2 5E08  8000'     45 	CASE 18 THEN
00D6 026A' 
00D8 5004  
00DA EE2A  
             **** ERROR   92
00DC A932            46 	  inc r3,#3
00DE 5E08  8000'     47 	CASE 19 THEN
00E2 026A' 
00E4 5004  
00E6 EE2C  
             **** ERROR   92
00E8 A933            48 	  inc r3,#4
00EA 5E08  8000'     49 	CASE 20 THEN
00EE 026A' 
00F0 5004  
00F2 EE2E  
             **** ERROR   92
00F4 A934            50 	  inc r3,#5
00F6 5E08  8000'     51 	CASE 21 THEN
00FA 026A' 
00FC 5004  
00FE EE30  
             **** ERROR   92
0100 A935            52 	  inc r3,#6
0102 5E08  8000'     53 	CASE 22 THEN
0106 026A' 
0108 5004  
010A EE30  
             **** ERROR   92
010C A936            54 	  inc r3,#7
010E E8AD            55 	CASE 23 THEN
             **** ERROR  120
             **** ERROR   94
0110 5004  
0112 EE32  
             **** ERROR   92
0114 A937            56 	  inc r3,#8
0116 E8A9            57 	CASE 24 THEN
             **** ERROR  120
             **** ERROR   94
0118 5004  
011A EE34  
             **** ERROR   92
011C A938            58 	  inc r3,#9
011E E8A5            59 	CASE 25 THEN
             **** ERROR  120
             **** ERROR   94
0120 5004  
0122 EE36  
             **** ERROR   92
0124 A939            60 	  inc r3,#10
0126 E8A1            61 	CASE 26 THEN
             **** ERROR  120
             **** ERROR   94
0128 5004  
012A EE38  
             **** ERROR   92
012C A93A            62 	  inc r3,#11
012E E89D            63 	CASE 27 THEN
             **** ERROR  120
             **** ERROR   94
0130 5004  
0132 EE3A  
             **** ERROR   92
0134 A93B            64 	  inc r3,#12
0136 E899            65 	CASE 28 THEN
             **** ERROR  120
             **** ERROR   94
0138 5004  
013A EE3C  
             **** ERROR   92
013C A93C            66 	  inc r3,#13
013E E895            67 	CASE 29 THEN
             **** ERROR  120
             **** ERROR   94
0140 5004  
0142 EE3E  
             **** ERROR   92
0144 A93D            68 	  inc r3,#14
0146 E891            69 	CASE 30 THEN
             **** ERROR  120
             **** ERROR   94
0148 5004  
014A EE40  
             **** ERROR   92
014C A93E            70 	  inc r3,#15
014E E88D            71 	CASE 31 THEN
             **** ERROR  120
             **** ERROR   94
0150 5004  
0152 EE42  
             **** ERROR   92
0154 A93F            72 	  inc r3,#16
0156 E889            73 	CASE 32 THEN
             **** ERROR  120
             **** ERROR   94
0158 5004  
015A EE44  
             **** ERROR   92
015C A930            74 	  inc r3,#1
015E E885            75 	CASE 33 THEN
             **** ERROR  120
             **** ERROR   94
0160 5004  
0162 EE46  
             **** ERROR   92
0164 A931            76 	  inc r3,#2
0166 E881            77 	CASE 34 THEN
             **** ERROR  120
             **** ERROR   94
0168 5004  
016A EE48  
             **** ERROR   92
016C A932            78 	  inc r3,#3
016E E87D            79 	CASE 35 THEN
0170 5004  
0172 EE4A  
             **** ERROR   92
0174 A933            80 	  inc r3,#4
0176 E879            81 	CASE 36 THEN
0178 5004  
017A EE4C  
             **** ERROR   92
017C A934            82 	  inc r3,#5
017E E875            83 	CASE 37 THEN
0180 5004  
0182 EE4E  
             **** ERROR   92
0184 A935            84 	  inc r3,#6
0186 E871            85 	CASE 38 THEN
0188 5004  
018A EE50  
             **** ERROR   92
018C A936            86 	  inc r3,#7
018E E86D            87 	CASE 39 THEN
0190 5004  
0192 EE52  
             **** ERROR   92
0194 A937            88 	  inc r3,#8
0196 E869            89 	CASE 1000 2000 %FFFF THEN
0198 5004  
019A E65A  
019C 5004  
019E E658  
01A0 5004  
01A2 EE58  
             **** ERROR   92
01A4 8D07            90 	  nop
01A6 E861            91 	CASE K K+1 THEN
01A8 5004  0000  
01AC 0007  
01AE E65A  
01B0 5004  0000  
01B4 0008  
01B6 EE58  
01B8 8D07            92 	  nop
01BA E857            93 	ELSE
01BC AB30            94 	  dec r3
                     95 	FI
026A                 96 END tproc
                     97 END t

  65 errors
Assembly complete
