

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
                     11 GLOBAL
0000                 12 tproc PROCEDURE
                     13 ENTRY
                     14 back:
0000 2105  0000      15   ld r5,#(0 SHL 0)
0004 2105  0000      16   ld r5,#(0 SHL 1)
0008 2105  0000      17   ld r5,#(0 SHL 5)
000C 2105  0000      18   ld r5,#(0 SHL 'A')
0010 2105  0000      19   ld r5,#(0 SHL K)
0014 2105  0000      20   ld r5,#(0 SHL SIZEOF REC)
0018 2105  0000      21   ld r5,#(0 SHL 33)
001C 2105  0000      22   ld r5,#(0 SHL 16)
0020 2105  0000      23   ld r5,#(0 SHL 32)
0024 2105  0001      24   ld r5,#(1 SHL 0)
0028 2105  0002      25   ld r5,#(1 SHL 1)
002C 2105  0020      26   ld r5,#(1 SHL 5)
0030 2105  0000      27   ld r5,#(1 SHL 'A')
0034 2105  0080      28   ld r5,#(1 SHL K)
0038 2105  0100      29   ld r5,#(1 SHL SIZEOF REC)
003C 2105  0000      30   ld r5,#(1 SHL 33)
0040 2105  0000      31   ld r5,#(1 SHL 16)
0044 2105  0000      32   ld r5,#(1 SHL 32)
0048 2105  0005      33   ld r5,#(5 SHL 0)
004C 2105  000A      34   ld r5,#(5 SHL 1)
0050 2105  00A0      35   ld r5,#(5 SHL 5)
0054 2105  0000      36   ld r5,#(5 SHL 'A')
0058 2105  0280      37   ld r5,#(5 SHL K)
005C 2105  0500      38   ld r5,#(5 SHL SIZEOF REC)
0060 2105  0000      39   ld r5,#(5 SHL 33)
0064 2105  0000      40   ld r5,#(5 SHL 16)
0068 2105  0000      41   ld r5,#(5 SHL 32)
006C 2105  FFFB      42   ld r5,#(-5 SHL 0)
0070 2105  FFF6      43   ld r5,#(-5 SHL 1)
0074 2105  FF60      44   ld r5,#(-5 SHL 5)
0078 2105  0000      45   ld r5,#(-5 SHL 'A')
007C 2105  FD80      46   ld r5,#(-5 SHL K)
0080 2105  FB00      47   ld r5,#(-5 SHL SIZEOF REC)
0084 2105  0000      48   ld r5,#(-5 SHL 33)
0088 2105  0000      49   ld r5,#(-5 SHL 16)
008C 2105  0000      50   ld r5,#(-5 SHL 32)
0090 2105  007F      51   ld r5,#(%7F SHL 0)
0094 2105  00FE      52   ld r5,#(%7F SHL 1)
0098 2105  0FE0      53   ld r5,#(%7F SHL 5)
009C 2105  0000      54   ld r5,#(%7F SHL 'A')
00A0 2105  3F80      55   ld r5,#(%7F SHL K)
00A4 2105  7F00      56   ld r5,#(%7F SHL SIZEOF REC)
00A8 2105  0000      57   ld r5,#(%7F SHL 33)
00AC 2105  0000      58   ld r5,#(%7F SHL 16)
00B0 2105  0000      59   ld r5,#(%7F SHL 32)
00B4 2105  00FF      60   ld r5,#(%FF SHL 0)
00B8 2105  01FE      61   ld r5,#(%FF SHL 1)
00BC 2105  1FE0      62   ld r5,#(%FF SHL 5)
00C0 2105  0000      63   ld r5,#(%FF SHL 'A')
00C4 2105  7F80      64   ld r5,#(%FF SHL K)
00C8 2105  FF00      65   ld r5,#(%FF SHL SIZEOF REC)
00CC 2105  0000      66   ld r5,#(%FF SHL 33)
00D0 2105  0000      67   ld r5,#(%FF SHL 16)
00D4 2105  0000      68   ld r5,#(%FF SHL 32)
00D8 2105  7FFF      69   ld r5,#(%7FFF SHL 0)
00DC 2105  FFFE      70   ld r5,#(%7FFF SHL 1)
00E0 2105  FFE0      71   ld r5,#(%7FFF SHL 5)
00E4 2105  0000      72   ld r5,#(%7FFF SHL 'A')
00E8 2105  FF80      73   ld r5,#(%7FFF SHL K)
00EC 2105  FF00      74   ld r5,#(%7FFF SHL SIZEOF REC)
00F0 2105  0000      75   ld r5,#(%7FFF SHL 33)
00F4 2105  0000      76   ld r5,#(%7FFF SHL 16)
00F8 2105  0000      77   ld r5,#(%7FFF SHL 32)
00FC 2105  FFFF      78   ld r5,#(%FFFF SHL 0)
0100 2105  FFFE      79   ld r5,#(%FFFF SHL 1)
0104 2105  FFE0      80   ld r5,#(%FFFF SHL 5)
0108 2105  0000      81   ld r5,#(%FFFF SHL 'A')
010C 2105  FF80      82   ld r5,#(%FFFF SHL K)
0110 2105  FF00      83   ld r5,#(%FFFF SHL SIZEOF REC)
0114 2105  0000      84   ld r5,#(%FFFF SHL 33)
0118 2105  0000      85   ld r5,#(%FFFF SHL 16)
011C 2105  0000      86   ld r5,#(%FFFF SHL 32)
0120 2105  8000      87   ld r5,#(%8000 SHL 0)
0124 2105  0000      88   ld r5,#(%8000 SHL 1)
0128 2105  0000      89   ld r5,#(%8000 SHL 5)
012C 2105  0000      90   ld r5,#(%8000 SHL 'A')
0130 2105  0000      91   ld r5,#(%8000 SHL K)
0134 2105  0000      92   ld r5,#(%8000 SHL SIZEOF REC)
0138 2105  0000      93   ld r5,#(%8000 SHL 33)
013C 2105  0000      94   ld r5,#(%8000 SHL 16)
0140 2105  0000      95   ld r5,#(%8000 SHL 32)
0144 2105  5678      96   ld r5,#(%12345678 SHL 0)
0148 2105  ACF0      97   ld r5,#(%12345678 SHL 1)
014C 2105  CF00      98   ld r5,#(%12345678 SHL 5)
0150 2105  0000      99   ld r5,#(%12345678 SHL 'A')
0154 2105  3C00     100   ld r5,#(%12345678 SHL K)
0158 2105  7800     101   ld r5,#(%12345678 SHL SIZEOF REC)
015C 2105  0000     102   ld r5,#(%12345678 SHL 33)
0160 2105  0000     103   ld r5,#(%12345678 SHL 16)
0164 2105  0000     104   ld r5,#(%12345678 SHL 32)
0168 2105  FFFF     105   ld r5,#(%FFFFFFFF SHL 0)
016C 2105  FFFE     106   ld r5,#(%FFFFFFFF SHL 1)
0170 2105  FFE0     107   ld r5,#(%FFFFFFFF SHL 5)
0174 2105  0000     108   ld r5,#(%FFFFFFFF SHL 'A')
0178 2105  FF80     109   ld r5,#(%FFFFFFFF SHL K)
017C 2105  FF00     110   ld r5,#(%FFFFFFFF SHL SIZEOF REC)
0180 2105  0000     111   ld r5,#(%FFFFFFFF SHL 33)
0184 2105  0000     112   ld r5,#(%FFFFFFFF SHL 16)
0188 2105  0000     113   ld r5,#(%FFFFFFFF SHL 32)
018C 2105  0041     114   ld r5,#('A' SHL 0)
0190 2105  0082     115   ld r5,#('A' SHL 1)
0194 2105  0820     116   ld r5,#('A' SHL 5)
0198 2105  0000     117   ld r5,#('A' SHL 'A')
019C 2105  2080     118   ld r5,#('A' SHL K)
01A0 2105  4100     119   ld r5,#('A' SHL SIZEOF REC)
01A4 2105  0000     120   ld r5,#('A' SHL 33)
01A8 2105  0000     121   ld r5,#('A' SHL 16)
01AC 2105  0000     122   ld r5,#('A' SHL 32)
01B0 2105  4142     123   ld r5,#('AB' SHL 0)
01B4 2105  8284     124   ld r5,#('AB' SHL 1)
01B8 2105  2840     125   ld r5,#('AB' SHL 5)
01BC 2105  0000     126   ld r5,#('AB' SHL 'A')
01C0 2105  A100     127   ld r5,#('AB' SHL K)
01C4 2105  4200     128   ld r5,#('AB' SHL SIZEOF REC)
01C8 2105  0000     129   ld r5,#('AB' SHL 33)
01CC 2105  0000     130   ld r5,#('AB' SHL 16)
01D0 2105  0000     131   ld r5,#('AB' SHL 32)
01D4 2105  0007     132   ld r5,#(K SHL 0)
01D8 2105  000E     133   ld r5,#(K SHL 1)
01DC 2105  00E0     134   ld r5,#(K SHL 5)
01E0 2105  0000     135   ld r5,#(K SHL 'A')
01E4 2105  0380     136   ld r5,#(K SHL K)
01E8 2105  0700     137   ld r5,#(K SHL SIZEOF REC)
01EC 2105  0000     138   ld r5,#(K SHL 33)
01F0 2105  0000     139   ld r5,#(K SHL 16)
01F4 2105  0000     140   ld r5,#(K SHL 32)
01F8 2105  FFFD     141   ld r5,#(KN SHL 0)
01FC 2105  FFFA     142   ld r5,#(KN SHL 1)
0200 2105  FFA0     143   ld r5,#(KN SHL 5)
0204 2105  0000     144   ld r5,#(KN SHL 'A')
0208 2105  FE80     145   ld r5,#(KN SHL K)
020C 2105  FD00     146   ld r5,#(KN SHL SIZEOF REC)
0210 2105  0000     147   ld r5,#(KN SHL 33)
0214 2105  0000     148   ld r5,#(KN SHL 16)
0218 2105  0000     149   ld r5,#(KN SHL 32)
021C 2105  0008     150   ld r5,#(SIZEOF REC SHL 0)
0220 2105  0010     151   ld r5,#(SIZEOF REC SHL 1)
0224 2105  0100     152   ld r5,#(SIZEOF REC SHL 5)
0228 2105  0000     153   ld r5,#(SIZEOF REC SHL 'A')
022C 2105  0400     154   ld r5,#(SIZEOF REC SHL K)
0230 2105  0800     155   ld r5,#(SIZEOF REC SHL SIZEOF REC)
0234 2105  0000     156   ld r5,#(SIZEOF REC SHL 33)
0238 2105  0000     157   ld r5,#(SIZEOF REC SHL 16)
023C 2105  0000     158   ld r5,#(SIZEOF REC SHL 32)
0240 2105  0000     159   ld r5,#(back SHL 0)
             **** ERROR  110
