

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
                     12   c000 := 0 SHR 1
                     13   c001 := 0 SHR 5
                     14   c002 := 0 SHR K
                     15   c003 := 0 SHR SIZEOF REC
                     16   c004 := 0 SHR 16
                     17   c005 := 1 SHR 1
                     18   c006 := 1 SHR 5
                     19   c007 := 1 SHR K
                     20   c008 := 1 SHR SIZEOF REC
                     21   c009 := 1 SHR 16
                     22   c010 := 5 SHR 1
                     23   c011 := 5 SHR 5
                     24   c012 := 5 SHR K
                     25   c013 := 5 SHR SIZEOF REC
                     26   c014 := 5 SHR 16
                     27   c015 := -5 SHR 1
                     28   c016 := -5 SHR 5
                     29   c017 := -5 SHR K
                     30   c018 := -5 SHR SIZEOF REC
                     31   c019 := -5 SHR 16
                     32   c020 := %7F SHR 1
                     33   c021 := %7F SHR 5
                     34   c022 := %7F SHR K
                     35   c023 := %7F SHR SIZEOF REC
                     36   c024 := %7F SHR 16
                     37   c025 := %FF SHR 1
                     38   c026 := %FF SHR 5
                     39   c027 := %FF SHR K
                     40   c028 := %FF SHR SIZEOF REC
                     41   c029 := %FF SHR 16
                     42   c030 := %7FFF SHR 1
                     43   c031 := %7FFF SHR 5
                     44   c032 := %7FFF SHR K
                     45   c033 := %7FFF SHR SIZEOF REC
                     46   c034 := %7FFF SHR 16
                     47   c035 := %FFFF SHR 1
                     48   c036 := %FFFF SHR 5
                     49   c037 := %FFFF SHR K
                     50   c038 := %FFFF SHR SIZEOF REC
                     51   c039 := %FFFF SHR 16
                     52   c040 := %8000 SHR 1
                     53   c041 := %8000 SHR 5
                     54   c042 := %8000 SHR K
                     55   c043 := %8000 SHR SIZEOF REC
                     56   c044 := %8000 SHR 16
                     57   c045 := %12345678 SHR 1
                     58   c046 := %12345678 SHR 5
                     59   c047 := %12345678 SHR K
                     60   c048 := %12345678 SHR SIZEOF REC
                     61   c049 := %12345678 SHR 16
                     62   c050 := %FFFFFFFF SHR 1
                     63   c051 := %FFFFFFFF SHR 5
                     64   c052 := %FFFFFFFF SHR K
                     65   c053 := %FFFFFFFF SHR SIZEOF REC
                     66   c054 := %FFFFFFFF SHR 16
                     67   c055 := 'A' SHR 1
                     68   c056 := 'A' SHR 5
                     69   c057 := 'A' SHR K
                     70   c058 := 'A' SHR SIZEOF REC
                     71   c059 := 'A' SHR 16
                     72   c060 := 'AB' SHR 1
                     73   c061 := 'AB' SHR 5
                     74   c062 := 'AB' SHR K
                     75   c063 := 'AB' SHR SIZEOF REC
                     76   c064 := 'AB' SHR 16
                     77   c065 := K SHR 1
                     78   c066 := K SHR 5
                     79   c067 := K SHR K
                     80   c068 := K SHR SIZEOF REC
                     81   c069 := K SHR 16
                     82   c070 := KN SHR 1
                     83   c071 := KN SHR 5
                     84   c072 := KN SHR K
                     85   c073 := KN SHR SIZEOF REC
                     86   c074 := KN SHR 16
                     87   c075 := SIZEOF REC SHR 1
                     88   c076 := SIZEOF REC SHR 5
                     89   c077 := SIZEOF REC SHR K
                     90   c078 := SIZEOF REC SHR SIZEOF REC
                     91   c079 := SIZEOF REC SHR 16
                     92   c080 := xdat SHR 1
             **** ERROR  112
                     93   c081 := xdat SHR 5
             **** ERROR  112
                     94   c082 := xdat SHR K
             **** ERROR  112
                     95   c083 := xdat SHR SIZEOF REC
             **** ERROR  112
                     96   c084 := xdat SHR 16
             **** ERROR  112
                     97   c085 := other SHR 1
             **** ERROR  112
                     98   c086 := other SHR 5
             **** ERROR  112
                     99   c087 := other SHR K
             **** ERROR  112
                    100   c088 := other SHR SIZEOF REC
             **** ERROR  112
                    101   c089 := other SHR 16
             **** ERROR  112
                    102   c090 := 33 SHR 1
                    103   c091 := 33 SHR 5
                    104   c092 := 33 SHR K
                    105   c093 := 33 SHR SIZEOF REC
                    106   c094 := 33 SHR 16
                    107   c095 := 16 SHR 1
                    108   c096 := 16 SHR 5
                    109   c097 := 16 SHR K
                    110   c098 := 16 SHR SIZEOF REC
                    111   c099 := 16 SHR 16
                    112   c100 := 32 SHR 1
                    113   c101 := 32 SHR 5
                    114   c102 := 32 SHR K
                    115   c103 := 32 SHR SIZEOF REC
                    116   c104 := 32 SHR 16
                    117   c105 := dA SHR 1
             **** ERROR  112
                    118   c106 := dA SHR 5
             **** ERROR  112
                    119   c107 := dA SHR K
             **** ERROR  112
                    120   c108 := dA SHR SIZEOF REC
             **** ERROR  112
                    121   c109 := dA SHR 16
             **** ERROR  112
                    122   c110 := dB SHR 1
             **** ERROR  112
                    123   c111 := dB SHR 5
             **** ERROR  112
                    124   c112 := dB SHR K
             **** ERROR  112
                    125   c113 := dB SHR SIZEOF REC
             **** ERROR  112
                    126   c114 := dB SHR 16
             **** ERROR  112
                    127   c115 := dZ SHR 1
             **** ERROR  112
                    128   c116 := dZ SHR 5
             **** ERROR  112
                    129   c117 := dZ SHR K
             **** ERROR  112
                    130   c118 := dZ SHR SIZEOF REC
             **** ERROR  112
                    131   c119 := dZ SHR 16
             **** ERROR  112
                    132   c120 := SIZEOF dB SHR 1
             **** ERROR  101
                    133   c121 := SIZEOF dB SHR 5
             **** ERROR  101
                    134   c122 := SIZEOF dB SHR K
             **** ERROR  101
                    135   c123 := SIZEOF dB SHR SIZEOF REC
             **** ERROR  101
                    136   c124 := SIZEOF dB SHR 16
             **** ERROR  101
                    137 GLOBAL
