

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
                     12   c000 := 5 SHL 0
                     13   c001 := 5 SHL 1
                     14   c002 := 5 SHL 2
                     15   c003 := 5 SHL 30
                     16   c004 := 5 SHL 31
                     17   c005 := 5 SHL 32
                     18   c006 := 5 SHL 33
                     19   c007 := 5 SHL 40
                     20   c008 := 5 SHL -1
                     21   c009 := 5 SHL -31
                     22   c010 := 5 SHL -32
                     23   c011 := 5 SHL %FFFFFFFF
                     24   c012 := 5 SHL 'A'
                     25   c013 := -5 SHL 0
                     26   c014 := -5 SHL 1
                     27   c015 := -5 SHL 2
                     28   c016 := -5 SHL 30
                     29   c017 := -5 SHL 31
                     30   c018 := -5 SHL 32
                     31   c019 := -5 SHL 33
                     32   c020 := -5 SHL 40
                     33   c021 := -5 SHL -1
                     34   c022 := -5 SHL -31
                     35   c023 := -5 SHL -32
                     36   c024 := -5 SHL %FFFFFFFF
                     37   c025 := -5 SHL 'A'
                     38   c026 := %80000001 SHL 0
                     39   c027 := %80000001 SHL 1
                     40   c028 := %80000001 SHL 2
                     41   c029 := %80000001 SHL 30
                     42   c030 := %80000001 SHL 31
                     43   c031 := %80000001 SHL 32
                     44   c032 := %80000001 SHL 33
                     45   c033 := %80000001 SHL 40
                     46   c034 := %80000001 SHL -1
                     47   c035 := %80000001 SHL -31
                     48   c036 := %80000001 SHL -32
                     49   c037 := %80000001 SHL %FFFFFFFF
                     50   c038 := %80000001 SHL 'A'
                     51   c039 := %7FFFFFFF SHL 0
                     52   c040 := %7FFFFFFF SHL 1
                     53   c041 := %7FFFFFFF SHL 2
                     54   c042 := %7FFFFFFF SHL 30
                     55   c043 := %7FFFFFFF SHL 31
                     56   c044 := %7FFFFFFF SHL 32
                     57   c045 := %7FFFFFFF SHL 33
                     58   c046 := %7FFFFFFF SHL 40
                     59   c047 := %7FFFFFFF SHL -1
                     60   c048 := %7FFFFFFF SHL -31
                     61   c049 := %7FFFFFFF SHL -32
                     62   c050 := %7FFFFFFF SHL %FFFFFFFF
                     63   c051 := %7FFFFFFF SHL 'A'
                     64   c052 := 0 SHL 0
                     65   c053 := 0 SHL 1
                     66   c054 := 0 SHL 2
                     67   c055 := 0 SHL 30
                     68   c056 := 0 SHL 31
                     69   c057 := 0 SHL 32
                     70   c058 := 0 SHL 33
                     71   c059 := 0 SHL 40
                     72   c060 := 0 SHL -1
                     73   c061 := 0 SHL -31
                     74   c062 := 0 SHL -32
                     75   c063 := 0 SHL %FFFFFFFF
                     76   c064 := 0 SHL 'A'
                     77 GLOBAL
0002                 78   dA WORD
0004                 79   dB ARRAY [3 WORD]
                     80 GLOBAL
0000                 81 tproc PROCEDURE
                     82 ENTRY
                     83 back:
