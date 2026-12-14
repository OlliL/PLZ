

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
000A 084A' 
000C 5004  
000E EE08  
             **** ERROR   92
0010 A931            12 	  inc r3,#2
0012 5E08  8000'     13 	CASE 2 THEN
0016 084A' 
0018 5004  
001A EE0A  
             **** ERROR   92
001C A932            14 	  inc r3,#3
001E 5E08  8000'     15 	CASE 3 THEN
0022 084A' 
0024 5004  
0026 EE0C  
             **** ERROR   92
0028 A933            16 	  inc r3,#4
002A 5E08  8000'     17 	CASE 4 THEN
002E 084A' 
0030 5004  
0032 EE0E  
             **** ERROR   92
0034 A934            18 	  inc r3,#5
0036 5E08  8000'     19 	CASE 5 THEN
003A 084A' 
003C 5004  
003E EE10  
             **** ERROR   92
0040 A935            20 	  inc r3,#6
0042 5E08  8000'     21 	CASE 6 THEN
0046 084A' 
0048 5004  
004A EE12  
             **** ERROR   92
004C A936            22 	  inc r3,#7
004E 5E08  8000'     23 	CASE 7 THEN
0052 084A' 
0054 5004  
0056 EE14  
             **** ERROR   92
0058 A937            24 	  inc r3,#8
005A 5E08  8000'     25 	CASE 8 THEN
005E 084A' 
0060 5004  
0062 EE16  
             **** ERROR   92
0064 A938            26 	  inc r3,#9
0066 5E08  8000'     27 	CASE 9 THEN
006A 084A' 
006C 5004  
006E EE18  
             **** ERROR   92
0070 A939            28 	  inc r3,#10
0072 5E08  8000'     29 	CASE 10 THEN
0076 084A' 
0078 5004  
007A EE1A  
             **** ERROR   92
007C A93A            30 	  inc r3,#11
007E 5E08  8000'     31 	CASE 11 THEN
0082 084A' 
0084 5004  
0086 EE1C  
             **** ERROR   92
0088 A93B            32 	  inc r3,#12
008A 5E08  8000'     33 	CASE 12 THEN
008E 084A' 
0090 5004  
0092 EE1E  
             **** ERROR   92
0094 A93C            34 	  inc r3,#13
0096 5E08  8000'     35 	CASE 13 THEN
009A 084A' 
009C 5004  
009E EE20  
             **** ERROR   92
00A0 A93D            36 	  inc r3,#14
00A2 5E08  8000'     37 	CASE 14 THEN
00A6 084A' 
00A8 5004  
00AA EE22  
             **** ERROR   92
00AC A93E            38 	  inc r3,#15
00AE 5E08  8000'     39 	CASE 15 THEN
00B2 084A' 
00B4 5004  
00B6 EE24  
             **** ERROR   92
00B8 A93F            40 	  inc r3,#16
00BA 5E08  8000'     41 	CASE 16 THEN
00BE 084A' 
00C0 5004  
00C2 EE26  
             **** ERROR   92
00C4 A930            42 	  inc r3,#1
00C6 5E08  8000'     43 	CASE 17 THEN
00CA 084A' 
00CC 5004  
00CE EE28  
             **** ERROR   92
00D0 A931            44 	  inc r3,#2
00D2 5E08  8000'     45 	CASE 18 THEN
00D6 084A' 
00D8 5004  
00DA EE2A  
             **** ERROR   92
00DC A932            46 	  inc r3,#3
00DE 5E08  8000'     47 	CASE 19 THEN
00E2 084A' 
00E4 5004  
00E6 EE2C  
             **** ERROR   92
00E8 A933            48 	  inc r3,#4
00EA 5E08  8000'     49 	CASE 20 THEN
00EE 084A' 
00F0 5004  
00F2 EE2E  
             **** ERROR   92
00F4 A934            50 	  inc r3,#5
00F6 5E08  8000'     51 	CASE 21 THEN
00FA 084A' 
00FC 5004  
00FE EE30  
             **** ERROR   92
