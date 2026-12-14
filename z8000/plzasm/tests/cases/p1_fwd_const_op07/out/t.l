

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4   KN := -3
                      5 TYPE
                      6   REC RECORD [a b BYTE w WORD l LONG]
                      7 EXTERNAL
                      8   xdat WORD
                      9 GLOBAL
0000                 10   other WORD
                     11 CONSTANT
                     12   x000 := dZ LAND dZ
             **** ERROR  112
                     13   x001 := dZ LAND dY
             **** ERROR  112
                     14   x002 := dZ LAND (dZ + 2)
             **** ERROR  112
                     15   x003 := dZ LAND (2 + dY)
             **** ERROR  112
                     16   x004 := dZ LAND (dZ - 2)
             **** ERROR  112
                     17   x005 := dZ LAND (dZ - dY)
             **** ERROR  112
                     18   x006 := dZ LAND (dY + 2 - dZ)
             **** ERROR  112
                     19   x007 := dZ LAND 3
             **** ERROR  112
                     20   x008 := dZ LAND xdat
             **** ERROR  112
                     21   x009 := dZ LAND (xdat + 1)
             **** ERROR  112
                     22   x010 := dZ LAND dA
             **** ERROR  112
                     23   x011 := dZ LAND (dA + 2)
             **** ERROR  112
                     24   x012 := dY LAND dZ
             **** ERROR  112
                     25   x013 := dY LAND dY
             **** ERROR  112
                     26   x014 := dY LAND (dZ + 2)
             **** ERROR  112
                     27   x015 := dY LAND (2 + dY)
             **** ERROR  112
                     28   x016 := dY LAND (dZ - 2)
             **** ERROR  112
                     29   x017 := dY LAND (dZ - dY)
             **** ERROR  112
                     30   x018 := dY LAND (dY + 2 - dZ)
             **** ERROR  112
                     31   x019 := dY LAND 3
             **** ERROR  112
                     32   x020 := dY LAND xdat
             **** ERROR  112
                     33   x021 := dY LAND (xdat + 1)
             **** ERROR  112
                     34   x022 := dY LAND dA
             **** ERROR  112
                     35   x023 := dY LAND (dA + 2)
             **** ERROR  112
                     36   x024 := (dZ + 2) LAND dZ
             **** ERROR  112
                     37   x025 := (dZ + 2) LAND dY
             **** ERROR  112
                     38   x026 := (dZ + 2) LAND (dZ + 2)
             **** ERROR  112
                     39   x027 := (dZ + 2) LAND (2 + dY)
             **** ERROR  112
                     40   x028 := (dZ + 2) LAND (dZ - 2)
             **** ERROR  112
                     41   x029 := (dZ + 2) LAND (dZ - dY)
             **** ERROR  112
                     42   x030 := (dZ + 2) LAND (dY + 2 - dZ)
             **** ERROR  112
                     43   x031 := (dZ + 2) LAND 3
             **** ERROR  112
                     44   x032 := (dZ + 2) LAND xdat
             **** ERROR  112
                     45   x033 := (dZ + 2) LAND (xdat + 1)
             **** ERROR  112
                     46   x034 := (dZ + 2) LAND dA
             **** ERROR  112
                     47   x035 := (dZ + 2) LAND (dA + 2)
             **** ERROR  112
                     48   x036 := (2 + dY) LAND dZ
             **** ERROR  112
                     49   x037 := (2 + dY) LAND dY
             **** ERROR  112
                     50   x038 := (2 + dY) LAND (dZ + 2)
             **** ERROR  112
                     51   x039 := (2 + dY) LAND (2 + dY)
             **** ERROR  112
                     52   x040 := (2 + dY) LAND (dZ - 2)
             **** ERROR  112
                     53   x041 := (2 + dY) LAND (dZ - dY)
             **** ERROR  112
                     54   x042 := (2 + dY) LAND (dY + 2 - dZ)
             **** ERROR  112
                     55   x043 := (2 + dY) LAND 3
             **** ERROR  112
                     56   x044 := (2 + dY) LAND xdat
             **** ERROR  112
                     57   x045 := (2 + dY) LAND (xdat + 1)
             **** ERROR  112
                     58   x046 := (2 + dY) LAND dA
             **** ERROR  112
                     59   x047 := (2 + dY) LAND (dA + 2)
             **** ERROR  112
                     60   x048 := (dZ - 2) LAND dZ
             **** ERROR  112
                     61   x049 := (dZ - 2) LAND dY
             **** ERROR  112
                     62   x050 := (dZ - 2) LAND (dZ + 2)
             **** ERROR  112
                     63   x051 := (dZ - 2) LAND (2 + dY)
             **** ERROR  112
                     64   x052 := (dZ - 2) LAND (dZ - 2)
             **** ERROR  112
                     65   x053 := (dZ - 2) LAND (dZ - dY)
             **** ERROR  112
                     66   x054 := (dZ - 2) LAND (dY + 2 - dZ)
             **** ERROR  112
                     67   x055 := (dZ - 2) LAND 3
             **** ERROR  112
                     68   x056 := (dZ - 2) LAND xdat
             **** ERROR  112
                     69   x057 := (dZ - 2) LAND (xdat + 1)
             **** ERROR  112
                     70   x058 := (dZ - 2) LAND dA
             **** ERROR  112
                     71   x059 := (dZ - 2) LAND (dA + 2)
             **** ERROR  112
                     72   x060 := (dZ - dY) LAND dZ
             **** ERROR  112
                     73   x061 := (dZ - dY) LAND dY
             **** ERROR  112
                     74   x062 := (dZ - dY) LAND (dZ + 2)
             **** ERROR  112
                     75   x063 := (dZ - dY) LAND (2 + dY)
             **** ERROR  112
                     76   x064 := (dZ - dY) LAND (dZ - 2)
             **** ERROR  112
                     77   x065 := (dZ - dY) LAND (dZ - dY)
             **** ERROR  112
                     78   x066 := (dZ - dY) LAND (dY + 2 - dZ)
             **** ERROR  112
                     79   x067 := (dZ - dY) LAND 3
             **** ERROR  112
                     80   x068 := (dZ - dY) LAND xdat
             **** ERROR  112
                     81   x069 := (dZ - dY) LAND (xdat + 1)
             **** ERROR  112
                     82   x070 := (dZ - dY) LAND dA
             **** ERROR  112
                     83   x071 := (dZ - dY) LAND (dA + 2)
             **** ERROR  112
                     84   x072 := (dY + 2 - dZ) LAND dZ
             **** ERROR  112
                     85   x073 := (dY + 2 - dZ) LAND dY
             **** ERROR  112
                     86   x074 := (dY + 2 - dZ) LAND (dZ + 2)
             **** ERROR  112
                     87   x075 := (dY + 2 - dZ) LAND (2 + dY)
             **** ERROR  112
                     88   x076 := (dY + 2 - dZ) LAND (dZ - 2)
             **** ERROR  112
                     89   x077 := (dY + 2 - dZ) LAND (dZ - dY)
             **** ERROR  112
                     90   x078 := (dY + 2 - dZ) LAND (dY + 2 - dZ)
             **** ERROR  112
                     91   x079 := (dY + 2 - dZ) LAND 3
             **** ERROR  112
                     92   x080 := (dY + 2 - dZ) LAND xdat
             **** ERROR  112
                     93   x081 := (dY + 2 - dZ) LAND (xdat + 1)
             **** ERROR  112
                     94   x082 := (dY + 2 - dZ) LAND dA
             **** ERROR  112
                     95   x083 := (dY + 2 - dZ) LAND (dA + 2)
             **** ERROR  112
                     96   x084 := 3 LAND dZ
             **** ERROR  112
                     97   x085 := 3 LAND dY
             **** ERROR  112
                     98   x086 := 3 LAND (dZ + 2)
             **** ERROR  112
                     99   x087 := 3 LAND (2 + dY)
             **** ERROR  112
                    100   x088 := 3 LAND (dZ - 2)
             **** ERROR  112
                    101   x089 := 3 LAND (dZ - dY)
             **** ERROR  112
                    102   x090 := 3 LAND (dY + 2 - dZ)
             **** ERROR  112
                    103   x091 := 3 LAND 3
                    104   x092 := 3 LAND xdat
             **** ERROR  112
                    105   x093 := 3 LAND (xdat + 1)
             **** ERROR  112
                    106   x094 := 3 LAND dA
             **** ERROR  112
                    107   x095 := 3 LAND (dA + 2)
             **** ERROR  112
                    108   x096 := xdat LAND dZ
             **** ERROR  112
                    109   x097 := xdat LAND dY
             **** ERROR  112
                    110   x098 := xdat LAND (dZ + 2)
             **** ERROR  112
                    111   x099 := xdat LAND (2 + dY)
             **** ERROR  112
                    112   x100 := xdat LAND (dZ - 2)
             **** ERROR  112
                    113   x101 := xdat LAND (dZ - dY)
             **** ERROR  112
                    114   x102 := xdat LAND (dY + 2 - dZ)
             **** ERROR  112
                    115   x103 := xdat LAND 3
             **** ERROR  112
                    116   x104 := xdat LAND xdat
             **** ERROR  112
                    117   x105 := xdat LAND (xdat + 1)
             **** ERROR  112
                    118   x106 := xdat LAND dA
             **** ERROR  112
                    119   x107 := xdat LAND (dA + 2)
             **** ERROR  112
                    120   x108 := (xdat + 1) LAND dZ
             **** ERROR  112
                    121   x109 := (xdat + 1) LAND dY
             **** ERROR  112
                    122   x110 := (xdat + 1) LAND (dZ + 2)
             **** ERROR  112
                    123   x111 := (xdat + 1) LAND (2 + dY)
             **** ERROR  112
                    124   x112 := (xdat + 1) LAND (dZ - 2)
             **** ERROR  112
                    125   x113 := (xdat + 1) LAND (dZ - dY)
             **** ERROR  112
                    126   x114 := (xdat + 1) LAND (dY + 2 - dZ)
             **** ERROR  112
                    127   x115 := (xdat + 1) LAND 3
             **** ERROR  112
                    128   x116 := (xdat + 1) LAND xdat
             **** ERROR  112
                    129   x117 := (xdat + 1) LAND (xdat + 1)
             **** ERROR  112
                    130   x118 := (xdat + 1) LAND dA
             **** ERROR  112
                    131   x119 := (xdat + 1) LAND (dA + 2)
             **** ERROR  112
                    132   x120 := dA LAND dZ
             **** ERROR  112
                    133   x121 := dA LAND dY
             **** ERROR  112
                    134   x122 := dA LAND (dZ + 2)
             **** ERROR  112
                    135   x123 := dA LAND (2 + dY)
             **** ERROR  112
                    136   x124 := dA LAND (dZ - 2)
             **** ERROR  112
                    137   x125 := dA LAND (dZ - dY)
             **** ERROR  112
                    138   x126 := dA LAND (dY + 2 - dZ)
             **** ERROR  112
                    139   x127 := dA LAND 3
             **** ERROR  112
                    140   x128 := dA LAND xdat
             **** ERROR  112
                    141   x129 := dA LAND (xdat + 1)
             **** ERROR  112
                    142   x130 := dA LAND dA
             **** ERROR  112
                    143   x131 := dA LAND (dA + 2)
             **** ERROR  112
                    144   x132 := (dA + 2) LAND dZ
             **** ERROR  112
                    145   x133 := (dA + 2) LAND dY
             **** ERROR  112
                    146   x134 := (dA + 2) LAND (dZ + 2)
             **** ERROR  112
                    147   x135 := (dA + 2) LAND (2 + dY)
             **** ERROR  112
                    148   x136 := (dA + 2) LAND (dZ - 2)
             **** ERROR  112
                    149   x137 := (dA + 2) LAND (dZ - dY)
             **** ERROR  112
                    150   x138 := (dA + 2) LAND (dY + 2 - dZ)
             **** ERROR  112
                    151   x139 := (dA + 2) LAND 3
             **** ERROR  112
                    152   x140 := (dA + 2) LAND xdat
             **** ERROR  112
                    153   x141 := (dA + 2) LAND (xdat + 1)
             **** ERROR  112
                    154   x142 := (dA + 2) LAND dA
             **** ERROR  112
                    155   x143 := (dA + 2) LAND (dA + 2)
             **** ERROR  112
                    156 GLOBAL
