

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
                     12   c000 := 0 MOD -5
                     13   c001 := 0 MOD %FFFFFFFF
                     14   c002 := 0 MOD %FFFFFFFE
                     15   c003 := 0 MOD %80000000
                     16   c004 := 0 MOD %80000001
                     17   c005 := 0 MOD KN
                     18   c006 := 0 MOD 3
                     19   c007 := 0 MOD 0
                     20   c008 := 1 MOD -5
                     21   c009 := 1 MOD %FFFFFFFF
                     22   c010 := 1 MOD %FFFFFFFE
                     23   c011 := 1 MOD %80000000
                     24   c012 := 1 MOD %80000001
                     25   c013 := 1 MOD KN
                     26   c014 := 1 MOD 3
                     27   c015 := 1 MOD 0
                     28   c016 := 5 MOD -5
                     29   c017 := 5 MOD %FFFFFFFF
                     30   c018 := 5 MOD %FFFFFFFE
                     31   c019 := 5 MOD %80000000
                     32   c020 := 5 MOD %80000001
                     33   c021 := 5 MOD KN
                     34   c022 := 5 MOD 3
                     35   c023 := 5 MOD 0
                     36   c024 := -5 MOD -5
                     37   c025 := -5 MOD %FFFFFFFF
                     38   c026 := -5 MOD %FFFFFFFE
                     39   c027 := -5 MOD %80000000
                     40   c028 := -5 MOD %80000001
                     41   c029 := -5 MOD KN
                     42   c030 := -5 MOD 3
                     43   c031 := -5 MOD 0
                     44   c032 := %7FFFFFFF MOD -5
                     45   c033 := %7FFFFFFF MOD %FFFFFFFF
                     46   c034 := %7FFFFFFF MOD %FFFFFFFE
                     47   c035 := %7FFFFFFF MOD %80000000
                     48   c036 := %7FFFFFFF MOD %80000001
                     49   c037 := %7FFFFFFF MOD KN
                     50   c038 := %7FFFFFFF MOD 3
                     51   c039 := %7FFFFFFF MOD 0
                     52   c040 := %80000000 MOD -5
                     53   c041 := %80000000 MOD %FFFFFFFF
                     54   c042 := %80000000 MOD %FFFFFFFE
                     55   c043 := %80000000 MOD %80000000
                     56   c044 := %80000000 MOD %80000001
                     57   c045 := %80000000 MOD KN
                     58   c046 := %80000000 MOD 3
                     59   c047 := %80000000 MOD 0
                     60   c048 := %FFFFFFFE MOD -5
                     61   c049 := %FFFFFFFE MOD %FFFFFFFF
                     62   c050 := %FFFFFFFE MOD %FFFFFFFE
                     63   c051 := %FFFFFFFE MOD %80000000
                     64   c052 := %FFFFFFFE MOD %80000001
                     65   c053 := %FFFFFFFE MOD KN
                     66   c054 := %FFFFFFFE MOD 3
                     67   c055 := %FFFFFFFE MOD 0
                     68   c056 := %FFFFFFFF MOD -5
                     69   c057 := %FFFFFFFF MOD %FFFFFFFF
                     70   c058 := %FFFFFFFF MOD %FFFFFFFE
                     71   c059 := %FFFFFFFF MOD %80000000
                     72   c060 := %FFFFFFFF MOD %80000001
                     73   c061 := %FFFFFFFF MOD KN
                     74   c062 := %FFFFFFFF MOD 3
                     75   c063 := %FFFFFFFF MOD 0
                     76   c064 := K MOD -5
                     77   c065 := K MOD %FFFFFFFF
                     78   c066 := K MOD %FFFFFFFE
                     79   c067 := K MOD %80000000
                     80   c068 := K MOD %80000001
                     81   c069 := K MOD KN
                     82   c070 := K MOD 3
                     83   c071 := K MOD 0
                     84 GLOBAL
0002                 85   dA WORD
0004                 86   dB ARRAY [3 WORD]
                     87 GLOBAL
0000                 88 tproc PROCEDURE
                     89 ENTRY
                     90 back:
