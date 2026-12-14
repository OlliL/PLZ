

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
0000 E901             6 	IF lt THEN
0002 A930             7 	  inc r3
                      8 	FI
0004 E902             9 	IF lt THEN
0006 A930            10 	  inc r3
0008 E801            11 	ELSE
000A AB30            12 	  dec r3
                     13 	FI
000C EA01            14 	IF le THEN
000E A930            15 	  inc r3
                     16 	FI
0010 EA02            17 	IF le THEN
0012 A930            18 	  inc r3
0014 E801            19 	ELSE
0016 AB30            20 	  dec r3
                     21 	FI
0018 EB01            22 	IF ule THEN
001A A930            23 	  inc r3
                     24 	FI
001C EB02            25 	IF ule THEN
001E A930            26 	  inc r3
0020 E801            27 	ELSE
0022 AB30            28 	  dec r3
                     29 	FI
0024 EC01            30 	IF ov THEN
0026 A930            31 	  inc r3
                     32 	FI
0028 EC02            33 	IF ov THEN
002A A930            34 	  inc r3
002C E801            35 	ELSE
002E AB30            36 	  dec r3
                     37 	FI
0030 EC01            38 	IF pe THEN
0032 A930            39 	  inc r3
                     40 	FI
0034 EC02            41 	IF pe THEN
0036 A930            42 	  inc r3
0038 E801            43 	ELSE
003A AB30            44 	  dec r3
                     45 	FI
003C ED01            46 	IF mi THEN
003E A930            47 	  inc r3
                     48 	FI
0040 ED02            49 	IF mi THEN
0042 A930            50 	  inc r3
0044 E801            51 	ELSE
0046 AB30            52 	  dec r3
                     53 	FI
0048 EE01            54 	IF eq THEN
004A A930            55 	  inc r3
                     56 	FI
004C EE02            57 	IF eq THEN
004E A930            58 	  inc r3
0050 E801            59 	ELSE
0052 AB30            60 	  dec r3
                     61 	FI
0054 EE01            62 	IF z THEN
0056 A930            63 	  inc r3
                     64 	FI
0058 EE02            65 	IF z THEN
005A A930            66 	  inc r3
005C E801            67 	ELSE
005E AB30            68 	  dec r3
                     69 	FI
0060 EF01            70 	IF c THEN
0062 A930            71 	  inc r3
                     72 	FI
0064 EF02            73 	IF c THEN
0066 A930            74 	  inc r3
0068 E801            75 	ELSE
006A AB30            76 	  dec r3
                     77 	FI
006C EF01            78 	IF ult THEN
006E A930            79 	  inc r3
                     80 	FI
0070 EF02            81 	IF ult THEN
0072 A930            82 	  inc r3
0074 E801            83 	ELSE
0076 AB30            84 	  dec r3
                     85 	FI
0078 E101            86 	IF ge THEN
007A A930            87 	  inc r3
                     88 	FI
007C E102            89 	IF ge THEN
007E A930            90 	  inc r3
0080 E801            91 	ELSE
0082 AB30            92 	  dec r3
                     93 	FI
0084 E201            94 	IF gt THEN
0086 A930            95 	  inc r3
                     96 	FI
0088 E202            97 	IF gt THEN
008A A930            98 	  inc r3
008C E801            99 	ELSE
008E AB30           100 	  dec r3
                    101 	FI
0090 E301           102 	IF ugt THEN
0092 A930           103 	  inc r3
                    104 	FI
0094 E302           105 	IF ugt THEN
0096 A930           106 	  inc r3
0098 E801           107 	ELSE
009A AB30           108 	  dec r3
                    109 	FI
009C E401           110 	IF nov THEN
009E A930           111 	  inc r3
                    112 	FI
00A0 E402           113 	IF nov THEN
00A2 A930           114 	  inc r3
00A4 E801           115 	ELSE
00A6 AB30           116 	  dec r3
                    117 	FI
00A8 E401           118 	IF po THEN
00AA A930           119 	  inc r3
                    120 	FI
00AC E402           121 	IF po THEN
00AE A930           122 	  inc r3
00B0 E801           123 	ELSE
00B2 AB30           124 	  dec r3
                    125 	FI
00B4 E501           126 	IF pl THEN
00B6 A930           127 	  inc r3
                    128 	FI
00B8 E502           129 	IF pl THEN
00BA A930           130 	  inc r3
00BC E801           131 	ELSE
00BE AB30           132 	  dec r3
                    133 	FI
00C0 E601           134 	IF ne THEN
00C2 A930           135 	  inc r3
                    136 	FI
00C4 E602           137 	IF ne THEN
00C6 A930           138 	  inc r3
00C8 E801           139 	ELSE
00CA AB30           140 	  dec r3
                    141 	FI
00CC E601           142 	IF nz THEN
00CE A930           143 	  inc r3
                    144 	FI
00D0 E602           145 	IF nz THEN
00D2 A930           146 	  inc r3
00D4 E801           147 	ELSE
00D6 AB30           148 	  dec r3
                    149 	FI
00D8 E701           150 	IF nc THEN
00DA A930           151 	  inc r3
                    152 	FI
00DC E702           153 	IF nc THEN
00DE A930           154 	  inc r3
00E0 E801           155 	ELSE
00E2 AB30           156 	  dec r3
                    157 	FI
00E4 E701           158 	IF uge THEN
00E6 A930           159 	  inc r3
                    160 	FI
00E8 E702           161 	IF uge THEN
00EA A930           162 	  inc r3
00EC E801           163 	ELSE
00EE AB30           164 	  dec r3
                    165 	FI
00F0                166 END tproc
                    167 END t

   0 errors
Assembly complete
