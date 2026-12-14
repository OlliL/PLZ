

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
                     12   c000 := 0 SHL 0
                     13   c001 := 0 SHL 1
                     14   c002 := 0 SHL 5
                     15   c003 := 0 SHL 'A'
                     16   c004 := 0 SHL K
                     17   c005 := 0 SHL SIZEOF REC
                     18   c006 := 0 SHL 33
                     19   c007 := 0 SHL 16
                     20   c008 := 0 SHL 32
                     21   c009 := 1 SHL 0
                     22   c010 := 1 SHL 1
                     23   c011 := 1 SHL 5
                     24   c012 := 1 SHL 'A'
                     25   c013 := 1 SHL K
                     26   c014 := 1 SHL SIZEOF REC
                     27   c015 := 1 SHL 33
                     28   c016 := 1 SHL 16
                     29   c017 := 1 SHL 32
                     30   c018 := 5 SHL 0
                     31   c019 := 5 SHL 1
                     32   c020 := 5 SHL 5
                     33   c021 := 5 SHL 'A'
                     34   c022 := 5 SHL K
                     35   c023 := 5 SHL SIZEOF REC
                     36   c024 := 5 SHL 33
                     37   c025 := 5 SHL 16
                     38   c026 := 5 SHL 32
                     39   c027 := -5 SHL 0
                     40   c028 := -5 SHL 1
                     41   c029 := -5 SHL 5
                     42   c030 := -5 SHL 'A'
                     43   c031 := -5 SHL K
                     44   c032 := -5 SHL SIZEOF REC
                     45   c033 := -5 SHL 33
                     46   c034 := -5 SHL 16
                     47   c035 := -5 SHL 32
                     48   c036 := %7F SHL 0
                     49   c037 := %7F SHL 1
                     50   c038 := %7F SHL 5
                     51   c039 := %7F SHL 'A'
                     52   c040 := %7F SHL K
                     53   c041 := %7F SHL SIZEOF REC
                     54   c042 := %7F SHL 33
                     55   c043 := %7F SHL 16
                     56   c044 := %7F SHL 32
                     57   c045 := %FF SHL 0
                     58   c046 := %FF SHL 1
                     59   c047 := %FF SHL 5
                     60   c048 := %FF SHL 'A'
                     61   c049 := %FF SHL K
                     62   c050 := %FF SHL SIZEOF REC
                     63   c051 := %FF SHL 33
                     64   c052 := %FF SHL 16
                     65   c053 := %FF SHL 32
                     66   c054 := %7FFF SHL 0
                     67   c055 := %7FFF SHL 1
                     68   c056 := %7FFF SHL 5
                     69   c057 := %7FFF SHL 'A'
                     70   c058 := %7FFF SHL K
                     71   c059 := %7FFF SHL SIZEOF REC
                     72   c060 := %7FFF SHL 33
                     73   c061 := %7FFF SHL 16
                     74   c062 := %7FFF SHL 32
                     75   c063 := %FFFF SHL 0
                     76   c064 := %FFFF SHL 1
                     77   c065 := %FFFF SHL 5
                     78   c066 := %FFFF SHL 'A'
                     79   c067 := %FFFF SHL K
                     80   c068 := %FFFF SHL SIZEOF REC
                     81   c069 := %FFFF SHL 33
                     82   c070 := %FFFF SHL 16
                     83   c071 := %FFFF SHL 32
                     84   c072 := %8000 SHL 0
                     85   c073 := %8000 SHL 1
                     86   c074 := %8000 SHL 5
                     87   c075 := %8000 SHL 'A'
                     88   c076 := %8000 SHL K
                     89   c077 := %8000 SHL SIZEOF REC
                     90   c078 := %8000 SHL 33
                     91   c079 := %8000 SHL 16
                     92   c080 := %8000 SHL 32
                     93   c081 := %12345678 SHL 0
                     94   c082 := %12345678 SHL 1
                     95   c083 := %12345678 SHL 5
                     96   c084 := %12345678 SHL 'A'
                     97   c085 := %12345678 SHL K
                     98   c086 := %12345678 SHL SIZEOF REC
                     99   c087 := %12345678 SHL 33
                    100   c088 := %12345678 SHL 16
                    101   c089 := %12345678 SHL 32
                    102   c090 := %FFFFFFFF SHL 0
                    103   c091 := %FFFFFFFF SHL 1
                    104   c092 := %FFFFFFFF SHL 5
                    105   c093 := %FFFFFFFF SHL 'A'
                    106   c094 := %FFFFFFFF SHL K
                    107   c095 := %FFFFFFFF SHL SIZEOF REC
                    108   c096 := %FFFFFFFF SHL 33
                    109   c097 := %FFFFFFFF SHL 16
                    110   c098 := %FFFFFFFF SHL 32
                    111   c099 := 'A' SHL 0
                    112   c100 := 'A' SHL 1
                    113   c101 := 'A' SHL 5
                    114   c102 := 'A' SHL 'A'
                    115   c103 := 'A' SHL K
                    116   c104 := 'A' SHL SIZEOF REC
                    117   c105 := 'A' SHL 33
                    118   c106 := 'A' SHL 16
                    119   c107 := 'A' SHL 32
                    120   c108 := 'AB' SHL 0
                    121   c109 := 'AB' SHL 1
                    122   c110 := 'AB' SHL 5
                    123   c111 := 'AB' SHL 'A'
                    124   c112 := 'AB' SHL K
                    125   c113 := 'AB' SHL SIZEOF REC
                    126   c114 := 'AB' SHL 33
                    127   c115 := 'AB' SHL 16
                    128   c116 := 'AB' SHL 32
                    129   c117 := K SHL 0
                    130   c118 := K SHL 1
                    131   c119 := K SHL 5
                    132   c120 := K SHL 'A'
                    133   c121 := K SHL K
                    134   c122 := K SHL SIZEOF REC
                    135   c123 := K SHL 33
                    136   c124 := K SHL 16
                    137   c125 := K SHL 32
                    138   c126 := KN SHL 0
                    139   c127 := KN SHL 1
                    140   c128 := KN SHL 5
                    141   c129 := KN SHL 'A'
                    142   c130 := KN SHL K
                    143   c131 := KN SHL SIZEOF REC
                    144   c132 := KN SHL 33
                    145   c133 := KN SHL 16
                    146   c134 := KN SHL 32
                    147   c135 := SIZEOF REC SHL 0
                    148   c136 := SIZEOF REC SHL 1
                    149   c137 := SIZEOF REC SHL 5
                    150   c138 := SIZEOF REC SHL 'A'
                    151   c139 := SIZEOF REC SHL K
                    152   c140 := SIZEOF REC SHL SIZEOF REC
                    153   c141 := SIZEOF REC SHL 33
                    154   c142 := SIZEOF REC SHL 16
                    155   c143 := SIZEOF REC SHL 32
                    156   c144 := xdat SHL 0
             **** ERROR  112
                    157   c145 := xdat SHL 1
             **** ERROR  112
                    158   c146 := xdat SHL 5
             **** ERROR  112
                    159   c147 := xdat SHL 'A'
             **** ERROR  112
                    160   c148 := xdat SHL K
             **** ERROR  112
                    161   c149 := xdat SHL SIZEOF REC
             **** ERROR  112
                    162   c150 := xdat SHL 33
             **** ERROR  112
                    163   c151 := xdat SHL 16
             **** ERROR  112
                    164   c152 := xdat SHL 32
             **** ERROR  112
                    165   c153 := other SHL 0
             **** ERROR  112
                    166   c154 := other SHL 1
             **** ERROR  112
                    167   c155 := other SHL 5
             **** ERROR  112
                    168   c156 := other SHL 'A'
             **** ERROR  112
                    169   c157 := other SHL K
             **** ERROR  112
                    170   c158 := other SHL SIZEOF REC
             **** ERROR  112
                    171   c159 := other SHL 33
             **** ERROR  112
                    172   c160 := other SHL 16
             **** ERROR  112
                    173   c161 := other SHL 32
             **** ERROR  112
                    174   c162 := 33 SHL 0
                    175   c163 := 33 SHL 1
                    176   c164 := 33 SHL 5
                    177   c165 := 33 SHL 'A'
                    178   c166 := 33 SHL K
                    179   c167 := 33 SHL SIZEOF REC
                    180   c168 := 33 SHL 33
                    181   c169 := 33 SHL 16
                    182   c170 := 33 SHL 32
                    183   c171 := 16 SHL 0
                    184   c172 := 16 SHL 1
                    185   c173 := 16 SHL 5
                    186   c174 := 16 SHL 'A'
                    187   c175 := 16 SHL K
                    188   c176 := 16 SHL SIZEOF REC
                    189   c177 := 16 SHL 33
                    190   c178 := 16 SHL 16
                    191   c179 := 16 SHL 32
                    192   c180 := 32 SHL 0
                    193   c181 := 32 SHL 1
                    194   c182 := 32 SHL 5
                    195   c183 := 32 SHL 'A'
                    196   c184 := 32 SHL K
                    197   c185 := 32 SHL SIZEOF REC
                    198   c186 := 32 SHL 33
                    199   c187 := 32 SHL 16
                    200   c188 := 32 SHL 32
                    201   c189 := dA SHL 0
             **** ERROR  112
                    202   c190 := dA SHL 1
             **** ERROR  112
                    203   c191 := dA SHL 5
             **** ERROR  112
                    204   c192 := dA SHL 'A'
             **** ERROR  112
                    205   c193 := dA SHL K
             **** ERROR  112
                    206   c194 := dA SHL SIZEOF REC
             **** ERROR  112
                    207   c195 := dA SHL 33
             **** ERROR  112
                    208   c196 := dA SHL 16
             **** ERROR  112
                    209   c197 := dA SHL 32
             **** ERROR  112
                    210   c198 := dB SHL 0
             **** ERROR  112
                    211   c199 := dB SHL 1
             **** ERROR  112
                    212   c200 := dB SHL 5
             **** ERROR  112
                    213   c201 := dB SHL 'A'
             **** ERROR  112
                    214   c202 := dB SHL K
             **** ERROR  112
                    215   c203 := dB SHL SIZEOF REC
             **** ERROR  112
                    216   c204 := dB SHL 33
             **** ERROR  112
                    217   c205 := dB SHL 16
             **** ERROR  112
                    218   c206 := dB SHL 32
             **** ERROR  112
                    219   c207 := dZ SHL 0
             **** ERROR  112
                    220   c208 := dZ SHL 1
             **** ERROR  112
                    221   c209 := dZ SHL 5
             **** ERROR  112
                    222   c210 := dZ SHL 'A'
             **** ERROR  112
                    223   c211 := dZ SHL K
             **** ERROR  112
                    224   c212 := dZ SHL SIZEOF REC
             **** ERROR  112
                    225   c213 := dZ SHL 33
             **** ERROR  112
                    226   c214 := dZ SHL 16
             **** ERROR  112
                    227   c215 := dZ SHL 32
             **** ERROR  112
                    228   c216 := SIZEOF dB SHL 0
             **** ERROR  101
                    229   c217 := SIZEOF dB SHL 1
             **** ERROR  101
                    230   c218 := SIZEOF dB SHL 5
             **** ERROR  101
                    231   c219 := SIZEOF dB SHL 'A'
             **** ERROR  101
                    232   c220 := SIZEOF dB SHL K
             **** ERROR  101
                    233   c221 := SIZEOF dB SHL SIZEOF REC
             **** ERROR  101
                    234   c222 := SIZEOF dB SHL 33
             **** ERROR  101
                    235   c223 := SIZEOF dB SHL 16
             **** ERROR  101
                    236   c224 := SIZEOF dB SHL 32
             **** ERROR  101
                    237 GLOBAL