0244 2105  0000     160   ld r5,#(back SHL 1)
             **** ERROR  110
0248 2105  0000     161   ld r5,#(back SHL 5)
             **** ERROR  110
024C 2105  0000     162   ld r5,#(back SHL 'A')
             **** ERROR  110
0250 2105  0000     163   ld r5,#(back SHL K)
             **** ERROR  110
0254 2105  0000     164   ld r5,#(back SHL SIZEOF REC)
             **** ERROR  110
0258 2105  0000     165   ld r5,#(back SHL 33)
             **** ERROR  110
025C 2105  0000     166   ld r5,#(back SHL 16)
             **** ERROR  110
0260 2105  0000     167   ld r5,#(back SHL 32)
             **** ERROR  110
0264 2105  0000     168   ld r5,#(fwd SHL 0)
             **** ERROR  110
0268 2105  0000     169   ld r5,#(fwd SHL 1)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(fwd SHL 5)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(fwd SHL 'A')
             **** ERROR  110
0274 2105  0000     172   ld r5,#(fwd SHL K)
             **** ERROR  110
0278 2105  0000     173   ld r5,#(fwd SHL SIZEOF REC)
             **** ERROR  110
027C 2105  0000     174   ld r5,#(fwd SHL 33)
             **** ERROR  110