0000 1404  0000      84   ldl rr4,#c000
0004 0005  
0006 1404  0000      85   ldl rr4,#c001
000A 000A  
000C 1404  0000      86   ldl rr4,#c002
0010 0014  
0012 1404  4000      87   ldl rr4,#c003
0016 0000  
0018 1404  8000      88   ldl rr4,#c004
001C 0000  
001E 1404  0000      89   ldl rr4,#c005
0022 0000  
0024 1404  0000      90   ldl rr4,#c006
0028 0000  
002A 1404  0000      91   ldl rr4,#c007
002E 0000  
0030 1404  0000      92   ldl rr4,#c008
0034 0002  
0036 1404  0000      93   ldl rr4,#c009
003A 0000  
003C 1404  0000      94   ldl rr4,#c010
0040 0000  
0042 1404  0000      95   ldl rr4,#c011
0046 0002  
0048 1404  0000      96   ldl rr4,#c012
004C 0000  
004E 1404  FFFF      97   ldl rr4,#c013
0052 FFFB  
0054 1404  FFFF      98   ldl rr4,#c014
0058 FFF6  
005A 1404  FFFF      99   ldl rr4,#c015
005E FFEC  
0060 1404  C000     100   ldl rr4,#c016
0064 0000  
0066 1404  8000     101   ldl rr4,#c017
006A 0000  
006C 1404  0000     102   ldl rr4,#c018
0070 0000  
0072 1404  0000     103   ldl rr4,#c019
0076 0000  
0078 1404  0000     104   ldl rr4,#c020
007C 0000  
007E 1404  7FFF     105   ldl rr4,#c021
0082 FFFD  
0084 1404  0000     106   ldl rr4,#c022
0088 0001  
008A 1404  0000     107   ldl rr4,#c023
008E 0000  
0090 1404  7FFF     108   ldl rr4,#c024
0094 FFFD  
0096 1404  0000     109   ldl rr4,#c025
009A 0000  
009C 1404  8000     110   ldl rr4,#c026
00A0 0001  
00A2 1404  0000     111   ldl rr4,#c027
00A6 0002  
00A8 1404  0000     112   ldl rr4,#c028
00AC 0004  
00AE 1404  4000     113   ldl rr4,#c029
00B2 0000  
00B4 1404  8000     114   ldl rr4,#c030
00B8 0000  
00BA 1404  0000     115   ldl rr4,#c031
00BE 0000  
00C0 1404  0000     116   ldl rr4,#c032
00C4 0000  
00C6 1404  0000     117   ldl rr4,#c033
00CA 0000  
00CC 1404  4000     118   ldl rr4,#c034
00D0 0000  
00D2 1404  0000     119   ldl rr4,#c035
00D6 0001  
00D8 1404  0000     120   ldl rr4,#c036
00DC 0000  
00DE 1404  4000     121   ldl rr4,#c037
00E2 0000  
00E4 1404  0000     122   ldl rr4,#c038
00E8 0000  
00EA 1404  7FFF     123   ldl rr4,#c039
00EE FFFF  
00F0 1404  FFFF     124   ldl rr4,#c040
00F4 FFFE  
00F6 1404  FFFF     125   ldl rr4,#c041
00FA FFFC  
00FC 1404  C000     126   ldl rr4,#c042
0100 0000  
0102 1404  8000     127   ldl rr4,#c043
0106 0000  
0108 1404  0000     128   ldl rr4,#c044
010C 0000  
010E 1404  0000     129   ldl rr4,#c045
0112 0000  
0114 1404  0000     130   ldl rr4,#c046
0118 0000  
011A 1404  3FFF     131   ldl rr4,#c047
011E FFFF  
0120 1404  0000     132   ldl rr4,#c048
0124 0000  
0126 1404  0000     133   ldl rr4,#c049
012A 0000  
012C 1404  3FFF     134   ldl rr4,#c050
0130 FFFF  
0132 1404  0000     135   ldl rr4,#c051
0136 0000  
0138 1404  0000     136   ldl rr4,#c052
013C 0000  
013E 1404  0000     137   ldl rr4,#c053
0142 0000  
0144 1404  0000     138   ldl rr4,#c054
0148 0000  
014A 1404  0000     139   ldl rr4,#c055
014E 0000  
0150 1404  0000     140   ldl rr4,#c056
0154 0000  
0156 1404  0000     141   ldl rr4,#c057
015A 0000  
015C 1404  0000     142   ldl rr4,#c058
0160 0000  
0162 1404  0000     143   ldl rr4,#c059
0166 0000  
0168 1404  0000     144   ldl rr4,#c060
016C 0000  
016E 1404  0000     145   ldl rr4,#c061
0172 0000  
0174 1404  0000     146   ldl rr4,#c062
0178 0000  
017A 1404  0000     147   ldl rr4,#c063
017E 0000  
0180 1404  0000     148   ldl rr4,#c064
0184 0000  
                    149 fwd:
0186 9E08           150   ret
0188                151 END tproc
                    152 GLOBAL
000A                153   dZ WORD
                    154 END t

   0 errors
Assembly complete
