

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
                     12   c000 := 0 SHR 0
                     13   c001 := 0 SHR 1
                     14   c002 := 0 SHR 5
                     15   c003 := 0 SHR 'A'
                     16   c004 := 0 SHR K
                     17   c005 := 0 SHR SIZEOF REC
                     18   c006 := 0 SHR 33
                     19   c007 := 0 SHR 16
                     20   c008 := 0 SHR 32
                     21   c009 := 1 SHR 0
                     22   c010 := 1 SHR 1
                     23   c011 := 1 SHR 5
                     24   c012 := 1 SHR 'A'
                     25   c013 := 1 SHR K
                     26   c014 := 1 SHR SIZEOF REC
                     27   c015 := 1 SHR 33
                     28   c016 := 1 SHR 16
                     29   c017 := 1 SHR 32
                     30   c018 := 5 SHR 0
                     31   c019 := 5 SHR 1
                     32   c020 := 5 SHR 5
                     33   c021 := 5 SHR 'A'
                     34   c022 := 5 SHR K
                     35   c023 := 5 SHR SIZEOF REC
                     36   c024 := 5 SHR 33
                     37   c025 := 5 SHR 16
                     38   c026 := 5 SHR 32
                     39   c027 := -5 SHR 0
                     40   c028 := -5 SHR 1
                     41   c029 := -5 SHR 5
                     42   c030 := -5 SHR 'A'
                     43   c031 := -5 SHR K
                     44   c032 := -5 SHR SIZEOF REC
                     45   c033 := -5 SHR 33
                     46   c034 := -5 SHR 16
                     47   c035 := -5 SHR 32
                     48   c036 := %7F SHR 0
                     49   c037 := %7F SHR 1
                     50   c038 := %7F SHR 5
                     51   c039 := %7F SHR 'A'
                     52   c040 := %7F SHR K
                     53   c041 := %7F SHR SIZEOF REC
                     54   c042 := %7F SHR 33
                     55   c043 := %7F SHR 16
                     56   c044 := %7F SHR 32
                     57   c045 := %FF SHR 0
                     58   c046 := %FF SHR 1
                     59   c047 := %FF SHR 5
                     60   c048 := %FF SHR 'A'
                     61   c049 := %FF SHR K
                     62   c050 := %FF SHR SIZEOF REC
                     63   c051 := %FF SHR 33
                     64   c052 := %FF SHR 16
                     65   c053 := %FF SHR 32
                     66   c054 := %7FFF SHR 0
                     67   c055 := %7FFF SHR 1
                     68   c056 := %7FFF SHR 5
                     69   c057 := %7FFF SHR 'A'
                     70   c058 := %7FFF SHR K
                     71   c059 := %7FFF SHR SIZEOF REC
                     72   c060 := %7FFF SHR 33
                     73   c061 := %7FFF SHR 16
                     74   c062 := %7FFF SHR 32
                     75   c063 := %FFFF SHR 0
                     76   c064 := %FFFF SHR 1
                     77   c065 := %FFFF SHR 5
                     78   c066 := %FFFF SHR 'A'
                     79   c067 := %FFFF SHR K
                     80   c068 := %FFFF SHR SIZEOF REC
                     81   c069 := %FFFF SHR 33
                     82   c070 := %FFFF SHR 16
                     83   c071 := %FFFF SHR 32
                     84   c072 := %8000 SHR 0
                     85   c073 := %8000 SHR 1
                     86   c074 := %8000 SHR 5
                     87   c075 := %8000 SHR 'A'
                     88   c076 := %8000 SHR K
                     89   c077 := %8000 SHR SIZEOF REC
                     90   c078 := %8000 SHR 33
                     91   c079 := %8000 SHR 16
                     92   c080 := %8000 SHR 32
                     93   c081 := %12345678 SHR 0
                     94   c082 := %12345678 SHR 1
                     95   c083 := %12345678 SHR 5
                     96   c084 := %12345678 SHR 'A'
                     97   c085 := %12345678 SHR K
                     98   c086 := %12345678 SHR SIZEOF REC
                     99   c087 := %12345678 SHR 33
                    100   c088 := %12345678 SHR 16
                    101   c089 := %12345678 SHR 32
                    102   c090 := %FFFFFFFF SHR 0
                    103   c091 := %FFFFFFFF SHR 1
                    104   c092 := %FFFFFFFF SHR 5
                    105   c093 := %FFFFFFFF SHR 'A'
                    106   c094 := %FFFFFFFF SHR K
                    107   c095 := %FFFFFFFF SHR SIZEOF REC
                    108   c096 := %FFFFFFFF SHR 33
                    109   c097 := %FFFFFFFF SHR 16
                    110   c098 := %FFFFFFFF SHR 32
                    111   c099 := 'A' SHR 0
                    112   c100 := 'A' SHR 1
                    113   c101 := 'A' SHR 5
                    114   c102 := 'A' SHR 'A'
                    115   c103 := 'A' SHR K
                    116   c104 := 'A' SHR SIZEOF REC
                    117   c105 := 'A' SHR 33
                    118   c106 := 'A' SHR 16
                    119   c107 := 'A' SHR 32
                    120   c108 := 'AB' SHR 0
                    121   c109 := 'AB' SHR 1
                    122   c110 := 'AB' SHR 5
                    123   c111 := 'AB' SHR 'A'
                    124   c112 := 'AB' SHR K
                    125   c113 := 'AB' SHR SIZEOF REC
                    126   c114 := 'AB' SHR 33
                    127   c115 := 'AB' SHR 16
                    128   c116 := 'AB' SHR 32
                    129   c117 := K SHR 0
                    130   c118 := K SHR 1
                    131   c119 := K SHR 5
                    132   c120 := K SHR 'A'
                    133   c121 := K SHR K
                    134   c122 := K SHR SIZEOF REC
                    135   c123 := K SHR 33
                    136   c124 := K SHR 16
                    137   c125 := K SHR 32
                    138   c126 := KN SHR 0
                    139   c127 := KN SHR 1
                    140   c128 := KN SHR 5
                    141   c129 := KN SHR 'A'
                    142   c130 := KN SHR K
                    143   c131 := KN SHR SIZEOF REC
                    144   c132 := KN SHR 33
                    145   c133 := KN SHR 16
                    146   c134 := KN SHR 32
                    147   c135 := SIZEOF REC SHR 0
                    148   c136 := SIZEOF REC SHR 1
                    149   c137 := SIZEOF REC SHR 5
                    150   c138 := SIZEOF REC SHR 'A'
                    151   c139 := SIZEOF REC SHR K
                    152   c140 := SIZEOF REC SHR SIZEOF REC
                    153   c141 := SIZEOF REC SHR 33
                    154   c142 := SIZEOF REC SHR 16
                    155   c143 := SIZEOF REC SHR 32
                    156   c144 := xdat SHR 0
             **** ERROR  112
                    157   c145 := xdat SHR 1
             **** ERROR  112
                    158   c146 := xdat SHR 5
             **** ERROR  112
                    159   c147 := xdat SHR 'A'
             **** ERROR  112
                    160   c148 := xdat SHR K
             **** ERROR  112
                    161   c149 := xdat SHR SIZEOF REC
             **** ERROR  112
                    162   c150 := xdat SHR 33
             **** ERROR  112
                    163   c151 := xdat SHR 16
             **** ERROR  112
                    164   c152 := xdat SHR 32
             **** ERROR  112
                    165   c153 := other SHR 0
             **** ERROR  112
                    166   c154 := other SHR 1
             **** ERROR  112
                    167   c155 := other SHR 5
             **** ERROR  112
                    168   c156 := other SHR 'A'
             **** ERROR  112
                    169   c157 := other SHR K
             **** ERROR  112
                    170   c158 := other SHR SIZEOF REC
             **** ERROR  112
                    171   c159 := other SHR 33
             **** ERROR  112
                    172   c160 := other SHR 16
             **** ERROR  112
                    173   c161 := other SHR 32
             **** ERROR  112
                    174   c162 := 33 SHR 0
                    175   c163 := 33 SHR 1
                    176   c164 := 33 SHR 5
                    177   c165 := 33 SHR 'A'
                    178   c166 := 33 SHR K
                    179   c167 := 33 SHR SIZEOF REC
                    180   c168 := 33 SHR 33
                    181   c169 := 33 SHR 16
                    182   c170 := 33 SHR 32
                    183   c171 := 16 SHR 0
                    184   c172 := 16 SHR 1
                    185   c173 := 16 SHR 5
                    186   c174 := 16 SHR 'A'
                    187   c175 := 16 SHR K
                    188   c176 := 16 SHR SIZEOF REC
                    189   c177 := 16 SHR 33
                    190   c178 := 16 SHR 16
                    191   c179 := 16 SHR 32
                    192   c180 := 32 SHR 0
                    193   c181 := 32 SHR 1
                    194   c182 := 32 SHR 5
                    195   c183 := 32 SHR 'A'
                    196   c184 := 32 SHR K
                    197   c185 := 32 SHR SIZEOF REC
                    198   c186 := 32 SHR 33
                    199   c187 := 32 SHR 16
                    200   c188 := 32 SHR 32
                    201   c189 := dA SHR 0
             **** ERROR  112
                    202   c190 := dA SHR 1
             **** ERROR  112
                    203   c191 := dA SHR 5
             **** ERROR  112
                    204   c192 := dA SHR 'A'
             **** ERROR  112
                    205   c193 := dA SHR K
             **** ERROR  112
                    206   c194 := dA SHR SIZEOF REC
             **** ERROR  112
                    207   c195 := dA SHR 33
             **** ERROR  112
                    208   c196 := dA SHR 16
             **** ERROR  112
                    209   c197 := dA SHR 32
             **** ERROR  112
                    210   c198 := dB SHR 0
             **** ERROR  112
                    211   c199 := dB SHR 1
             **** ERROR  112
                    212   c200 := dB SHR 5
             **** ERROR  112
                    213   c201 := dB SHR 'A'
             **** ERROR  112
                    214   c202 := dB SHR K
             **** ERROR  112
                    215   c203 := dB SHR SIZEOF REC
             **** ERROR  112
                    216   c204 := dB SHR 33
             **** ERROR  112
                    217   c205 := dB SHR 16
             **** ERROR  112
                    218   c206 := dB SHR 32
             **** ERROR  112
                    219   c207 := dZ SHR 0
             **** ERROR  112
                    220   c208 := dZ SHR 1
             **** ERROR  112
                    221   c209 := dZ SHR 5
             **** ERROR  112
                    222   c210 := dZ SHR 'A'
             **** ERROR  112
                    223   c211 := dZ SHR K
             **** ERROR  112
                    224   c212 := dZ SHR SIZEOF REC
             **** ERROR  112
                    225   c213 := dZ SHR 33
             **** ERROR  112
                    226   c214 := dZ SHR 16
             **** ERROR  112
                    227   c215 := dZ SHR 32
             **** ERROR  112
                    228   c216 := SIZEOF dB SHR 0
             **** ERROR  101
                    229   c217 := SIZEOF dB SHR 1
             **** ERROR  101
                    230   c218 := SIZEOF dB SHR 5
             **** ERROR  101
                    231   c219 := SIZEOF dB SHR 'A'
             **** ERROR  101
                    232   c220 := SIZEOF dB SHR K
             **** ERROR  101
                    233   c221 := SIZEOF dB SHR SIZEOF REC
             **** ERROR  101
                    234   c222 := SIZEOF dB SHR 33
             **** ERROR  101
                    235   c223 := SIZEOF dB SHR 16
             **** ERROR  101
                    236   c224 := SIZEOF dB SHR 32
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
0040 0000  
0042 1404  0000     255   ldl rr4,#c011
0046 0000  
0048 1404  0000     256   ldl rr4,#c012
004C 0001  
004E 1404  0000     257   ldl rr4,#c013
0052 0000  
0054 1404  0000     258   ldl rr4,#c014
0058 0000  
005A 1404  0000     259   ldl rr4,#c015
005E 0001  
0060 1404  0000     260   ldl rr4,#c016
0064 0000  
0066 1404  0000     261   ldl rr4,#c017
006A 0001  
006C 1404  0000     262   ldl rr4,#c018
0070 0000  
0072 1404  0000     263   ldl rr4,#c019
0076 0002  
0078 1404  0000     264   ldl rr4,#c020
007C 0000  
007E 1404  0000     265   ldl rr4,#c021
0082 0005  
0084 1404  0000     266   ldl rr4,#c022
0088 0000  
008A 1404  0000     267   ldl rr4,#c023
008E 0000  
0090 1404  0000     268   ldl rr4,#c024
0094 0005  
0096 1404  0000     269   ldl rr4,#c025
009A 0000  
009C 1404  0000     270   ldl rr4,#c026
00A0 0005  
00A2 1404  0000     271   ldl rr4,#c027
00A6 0000  
00A8 1404  7FFF     272   ldl rr4,#c028
00AC FFFD  
00AE 1404  07FF     273   ldl rr4,#c029
00B2 FFFF  
00B4 1404  FFFF     274   ldl rr4,#c030
00B8 FFFB  
00BA 1404  01FF     275   ldl rr4,#c031
00BE FFFF  
00C0 1404  00FF     276   ldl rr4,#c032
00C4 FFFF  
00C6 1404  FFFF     277   ldl rr4,#c033
00CA FFFB  
00CC 1404  0000     278   ldl rr4,#c034
00D0 FFFF  
00D2 1404  FFFF     279   ldl rr4,#c035
00D6 FFFB  
00D8 1404  0000     280   ldl rr4,#c036
00DC 0000  
00DE 1404  0000     281   ldl rr4,#c037
00E2 003F  
00E4 1404  0000     282   ldl rr4,#c038
00E8 0003  
00EA 1404  0000     283   ldl rr4,#c039
00EE 007F  
00F0 1404  0000     284   ldl rr4,#c040
00F4 0000  
00F6 1404  0000     285   ldl rr4,#c041
00FA 0000  
00FC 1404  0000     286   ldl rr4,#c042
0100 007F  
0102 1404  0000     287   ldl rr4,#c043
0106 0000  
0108 1404  0000     288   ldl rr4,#c044
010C 007F  
010E 1404  0000     289   ldl rr4,#c045
0112 0000  
0114 1404  0000     290   ldl rr4,#c046
0118 007F  
011A 1404  0000     291   ldl rr4,#c047
011E 0007  
0120 1404  0000     292   ldl rr4,#c048
0124 00FF  
0126 1404  0000     293   ldl rr4,#c049
012A 0001  
012C 1404  0000     294   ldl rr4,#c050
0130 0000  
0132 1404  0000     295   ldl rr4,#c051
0136 00FF  
0138 1404  0000     296   ldl rr4,#c052
013C 0000  
013E 1404  0000     297   ldl rr4,#c053
0142 00FF  
0144 1404  0000     298   ldl rr4,#c054
0148 0000  
014A 1404  0000     299   ldl rr4,#c055
014E 3FFF  
0150 1404  0000     300   ldl rr4,#c056
0154 03FF  
0156 1404  0000     301   ldl rr4,#c057
015A 7FFF  
015C 1404  0000     302   ldl rr4,#c058
0160 00FF  
0162 1404  0000     303   ldl rr4,#c059
0166 007F  
0168 1404  0000     304   ldl rr4,#c060
016C 7FFF  
016E 1404  0000     305   ldl rr4,#c061
0172 0000  
0174 1404  0000     306   ldl rr4,#c062
0178 7FFF  
017A 1404  0000     307   ldl rr4,#c063
017E 0000  
0180 1404  0000     308   ldl rr4,#c064
0184 7FFF  
0186 1404  0000     309   ldl rr4,#c065
018A 07FF  
018C 1404  0000     310   ldl rr4,#c066
0190 FFFF  
0192 1404  0000     311   ldl rr4,#c067
0196 01FF  
0198 1404  0000     312   ldl rr4,#c068
019C 00FF  
019E 1404  0000     313   ldl rr4,#c069
01A2 FFFF  
01A4 1404  0000     314   ldl rr4,#c070
01A8 0000  
01AA 1404  0000     315   ldl rr4,#c071
01AE FFFF  
01B0 1404  0000     316   ldl rr4,#c072
01B4 0000  
01B6 1404  0000     317   ldl rr4,#c073
01BA 4000  
01BC 1404  0000     318   ldl rr4,#c074
01C0 0400  
01C2 1404  0000     319   ldl rr4,#c075
01C6 8000  
01C8 1404  0000     320   ldl rr4,#c076
01CC 0100  
01CE 1404  0000     321   ldl rr4,#c077
01D2 0080  
01D4 1404  0000     322   ldl rr4,#c078
01D8 8000  
01DA 1404  0000     323   ldl rr4,#c079
01DE 0000  
01E0 1404  0000     324   ldl rr4,#c080
01E4 8000  
01E6 1404  0000     325   ldl rr4,#c081
01EA 0000  
01EC 1404  091A     326   ldl rr4,#c082
01F0 2B3C  
01F2 1404  0091     327   ldl rr4,#c083
01F6 A2B3  
01F8 1404  1234     328   ldl rr4,#c084
01FC 5678  
01FE 1404  0024     329   ldl rr4,#c085
0202 68AC  
0204 1404  0012     330   ldl rr4,#c086
0208 3456  
020A 1404  1234     331   ldl rr4,#c087
020E 5678  
0210 1404  0000     332   ldl rr4,#c088
0214 1234  
0216 1404  1234     333   ldl rr4,#c089
021A 5678  
021C 1404  0000     334   ldl rr4,#c090
0220 0000  
0222 1404  7FFF     335   ldl rr4,#c091
0226 FFFF  
0228 1404  07FF     336   ldl rr4,#c092
022C FFFF  
022E 1404  FFFF     337   ldl rr4,#c093
0232 FFFF  
0234 1404  01FF     338   ldl rr4,#c094
0238 FFFF  
023A 1404  00FF     339   ldl rr4,#c095
023E FFFF  
0240 1404  FFFF     340   ldl rr4,#c096
0244 FFFF  
0246 1404  0000     341   ldl rr4,#c097
024A FFFF  
024C 1404  FFFF     342   ldl rr4,#c098
0250 FFFF  
0252 1404  0000     343   ldl rr4,#c099
0256 0000  
0258 1404  0000     344   ldl rr4,#c100
025C 0020  
025E 1404  0000     345   ldl rr4,#c101
0262 0002  
0264 1404  0000     346   ldl rr4,#c102
0268 0041  
026A 1404  0000     347   ldl rr4,#c103
026E 0000  
0270 1404  0000     348   ldl rr4,#c104
0274 0000  
0276 1404  0000     349   ldl rr4,#c105
027A 0041  
027C 1404  0000     350   ldl rr4,#c106
0280 0000  
0282 1404  0000     351   ldl rr4,#c107
0286 0041  
0288 1404  0000     352   ldl rr4,#c108
028C 0000  
028E 1404  0000     353   ldl rr4,#c109
0292 20A1  
0294 1404  0000     354   ldl rr4,#c110
0298 020A  
029A 1404  0000     355   ldl rr4,#c111
029E 4142  
02A0 1404  0000     356   ldl rr4,#c112
02A4 0082  
02A6 1404  0000     357   ldl rr4,#c113
02AA 0041  
02AC 1404  0000     358   ldl rr4,#c114
02B0 4142  
02B2 1404  0000     359   ldl rr4,#c115
02B6 0000  
02B8 1404  0000     360   ldl rr4,#c116
02BC 4142  
02BE 1404  0000     361   ldl rr4,#c117
02C2 0000  
02C4 1404  0000     362   ldl rr4,#c118
02C8 0003  
02CA 1404  0000     363   ldl rr4,#c119
02CE 0000  
02D0 1404  0000     364   ldl rr4,#c120
02D4 0007  
02D6 1404  0000     365   ldl rr4,#c121
02DA 0000  
02DC 1404  0000     366   ldl rr4,#c122
02E0 0000  
02E2 1404  0000     367   ldl rr4,#c123
02E6 0007  
02E8 1404  0000     368   ldl rr4,#c124
02EC 0000  
02EE 1404  0000     369   ldl rr4,#c125
02F2 0007  
02F4 1404  0000     370   ldl rr4,#c126
02F8 0000  
02FA 1404  7FFF     371   ldl rr4,#c127
02FE FFFE  
0300 1404  07FF     372   ldl rr4,#c128
0304 FFFF  
0306 1404  FFFF     373   ldl rr4,#c129
030A FFFD  
030C 1404  01FF     374   ldl rr4,#c130
0310 FFFF  
0312 1404  00FF     375   ldl rr4,#c131
0316 FFFF  
0318 1404  FFFF     376   ldl rr4,#c132
031C FFFD  
031E 1404  0000     377   ldl rr4,#c133
0322 FFFF  
0324 1404  FFFF     378   ldl rr4,#c134
0328 FFFD  
032A 1404  0000     379   ldl rr4,#c135
032E 0000  
0330 1404  0000     380   ldl rr4,#c136
0334 0004  
0336 1404  0000     381   ldl rr4,#c137
033A 0000  
033C 1404  0000     382   ldl rr4,#c138
0340 0008  
0342 1404  0000     383   ldl rr4,#c139
0346 0000  
0348 1404  0000     384   ldl rr4,#c140
034C 0000  
034E 1404  0000     385   ldl rr4,#c141
0352 0008  
0354 1404  0000     386   ldl rr4,#c142
0358 0000  
035A 1404  0000     387   ldl rr4,#c143
035E 0008  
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
03D6 0010  
03D8 1404  0000     408   ldl rr4,#c164
03DC 0001  
03DE 1404  0000     409   ldl rr4,#c165
03E2 0021  
03E4 1404  0000     410   ldl rr4,#c166
03E8 0000  
03EA 1404  0000     411   ldl rr4,#c167
03EE 0000  
03F0 1404  0000     412   ldl rr4,#c168
03F4 0021  
03F6 1404  0000     413   ldl rr4,#c169
03FA 0000  
03FC 1404  0000     414   ldl rr4,#c170
0400 0021  
0402 1404  0000     415   ldl rr4,#c171
0406 0000  
0408 1404  0000     416   ldl rr4,#c172
040C 0008  
040E 1404  0000     417   ldl rr4,#c173
0412 0000  
0414 1404  0000     418   ldl rr4,#c174
0418 0010  
041A 1404  0000     419   ldl rr4,#c175
041E 0000  
0420 1404  0000     420   ldl rr4,#c176
0424 0000  
0426 1404  0000     421   ldl rr4,#c177
042A 0010  
042C 1404  0000     422   ldl rr4,#c178
0430 0000  
0432 1404  0000     423   ldl rr4,#c179
0436 0010  
0438 1404  0000     424   ldl rr4,#c180
043C 0000  
043E 1404  0000     425   ldl rr4,#c181
0442 0010  
0444 1404  0000     426   ldl rr4,#c182
0448 0001  
044A 1404  0000     427   ldl rr4,#c183
044E 0020  
0450 1404  0000     428   ldl rr4,#c184
0454 0000  
0456 1404  0000     429   ldl rr4,#c185
045A 0000  
045C 1404  0000     430   ldl rr4,#c186
0460 0020  
0462 1404  0000     431   ldl rr4,#c187
0466 0000  
0468 1404  0000     432   ldl rr4,#c188
046C 0020  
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