0002                138   dA WORD
0004                139   dB ARRAY [3 WORD]
                    140 GLOBAL
0000                141 tproc PROCEDURE
                    142 ENTRY
                    143 back:
0000 1404  0000     144   ldl rr4,#c000
0004 0000  
0006 1404  0000     145   ldl rr4,#c001
000A 0000  
000C 1404  0000     146   ldl rr4,#c002
0010 0000  
0012 1404  0000     147   ldl rr4,#c003
0016 0000  
0018 1404  0000     148   ldl rr4,#c004
001C 0000  
001E 1404  0000     149   ldl rr4,#c005
0022 0000  
0024 1404  0000     150   ldl rr4,#c006
0028 0000  
002A 1404  0000     151   ldl rr4,#c007
002E 0000  
0030 1404  0000     152   ldl rr4,#c008
0034 0000  
0036 1404  0000     153   ldl rr4,#c009
003A 0000  
003C 1404  0000     154   ldl rr4,#c010
0040 0002  
0042 1404  0000     155   ldl rr4,#c011
0046 0000  
0048 1404  0000     156   ldl rr4,#c012
004C 0000  
004E 1404  0000     157   ldl rr4,#c013
0052 0000  
0054 1404  0000     158   ldl rr4,#c014
0058 0000  
005A 1404  7FFF     159   ldl rr4,#c015
005E FFFD  
0060 1404  07FF     160   ldl rr4,#c016
0064 FFFF  
0066 1404  01FF     161   ldl rr4,#c017
006A FFFF  
006C 1404  00FF     162   ldl rr4,#c018
0070 FFFF  
0072 1404  0000     163   ldl rr4,#c019
0076 FFFF  
0078 1404  0000     164   ldl rr4,#c020
007C 003F  
007E 1404  0000     165   ldl rr4,#c021
0082 0003  
0084 1404  0000     166   ldl rr4,#c022
0088 0000  
008A 1404  0000     167   ldl rr4,#c023
008E 0000  
0090 1404  0000     168   ldl rr4,#c024
0094 0000  
0096 1404  0000     169   ldl rr4,#c025
009A 007F  
009C 1404  0000     170   ldl rr4,#c026
00A0 0007  
00A2 1404  0000     171   ldl rr4,#c027
00A6 0001  
00A8 1404  0000     172   ldl rr4,#c028
00AC 0000  
00AE 1404  0000     173   ldl rr4,#c029
00B2 0000  
00B4 1404  0000     174   ldl rr4,#c030
00B8 3FFF  
00BA 1404  0000     175   ldl rr4,#c031
00BE 03FF  
00C0 1404  0000     176   ldl rr4,#c032
00C4 00FF  
00C6 1404  0000     177   ldl rr4,#c033
00CA 007F  
00CC 1404  0000     178   ldl rr4,#c034
00D0 0000  
00D2 1404  0000     179   ldl rr4,#c035
00D6 7FFF  
00D8 1404  0000     180   ldl rr4,#c036
00DC 07FF  
00DE 1404  0000     181   ldl rr4,#c037
00E2 01FF  
00E4 1404  0000     182   ldl rr4,#c038
00E8 00FF  
00EA 1404  0000     183   ldl rr4,#c039
00EE 0000  
00F0 1404  0000     184   ldl rr4,#c040
00F4 4000  
00F6 1404  0000     185   ldl rr4,#c041
00FA 0400  
00FC 1404  0000     186   ldl rr4,#c042
0100 0100  
0102 1404  0000     187   ldl rr4,#c043
0106 0080  
0108 1404  0000     188   ldl rr4,#c044
010C 0000  
010E 1404  091A     189   ldl rr4,#c045
0112 2B3C  
0114 1404  0091     190   ldl rr4,#c046
0118 A2B3  
011A 1404  0024     191   ldl rr4,#c047
011E 68AC  
0120 1404  0012     192   ldl rr4,#c048
0124 3456  
0126 1404  0000     193   ldl rr4,#c049
012A 1234  
012C 1404  7FFF     194   ldl rr4,#c050
0130 FFFF  
0132 1404  07FF     195   ldl rr4,#c051
0136 FFFF  
0138 1404  01FF     196   ldl rr4,#c052
013C FFFF  
013E 1404  00FF     197   ldl rr4,#c053
0142 FFFF  
0144 1404  0000     198   ldl rr4,#c054
0148 FFFF  
014A 1404  0000     199   ldl rr4,#c055
014E 0020  
0150 1404  0000     200   ldl rr4,#c056
0154 0002  
0156 1404  0000     201   ldl rr4,#c057
015A 0000  
015C 1404  0000     202   ldl rr4,#c058
0160 0000  
0162 1404  0000     203   ldl rr4,#c059
0166 0000  
0168 1404  0000     204   ldl rr4,#c060
016C 20A1  
016E 1404  0000     205   ldl rr4,#c061
0172 020A  
0174 1404  0000     206   ldl rr4,#c062
0178 0082  
017A 1404  0000     207   ldl rr4,#c063
017E 0041  
0180 1404  0000     208   ldl rr4,#c064
0184 0000  
0186 1404  0000     209   ldl rr4,#c065
018A 0003  
018C 1404  0000     210   ldl rr4,#c066
0190 0000  
0192 1404  0000     211   ldl rr4,#c067
0196 0000  
0198 1404  0000     212   ldl rr4,#c068
019C 0000  
019E 1404  0000     213   ldl rr4,#c069
01A2 0000  
01A4 1404  7FFF     214   ldl rr4,#c070
01A8 FFFE  
01AA 1404  07FF     215   ldl rr4,#c071
01AE FFFF  
01B0 1404  01FF     216   ldl rr4,#c072
01B4 FFFF  
01B6 1404  00FF     217   ldl rr4,#c073
01BA FFFF  
01BC 1404  0000     218   ldl rr4,#c074
01C0 FFFF  
01C2 1404  0000     219   ldl rr4,#c075
01C6 0004  
01C8 1404  0000     220   ldl rr4,#c076
01CC 0000  
01CE 1404  0000     221   ldl rr4,#c077
01D2 0000  
01D4 1404  0000     222   ldl rr4,#c078
01D8 0000  
01DA 1404  0000     223   ldl rr4,#c079
01DE 0000  
01E0 1404  0000     224   ldl rr4,#c080
01E4 0000  
01E6 1404  0000     225   ldl rr4,#c081
01EA 0000  
01EC 1404  0000     226   ldl rr4,#c082
01F0 0000  
01F2 1404  0000     227   ldl rr4,#c083
01F6 0000  
01F8 1404  0000     228   ldl rr4,#c084
01FC 0000  
01FE 1404  0000     229   ldl rr4,#c085
0202 0000  
0204 1404  0000     230   ldl rr4,#c086
0208 0000  
020A 1404  0000     231   ldl rr4,#c087
020E 0000  
0210 1404  0000     232   ldl rr4,#c088
0214 0000  
0216 1404  0000     233   ldl rr4,#c089
021A 0000  
021C 1404  0000     234   ldl rr4,#c090
0220 0010  
0222 1404  0000     235   ldl rr4,#c091
0226 0001  
0228 1404  0000     236   ldl rr4,#c092
022C 0000  
022E 1404  0000     237   ldl rr4,#c093
0232 0000  
0234 1404  0000     238   ldl rr4,#c094
0238 0000  
023A 1404  0000     239   ldl rr4,#c095
023E 0008  
0240 1404  0000     240   ldl rr4,#c096
0244 0000  
0246 1404  0000     241   ldl rr4,#c097
024A 0000  
024C 1404  0000     242   ldl rr4,#c098
0250 0000  
0252 1404  0000     243   ldl rr4,#c099
0256 0000  
0258 1404  0000     244   ldl rr4,#c100
025C 0010  
025E 1404  0000     245   ldl rr4,#c101
0262 0001  
0264 1404  0000     246   ldl rr4,#c102
0268 0000  
026A 1404  0000     247   ldl rr4,#c103
026E 0000  
0270 1404  0000     248   ldl rr4,#c104
0274 0000  
0276 1404  0000     249   ldl rr4,#c105
027A 0000  
027C 1404  0000     250   ldl rr4,#c106
0280 0000  
0282 1404  0000     251   ldl rr4,#c107
0286 0000  
0288 1404  0000     252   ldl rr4,#c108
028C 0000  
028E 1404  0000     253   ldl rr4,#c109
0292 0000  
0294 1404  0000     254   ldl rr4,#c110
0298 0000  
029A 1404  0000     255   ldl rr4,#c111
029E 0000  
02A0 1404  0000     256   ldl rr4,#c112
02A4 0000  
02A6 1404  0000     257   ldl rr4,#c113
02AA 0000  
02AC 1404  0000     258   ldl rr4,#c114
02B0 0000  
02B2 1404  0000     259   ldl rr4,#c115
02B6 0000  
02B8 1404  0000     260   ldl rr4,#c116
02BC 0000  
02BE 1404  0000     261   ldl rr4,#c117
02C2 0000  
02C4 1404  0000     262   ldl rr4,#c118
02C8 0000  
02CA 1404  0000     263   ldl rr4,#c119
02CE 0000  
02D0 1404  0000     264   ldl rr4,#c120
02D4 0000  
02D6 1404  0000     265   ldl rr4,#c121
02DA 0000  
02DC 1404  0000     266   ldl rr4,#c122
02E0 0000  
02E2 1404  0000     267   ldl rr4,#c123
02E6 0000  
02E8 1404  0000     268   ldl rr4,#c124
02EC 0000  
                    269 fwd:
02EE 9E08           270   ret
02F0                271 END tproc
                    272 GLOBAL
000A                273   dZ WORD
                    274 END t

  30 errors
Assembly complete
