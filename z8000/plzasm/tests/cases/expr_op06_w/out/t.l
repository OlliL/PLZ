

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
0000 2105  0000      15   ld r5,#(0 SHR 0)
0004 2105  0000      16   ld r5,#(0 SHR 1)
0008 2105  0000      17   ld r5,#(0 SHR 5)
000C 2105  0000      18   ld r5,#(0 SHR 'A')
0010 2105  0000      19   ld r5,#(0 SHR K)
0014 2105  0000      20   ld r5,#(0 SHR SIZEOF REC)
0018 2105  0000      21   ld r5,#(0 SHR 33)
001C 2105  0000      22   ld r5,#(0 SHR 16)
0020 2105  0000      23   ld r5,#(0 SHR 32)
0024 2105  0001      24   ld r5,#(1 SHR 0)
0028 2105  0000      25   ld r5,#(1 SHR 1)
002C 2105  0000      26   ld r5,#(1 SHR 5)
0030 2105  0001      27   ld r5,#(1 SHR 'A')
0034 2105  0000      28   ld r5,#(1 SHR K)
0038 2105  0000      29   ld r5,#(1 SHR SIZEOF REC)
003C 2105  0001      30   ld r5,#(1 SHR 33)
0040 2105  0000      31   ld r5,#(1 SHR 16)
0044 2105  0001      32   ld r5,#(1 SHR 32)
0048 2105  0005      33   ld r5,#(5 SHR 0)
004C 2105  0002      34   ld r5,#(5 SHR 1)
0050 2105  0000      35   ld r5,#(5 SHR 5)
0054 2105  0005      36   ld r5,#(5 SHR 'A')
0058 2105  0000      37   ld r5,#(5 SHR K)
005C 2105  0000      38   ld r5,#(5 SHR SIZEOF REC)
0060 2105  0005      39   ld r5,#(5 SHR 33)
0064 2105  0000      40   ld r5,#(5 SHR 16)
0068 2105  0005      41   ld r5,#(5 SHR 32)
006C 2105  FFFB      42   ld r5,#(-5 SHR 0)
0070 2105  FFFD      43   ld r5,#(-5 SHR 1)
0074 2105  FFFF      44   ld r5,#(-5 SHR 5)
0078 2105  FFFB      45   ld r5,#(-5 SHR 'A')
007C 2105  FFFF      46   ld r5,#(-5 SHR K)
0080 2105  FFFF      47   ld r5,#(-5 SHR SIZEOF REC)
0084 2105  FFFB      48   ld r5,#(-5 SHR 33)
0088 2105  FFFF      49   ld r5,#(-5 SHR 16)
008C 2105  FFFB      50   ld r5,#(-5 SHR 32)
0090 2105  007F      51   ld r5,#(%7F SHR 0)
0094 2105  003F      52   ld r5,#(%7F SHR 1)
0098 2105  0003      53   ld r5,#(%7F SHR 5)
009C 2105  007F      54   ld r5,#(%7F SHR 'A')
00A0 2105  0000      55   ld r5,#(%7F SHR K)
00A4 2105  0000      56   ld r5,#(%7F SHR SIZEOF REC)
00A8 2105  007F      57   ld r5,#(%7F SHR 33)
00AC 2105  0000      58   ld r5,#(%7F SHR 16)
00B0 2105  007F      59   ld r5,#(%7F SHR 32)
00B4 2105  00FF      60   ld r5,#(%FF SHR 0)
00B8 2105  007F      61   ld r5,#(%FF SHR 1)
00BC 2105  0007      62   ld r5,#(%FF SHR 5)
00C0 2105  00FF      63   ld r5,#(%FF SHR 'A')
00C4 2105  0001      64   ld r5,#(%FF SHR K)
00C8 2105  0000      65   ld r5,#(%FF SHR SIZEOF REC)
00CC 2105  00FF      66   ld r5,#(%FF SHR 33)
00D0 2105  0000      67   ld r5,#(%FF SHR 16)
00D4 2105  00FF      68   ld r5,#(%FF SHR 32)
00D8 2105  7FFF      69   ld r5,#(%7FFF SHR 0)
00DC 2105  3FFF      70   ld r5,#(%7FFF SHR 1)
00E0 2105  03FF      71   ld r5,#(%7FFF SHR 5)
00E4 2105  7FFF      72   ld r5,#(%7FFF SHR 'A')
00E8 2105  00FF      73   ld r5,#(%7FFF SHR K)
00EC 2105  007F      74   ld r5,#(%7FFF SHR SIZEOF REC)
00F0 2105  7FFF      75   ld r5,#(%7FFF SHR 33)
00F4 2105  0000      76   ld r5,#(%7FFF SHR 16)
00F8 2105  7FFF      77   ld r5,#(%7FFF SHR 32)
00FC 2105  FFFF      78   ld r5,#(%FFFF SHR 0)
0100 2105  7FFF      79   ld r5,#(%FFFF SHR 1)
0104 2105  07FF      80   ld r5,#(%FFFF SHR 5)
0108 2105  FFFF      81   ld r5,#(%FFFF SHR 'A')
010C 2105  01FF      82   ld r5,#(%FFFF SHR K)
0110 2105  00FF      83   ld r5,#(%FFFF SHR SIZEOF REC)
0114 2105  FFFF      84   ld r5,#(%FFFF SHR 33)
0118 2105  0000      85   ld r5,#(%FFFF SHR 16)
011C 2105  FFFF      86   ld r5,#(%FFFF SHR 32)
0120 2105  8000      87   ld r5,#(%8000 SHR 0)
0124 2105  4000      88   ld r5,#(%8000 SHR 1)
0128 2105  0400      89   ld r5,#(%8000 SHR 5)
012C 2105  8000      90   ld r5,#(%8000 SHR 'A')
0130 2105  0100      91   ld r5,#(%8000 SHR K)
0134 2105  0080      92   ld r5,#(%8000 SHR SIZEOF REC)
0138 2105  8000      93   ld r5,#(%8000 SHR 33)
013C 2105  0000      94   ld r5,#(%8000 SHR 16)
0140 2105  8000      95   ld r5,#(%8000 SHR 32)
0144 2105  5678      96   ld r5,#(%12345678 SHR 0)
0148 2105  2B3C      97   ld r5,#(%12345678 SHR 1)
014C 2105  A2B3      98   ld r5,#(%12345678 SHR 5)
0150 2105  5678      99   ld r5,#(%12345678 SHR 'A')
0154 2105  68AC     100   ld r5,#(%12345678 SHR K)
0158 2105  3456     101   ld r5,#(%12345678 SHR SIZEOF REC)
015C 2105  5678     102   ld r5,#(%12345678 SHR 33)
0160 2105  1234     103   ld r5,#(%12345678 SHR 16)
0164 2105  5678     104   ld r5,#(%12345678 SHR 32)
0168 2105  FFFF     105   ld r5,#(%FFFFFFFF SHR 0)
016C 2105  FFFF     106   ld r5,#(%FFFFFFFF SHR 1)
0170 2105  FFFF     107   ld r5,#(%FFFFFFFF SHR 5)
0174 2105  FFFF     108   ld r5,#(%FFFFFFFF SHR 'A')
0178 2105  FFFF     109   ld r5,#(%FFFFFFFF SHR K)
017C 2105  FFFF     110   ld r5,#(%FFFFFFFF SHR SIZEOF REC)
0180 2105  FFFF     111   ld r5,#(%FFFFFFFF SHR 33)
0184 2105  FFFF     112   ld r5,#(%FFFFFFFF SHR 16)
0188 2105  FFFF     113   ld r5,#(%FFFFFFFF SHR 32)
018C 2105  0041     114   ld r5,#('A' SHR 0)
0190 2105  0020     115   ld r5,#('A' SHR 1)
0194 2105  0002     116   ld r5,#('A' SHR 5)
0198 2105  0041     117   ld r5,#('A' SHR 'A')
019C 2105  0000     118   ld r5,#('A' SHR K)
01A0 2105  0000     119   ld r5,#('A' SHR SIZEOF REC)
01A4 2105  0041     120   ld r5,#('A' SHR 33)
01A8 2105  0000     121   ld r5,#('A' SHR 16)
01AC 2105  0041     122   ld r5,#('A' SHR 32)
01B0 2105  4142     123   ld r5,#('AB' SHR 0)
01B4 2105  20A1     124   ld r5,#('AB' SHR 1)
01B8 2105  020A     125   ld r5,#('AB' SHR 5)
01BC 2105  4142     126   ld r5,#('AB' SHR 'A')
01C0 2105  0082     127   ld r5,#('AB' SHR K)
01C4 2105  0041     128   ld r5,#('AB' SHR SIZEOF REC)
01C8 2105  4142     129   ld r5,#('AB' SHR 33)
01CC 2105  0000     130   ld r5,#('AB' SHR 16)
01D0 2105  4142     131   ld r5,#('AB' SHR 32)
01D4 2105  0007     132   ld r5,#(K SHR 0)
01D8 2105  0003     133   ld r5,#(K SHR 1)
01DC 2105  0000     134   ld r5,#(K SHR 5)
01E0 2105  0007     135   ld r5,#(K SHR 'A')
01E4 2105  0000     136   ld r5,#(K SHR K)
01E8 2105  0000     137   ld r5,#(K SHR SIZEOF REC)
01EC 2105  0007     138   ld r5,#(K SHR 33)
01F0 2105  0000     139   ld r5,#(K SHR 16)
01F4 2105  0007     140   ld r5,#(K SHR 32)
01F8 2105  FFFD     141   ld r5,#(KN SHR 0)
01FC 2105  FFFE     142   ld r5,#(KN SHR 1)
0200 2105  FFFF     143   ld r5,#(KN SHR 5)
0204 2105  FFFD     144   ld r5,#(KN SHR 'A')
0208 2105  FFFF     145   ld r5,#(KN SHR K)
020C 2105  FFFF     146   ld r5,#(KN SHR SIZEOF REC)
0210 2105  FFFD     147   ld r5,#(KN SHR 33)
0214 2105  FFFF     148   ld r5,#(KN SHR 16)
0218 2105  FFFD     149   ld r5,#(KN SHR 32)
021C 2105  0008     150   ld r5,#(SIZEOF REC SHR 0)
0220 2105  0004     151   ld r5,#(SIZEOF REC SHR 1)
0224 2105  0000     152   ld r5,#(SIZEOF REC SHR 5)
0228 2105  0008     153   ld r5,#(SIZEOF REC SHR 'A')
022C 2105  0000     154   ld r5,#(SIZEOF REC SHR K)
0230 2105  0000     155   ld r5,#(SIZEOF REC SHR SIZEOF REC)
0234 2105  0008     156   ld r5,#(SIZEOF REC SHR 33)
0238 2105  0000     157   ld r5,#(SIZEOF REC SHR 16)
023C 2105  0008     158   ld r5,#(SIZEOF REC SHR 32)
0240 2105  0000     159   ld r5,#(back SHR 0)
             **** ERROR  110
