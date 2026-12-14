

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
                     12   c000 := 0 SHL 1
                     13   c001 := 0 SHL 5
                     14   c002 := 0 SHL K
                     15   c003 := 0 SHL SIZEOF REC
                     16   c004 := 0 SHL 16
                     17   c005 := 1 SHL 1
                     18   c006 := 1 SHL 5
                     19   c007 := 1 SHL K
                     20   c008 := 1 SHL SIZEOF REC
                     21   c009 := 1 SHL 16
                     22   c010 := 5 SHL 1
                     23   c011 := 5 SHL 5
                     24   c012 := 5 SHL K
                     25   c013 := 5 SHL SIZEOF REC
                     26   c014 := 5 SHL 16
                     27   c015 := -5 SHL 1
                     28   c016 := -5 SHL 5
                     29   c017 := -5 SHL K
                     30   c018 := -5 SHL SIZEOF REC
                     31   c019 := -5 SHL 16
                     32   c020 := %7F SHL 1
                     33   c021 := %7F SHL 5
                     34   c022 := %7F SHL K
                     35   c023 := %7F SHL SIZEOF REC
                     36   c024 := %7F SHL 16
                     37   c025 := %FF SHL 1
                     38   c026 := %FF SHL 5
                     39   c027 := %FF SHL K
                     40   c028 := %FF SHL SIZEOF REC
                     41   c029 := %FF SHL 16
                     42   c030 := %7FFF SHL 1
                     43   c031 := %7FFF SHL 5
                     44   c032 := %7FFF SHL K
                     45   c033 := %7FFF SHL SIZEOF REC
                     46   c034 := %7FFF SHL 16
                     47   c035 := %FFFF SHL 1
                     48   c036 := %FFFF SHL 5
                     49   c037 := %FFFF SHL K
                     50   c038 := %FFFF SHL SIZEOF REC
                     51   c039 := %FFFF SHL 16
                     52   c040 := %8000 SHL 1
                     53   c041 := %8000 SHL 5
                     54   c042 := %8000 SHL K
                     55   c043 := %8000 SHL SIZEOF REC
                     56   c044 := %8000 SHL 16
                     57   c045 := %12345678 SHL 1
                     58   c046 := %12345678 SHL 5
                     59   c047 := %12345678 SHL K
                     60   c048 := %12345678 SHL SIZEOF REC
                     61   c049 := %12345678 SHL 16
                     62   c050 := %FFFFFFFF SHL 1
                     63   c051 := %FFFFFFFF SHL 5
                     64   c052 := %FFFFFFFF SHL K
                     65   c053 := %FFFFFFFF SHL SIZEOF REC
                     66   c054 := %FFFFFFFF SHL 16
                     67   c055 := 'A' SHL 1
                     68   c056 := 'A' SHL 5
                     69   c057 := 'A' SHL K
                     70   c058 := 'A' SHL SIZEOF REC
                     71   c059 := 'A' SHL 16
                     72   c060 := 'AB' SHL 1
                     73   c061 := 'AB' SHL 5
                     74   c062 := 'AB' SHL K
                     75   c063 := 'AB' SHL SIZEOF REC
                     76   c064 := 'AB' SHL 16
                     77   c065 := K SHL 1
                     78   c066 := K SHL 5
                     79   c067 := K SHL K
                     80   c068 := K SHL SIZEOF REC
                     81   c069 := K SHL 16
                     82   c070 := KN SHL 1
                     83   c071 := KN SHL 5
                     84   c072 := KN SHL K
                     85   c073 := KN SHL SIZEOF REC
                     86   c074 := KN SHL 16
                     87   c075 := SIZEOF REC SHL 1
                     88   c076 := SIZEOF REC SHL 5
                     89   c077 := SIZEOF REC SHL K
                     90   c078 := SIZEOF REC SHL SIZEOF REC
                     91   c079 := SIZEOF REC SHL 16
                     92   c080 := xdat SHL 1
             **** ERROR  112
                     93   c081 := xdat SHL 5
             **** ERROR  112
                     94   c082 := xdat SHL K
             **** ERROR  112
                     95   c083 := xdat SHL SIZEOF REC
             **** ERROR  112
                     96   c084 := xdat SHL 16
             **** ERROR  112
                     97   c085 := other SHL 1
             **** ERROR  112
                     98   c086 := other SHL 5
             **** ERROR  112
                     99   c087 := other SHL K
             **** ERROR  112
                    100   c088 := other SHL SIZEOF REC
             **** ERROR  112
                    101   c089 := other SHL 16
             **** ERROR  112
                    102   c090 := 33 SHL 1
                    103   c091 := 33 SHL 5
                    104   c092 := 33 SHL K
                    105   c093 := 33 SHL SIZEOF REC
                    106   c094 := 33 SHL 16
                    107   c095 := 16 SHL 1
                    108   c096 := 16 SHL 5
                    109   c097 := 16 SHL K
                    110   c098 := 16 SHL SIZEOF REC
                    111   c099 := 16 SHL 16
                    112   c100 := 32 SHL 1
                    113   c101 := 32 SHL 5
                    114   c102 := 32 SHL K
                    115   c103 := 32 SHL SIZEOF REC
                    116   c104 := 32 SHL 16
                    117   c105 := dA SHL 1
             **** ERROR  112
                    118   c106 := dA SHL 5
             **** ERROR  112
                    119   c107 := dA SHL K
             **** ERROR  112
                    120   c108 := dA SHL SIZEOF REC
             **** ERROR  112
                    121   c109 := dA SHL 16
             **** ERROR  112
                    122   c110 := dB SHL 1
             **** ERROR  112
                    123   c111 := dB SHL 5
             **** ERROR  112
                    124   c112 := dB SHL K
             **** ERROR  112
                    125   c113 := dB SHL SIZEOF REC
             **** ERROR  112
                    126   c114 := dB SHL 16
             **** ERROR  112
                    127   c115 := dZ SHL 1
             **** ERROR  112
                    128   c116 := dZ SHL 5
             **** ERROR  112
                    129   c117 := dZ SHL K
             **** ERROR  112
                    130   c118 := dZ SHL SIZEOF REC
             **** ERROR  112
                    131   c119 := dZ SHL 16
             **** ERROR  112
                    132   c120 := SIZEOF dB SHL 1
             **** ERROR  101
                    133   c121 := SIZEOF dB SHL 5
             **** ERROR  101
                    134   c122 := SIZEOF dB SHL K
             **** ERROR  101
                    135   c123 := SIZEOF dB SHL SIZEOF REC
             **** ERROR  101
                    136   c124 := SIZEOF dB SHL 16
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
0022 0002  
0024 1404  0000     150   ldl rr4,#c006
0028 0020  
002A 1404  0000     151   ldl rr4,#c007
002E 0080  
0030 1404  0000     152   ldl rr4,#c008
0034 0100  
0036 1404  0001     153   ldl rr4,#c009
003A 0000  
003C 1404  0000     154   ldl rr4,#c010
0040 000A  
0042 1404  0000     155   ldl rr4,#c011
0046 00A0  
0048 1404  0000     156   ldl rr4,#c012
004C 0280  
004E 1404  0000     157   ldl rr4,#c013
0052 0500  
0054 1404  0005     158   ldl rr4,#c014
0058 0000  
005A 1404  FFFF     159   ldl rr4,#c015
005E FFF6  
0060 1404  FFFF     160   ldl rr4,#c016
0064 FF60  
0066 1404  FFFF     161   ldl rr4,#c017
006A FD80  
006C 1404  FFFF     162   ldl rr4,#c018
0070 FB00  
0072 1404  FFFB     163   ldl rr4,#c019
0076 0000  
0078 1404  0000     164   ldl rr4,#c020
007C 00FE  
007E 1404  0000     165   ldl rr4,#c021
0082 0FE0  
0084 1404  0000     166   ldl rr4,#c022
0088 3F80  
008A 1404  0000     167   ldl rr4,#c023
008E 7F00  
0090 1404  007F     168   ldl rr4,#c024
0094 0000  
0096 1404  0000     169   ldl rr4,#c025
009A 01FE  
009C 1404  0000     170   ldl rr4,#c026
00A0 1FE0  
00A2 1404  0000     171   ldl rr4,#c027
00A6 7F80  
00A8 1404  0000     172   ldl rr4,#c028
00AC FF00  
00AE 1404  00FF     173   ldl rr4,#c029
00B2 0000  
00B4 1404  0000     174   ldl rr4,#c030
00B8 FFFE  
00BA 1404  000F     175   ldl rr4,#c031
00BE FFE0  
00C0 1404  003F     176   ldl rr4,#c032
00C4 FF80  
00C6 1404  007F     177   ldl rr4,#c033
00CA FF00  
00CC 1404  7FFF     178   ldl rr4,#c034
00D0 0000  
00D2 1404  0001     179   ldl rr4,#c035
00D6 FFFE  
00D8 1404  001F     180   ldl rr4,#c036
00DC FFE0  
00DE 1404  007F     181   ldl rr4,#c037
00E2 FF80  
00E4 1404  00FF     182   ldl rr4,#c038
00E8 FF00  
00EA 1404  FFFF     183   ldl rr4,#c039
00EE 0000  
00F0 1404  0001     184   ldl rr4,#c040
00F4 0000  
00F6 1404  0010     185   ldl rr4,#c041
00FA 0000  
00FC 1404  0040     186   ldl rr4,#c042
0100 0000  
0102 1404  0080     187   ldl rr4,#c043
0106 0000  
0108 1404  8000     188   ldl rr4,#c044
010C 0000  
010E 1404  2468     189   ldl rr4,#c045
0112 ACF0  
0114 1404  468A     190   ldl rr4,#c046
0118 CF00  
011A 1404  1A2B     191   ldl rr4,#c047
011E 3C00  
0120 1404  3456     192   ldl rr4,#c048
0124 7800  
0126 1404  5678     193   ldl rr4,#c049
012A 0000  
012C 1404  FFFF     194   ldl rr4,#c050
0130 FFFE  
0132 1404  FFFF     195   ldl rr4,#c051
0136 FFE0  
0138 1404  FFFF     196   ldl rr4,#c052
013C FF80  
013E 1404  FFFF     197   ldl rr4,#c053
0142 FF00  
0144 1404  FFFF     198   ldl rr4,#c054
0148 0000  
014A 1404  0000     199   ldl rr4,#c055
014E 0082  
0150 1404  0000     200   ldl rr4,#c056
0154 0820  
0156 1404  0000     201   ldl rr4,#c057
015A 2080  
015C 1404  0000     202   ldl rr4,#c058
0160 4100  
0162 1404  0041     203   ldl rr4,#c059
0166 0000  
0168 1404  0000     204   ldl rr4,#c060
016C 8284  
016E 1404  0008     205   ldl rr4,#c061
0172 2840  
0174 1404  0020     206   ldl rr4,#c062
0178 A100  
017A 1404  0041     207   ldl rr4,#c063
017E 4200  
0180 1404  4142     208   ldl rr4,#c064
0184 0000  
0186 1404  0000     209   ldl rr4,#c065
018A 000E  
018C 1404  0000     210   ldl rr4,#c066
0190 00E0  
0192 1404  0000     211   ldl rr4,#c067
0196 0380  
0198 1404  0000     212   ldl rr4,#c068
019C 0700  
019E 1404  0007     213   ldl rr4,#c069
01A2 0000  
01A4 1404  FFFF     214   ldl rr4,#c070
01A8 FFFA  
01AA 1404  FFFF     215   ldl rr4,#c071
01AE FFA0  
01B0 1404  FFFF     216   ldl rr4,#c072
01B4 FE80  
01B6 1404  FFFF     217   ldl rr4,#c073
01BA FD00  
01BC 1404  FFFD     218   ldl rr4,#c074
01C0 0000  
01C2 1404  0000     219   ldl rr4,#c075
01C6 0010  
01C8 1404  0000     220   ldl rr4,#c076
01CC 0100  
01CE 1404  0000     221   ldl rr4,#c077
01D2 0400  
01D4 1404  0000     222   ldl rr4,#c078
01D8 0800  
01DA 1404  0008     223   ldl rr4,#c079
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
0220 0042  
0222 1404  0000     235   ldl rr4,#c091
0226 0420  
0228 1404  0000     236   ldl rr4,#c092
022C 1080  
022E 1404  0000     237   ldl rr4,#c093
0232 2100  
0234 1404  0021     238   ldl rr4,#c094
0238 0000  
023A 1404  0000     239   ldl rr4,#c095
023E 0020  
0240 1404  0000     240   ldl rr4,#c096
0244 0200  
0246 1404  0000     241   ldl rr4,#c097
024A 0800  
024C 1404  0000     242   ldl rr4,#c098
0250 1000  
0252 1404  0010     243   ldl rr4,#c099
0256 0000  
0258 1404  0000     244   ldl rr4,#c100
025C 0040  
025E 1404  0000     245   ldl rr4,#c101
0262 0400  
0264 1404  0000     246   ldl rr4,#c102
0268 1000  
026A 1404  0000     247   ldl rr4,#c103
026E 2000  
0270 1404  0020     248   ldl rr4,#c104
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