0002                238   dA WORD
0004                239   dB ARRAY [3 WORD]
                    240 GLOBAL
0000                241 tproc PROCEDURE
                    242 ENTRY
                    243 back:
0000 1404  0000     244   ldl rr4,#c000
0004 0000  
0006 1404  0000     245   ldl rr4,#c001
000A 0000  
000C 1404  0000     246   ldl rr4,#c002
0010 0000  
0012 1404  0000     247   ldl rr4,#c003
0016 0000  
0018 1404  0000     248   ldl rr4,#c004
001C 0000  
001E 1404  0000     249   ldl rr4,#c005
0022 0000  
0024 1404  0000     250   ldl rr4,#c006
0028 0000  
002A 1404  0000     251   ldl rr4,#c007
002E 0000  
0030 1404  0000     252   ldl rr4,#c008
0034 0000  
0036 1404  0000     253   ldl rr4,#c009
003A 0000  
003C 1404  0000     254   ldl rr4,#c010
0040 0002  
0042 1404  0000     255   ldl rr4,#c011
0046 0020  
0048 1404  0000     256   ldl rr4,#c012
004C 0000  
004E 1404  0000     257   ldl rr4,#c013
0052 0080  
0054 1404  0000     258   ldl rr4,#c014
0058 0100  
005A 1404  0000     259   ldl rr4,#c015
005E 0000  
0060 1404  0001     260   ldl rr4,#c016
0064 0000  
0066 1404  0000     261   ldl rr4,#c017
006A 0000  
006C 1404  0000     262   ldl rr4,#c018
0070 0000  
0072 1404  0000     263   ldl rr4,#c019
0076 000A  
0078 1404  0000     264   ldl rr4,#c020
007C 00A0  
007E 1404  0000     265   ldl rr4,#c021
0082 0000  
0084 1404  0000     266   ldl rr4,#c022
0088 0280  
008A 1404  0000     267   ldl rr4,#c023
008E 0500  
0090 1404  0000     268   ldl rr4,#c024
0094 0000  
0096 1404  0005     269   ldl rr4,#c025
009A 0000  
009C 1404  0000     270   ldl rr4,#c026
00A0 0000  
00A2 1404  0000     271   ldl rr4,#c027
00A6 0000  
00A8 1404  FFFF     272   ldl rr4,#c028
00AC FFF6  
00AE 1404  FFFF     273   ldl rr4,#c029
00B2 FF60  
00B4 1404  0000     274   ldl rr4,#c030
00B8 0000  
00BA 1404  FFFF     275   ldl rr4,#c031
00BE FD80  
00C0 1404  FFFF     276   ldl rr4,#c032
00C4 FB00  
00C6 1404  0000     277   ldl rr4,#c033
00CA 0000  
00CC 1404  FFFB     278   ldl rr4,#c034
00D0 0000  
00D2 1404  0000     279   ldl rr4,#c035
00D6 0000  
00D8 1404  0000     280   ldl rr4,#c036
00DC 0000  
00DE 1404  0000     281   ldl rr4,#c037
00E2 00FE  
00E4 1404  0000     282   ldl rr4,#c038
00E8 0FE0  
00EA 1404  0000     283   ldl rr4,#c039
00EE 0000  
00F0 1404  0000     284   ldl rr4,#c040
00F4 3F80  
00F6 1404  0000     285   ldl rr4,#c041
00FA 7F00  
00FC 1404  0000     286   ldl rr4,#c042
0100 0000  
0102 1404  007F     287   ldl rr4,#c043
0106 0000  
0108 1404  0000     288   ldl rr4,#c044
010C 0000  
010E 1404  0000     289   ldl rr4,#c045
0112 0000  
0114 1404  0000     290   ldl rr4,#c046
0118 01FE  
011A 1404  0000     291   ldl rr4,#c047
011E 1FE0  
0120 1404  0000     292   ldl rr4,#c048
0124 0000  
0126 1404  0000     293   ldl rr4,#c049
012A 7F80  
012C 1404  0000     294   ldl rr4,#c050
0130 FF00  
0132 1404  0000     295   ldl rr4,#c051
0136 0000  
0138 1404  00FF     296   ldl rr4,#c052
013C 0000  
013E 1404  0000     297   ldl rr4,#c053
0142 0000  
0144 1404  0000     298   ldl rr4,#c054
0148 0000  
014A 1404  0000     299   ldl rr4,#c055
014E FFFE  
0150 1404  000F     300   ldl rr4,#c056
0154 FFE0  
0156 1404  0000     301   ldl rr4,#c057
015A 0000  
015C 1404  003F     302   ldl rr4,#c058
0160 FF80  
0162 1404  007F     303   ldl rr4,#c059
0166 FF00  
0168 1404  0000     304   ldl rr4,#c060
016C 0000  
016E 1404  7FFF     305   ldl rr4,#c061
0172 0000  
0174 1404  0000     306   ldl rr4,#c062
0178 0000  
017A 1404  0000     307   ldl rr4,#c063
017E 0000  
0180 1404  0001     308   ldl rr4,#c064
0184 FFFE  
0186 1404  001F     309   ldl rr4,#c065
018A FFE0  
018C 1404  0000     310   ldl rr4,#c066
0190 0000  
0192 1404  007F     311   ldl rr4,#c067
0196 FF80  
0198 1404  00FF     312   ldl rr4,#c068
019C FF00  
019E 1404  0000     313   ldl rr4,#c069
01A2 0000  
01A4 1404  FFFF     314   ldl rr4,#c070
01A8 0000  
01AA 1404  0000     315   ldl rr4,#c071
01AE 0000  
01B0 1404  0000     316   ldl rr4,#c072
01B4 0000  
01B6 1404  0001     317   ldl rr4,#c073
01BA 0000  
01BC 1404  0010     318   ldl rr4,#c074
01C0 0000  
01C2 1404  0000     319   ldl rr4,#c075
01C6 0000  
01C8 1404  0040     320   ldl rr4,#c076
01CC 0000  
01CE 1404  0080     321   ldl rr4,#c077
01D2 0000  
01D4 1404  0000     322   ldl rr4,#c078
01D8 0000  
01DA 1404  8000     323   ldl rr4,#c079
01DE 0000  
01E0 1404  0000     324   ldl rr4,#c080
01E4 0000  
01E6 1404  0000     325   ldl rr4,#c081
01EA 0000  
01EC 1404  2468     326   ldl rr4,#c082
01F0 ACF0  
01F2 1404  468A     327   ldl rr4,#c083
01F6 CF00  
01F8 1404  0000     328   ldl rr4,#c084
01FC 0000  
01FE 1404  1A2B     329   ldl rr4,#c085
0202 3C00  
0204 1404  3456     330   ldl rr4,#c086
0208 7800  
020A 1404  0000     331   ldl rr4,#c087
020E 0000  
0210 1404  5678     332   ldl rr4,#c088
0214 0000  
0216 1404  0000     333   ldl rr4,#c089
021A 0000  
021C 1404  0000     334   ldl rr4,#c090
0220 0000  
0222 1404  FFFF     335   ldl rr4,#c091
0226 FFFE  
0228 1404  FFFF     336   ldl rr4,#c092
022C FFE0  
022E 1404  0000     337   ldl rr4,#c093
0232 0000  
0234 1404  FFFF     338   ldl rr4,#c094
0238 FF80  
023A 1404  FFFF     339   ldl rr4,#c095
023E FF00  
0240 1404  0000     340   ldl rr4,#c096
0244 0000  
0246 1404  FFFF     341   ldl rr4,#c097
024A 0000  
024C 1404  0000     342   ldl rr4,#c098
0250 0000  
0252 1404  0000     343   ldl rr4,#c099
0256 0000  
0258 1404  0000     344   ldl rr4,#c100
025C 0082  
025E 1404  0000     345   ldl rr4,#c101
0262 0820  
0264 1404  0000     346   ldl rr4,#c102
0268 0000  
026A 1404  0000     347   ldl rr4,#c103
026E 2080  
0270 1404  0000     348   ldl rr4,#c104
0274 4100  
0276 1404  0000     349   ldl rr4,#c105
027A 0000  
027C 1404  0041     350   ldl rr4,#c106
0280 0000  
0282 1404  0000     351   ldl rr4,#c107
0286 0000  
0288 1404  0000     352   ldl rr4,#c108
028C 0000  
028E 1404  0000     353   ldl rr4,#c109
0292 8284  
0294 1404  0008     354   ldl rr4,#c110
0298 2840  
029A 1404  0000     355   ldl rr4,#c111
029E 0000  
02A0 1404  0020     356   ldl rr4,#c112
02A4 A100  
02A6 1404  0041     357   ldl rr4,#c113
02AA 4200  
02AC 1404  0000     358   ldl rr4,#c114
02B0 0000  
02B2 1404  4142     359   ldl rr4,#c115
02B6 0000  
02B8 1404  0000     360   ldl rr4,#c116
02BC 0000  
02BE 1404  0000     361   ldl rr4,#c117
02C2 0000  
02C4 1404  0000     362   ldl rr4,#c118
02C8 000E  
02CA 1404  0000     363   ldl rr4,#c119
02CE 00E0  
02D0 1404  0000     364   ldl rr4,#c120
02D4 0000  
02D6 1404  0000     365   ldl rr4,#c121
02DA 0380  
02DC 1404  0000     366   ldl rr4,#c122
02E0 0700  
02E2 1404  0000     367   ldl rr4,#c123
02E6 0000  
02E8 1404  0007     368   ldl rr4,#c124
02EC 0000  
02EE 1404  0000     369   ldl rr4,#c125
02F2 0000  
02F4 1404  0000     370   ldl rr4,#c126
02F8 0000  
02FA 1404  FFFF     371   ldl rr4,#c127
02FE FFFA  
0300 1404  FFFF     372   ldl rr4,#c128
0304 FFA0  
0306 1404  0000     373   ldl rr4,#c129
030A 0000  
030C 1404  FFFF     374   ldl rr4,#c130
0310 FE80  
0312 1404  FFFF     375   ldl rr4,#c131
0316 FD00  
0318 1404  0000     376   ldl rr4,#c132
031C 0000  
031E 1404  FFFD     377   ldl rr4,#c133
0322 0000  
0324 1404  0000     378   ldl rr4,#c134
0328 0000  
032A 1404  0000     379   ldl rr4,#c135
032E 0000  
0330 1404  0000     380   ldl rr4,#c136
0334 0010  
0336 1404  0000     381   ldl rr4,#c137
033A 0100  
033C 1404  0000     382   ldl rr4,#c138
0340 0000  
0342 1404  0000     383   ldl rr4,#c139
0346 0400  
0348 1404  0000     384   ldl rr4,#c140
034C 0800  
034E 1404  0000     385   ldl rr4,#c141
0352 0000  
0354 1404  0008     386   ldl rr4,#c142
0358 0000  
035A 1404  0000     387   ldl rr4,#c143
035E 0000  
0360 1404  0000     388   ldl rr4,#c144
0364 0000  
0366 1404  0000     389   ldl rr4,#c145
036A 0000  
036C 1404  0000     390   ldl rr4,#c146
0370 0000  
0372 1404  0000     391   ldl rr4,#c147
0376 0000  
0378 1404  0000     392   ldl rr4,#c148
037C 0000  
037E 1404  0000     393   ldl rr4,#c149
0382 0000  
0384 1404  0000     394   ldl rr4,#c150
0388 0000  
038A 1404  0000     395   ldl rr4,#c151
038E 0000  
0390 1404  0000     396   ldl rr4,#c152
0394 0000  
0396 1404  0000     397   ldl rr4,#c153
039A 0000  
039C 1404  0000     398   ldl rr4,#c154
03A0 0000  
03A2 1404  0000     399   ldl rr4,#c155
03A6 0000  
03A8 1404  0000     400   ldl rr4,#c156
03AC 0000  
03AE 1404  0000     401   ldl rr4,#c157
03B2 0000  
03B4 1404  0000     402   ldl rr4,#c158
03B8 0000  
03BA 1404  0000     403   ldl rr4,#c159
03BE 0000  
03C0 1404  0000     404   ldl rr4,#c160
03C4 0000  
03C6 1404  0000     405   ldl rr4,#c161
03CA 0000  
03CC 1404  0000     406   ldl rr4,#c162
03D0 0000  
03D2 1404  0000     407   ldl rr4,#c163
03D6 0042  
03D8 1404  0000     408   ldl rr4,#c164
03DC 0420  
03DE 1404  0000     409   ldl rr4,#c165
03E2 0000  
03E4 1404  0000     410   ldl rr4,#c166
03E8 1080  
03EA 1404  0000     411   ldl rr4,#c167
03EE 2100  
03F0 1404  0000     412   ldl rr4,#c168
03F4 0000  
03F6 1404  0021     413   ldl rr4,#c169
03FA 0000  
03FC 1404  0000     414   ldl rr4,#c170
0400 0000  
0402 1404  0000     415   ldl rr4,#c171
0406 0000  
0408 1404  0000     416   ldl rr4,#c172
040C 0020  
040E 1404  0000     417   ldl rr4,#c173
0412 0200  
0414 1404  0000     418   ldl rr4,#c174
0418 0000  
041A 1404  0000     419   ldl rr4,#c175
041E 0800  
0420 1404  0000     420   ldl rr4,#c176
0424 1000  
0426 1404  0000     421   ldl rr4,#c177
042A 0000  
042C 1404  0010     422   ldl rr4,#c178
0430 0000  
0432 1404  0000     423   ldl rr4,#c179
0436 0000  
0438 1404  0000     424   ldl rr4,#c180
043C 0000  
043E 1404  0000     425   ldl rr4,#c181
0442 0040  
0444 1404  0000     426   ldl rr4,#c182
0448 0400  
044A 1404  0000     427   ldl rr4,#c183
044E 0000  
0450 1404  0000     428   ldl rr4,#c184
0454 1000  
0456 1404  0000     429   ldl rr4,#c185
045A 2000  
045C 1404  0000     430   ldl rr4,#c186
0460 0000  
0462 1404  0020     431   ldl rr4,#c187
0466 0000  
0468 1404  0000     432   ldl rr4,#c188
046C 0000  
046E 1404  0000     433   ldl rr4,#c189
0472 0000  
0474 1404  0000     434   ldl rr4,#c190
0478 0000  
047A 1404  0000     435   ldl rr4,#c191
047E 0000  
0480 1404  0000     436   ldl rr4,#c192
0484 0000  
0486 1404  0000     437   ldl rr4,#c193
048A 0000  
048C 1404  0000     438   ldl rr4,#c194
0490 0000  
0492 1404  0000     439   ldl rr4,#c195
0496 0000  
0498 1404  0000     440   ldl rr4,#c196
049C 0000  
049E 1404  0000     441   ldl rr4,#c197
04A2 0000  
04A4 1404  0000     442   ldl rr4,#c198
04A8 0000  
04AA 1404  0000     443   ldl rr4,#c199
04AE 0000  
04B0 1404  0000     444   ldl rr4,#c200
04B4 0000  
04B6 1404  0000     445   ldl rr4,#c201
04BA 0000  
04BC 1404  0000     446   ldl rr4,#c202
04C0 0000  
04C2 1404  0000     447   ldl rr4,#c203
04C6 0000  
04C8 1404  0000     448   ldl rr4,#c204
04CC 0000  
04CE 1404  0000     449   ldl rr4,#c205
04D2 0000  
04D4 1404  0000     450   ldl rr4,#c206
04D8 0000  
04DA 1404  0000     451   ldl rr4,#c207
04DE 0000  
04E0 1404  0000     452   ldl rr4,#c208
04E4 0000  
04E6 1404  0000     453   ldl rr4,#c209
04EA 0000  
04EC 1404  0000     454   ldl rr4,#c210
04F0 0000  
04F2 1404  0000     455   ldl rr4,#c211
04F6 0000  
04F8 1404  0000     456   ldl rr4,#c212
04FC 0000  
04FE 1404  0000     457   ldl rr4,#c213
0502 0000  
0504 1404  0000     458   ldl rr4,#c214
0508 0000  
050A 1404  0000     459   ldl rr4,#c215
050E 0000  
0510 1404  0000     460   ldl rr4,#c216
0514 0000  
0516 1404  0000     461   ldl rr4,#c217
051A 0000  
051C 1404  0000     462   ldl rr4,#c218
0520 0000  
0522 1404  0000     463   ldl rr4,#c219
0526 0000  
0528 1404  0000     464   ldl rr4,#c220
052C 0000  
052E 1404  0000     465   ldl rr4,#c221
0532 0000  
0534 1404  0000     466   ldl rr4,#c222
0538 0000  
053A 1404  0000     467   ldl rr4,#c223
053E 0000  
0540 1404  0000     468   ldl rr4,#c224
0544 0000  
                    469 fwd:
0546 9E08           470   ret
0548                471 END tproc
                    472 GLOBAL
000A                473   dZ WORD
                    474 END t

  54 errors
Assembly complete