0280 2105  0000     175   ld r5,#(fwd SHL 16)
             **** ERROR  110
0284 2105  0000     176   ld r5,#(fwd SHL 32)
             **** ERROR  110
0288 2105  0000     177   ld r5,#(xdat SHL 0)
             **** ERROR  110
028C 2105  0000     178   ld r5,#(xdat SHL 1)
             **** ERROR  110
0290 2105  0000     179   ld r5,#(xdat SHL 5)
             **** ERROR  110
0294 2105  0000     180   ld r5,#(xdat SHL 'A')
             **** ERROR  110
0298 2105  0000     181   ld r5,#(xdat SHL K)
             **** ERROR  110
029C 2105  0000     182   ld r5,#(xdat SHL SIZEOF REC)
             **** ERROR  110
02A0 2105  0000     183   ld r5,#(xdat SHL 33)
             **** ERROR  110
02A4 2105  0000     184   ld r5,#(xdat SHL 16)
             **** ERROR  110
02A8 2105  0000     185   ld r5,#(xdat SHL 32)
             **** ERROR  110
02AC 2105  0000     186   ld r5,#(other SHL 0)
             **** ERROR  110
02B0 2105  0000     187   ld r5,#(other SHL 1)
             **** ERROR  110
02B4 2105  0000     188   ld r5,#(other SHL 5)
             **** ERROR  110