0244 2105  0000     160   ld r5,#(back SHR 1)
             **** ERROR  110
0248 2105  0000     161   ld r5,#(back SHR 5)
             **** ERROR  110
024C 2105  0000     162   ld r5,#(back SHR 'A')
             **** ERROR  110
0250 2105  0000     163   ld r5,#(back SHR K)
             **** ERROR  110
0254 2105  0000     164   ld r5,#(back SHR SIZEOF REC)
             **** ERROR  110
0258 2105  0000     165   ld r5,#(back SHR 33)
             **** ERROR  110
025C 2105  0000     166   ld r5,#(back SHR 16)
             **** ERROR  110
0260 2105  0000     167   ld r5,#(back SHR 32)
             **** ERROR  110
0264 2105  0000     168   ld r5,#(fwd SHR 0)
             **** ERROR  110
0268 2105  0000     169   ld r5,#(fwd SHR 1)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(fwd SHR 5)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(fwd SHR 'A')
             **** ERROR  110
0274 2105  0000     172   ld r5,#(fwd SHR K)
             **** ERROR  110
0278 2105  0000     173   ld r5,#(fwd SHR SIZEOF REC)
             **** ERROR  110
027C 2105  0000     174   ld r5,#(fwd SHR 33)
             **** ERROR  110