0100 A935            52 	  inc r3,#6
0102 5E08  8000'     53 	CASE 22 THEN
0106 084A' 
0108 5004  
010A EE32  
             **** ERROR   92
010C A936            54 	  inc r3,#7
010E 5E08  8000'     55 	CASE 23 THEN
0112 084A' 
0114 5004  
0116 EE34  
             **** ERROR   92
0118 A937            56 	  inc r3,#8
011A 5E08  8000'     57 	CASE 24 THEN
011E 084A' 
0120 5004  
0122 EE36  
             **** ERROR   92
0124 A938            58 	  inc r3,#9
0126 5E08  8000'     59 	CASE 25 THEN
012A 084A' 
012C 5004  
012E EE38  
             **** ERROR   92
0130 A939            60 	  inc r3,#10
0132 5E08  8000'     61 	CASE 26 THEN
0136 084A' 
0138 5004  
013A EE3A  
             **** ERROR   92
013C A93A            62 	  inc r3,#11
013E 5E08  8000'     63 	CASE 27 THEN
0142 084A' 
0144 5004  
0146 EE3C  
             **** ERROR   92
0148 A93B            64 	  inc r3,#12
014A 5E08  8000'     65 	CASE 28 THEN
014E 084A' 
0150 5004  
0152 EE3E  
             **** ERROR   92
0154 A93C            66 	  inc r3,#13
0156 5E08  8000'     67 	CASE 29 THEN
015A 084A' 
015C 5004  
015E EE40  
             **** ERROR   92
0160 A93D            68 	  inc r3,#14
0162 5E08  8000'     69 	CASE 30 THEN
0166 084A' 
0168 5004  
016A EE42  
             **** ERROR   92
016C A93E            70 	  inc r3,#15
016E 5E08  8000'     71 	CASE 31 THEN
0172 084A' 
0174 5004  
0176 EE44  
             **** ERROR   92
0178 A93F            72 	  inc r3,#16
017A 5E08  8000'     73 	CASE 32 THEN
017E 084A' 
0180 5004  
0182 EE46  
             **** ERROR   92
0184 A930            74 	  inc r3,#1
0186 5E08  8000'     75 	CASE 33 THEN
018A 084A' 
018C 5004  
018E EE48  
             **** ERROR   92
0190 A931            76 	  inc r3,#2
0192 5E08  8000'     77 	CASE 34 THEN
0196 084A' 
0198 5004  
019A EE4A  
             **** ERROR   92
019C A932            78 	  inc r3,#3
019E 5E08  8000'     79 	CASE 35 THEN
01A2 084A' 
01A4 5004  
01A6 EE4C  
             **** ERROR   92
01A8 A933            80 	  inc r3,#4
01AA 5E08  8000'     81 	CASE 36 THEN
01AE 084A' 
01B0 5004  
01B2 EE4E  
             **** ERROR   92
01B4 A934            82 	  inc r3,#5
01B6 5E08  8000'     83 	CASE 37 THEN
01BA 084A' 
01BC 5004  
01BE EE50  
             **** ERROR   92
01C0 A935            84 	  inc r3,#6
01C2 5E08  8000'     85 	CASE 38 THEN
01C6 084A' 
01C8 5004  
01CA EE52  
             **** ERROR   92
01CC A936            86 	  inc r3,#7
01CE 5E08  8000'     87 	CASE 39 THEN
01D2 084A' 
01D4 5004  
01D6 EE54  
             **** ERROR   92
01D8 A937            88 	  inc r3,#8
01DA 5E08  8000'     89 	CASE 40 THEN
01DE 084A' 
01E0 5004  
01E2 EE56  
             **** ERROR   92
01E4 A938            90 	  inc r3,#9
01E6 5E08  8000'     91 	CASE 41 THEN
01EA 084A' 
01EC 5004  
01EE EE58  
             **** ERROR   92
01F0 A939            92 	  inc r3,#10
01F2 5E08  8000'     93 	CASE 42 THEN
01F6 084A' 
01F8 5004  
01FA EE5A  
             **** ERROR   92
