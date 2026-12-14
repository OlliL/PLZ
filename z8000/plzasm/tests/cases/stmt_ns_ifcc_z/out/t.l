

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
0000 E901             5 	IF lt THEN
0002 A930             6 	  inc r3
                      7 	FI
0004 E902             8 	IF lt THEN
0006 A930             9 	  inc r3
0008 E801            10 	ELSE
000A AB30            11 	  dec r3
                     12 	FI
000C EA01            13 	IF le THEN
000E A930            14 	  inc r3
                     15 	FI
0010 EA02            16 	IF le THEN
0012 A930            17 	  inc r3
0014 E801            18 	ELSE
0016 AB30            19 	  dec r3
                     20 	FI
0018 EB01            21 	IF ule THEN
001A A930            22 	  inc r3
                     23 	FI
001C EB02            24 	IF ule THEN
001E A930            25 	  inc r3
0020 E801            26 	ELSE
0022 AB30            27 	  dec r3
                     28 	FI
0024 EC01            29 	IF ov THEN
0026 A930            30 	  inc r3
                     31 	FI
0028 EC02            32 	IF ov THEN
002A A930            33 	  inc r3
002C E801            34 	ELSE
002E AB30            35 	  dec r3
                     36 	FI
0030 EC01            37 	IF pe THEN
0032 A930            38 	  inc r3
                     39 	FI
0034 EC02            40 	IF pe THEN
0036 A930            41 	  inc r3
0038 E801            42 	ELSE
003A AB30            43 	  dec r3
                     44 	FI
003C ED01            45 	IF mi THEN
003E A930            46 	  inc r3
                     47 	FI
0040 ED02            48 	IF mi THEN
0042 A930            49 	  inc r3
0044 E801            50 	ELSE
0046 AB30            51 	  dec r3
                     52 	FI
0048 EE01            53 	IF eq THEN
004A A930            54 	  inc r3
                     55 	FI
004C EE02            56 	IF eq THEN
004E A930            57 	  inc r3
0050 E801            58 	ELSE
0052 AB30            59 	  dec r3
                     60 	FI
0054 EE01            61 	IF z THEN
0056 A930            62 	  inc r3
                     63 	FI
0058 EE02            64 	IF z THEN
005A A930            65 	  inc r3
005C E801            66 	ELSE
005E AB30            67 	  dec r3
                     68 	FI
0060 EF01            69 	IF c THEN
0062 A930            70 	  inc r3
                     71 	FI
0064 EF02            72 	IF c THEN
0066 A930            73 	  inc r3
0068 E801            74 	ELSE
006A AB30            75 	  dec r3
                     76 	FI
006C EF01            77 	IF ult THEN
006E A930            78 	  inc r3
                     79 	FI
0070 EF02            80 	IF ult THEN
0072 A930            81 	  inc r3
0074 E801            82 	ELSE
0076 AB30            83 	  dec r3
                     84 	FI
0078 E101            85 	IF ge THEN
007A A930            86 	  inc r3
                     87 	FI
007C E102            88 	IF ge THEN
007E A930            89 	  inc r3
0080 E801            90 	ELSE
0082 AB30            91 	  dec r3
                     92 	FI
0084 E201            93 	IF gt THEN
0086 A930            94 	  inc r3
                     95 	FI
0088 E202            96 	IF gt THEN
008A A930            97 	  inc r3
008C E801            98 	ELSE
008E AB30            99 	  dec r3
                    100 	FI
0090 E301           101 	IF ugt THEN
0092 A930           102 	  inc r3
                    103 	FI
0094 E302           104 	IF ugt THEN
0096 A930           105 	  inc r3
0098 E801           106 	ELSE
009A AB30           107 	  dec r3
                    108 	FI
009C E401           109 	IF nov THEN
009E A930           110 	  inc r3
                    111 	FI
00A0 E402           112 	IF nov THEN
00A2 A930           113 	  inc r3
00A4 E801           114 	ELSE
00A6 AB30           115 	  dec r3
                    116 	FI
00A8 E401           117 	IF po THEN
00AA A930           118 	  inc r3
                    119 	FI
00AC E402           120 	IF po THEN
00AE A930           121 	  inc r3
00B0 E801           122 	ELSE
00B2 AB30           123 	  dec r3
                    124 	FI
00B4 E501           125 	IF pl THEN
00B6 A930           126 	  inc r3
                    127 	FI
00B8 E502           128 	IF pl THEN
00BA A930           129 	  inc r3
00BC E801           130 	ELSE
00BE AB30           131 	  dec r3
                    132 	FI
00C0 E601           133 	IF ne THEN
00C2 A930           134 	  inc r3
                    135 	FI
00C4 E602           136 	IF ne THEN
00C6 A930           137 	  inc r3
00C8 E801           138 	ELSE
00CA AB30           139 	  dec r3
                    140 	FI
00CC E601           141 	IF nz THEN
00CE A930           142 	  inc r3
                    143 	FI
00D0 E602           144 	IF nz THEN
00D2 A930           145 	  inc r3
00D4 E801           146 	ELSE
00D6 AB30           147 	  dec r3
                    148 	FI
00D8 E701           149 	IF nc THEN
00DA A930           150 	  inc r3
                    151 	FI
00DC E702           152 	IF nc THEN
00DE A930           153 	  inc r3
00E0 E801           154 	ELSE
00E2 AB30           155 	  dec r3
                    156 	FI
00E4 E701           157 	IF uge THEN
00E6 A930           158 	  inc r3
                    159 	FI
00E8 E702           160 	IF uge THEN
00EA A930           161 	  inc r3
00EC E801           162 	ELSE
00EE AB30           163 	  dec r3
                    164 	FI
00F0                165 END tproc
                    166 END t

   0 errors
Assembly complete