0280 2105  0000     175   ld r5,#(fwd SHR 16)
             **** ERROR  110
0284 2105  0000     176   ld r5,#(fwd SHR 32)
             **** ERROR  110
0288 2105  0000     177   ld r5,#(xdat SHR 0)
             **** ERROR  110
028C 2105  0000     178   ld r5,#(xdat SHR 1)
             **** ERROR  110
0290 2105  0000     179   ld r5,#(xdat SHR 5)
             **** ERROR  110
0294 2105  0000     180   ld r5,#(xdat SHR 'A')
             **** ERROR  110
0298 2105  0000     181   ld r5,#(xdat SHR K)
             **** ERROR  110
029C 2105  0000     182   ld r5,#(xdat SHR SIZEOF REC)
             **** ERROR  110
02A0 2105  0000     183   ld r5,#(xdat SHR 33)
             **** ERROR  110
02A4 2105  0000     184   ld r5,#(xdat SHR 16)
             **** ERROR  110
02A8 2105  0000     185   ld r5,#(xdat SHR 32)
             **** ERROR  110
02AC 2105  0000     186   ld r5,#(other SHR 0)
             **** ERROR  110
02B0 2105  0000     187   ld r5,#(other SHR 1)
             **** ERROR  110
02B4 2105  0000     188   ld r5,#(other SHR 5)
             **** ERROR  110