0002                157   dA WORD
0004                158   dB ARRAY [3 WORD]
                    159 GLOBAL
0000                160 tproc PROCEDURE
                    161 ENTRY
                    162 back:
0000 1404  0000     163   ldl rr4,#x000
0004 0000  
0006 1404  0000     164   ldl rr4,#x001
000A 0000  
000C 1404  0000     165   ldl rr4,#x002
0010 0000  
0012 1404  0000     166   ldl rr4,#x003
0016 0000  
0018 1404  0000     167   ldl rr4,#x004
001C 0000  
001E 1404  0000     168   ldl rr4,#x005
0022 0000  
0024 1404  0000     169   ldl rr4,#x006
0028 0000  
002A 1404  0000     170   ldl rr4,#x007
002E 0000  
0030 1404  0000     171   ldl rr4,#x008
0034 0000  
0036 1404  0000     172   ldl rr4,#x009
003A 0000  
003C 1404  0000     173   ldl rr4,#x010
0040 0000  
0042 1404  0000     174   ldl rr4,#x011
0046 0000  
0048 1404  0000     175   ldl rr4,#x012
004C 0000  
004E 1404  0000     176   ldl rr4,#x013
0052 0000  
0054 1404  0000     177   ldl rr4,#x014
0058 0000  
005A 1404  0000     178   ldl rr4,#x015
005E 0000  
0060 1404  0000     179   ldl rr4,#x016
0064 0000  
0066 1404  0000     180   ldl rr4,#x017
006A 0000  
006C 1404  0000     181   ldl rr4,#x018
0070 0000  
0072 1404  0000     182   ldl rr4,#x019
0076 0000  
0078 1404  0000     183   ldl rr4,#x020
007C 0000  
007E 1404  0000     184   ldl rr4,#x021
0082 0000  
0084 1404  0000     185   ldl rr4,#x022
0088 0000  
008A 1404  0000     186   ldl rr4,#x023
008E 0000  
0090 1404  0000     187   ldl rr4,#x024
0094 0000  
0096 1404  0000     188   ldl rr4,#x025
009A 0000  
009C 1404  0000     189   ldl rr4,#x026
00A0 0000  
00A2 1404  0000     190   ldl rr4,#x027
00A6 0000  
00A8 1404  0000     191   ldl rr4,#x028
00AC 0000  
00AE 1404  0000     192   ldl rr4,#x029
00B2 0000  
00B4 1404  0000     193   ldl rr4,#x030
00B8 0000  
00BA 1404  0000     194   ldl rr4,#x031
00BE 0000  
00C0 1404  0000     195   ldl rr4,#x032
00C4 0000  
00C6 1404  0000     196   ldl rr4,#x033
00CA 0000  
00CC 1404  0000     197   ldl rr4,#x034
00D0 0000  
00D2 1404  0000     198   ldl rr4,#x035
00D6 0000  
00D8 1404  0000     199   ldl rr4,#x036
00DC 0000  
00DE 1404  0000     200   ldl rr4,#x037
00E2 0000  
00E4 1404  0000     201   ldl rr4,#x038
00E8 0000  
00EA 1404  0000     202   ldl rr4,#x039
00EE 0000  
00F0 1404  0000     203   ldl rr4,#x040
00F4 0000  
00F6 1404  0000     204   ldl rr4,#x041
00FA 0000  
00FC 1404  0000     205   ldl rr4,#x042
0100 0000  
0102 1404  0000     206   ldl rr4,#x043
0106 0000  
0108 1404  0000     207   ldl rr4,#x044
010C 0000  
010E 1404  0000     208   ldl rr4,#x045
0112 0000  
0114 1404  0000     209   ldl rr4,#x046
0118 0000  
011A 1404  0000     210   ldl rr4,#x047
011E 0000  
0120 1404  0000     211   ldl rr4,#x048
0124 0000  
0126 1404  0000     212   ldl rr4,#x049
012A 0000  
012C 1404  0000     213   ldl rr4,#x050
0130 0000  
0132 1404  0000     214   ldl rr4,#x051
0136 0000  
0138 1404  0000     215   ldl rr4,#x052
013C 0000  
013E 1404  0000     216   ldl rr4,#x053
0142 0000  
0144 1404  0000     217   ldl rr4,#x054
0148 0000  
014A 1404  0000     218   ldl rr4,#x055
014E 0000  
0150 1404  0000     219   ldl rr4,#x056
0154 0000  
0156 1404  0000     220   ldl rr4,#x057
015A 0000  
015C 1404  0000     221   ldl rr4,#x058
0160 0000  
0162 1404  0000     222   ldl rr4,#x059
0166 0000  
0168 1404  0000     223   ldl rr4,#x060
016C 0000  
016E 1404  0000     224   ldl rr4,#x061
0172 0000  
0174 1404  0000     225   ldl rr4,#x062
0178 0000  
017A 1404  0000     226   ldl rr4,#x063
017E 0000  
0180 1404  0000     227   ldl rr4,#x064
0184 0000  
0186 1404  0000     228   ldl rr4,#x065
018A 0000  
018C 1404  0000     229   ldl rr4,#x066
0190 0000  
0192 1404  0000     230   ldl rr4,#x067
0196 0000  
0198 1404  0000     231   ldl rr4,#x068
019C 0000  
019E 1404  0000     232   ldl rr4,#x069
01A2 0000  
01A4 1404  0000     233   ldl rr4,#x070
01A8 0000  
01AA 1404  0000     234   ldl rr4,#x071
01AE 0000  
01B0 1404  0000     235   ldl rr4,#x072
01B4 0000  
01B6 1404  0000     236   ldl rr4,#x073
01BA 0000  
01BC 1404  0000     237   ldl rr4,#x074
01C0 0000  
01C2 1404  0000     238   ldl rr4,#x075
01C6 0000  
01C8 1404  0000     239   ldl rr4,#x076
01CC 0000  
01CE 1404  0000     240   ldl rr4,#x077
01D2 0000  
01D4 1404  0000     241   ldl rr4,#x078
01D8 0000  
01DA 1404  0000     242   ldl rr4,#x079
01DE 0000  
01E0 1404  0000     243   ldl rr4,#x080
01E4 0000  
01E6 1404  0000     244   ldl rr4,#x081
01EA 0000  
01EC 1404  0000     245   ldl rr4,#x082
01F0 0000  
01F2 1404  0000     246   ldl rr4,#x083
01F6 0000  
01F8 1404  0000     247   ldl rr4,#x084
01FC 0000  
01FE 1404  0000     248   ldl rr4,#x085
0202 0000  
0204 1404  0000     249   ldl rr4,#x086
0208 0000  
020A 1404  0000     250   ldl rr4,#x087
020E 0000  
0210 1404  0000     251   ldl rr4,#x088
0214 0000  
0216 1404  0000     252   ldl rr4,#x089
021A 0000  
021C 1404  0000     253   ldl rr4,#x090
0220 0000  
0222 1404  0000     254   ldl rr4,#x091
0226 0003  
0228 1404  0000     255   ldl rr4,#x092
022C 0000  
022E 1404  0000     256   ldl rr4,#x093
0232 0000  
0234 1404  0000     257   ldl rr4,#x094
0238 0000  
023A 1404  0000     258   ldl rr4,#x095
023E 0000  
0240 1404  0000     259   ldl rr4,#x096
0244 0000  
0246 1404  0000     260   ldl rr4,#x097
024A 0000  
024C 1404  0000     261   ldl rr4,#x098
0250 0000  
0252 1404  0000     262   ldl rr4,#x099
0256 0000  
0258 1404  0000     263   ldl rr4,#x100
025C 0000  
025E 1404  0000     264   ldl rr4,#x101
0262 0000  
0264 1404  0000     265   ldl rr4,#x102
0268 0000  
026A 1404  0000     266   ldl rr4,#x103
026E 0000  
0270 1404  0000     267   ldl rr4,#x104
0274 0000  
0276 1404  0000     268   ldl rr4,#x105
027A 0000  
027C 1404  0000     269   ldl rr4,#x106
0280 0000  
0282 1404  0000     270   ldl rr4,#x107
0286 0000  
0288 1404  0000     271   ldl rr4,#x108
028C 0000  
028E 1404  0000     272   ldl rr4,#x109
0292 0000  
0294 1404  0000     273   ldl rr4,#x110
0298 0000  
029A 1404  0000     274   ldl rr4,#x111
029E 0000  
02A0 1404  0000     275   ldl rr4,#x112
02A4 0000  
02A6 1404  0000     276   ldl rr4,#x113
02AA 0000  
02AC 1404  0000     277   ldl rr4,#x114
02B0 0000  
02B2 1404  0000     278   ldl rr4,#x115
02B6 0000  
02B8 1404  0000     279   ldl rr4,#x116
02BC 0000  
02BE 1404  0000     280   ldl rr4,#x117
02C2 0000  
02C4 1404  0000     281   ldl rr4,#x118
02C8 0000  
02CA 1404  0000     282   ldl rr4,#x119
02CE 0000  
02D0 1404  0000     283   ldl rr4,#x120
02D4 0000  
02D6 1404  0000     284   ldl rr4,#x121
02DA 0000  
02DC 1404  0000     285   ldl rr4,#x122
02E0 0000  
02E2 1404  0000     286   ldl rr4,#x123
02E6 0000  
02E8 1404  0000     287   ldl rr4,#x124
02EC 0000  
02EE 1404  0000     288   ldl rr4,#x125
02F2 0000  
02F4 1404  0000     289   ldl rr4,#x126
02F8 0000  
02FA 1404  0000     290   ldl rr4,#x127
02FE 0000  
0300 1404  0000     291   ldl rr4,#x128
0304 0000  
0306 1404  0000     292   ldl rr4,#x129
030A 0000  
030C 1404  0000     293   ldl rr4,#x130
0310 0000  
0312 1404  0000     294   ldl rr4,#x131
0316 0000  
0318 1404  0000     295   ldl rr4,#x132
031C 0000  
031E 1404  0000     296   ldl rr4,#x133
0322 0000  
0324 1404  0000     297   ldl rr4,#x134
0328 0000  
032A 1404  0000     298   ldl rr4,#x135
032E 0000  
0330 1404  0000     299   ldl rr4,#x136
0334 0000  
0336 1404  0000     300   ldl rr4,#x137
033A 0000  
033C 1404  0000     301   ldl rr4,#x138
0340 0000  
0342 1404  0000     302   ldl rr4,#x139
0346 0000  
0348 1404  0000     303   ldl rr4,#x140
034C 0000  
034E 1404  0000     304   ldl rr4,#x141
0352 0000  
0354 1404  0000     305   ldl rr4,#x142
0358 0000  
035A 1404  0000     306   ldl rr4,#x143
035E 0000  
                    307 fwd:
0360 9E08           308   ret
0362                309 END tproc
                    310 GLOBAL
000A                311   dY WORD
000C                312   dZ WORD
                    313 END t

 143 errors
Assembly complete