01FC A93A            94 	  inc r3,#11
01FE 5E08  8000'     95 	CASE 43 THEN
0202 084A' 
0204 5004  
0206 EE5C  
             **** ERROR   92
0208 A93B            96 	  inc r3,#12
020A 5E08  8000'     97 	CASE 44 THEN
020E 084A' 
0210 5004  
0212 EE5E  
             **** ERROR   92
0214 A93C            98 	  inc r3,#13
0216 5E08  8000'     99 	CASE 45 THEN
021A 084A' 
021C 5004  
021E EE60  
             **** ERROR   92
0220 A93D           100 	  inc r3,#14
0222 5E08  8000'    101 	CASE 46 THEN
0226 084A' 
0228 5004  
022A EE62  
             **** ERROR   92
022C A93E           102 	  inc r3,#15
022E 5E08  8000'    103 	CASE 47 THEN
0232 084A' 
0234 5004  
0236 EE64  
             **** ERROR   92
0238 A93F           104 	  inc r3,#16
023A 5E08  8000'    105 	CASE 48 THEN
023E 084A' 
0240 5004  
0242 EE66  
             **** ERROR   92
0244 A930           106 	  inc r3,#1
0246 5E08  8000'    107 	CASE 49 THEN
024A 084A' 
024C 5004  
024E EE68  
             **** ERROR   92
0250 A931           108 	  inc r3,#2
0252 5E08  8000'    109 	CASE 50 THEN
0256 084A' 
0258 5004  
025A EE6A  
             **** ERROR   92
025C A932           110 	  inc r3,#3
025E 5E08  8000'    111 	CASE 51 THEN
0262 084A' 
0264 5004  
0266 EE6C  
             **** ERROR   92
0268 A933           112 	  inc r3,#4
026A 5E08  8000'    113 	CASE 52 THEN
026E 084A' 
0270 5004  
0272 EE6E  
             **** ERROR   92
0274 A934           114 	  inc r3,#5
0276 5E08  8000'    115 	CASE 53 THEN
027A 084A' 
027C 5004  
027E EE70  
             **** ERROR   92
0280 A935           116 	  inc r3,#6
0282 5E08  8000'    117 	CASE 54 THEN
0286 084A' 
0288 5004  
028A EE72  
             **** ERROR   92
028C A936           118 	  inc r3,#7
028E 5E08  8000'    119 	CASE 55 THEN
0292 084A' 
0294 5004  
0296 EE74  
             **** ERROR   92
0298 A937           120 	  inc r3,#8
029A 5E08  8000'    121 	CASE 56 THEN
029E 084A' 
02A0 5004  
02A2 EE76  
             **** ERROR   92
02A4 A938           122 	  inc r3,#9
02A6 5E08  8000'    123 	CASE 57 THEN
02AA 084A' 
02AC 5004  
02AE EE78  
             **** ERROR   92
02B0 A939           124 	  inc r3,#10
02B2 5E08  8000'    125 	CASE 58 THEN
02B6 084A' 
02B8 5004  
02BA EE7A  
             **** ERROR   92
02BC A93A           126 	  inc r3,#11
02BE 5E08  8000'    127 	CASE 59 THEN
02C2 084A' 
02C4 5004  
02C6 EE7C  
             **** ERROR   92
02C8 A93B           128 	  inc r3,#12
02CA 5E08  8000'    129 	CASE 60 THEN
02CE 084A' 
02D0 5004  
02D2 EE7E  
             **** ERROR   92