0000 1404  0000      91   ldl rr4,#c000
0004 0000  
0006 1404  0000      92   ldl rr4,#c001
000A 0000  
000C 1404  0000      93   ldl rr4,#c002
0010 0000  
0012 1404  0000      94   ldl rr4,#c003
0016 0000  
0018 1404  0000      95   ldl rr4,#c004
001C 0000  
001E 1404  0000      96   ldl rr4,#c005
0022 0000  
0024 1404  0000      97   ldl rr4,#c006
0028 0000  
002A 1404  0000      98   ldl rr4,#c007
002E 0000  
0030 1404  0000      99   ldl rr4,#c008
0034 0001  
0036 1404  0000     100   ldl rr4,#c009
003A 0001  
003C 1404  0000     101   ldl rr4,#c010
0040 0001  
0042 1404  0000     102   ldl rr4,#c011
0046 0001  
0048 1404  0000     103   ldl rr4,#c012
004C 0001  
004E 1404  0000     104   ldl rr4,#c013
0052 0001  
0054 1404  0000     105   ldl rr4,#c014
0058 0001  
005A 1404  0000     106   ldl rr4,#c015
005E 0000  
0060 1404  0000     107   ldl rr4,#c016
0064 0005  
0066 1404  0000     108   ldl rr4,#c017
006A 0005  
006C 1404  0000     109   ldl rr4,#c018
0070 0005  
0072 1404  0000     110   ldl rr4,#c019
0076 0005  
0078 1404  0000     111   ldl rr4,#c020
007C 0005  
007E 1404  0000     112   ldl rr4,#c021
0082 0005  
0084 1404  0000     113   ldl rr4,#c022
0088 0002  
008A 1404  0000     114   ldl rr4,#c023
008E 0000  
0090 1404  0000     115   ldl rr4,#c024
0094 0000  
0096 1404  FFFF     116   ldl rr4,#c025
009A FFFB  
009C 1404  FFFF     117   ldl rr4,#c026
00A0 FFFB  
00A2 1404  7FFF     118   ldl rr4,#c027
00A6 FFFB  
00A8 1404  7FFF     119   ldl rr4,#c028
00AC FFFA  
00AE 1404  FFFF     120   ldl rr4,#c029
00B2 FFFB  
00B4 1404  0000     121   ldl rr4,#c030
00B8 0002  
00BA 1404  0000     122   ldl rr4,#c031
00BE 0000  
00C0 1404  7FFF     123   ldl rr4,#c032
00C4 FFFF  
00C6 1404  7FFF     124   ldl rr4,#c033
00CA FFFF  
00CC 1404  7FFF     125   ldl rr4,#c034
00D0 FFFF  
00D2 1404  7FFF     126   ldl rr4,#c035
00D6 FFFF  
00D8 1404  7FFF     127   ldl rr4,#c036
00DC FFFF  
00DE 1404  7FFF     128   ldl rr4,#c037
00E2 FFFF  
00E4 1404  0000     129   ldl rr4,#c038
00E8 0001  
00EA 1404  0000     130   ldl rr4,#c039
00EE 0000  
00F0 1404  8000     131   ldl rr4,#c040
00F4 0000  
00F6 1404  8000     132   ldl rr4,#c041
00FA 0000  
00FC 1404  8000     133   ldl rr4,#c042
0100 0000  
0102 1404  0000     134   ldl rr4,#c043
0106 0000  
0108 1404  8000     135   ldl rr4,#c044
010C 0000  
010E 1404  8000     136   ldl rr4,#c045
0112 0000  
0114 1404  0000     137   ldl rr4,#c046
0118 0002  
011A 1404  0000     138   ldl rr4,#c047
011E 0000  
0120 1404  0000     139   ldl rr4,#c048
0124 0003  
0126 1404  FFFF     140   ldl rr4,#c049
012A FFFE  
012C 1404  0000     141   ldl rr4,#c050
0130 0000  
0132 1404  7FFF     142   ldl rr4,#c051
0136 FFFE  
0138 1404  7FFF     143   ldl rr4,#c052
013C FFFD  
013E 1404  0000     144   ldl rr4,#c053
0142 0001  
0144 1404  0000     145   ldl rr4,#c054
0148 0002  
014A 1404  0000     146   ldl rr4,#c055
014E 0000  
0150 1404  0000     147   ldl rr4,#c056
0154 0004  
0156 1404  0000     148   ldl rr4,#c057
015A 0000  
015C 1404  0000     149   ldl rr4,#c058
0160 0001  
0162 1404  7FFF     150   ldl rr4,#c059
0166 FFFF  
0168 1404  7FFF     151   ldl rr4,#c060
016C FFFE  
016E 1404  0000     152   ldl rr4,#c061
0172 0002  
0174 1404  0000     153   ldl rr4,#c062
0178 0000  
017A 1404  0000     154   ldl rr4,#c063
017E 0000  
0180 1404  0000     155   ldl rr4,#c064
0184 0007  
0186 1404  0000     156   ldl rr4,#c065
018A 0007  
018C 1404  0000     157   ldl rr4,#c066
0190 0007  
0192 1404  0000     158   ldl rr4,#c067
0196 0007  
0198 1404  0000     159   ldl rr4,#c068
019C 0007  
019E 1404  0000     160   ldl rr4,#c069
01A2 0007  
01A4 1404  0000     161   ldl rr4,#c070
01A8 0001  
01AA 1404  0000     162   ldl rr4,#c071
01AE 0000  
                    163 fwd:
01B0 9E08           164   ret
01B2                165 END tproc
                    166 GLOBAL
000A                167   dZ WORD
                    168 END t

   0 errors
Assembly complete