02B8 2105  0000     189   ld r5,#(other SHR 'A')
             **** ERROR  110
02BC 2105  0000     190   ld r5,#(other SHR K)
             **** ERROR  110
02C0 2105  0000     191   ld r5,#(other SHR SIZEOF REC)
             **** ERROR  110
02C4 2105  0000     192   ld r5,#(other SHR 33)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(other SHR 16)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(other SHR 32)
             **** ERROR  110
02D0 2105  0021     195   ld r5,#(33 SHR 0)
02D4 2105  0010     196   ld r5,#(33 SHR 1)
02D8 2105  0001     197   ld r5,#(33 SHR 5)
02DC 2105  0021     198   ld r5,#(33 SHR 'A')
02E0 2105  0000     199   ld r5,#(33 SHR K)
02E4 2105  0000     200   ld r5,#(33 SHR SIZEOF REC)
02E8 2105  0021     201   ld r5,#(33 SHR 33)
02EC 2105  0000     202   ld r5,#(33 SHR 16)
02F0 2105  0021     203   ld r5,#(33 SHR 32)
02F4 2105  0010     204   ld r5,#(16 SHR 0)
02F8 2105  0008     205   ld r5,#(16 SHR 1)
02FC 2105  0000     206   ld r5,#(16 SHR 5)
0300 2105  0010     207   ld r5,#(16 SHR 'A')
0304 2105  0000     208   ld r5,#(16 SHR K)
0308 2105  0000     209   ld r5,#(16 SHR SIZEOF REC)
030C 2105  0010     210   ld r5,#(16 SHR 33)
0310 2105  0000     211   ld r5,#(16 SHR 16)
0314 2105  0010     212   ld r5,#(16 SHR 32)
0318 2105  0020     213   ld r5,#(32 SHR 0)
031C 2105  0010     214   ld r5,#(32 SHR 1)
0320 2105  0001     215   ld r5,#(32 SHR 5)
0324 2105  0020     216   ld r5,#(32 SHR 'A')
0328 2105  0000     217   ld r5,#(32 SHR K)
032C 2105  0000     218   ld r5,#(32 SHR SIZEOF REC)
0330 2105  0020     219   ld r5,#(32 SHR 33)
0334 2105  0000     220   ld r5,#(32 SHR 16)
0338 2105  0020     221   ld r5,#(32 SHR 32)
                    222 fwd:
033C 9E08           223   ret
033E                224 END tproc
                    225 END t

  36 errors
Assembly complete