02D4 A93C           130 	  inc r3,#13
02D6 5E08  8000'    131 	CASE 61 THEN
02DA 084A' 
02DC 5004  
02DE EE80  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
02E0 A93D           132 	  inc r3,#14
02E2 5E08  8000'    133 	CASE 62 THEN
02E6 084A' 
02E8 5004  
02EA EE82  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
02EC A93E           134 	  inc r3,#15
02EE 5E08  8000'    135 	CASE 63 THEN
02F2 084A' 
02F4 5004  
02F6 EE84  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
02F8 A93F           136 	  inc r3,#16
02FA 5E08  8000'    137 	CASE 64 THEN
02FE 084A' 
0300 5004  
0302 EE86  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0304 A930           138 	  inc r3,#1
0306 5E08  8000'    139 	CASE 65 THEN
030A 084A' 
030C 5004  
030E EE88  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0310 A931           140 	  inc r3,#2
0312 5E08  8000'    141 	CASE 66 THEN
0316 084A' 
0318 5004  
031A EE8A  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
031C A932           142 	  inc r3,#3
031E 5E08  8000'    143 	CASE 67 THEN
0322 084A' 
0324 5004  
0326 EE8C  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0328 A933           144 	  inc r3,#4
032A 5E08  8000'    145 	CASE 68 THEN
032E 084A' 
0330 5004  
0332 EE8E  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0334 A934           146 	  inc r3,#5
0336 5E08  8000'    147 	CASE 69 THEN
033A 084A' 
033C 5004  
033E EE90  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0340 A935           148 	  inc r3,#6
0342 5E08  8000'    149 	CASE 70 THEN
0346 084A' 
0348 5004  
034A EE92  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
034C A936           150 	  inc r3,#7
034E 5E08  8000'    151 	CASE 71 THEN
0352 084A' 
0354 5004  
0356 EE94  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0358 A937           152 	  inc r3,#8
035A 5E08  8000'    153 	CASE 72 THEN
035E 084A' 
0360 5004  
0362 EE96  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0364 A938           154 	  inc r3,#9
0366 5E08  8000'    155 	CASE 73 THEN
036A 084A' 
036C 5004  
036E EE98  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0370 A939           156 	  inc r3,#10
0372 5E08  8000'    157 	CASE 74 THEN
0376 084A' 
0378 5004  
037A EE9A  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
037C A93A           158 	  inc r3,#11
037E 5E08  8000'    159 	CASE 75 THEN
0382 084A' 
0384 5004  
0386 EE9C  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0388 A93B           160 	  inc r3,#12
038A 5E08  8000'    161 	CASE 76 THEN
038E 084A' 
0390 5004  
0392 EE9E  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0394 A93C           162 	  inc r3,#13
0396 5E08  8000'    163 	CASE 77 THEN
039A 084A' 
039C 5004  
039E EEA0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03A0 A93D           164 	  inc r3,#14
03A2 5E08  8000'    165 	CASE 78 THEN
03A6 084A' 
03A8 5004  
03AA EEA2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03AC A93E           166 	  inc r3,#15
03AE 5E08  8000'    167 	CASE 79 THEN
03B2 084A' 
03B4 5004  
03B6 EEA4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03B8 A93F           168 	  inc r3,#16
03BA 5E08  8000'    169 	CASE 80 THEN
03BE 084A' 
03C0 5004  
03C2 EEA6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03C4 A930           170 	  inc r3,#1
03C6 5E08  8000'    171 	CASE 81 THEN
03CA 084A' 
03CC 5004  
03CE EEA8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03D0 A931           172 	  inc r3,#2
03D2 5E08  8000'    173 	CASE 82 THEN
03D6 084A' 
03D8 5004  
03DA EEAA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03DC A932           174 	  inc r3,#3
03DE 5E08  8000'    175 	CASE 83 THEN
03E2 084A' 
03E4 5004  
03E6 EEAC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03E8 A933           176 	  inc r3,#4
03EA 5E08  8000'    177 	CASE 84 THEN
03EE 084A' 
03F0 5004  
03F2 EEAE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
03F4 A934           178 	  inc r3,#5
03F6 5E08  8000'    179 	CASE 85 THEN
03FA 084A' 
03FC 5004  
03FE EEB0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0400 A935           180 	  inc r3,#6
0402 5E08  8000'    181 	CASE 86 THEN
0406 084A' 
0408 5004  
040A EEB2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
040C A936           182 	  inc r3,#7
040E 5E08  8000'    183 	CASE 87 THEN
0412 084A' 
0414 5004  
0416 EEB4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0418 A937           184 	  inc r3,#8
041A 5E08  8000'    185 	CASE 88 THEN
041E 084A' 
0420 5004  
0422 EEB6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0424 A938           186 	  inc r3,#9
0426 5E08  8000'    187 	CASE 89 THEN
042A 084A' 
042C 5004  
042E EEB8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0430 A939           188 	  inc r3,#10
0432 5E08  8000'    189 	CASE 90 THEN
0436 084A' 
0438 5004  
043A EEBA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
043C A93A           190 	  inc r3,#11
043E 5E08  8000'    191 	CASE 91 THEN
0442 084A' 
0444 5004  
0446 EEBC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0448 A93B           192 	  inc r3,#12
044A 5E08  8000'    193 	CASE 92 THEN
044E 084A' 
0450 5004  
0452 EEBE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0454 A93C           194 	  inc r3,#13
0456 5E08  8000'    195 	CASE 93 THEN
045A 084A' 
045C 5004  
045E EEC0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0460 A93D           196 	  inc r3,#14
0462 5E08  8000'    197 	CASE 94 THEN
0466 084A' 
0468 5004  
046A EEC2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
046C A93E           198 	  inc r3,#15
046E 5E08  8000'    199 	CASE 95 THEN
0472 084A' 
0474 5004  
0476 EEC4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0478 A93F           200 	  inc r3,#16
047A 5E08  8000'    201 	CASE 96 THEN
047E 084A' 
0480 5004  
0482 EEC6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0484 A930           202 	  inc r3,#1
0486 5E08  8000'    203 	CASE 97 THEN
048A 084A' 
048C 5004  
048E EEC8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0490 A931           204 	  inc r3,#2
0492 5E08  8000'    205 	CASE 98 THEN
0496 084A' 
0498 5004  
049A EECA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
049C A932           206 	  inc r3,#3
049E 5E08  8000'    207 	CASE 99 THEN
04A2 084A' 
04A4 5004  
04A6 EECC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04A8 A933           208 	  inc r3,#4
04AA 5E08  8000'    209 	CASE 100 THEN
04AE 084A' 
04B0 5004  
04B2 EECE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04B4 A934           210 	  inc r3,#5
04B6 5E08  8000'    211 	CASE 101 THEN
04BA 084A' 
04BC 5004  
04BE EED0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04C0 A935           212 	  inc r3,#6
04C2 5E08  8000'    213 	CASE 102 THEN
04C6 084A' 
04C8 5004  
04CA EED2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04CC A936           214 	  inc r3,#7
04CE 5E08  8000'    215 	CASE 103 THEN
04D2 084A' 
04D4 5004  
04D6 EED4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04D8 A937           216 	  inc r3,#8
04DA 5E08  8000'    217 	CASE 104 THEN
04DE 084A' 
04E0 5004  
04E2 EED6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04E4 A938           218 	  inc r3,#9
04E6 5E08  8000'    219 	CASE 105 THEN
04EA 084A' 
04EC 5004  
04EE EED8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04F0 A939           220 	  inc r3,#10
04F2 5E08  8000'    221 	CASE 106 THEN
04F6 084A' 
04F8 5004  
04FA EEDA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
04FC A93A           222 	  inc r3,#11
04FE 5E08  8000'    223 	CASE 107 THEN
0502 084A' 
0504 5004  
0506 EEDC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0508 A93B           224 	  inc r3,#12
050A 5E08  8000'    225 	CASE 108 THEN
050E 084A' 
0510 5004  
0512 EEDE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0514 A93C           226 	  inc r3,#13
0516 5E08  8000'    227 	CASE 109 THEN
051A 084A' 
051C 5004  
051E EEE0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0520 A93D           228 	  inc r3,#14
0522 5E08  8000'    229 	CASE 110 THEN
0526 084A' 
0528 5004  
052A EEE2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
052C A93E           230 	  inc r3,#15
052E 5E08  8000'    231 	CASE 111 THEN
0532 084A' 
0534 5004  
0536 EEE4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0538 A93F           232 	  inc r3,#16
053A 5E08  8000'    233 	CASE 112 THEN
053E 084A' 
0540 5004  
0542 EEE6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0544 A930           234 	  inc r3,#1
0546 5E08  8000'    235 	CASE 113 THEN
054A 084A' 
054C 5004  
054E EEE8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0550 A931           236 	  inc r3,#2
0552 5E08  8000'    237 	CASE 114 THEN
0556 084A' 
0558 5004  
055A EEEA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
055C A932           238 	  inc r3,#3
055E 5E08  8000'    239 	CASE 115 THEN
0562 084A' 
0564 5004  
0566 EEEC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0568 A933           240 	  inc r3,#4
056A 5E08  8000'    241 	CASE 116 THEN
056E 084A' 
0570 5004  
0572 EEEE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0574 A934           242 	  inc r3,#5
0576 5E08  8000'    243 	CASE 117 THEN
057A 084A' 
057C 5004  
057E EEF0  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0580 A935           244 	  inc r3,#6
0582 5E08  8000'    245 	CASE 118 THEN
0586 084A' 
0588 5004  
058A EEF2  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
058C A936           246 	  inc r3,#7
058E 5E08  8000'    247 	CASE 119 THEN
0592 084A' 
0594 5004  
0596 EEF4  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
0598 A937           248 	  inc r3,#8
059A 5E08  8000'    249 	CASE 120 THEN
059E 084A' 
05A0 5004  
05A2 EEF6  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05A4 A938           250 	  inc r3,#9
05A6 5E08  8000'    251 	CASE 121 THEN
05AA 084A' 
05AC 5004  
05AE EEF8  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05B0 A939           252 	  inc r3,#10
05B2 5E08  8000'    253 	CASE 122 THEN
05B6 084A' 
05B8 5004  
05BA EEFA  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05BC A93A           254 	  inc r3,#11
05BE 5E08  8000'    255 	CASE 123 THEN
05C2 084A' 
05C4 5004  
05C6 EEFC  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05C8 A93B           256 	  inc r3,#12
05CA 5E08  8000'    257 	CASE 124 THEN
05CE 084A' 
05D0 5004  
05D2 EEFE  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05D4 A93C           258 	  inc r3,#13
05D6 5E08  8000'    259 	CASE 125 THEN
05DA 084A' 
05DC 5004  
05DE EE00  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05E0 A93D           260 	  inc r3,#14
05E2 5E08  8000'    261 	CASE 126 THEN
05E6 084A' 
05E8 5004  
05EA EE02  
             **** ERROR   92
             **** ERROR  120
             **** ERROR   94
05EC A93E           262 	  inc r3,#15
05EE 5E08  8000'    263 	CASE 127 THEN
05F2 084A' 
05F4 5004  
05F6 5E0E  8000' 
05FA 0800' 
             **** ERROR   92
05FC A93F           264 	  inc r3,#16
07FE E825           265 	CASE 128 THEN
0800 5004  
0802 EE04  
             **** ERROR   92
0804 A930           266 	  inc r3,#1
0806 E821           267 	CASE 129 THEN
0808 5004  
080A EE06  
             **** ERROR   92
080C A931           268 	  inc r3,#2
080E E81D           269 	CASE 1000 2000 %FFFF THEN
0810 5004  
0812 E60E  
0814 5004  
0816 E60C  
0818 5004  
081A EE0C  
             **** ERROR   92
081C 8D07           270 	  nop
081E E815           271 	CASE K K+1 THEN
0820 5004  0000  
0824 0007  
0826 E60E  
0828 5004  0000  
082C 0008  
082E EE0C  
0830 8D07           272 	  nop
0832 E80B           273 	ELSE
0834 AB30           274 	  dec r3
                    275 	FI
084A                276 END tproc
                    277 END t

 263 errors
Assembly complete