02B8 2105  0000     189   ld r5,#(other SHL 'A')
             **** ERROR  110
02BC 2105  0000     190   ld r5,#(other SHL K)
             **** ERROR  110
02C0 2105  0000     191   ld r5,#(other SHL SIZEOF REC)
             **** ERROR  110
02C4 2105  0000     192   ld r5,#(other SHL 33)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(other SHL 16)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(other SHL 32)
             **** ERROR  110
02D0 2105  0021     195   ld r5,#(33 SHL 0)
02D4 2105  0042     196   ld r5,#(33 SHL 1)
02D8 2105  0420     197   ld r5,#(33 SHL 5)
02DC 2105  0000     198   ld r5,#(33 SHL 'A')
02E0 2105  1080     199   ld r5,#(33 SHL K)
02E4 2105  2100     200   ld r5,#(33 SHL SIZEOF REC)
02E8 2105  0000     201   ld r5,#(33 SHL 33)
02EC 2105  0000     202   ld r5,#(33 SHL 16)
02F0 2105  0000     203   ld r5,#(33 SHL 32)
02F4 2105  0010     204   ld r5,#(16 SHL 0)
02F8 2105  0020     205   ld r5,#(16 SHL 1)
02FC 2105  0200     206   ld r5,#(16 SHL 5)
0300 2105  0000     207   ld r5,#(16 SHL 'A')
0304 2105  0800     208   ld r5,#(16 SHL K)
0308 2105  1000     209   ld r5,#(16 SHL SIZEOF REC)
030C 2105  0000     210   ld r5,#(16 SHL 33)
0310 2105  0000     211   ld r5,#(16 SHL 16)
0314 2105  0000     212   ld r5,#(16 SHL 32)
0318 2105  0020     213   ld r5,#(32 SHL 0)
031C 2105  0040     214   ld r5,#(32 SHL 1)
0320 2105  0400     215   ld r5,#(32 SHL 5)
0324 2105  0000     216   ld r5,#(32 SHL 'A')
0328 2105  1000     217   ld r5,#(32 SHL K)
032C 2105  2000     218   ld r5,#(32 SHL SIZEOF REC)
0330 2105  0000     219   ld r5,#(32 SHL 33)
0334 2105  0000     220   ld r5,#(32 SHL 16)
0338 2105  0000     221   ld r5,#(32 SHL 32)
                    222 fwd:
033C 9E08           223   ret
033E                224 END tproc
                    225 END t

  36 errors
Assembly complete
