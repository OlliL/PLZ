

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
0000 2105  0000      15   ld r5,#(0 LXOR 0)
0004 2105  0001      16   ld r5,#(0 LXOR 1)
0008 2105  0005      17   ld r5,#(0 LXOR 5)
000C 2105  FFFB      18   ld r5,#(0 LXOR -5)
0010 2105  007F      19   ld r5,#(0 LXOR %7F)
0014 2105  00FF      20   ld r5,#(0 LXOR %FF)
0018 2105  7FFF      21   ld r5,#(0 LXOR %7FFF)
001C 2105  FFFF      22   ld r5,#(0 LXOR %FFFF)
0020 2105  8000      23   ld r5,#(0 LXOR %8000)
0024 2105  5678      24   ld r5,#(0 LXOR %12345678)
0028 2105  FFFF      25   ld r5,#(0 LXOR %FFFFFFFF)
002C 2105  0041      26   ld r5,#(0 LXOR 'A')
0030 2105  4142      27   ld r5,#(0 LXOR 'AB')
0034 2105  0007      28   ld r5,#(0 LXOR K)
0038 2105  FFFD      29   ld r5,#(0 LXOR KN)
003C 2105  0008      30   ld r5,#(0 LXOR SIZEOF REC)
0040 2105  0000      31   ld r5,#(0 LXOR back)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(0 LXOR fwd)
             **** ERROR  110
0048 2105  0000      33   ld r5,#(0 LXOR xdat)
             **** ERROR  110
004C 2105  0000      34   ld r5,#(0 LXOR other)
             **** ERROR  110
0050 2105  0021      35   ld r5,#(0 LXOR 33)
0054 2105  0010      36   ld r5,#(0 LXOR 16)
0058 2105  0020      37   ld r5,#(0 LXOR 32)
005C 2105  0001      38   ld r5,#(1 LXOR 0)
0060 2105  0000      39   ld r5,#(1 LXOR 1)
0064 2105  0004      40   ld r5,#(1 LXOR 5)
0068 2105  FFFA      41   ld r5,#(1 LXOR -5)
006C 2105  007E      42   ld r5,#(1 LXOR %7F)
0070 2105  00FE      43   ld r5,#(1 LXOR %FF)
0074 2105  7FFE      44   ld r5,#(1 LXOR %7FFF)
0078 2105  FFFE      45   ld r5,#(1 LXOR %FFFF)
007C 2105  8001      46   ld r5,#(1 LXOR %8000)
0080 2105  5679      47   ld r5,#(1 LXOR %12345678)
0084 2105  FFFE      48   ld r5,#(1 LXOR %FFFFFFFF)
0088 2105  0040      49   ld r5,#(1 LXOR 'A')
008C 2105  4143      50   ld r5,#(1 LXOR 'AB')
0090 2105  0006      51   ld r5,#(1 LXOR K)
0094 2105  FFFC      52   ld r5,#(1 LXOR KN)
0098 2105  0009      53   ld r5,#(1 LXOR SIZEOF REC)
009C 2105  0000      54   ld r5,#(1 LXOR back)
             **** ERROR  110
00A0 2105  0000      55   ld r5,#(1 LXOR fwd)
             **** ERROR  110
00A4 2105  0000      56   ld r5,#(1 LXOR xdat)
             **** ERROR  110
00A8 2105  0000      57   ld r5,#(1 LXOR other)
             **** ERROR  110
00AC 2105  0020      58   ld r5,#(1 LXOR 33)
00B0 2105  0011      59   ld r5,#(1 LXOR 16)
00B4 2105  0021      60   ld r5,#(1 LXOR 32)
00B8 2105  0005      61   ld r5,#(5 LXOR 0)
00BC 2105  0004      62   ld r5,#(5 LXOR 1)
00C0 2105  0000      63   ld r5,#(5 LXOR 5)
00C4 2105  FFFE      64   ld r5,#(5 LXOR -5)
00C8 2105  007A      65   ld r5,#(5 LXOR %7F)
00CC 2105  00FA      66   ld r5,#(5 LXOR %FF)
00D0 2105  7FFA      67   ld r5,#(5 LXOR %7FFF)
00D4 2105  FFFA      68   ld r5,#(5 LXOR %FFFF)
00D8 2105  8005      69   ld r5,#(5 LXOR %8000)
00DC 2105  567D      70   ld r5,#(5 LXOR %12345678)
00E0 2105  FFFA      71   ld r5,#(5 LXOR %FFFFFFFF)
00E4 2105  0044      72   ld r5,#(5 LXOR 'A')
00E8 2105  4147      73   ld r5,#(5 LXOR 'AB')
00EC 2105  0002      74   ld r5,#(5 LXOR K)
00F0 2105  FFF8      75   ld r5,#(5 LXOR KN)
00F4 2105  000D      76   ld r5,#(5 LXOR SIZEOF REC)
00F8 2105  0000      77   ld r5,#(5 LXOR back)
             **** ERROR  110
00FC 2105  0000      78   ld r5,#(5 LXOR fwd)
             **** ERROR  110
0100 2105  0000      79   ld r5,#(5 LXOR xdat)
             **** ERROR  110
0104 2105  0000      80   ld r5,#(5 LXOR other)
             **** ERROR  110
0108 2105  0024      81   ld r5,#(5 LXOR 33)
010C 2105  0015      82   ld r5,#(5 LXOR 16)
0110 2105  0025      83   ld r5,#(5 LXOR 32)
0114 2105  FFFB      84   ld r5,#(-5 LXOR 0)
0118 2105  FFFA      85   ld r5,#(-5 LXOR 1)
011C 2105  FFFE      86   ld r5,#(-5 LXOR 5)
0120 2105  0000      87   ld r5,#(-5 LXOR -5)
0124 2105  FF84      88   ld r5,#(-5 LXOR %7F)
0128 2105  FF04      89   ld r5,#(-5 LXOR %FF)
012C 2105  8004      90   ld r5,#(-5 LXOR %7FFF)
0130 2105  0004      91   ld r5,#(-5 LXOR %FFFF)
0134 2105  7FFB      92   ld r5,#(-5 LXOR %8000)
0138 2105  A983      93   ld r5,#(-5 LXOR %12345678)
013C 2105  0004      94   ld r5,#(-5 LXOR %FFFFFFFF)
0140 2105  FFBA      95   ld r5,#(-5 LXOR 'A')
0144 2105  BEB9      96   ld r5,#(-5 LXOR 'AB')
0148 2105  FFFC      97   ld r5,#(-5 LXOR K)
014C 2105  0006      98   ld r5,#(-5 LXOR KN)
0150 2105  FFF3      99   ld r5,#(-5 LXOR SIZEOF REC)
0154 2105  0000     100   ld r5,#(-5 LXOR back)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(-5 LXOR fwd)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(-5 LXOR xdat)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(-5 LXOR other)
             **** ERROR  110
0164 2105  FFDA     104   ld r5,#(-5 LXOR 33)
0168 2105  FFEB     105   ld r5,#(-5 LXOR 16)
016C 2105  FFDB     106   ld r5,#(-5 LXOR 32)
0170 2105  007F     107   ld r5,#(%7F LXOR 0)
0174 2105  007E     108   ld r5,#(%7F LXOR 1)
0178 2105  007A     109   ld r5,#(%7F LXOR 5)
017C 2105  FF84     110   ld r5,#(%7F LXOR -5)
0180 2105  0000     111   ld r5,#(%7F LXOR %7F)
0184 2105  0080     112   ld r5,#(%7F LXOR %FF)
0188 2105  7F80     113   ld r5,#(%7F LXOR %7FFF)
018C 2105  FF80     114   ld r5,#(%7F LXOR %FFFF)
0190 2105  807F     115   ld r5,#(%7F LXOR %8000)
0194 2105  5607     116   ld r5,#(%7F LXOR %12345678)
0198 2105  FF80     117   ld r5,#(%7F LXOR %FFFFFFFF)
019C 2105  003E     118   ld r5,#(%7F LXOR 'A')
01A0 2105  413D     119   ld r5,#(%7F LXOR 'AB')
01A4 2105  0078     120   ld r5,#(%7F LXOR K)
01A8 2105  FF82     121   ld r5,#(%7F LXOR KN)
01AC 2105  0077     122   ld r5,#(%7F LXOR SIZEOF REC)
01B0 2105  0000     123   ld r5,#(%7F LXOR back)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#(%7F LXOR fwd)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#(%7F LXOR xdat)
             **** ERROR  110
01BC 2105  0000     126   ld r5,#(%7F LXOR other)
             **** ERROR  110
01C0 2105  005E     127   ld r5,#(%7F LXOR 33)
01C4 2105  006F     128   ld r5,#(%7F LXOR 16)
01C8 2105  005F     129   ld r5,#(%7F LXOR 32)
01CC 2105  00FF     130   ld r5,#(%FF LXOR 0)
01D0 2105  00FE     131   ld r5,#(%FF LXOR 1)
01D4 2105  00FA     132   ld r5,#(%FF LXOR 5)
01D8 2105  FF04     133   ld r5,#(%FF LXOR -5)
01DC 2105  0080     134   ld r5,#(%FF LXOR %7F)
01E0 2105  0000     135   ld r5,#(%FF LXOR %FF)
01E4 2105  7F00     136   ld r5,#(%FF LXOR %7FFF)
01E8 2105  FF00     137   ld r5,#(%FF LXOR %FFFF)
01EC 2105  80FF     138   ld r5,#(%FF LXOR %8000)
01F0 2105  5687     139   ld r5,#(%FF LXOR %12345678)
01F4 2105  FF00     140   ld r5,#(%FF LXOR %FFFFFFFF)
01F8 2105  00BE     141   ld r5,#(%FF LXOR 'A')
01FC 2105  41BD     142   ld r5,#(%FF LXOR 'AB')
0200 2105  00F8     143   ld r5,#(%FF LXOR K)
0204 2105  FF02     144   ld r5,#(%FF LXOR KN)
0208 2105  00F7     145   ld r5,#(%FF LXOR SIZEOF REC)
020C 2105  0000     146   ld r5,#(%FF LXOR back)
             **** ERROR  110
0210 2105  0000     147   ld r5,#(%FF LXOR fwd)
             **** ERROR  110
0214 2105  0000     148   ld r5,#(%FF LXOR xdat)
             **** ERROR  110
0218 2105  0000     149   ld r5,#(%FF LXOR other)
             **** ERROR  110
021C 2105  00DE     150   ld r5,#(%FF LXOR 33)
0220 2105  00EF     151   ld r5,#(%FF LXOR 16)
0224 2105  00DF     152   ld r5,#(%FF LXOR 32)
0228 2105  7FFF     153   ld r5,#(%7FFF LXOR 0)
022C 2105  7FFE     154   ld r5,#(%7FFF LXOR 1)
0230 2105  7FFA     155   ld r5,#(%7FFF LXOR 5)
0234 2105  8004     156   ld r5,#(%7FFF LXOR -5)
0238 2105  7F80     157   ld r5,#(%7FFF LXOR %7F)
023C 2105  7F00     158   ld r5,#(%7FFF LXOR %FF)
0240 2105  0000     159   ld r5,#(%7FFF LXOR %7FFF)
0244 2105  8000     160   ld r5,#(%7FFF LXOR %FFFF)
0248 2105  FFFF     161   ld r5,#(%7FFF LXOR %8000)
024C 2105  2987     162   ld r5,#(%7FFF LXOR %12345678)
0250 2105  8000     163   ld r5,#(%7FFF LXOR %FFFFFFFF)
0254 2105  7FBE     164   ld r5,#(%7FFF LXOR 'A')
0258 2105  3EBD     165   ld r5,#(%7FFF LXOR 'AB')
025C 2105  7FF8     166   ld r5,#(%7FFF LXOR K)
0260 2105  8002     167   ld r5,#(%7FFF LXOR KN)
0264 2105  7FF7     168   ld r5,#(%7FFF LXOR SIZEOF REC)
0268 2105  0000     169   ld r5,#(%7FFF LXOR back)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(%7FFF LXOR fwd)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(%7FFF LXOR xdat)
             **** ERROR  110
0274 2105  0000     172   ld r5,#(%7FFF LXOR other)
             **** ERROR  110
0278 2105  7FDE     173   ld r5,#(%7FFF LXOR 33)
027C 2105  7FEF     174   ld r5,#(%7FFF LXOR 16)
0280 2105  7FDF     175   ld r5,#(%7FFF LXOR 32)
0284 2105  FFFF     176   ld r5,#(%FFFF LXOR 0)
0288 2105  FFFE     177   ld r5,#(%FFFF LXOR 1)
028C 2105  FFFA     178   ld r5,#(%FFFF LXOR 5)
0290 2105  0004     179   ld r5,#(%FFFF LXOR -5)
0294 2105  FF80     180   ld r5,#(%FFFF LXOR %7F)
0298 2105  FF00     181   ld r5,#(%FFFF LXOR %FF)
029C 2105  8000     182   ld r5,#(%FFFF LXOR %7FFF)
02A0 2105  0000     183   ld r5,#(%FFFF LXOR %FFFF)
02A4 2105  7FFF     184   ld r5,#(%FFFF LXOR %8000)
02A8 2105  A987     185   ld r5,#(%FFFF LXOR %12345678)
02AC 2105  0000     186   ld r5,#(%FFFF LXOR %FFFFFFFF)
02B0 2105  FFBE     187   ld r5,#(%FFFF LXOR 'A')
02B4 2105  BEBD     188   ld r5,#(%FFFF LXOR 'AB')
02B8 2105  FFF8     189   ld r5,#(%FFFF LXOR K)
02BC 2105  0002     190   ld r5,#(%FFFF LXOR KN)
02C0 2105  FFF7     191   ld r5,#(%FFFF LXOR SIZEOF REC)
02C4 2105  0000     192   ld r5,#(%FFFF LXOR back)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(%FFFF LXOR fwd)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(%FFFF LXOR xdat)
             **** ERROR  110
02D0 2105  0000     195   ld r5,#(%FFFF LXOR other)
             **** ERROR  110
02D4 2105  FFDE     196   ld r5,#(%FFFF LXOR 33)
02D8 2105  FFEF     197   ld r5,#(%FFFF LXOR 16)
02DC 2105  FFDF     198   ld r5,#(%FFFF LXOR 32)
02E0 2105  8000     199   ld r5,#(%8000 LXOR 0)
02E4 2105  8001     200   ld r5,#(%8000 LXOR 1)
02E8 2105  8005     201   ld r5,#(%8000 LXOR 5)
02EC 2105  7FFB     202   ld r5,#(%8000 LXOR -5)
02F0 2105  807F     203   ld r5,#(%8000 LXOR %7F)
02F4 2105  80FF     204   ld r5,#(%8000 LXOR %FF)
02F8 2105  FFFF     205   ld r5,#(%8000 LXOR %7FFF)
02FC 2105  7FFF     206   ld r5,#(%8000 LXOR %FFFF)
0300 2105  0000     207   ld r5,#(%8000 LXOR %8000)
0304 2105  D678     208   ld r5,#(%8000 LXOR %12345678)
0308 2105  7FFF     209   ld r5,#(%8000 LXOR %FFFFFFFF)
030C 2105  8041     210   ld r5,#(%8000 LXOR 'A')
0310 2105  C142     211   ld r5,#(%8000 LXOR 'AB')
0314 2105  8007     212   ld r5,#(%8000 LXOR K)
0318 2105  7FFD     213   ld r5,#(%8000 LXOR KN)
031C 2105  8008     214   ld r5,#(%8000 LXOR SIZEOF REC)
0320 2105  0000     215   ld r5,#(%8000 LXOR back)
             **** ERROR  110
0324 2105  0000     216   ld r5,#(%8000 LXOR fwd)
             **** ERROR  110
0328 2105  0000     217   ld r5,#(%8000 LXOR xdat)
             **** ERROR  110
032C 2105  0000     218   ld r5,#(%8000 LXOR other)
             **** ERROR  110
0330 2105  8021     219   ld r5,#(%8000 LXOR 33)
0334 2105  8010     220   ld r5,#(%8000 LXOR 16)
0338 2105  8020     221   ld r5,#(%8000 LXOR 32)
033C 2105  5678     222   ld r5,#(%12345678 LXOR 0)
0340 2105  5679     223   ld r5,#(%12345678 LXOR 1)
0344 2105  567D     224   ld r5,#(%12345678 LXOR 5)
0348 2105  A983     225   ld r5,#(%12345678 LXOR -5)
034C 2105  5607     226   ld r5,#(%12345678 LXOR %7F)
0350 2105  5687     227   ld r5,#(%12345678 LXOR %FF)
0354 2105  2987     228   ld r5,#(%12345678 LXOR %7FFF)
0358 2105  A987     229   ld r5,#(%12345678 LXOR %FFFF)
035C 2105  D678     230   ld r5,#(%12345678 LXOR %8000)
0360 2105  0000     231   ld r5,#(%12345678 LXOR %12345678)
0364 2105  A987     232   ld r5,#(%12345678 LXOR %FFFFFFFF)
0368 2105  5639     233   ld r5,#(%12345678 LXOR 'A')
036C 2105  173A     234   ld r5,#(%12345678 LXOR 'AB')
0370 2105  567F     235   ld r5,#(%12345678 LXOR K)
0374 2105  A985     236   ld r5,#(%12345678 LXOR KN)
0378 2105  5670     237   ld r5,#(%12345678 LXOR SIZEOF REC)
037C 2105  0000     238   ld r5,#(%12345678 LXOR back)
             **** ERROR  110
0380 2105  0000     239   ld r5,#(%12345678 LXOR fwd)
             **** ERROR  110
0384 2105  0000     240   ld r5,#(%12345678 LXOR xdat)
             **** ERROR  110
0388 2105  0000     241   ld r5,#(%12345678 LXOR other)
             **** ERROR  110
038C 2105  5659     242   ld r5,#(%12345678 LXOR 33)
0390 2105  5668     243   ld r5,#(%12345678 LXOR 16)
0394 2105  5658     244   ld r5,#(%12345678 LXOR 32)
0398 2105  FFFF     245   ld r5,#(%FFFFFFFF LXOR 0)
039C 2105  FFFE     246   ld r5,#(%FFFFFFFF LXOR 1)
03A0 2105  FFFA     247   ld r5,#(%FFFFFFFF LXOR 5)
03A4 2105  0004     248   ld r5,#(%FFFFFFFF LXOR -5)
03A8 2105  FF80     249   ld r5,#(%FFFFFFFF LXOR %7F)
03AC 2105  FF00     250   ld r5,#(%FFFFFFFF LXOR %FF)
03B0 2105  8000     251   ld r5,#(%FFFFFFFF LXOR %7FFF)
03B4 2105  0000     252   ld r5,#(%FFFFFFFF LXOR %FFFF)
03B8 2105  7FFF     253   ld r5,#(%FFFFFFFF LXOR %8000)
03BC 2105  A987     254   ld r5,#(%FFFFFFFF LXOR %12345678)
03C0 2105  0000     255   ld r5,#(%FFFFFFFF LXOR %FFFFFFFF)
03C4 2105  FFBE     256   ld r5,#(%FFFFFFFF LXOR 'A')
03C8 2105  BEBD     257   ld r5,#(%FFFFFFFF LXOR 'AB')
03CC 2105  FFF8     258   ld r5,#(%FFFFFFFF LXOR K)
03D0 2105  0002     259   ld r5,#(%FFFFFFFF LXOR KN)
03D4 2105  FFF7     260   ld r5,#(%FFFFFFFF LXOR SIZEOF REC)
03D8 2105  0000     261   ld r5,#(%FFFFFFFF LXOR back)
             **** ERROR  110
03DC 2105  0000     262   ld r5,#(%FFFFFFFF LXOR fwd)
             **** ERROR  110
03E0 2105  0000     263   ld r5,#(%FFFFFFFF LXOR xdat)
             **** ERROR  110
03E4 2105  0000     264   ld r5,#(%FFFFFFFF LXOR other)
             **** ERROR  110
03E8 2105  FFDE     265   ld r5,#(%FFFFFFFF LXOR 33)
03EC 2105  FFEF     266   ld r5,#(%FFFFFFFF LXOR 16)
03F0 2105  FFDF     267   ld r5,#(%FFFFFFFF LXOR 32)
03F4 2105  0041     268   ld r5,#('A' LXOR 0)
03F8 2105  0040     269   ld r5,#('A' LXOR 1)
03FC 2105  0044     270   ld r5,#('A' LXOR 5)
0400 2105  FFBA     271   ld r5,#('A' LXOR -5)
0404 2105  003E     272   ld r5,#('A' LXOR %7F)
0408 2105  00BE     273   ld r5,#('A' LXOR %FF)
040C 2105  7FBE     274   ld r5,#('A' LXOR %7FFF)
0410 2105  FFBE     275   ld r5,#('A' LXOR %FFFF)
0414 2105  8041     276   ld r5,#('A' LXOR %8000)
0418 2105  5639     277   ld r5,#('A' LXOR %12345678)
041C 2105  FFBE     278   ld r5,#('A' LXOR %FFFFFFFF)
0420 2105  0000     279   ld r5,#('A' LXOR 'A')
0424 2105  4103     280   ld r5,#('A' LXOR 'AB')
0428 2105  0046     281   ld r5,#('A' LXOR K)
042C 2105  FFBC     282   ld r5,#('A' LXOR KN)
0430 2105  0049     283   ld r5,#('A' LXOR SIZEOF REC)
0434 2105  0000     284   ld r5,#('A' LXOR back)
             **** ERROR  110
0438 2105  0000     285   ld r5,#('A' LXOR fwd)
             **** ERROR  110
043C 2105  0000     286   ld r5,#('A' LXOR xdat)
             **** ERROR  110
0440 2105  0000     287   ld r5,#('A' LXOR other)
             **** ERROR  110
0444 2105  0060     288   ld r5,#('A' LXOR 33)
0448 2105  0051     289   ld r5,#('A' LXOR 16)
044C 2105  0061     290   ld r5,#('A' LXOR 32)
0450 2105  4142     291   ld r5,#('AB' LXOR 0)
0454 2105  4143     292   ld r5,#('AB' LXOR 1)
0458 2105  4147     293   ld r5,#('AB' LXOR 5)
045C 2105  BEB9     294   ld r5,#('AB' LXOR -5)
0460 2105  413D     295   ld r5,#('AB' LXOR %7F)
0464 2105  41BD     296   ld r5,#('AB' LXOR %FF)
0468 2105  3EBD     297   ld r5,#('AB' LXOR %7FFF)
046C 2105  BEBD     298   ld r5,#('AB' LXOR %FFFF)
0470 2105  C142     299   ld r5,#('AB' LXOR %8000)
0474 2105  173A     300   ld r5,#('AB' LXOR %12345678)
0478 2105  BEBD     301   ld r5,#('AB' LXOR %FFFFFFFF)
047C 2105  4103     302   ld r5,#('AB' LXOR 'A')
0480 2105  0000     303   ld r5,#('AB' LXOR 'AB')
0484 2105  4145     304   ld r5,#('AB' LXOR K)
0488 2105  BEBF     305   ld r5,#('AB' LXOR KN)
048C 2105  414A     306   ld r5,#('AB' LXOR SIZEOF REC)
0490 2105  0000     307   ld r5,#('AB' LXOR back)
             **** ERROR  110
0494 2105  0000     308   ld r5,#('AB' LXOR fwd)
             **** ERROR  110
0498 2105  0000     309   ld r5,#('AB' LXOR xdat)
             **** ERROR  110
049C 2105  0000     310   ld r5,#('AB' LXOR other)
             **** ERROR  110
04A0 2105  4163     311   ld r5,#('AB' LXOR 33)
04A4 2105  4152     312   ld r5,#('AB' LXOR 16)
04A8 2105  4162     313   ld r5,#('AB' LXOR 32)
04AC 2105  0007     314   ld r5,#(K LXOR 0)
04B0 2105  0006     315   ld r5,#(K LXOR 1)
04B4 2105  0002     316   ld r5,#(K LXOR 5)
04B8 2105  FFFC     317   ld r5,#(K LXOR -5)
04BC 2105  0078     318   ld r5,#(K LXOR %7F)
04C0 2105  00F8     319   ld r5,#(K LXOR %FF)
04C4 2105  7FF8     320   ld r5,#(K LXOR %7FFF)
04C8 2105  FFF8     321   ld r5,#(K LXOR %FFFF)
04CC 2105  8007     322   ld r5,#(K LXOR %8000)
04D0 2105  567F     323   ld r5,#(K LXOR %12345678)
04D4 2105  FFF8     324   ld r5,#(K LXOR %FFFFFFFF)
04D8 2105  0046     325   ld r5,#(K LXOR 'A')
04DC 2105  4145     326   ld r5,#(K LXOR 'AB')
04E0 2105  0000     327   ld r5,#(K LXOR K)
04E4 2105  FFFA     328   ld r5,#(K LXOR KN)
04E8 2105  000F     329   ld r5,#(K LXOR SIZEOF REC)
04EC 2105  0000     330   ld r5,#(K LXOR back)
             **** ERROR  110
04F0 2105  0000     331   ld r5,#(K LXOR fwd)
             **** ERROR  110
04F4 2105  0000     332   ld r5,#(K LXOR xdat)
             **** ERROR  110
04F8 2105  0000     333   ld r5,#(K LXOR other)
             **** ERROR  110
04FC 2105  0026     334   ld r5,#(K LXOR 33)
0500 2105  0017     335   ld r5,#(K LXOR 16)
0504 2105  0027     336   ld r5,#(K LXOR 32)
0508 2105  FFFD     337   ld r5,#(KN LXOR 0)
050C 2105  FFFC     338   ld r5,#(KN LXOR 1)
0510 2105  FFF8     339   ld r5,#(KN LXOR 5)
0514 2105  0006     340   ld r5,#(KN LXOR -5)
0518 2105  FF82     341   ld r5,#(KN LXOR %7F)
051C 2105  FF02     342   ld r5,#(KN LXOR %FF)
0520 2105  8002     343   ld r5,#(KN LXOR %7FFF)
0524 2105  0002     344   ld r5,#(KN LXOR %FFFF)
0528 2105  7FFD     345   ld r5,#(KN LXOR %8000)
052C 2105  A985     346   ld r5,#(KN LXOR %12345678)
0530 2105  0002     347   ld r5,#(KN LXOR %FFFFFFFF)
0534 2105  FFBC     348   ld r5,#(KN LXOR 'A')
0538 2105  BEBF     349   ld r5,#(KN LXOR 'AB')
053C 2105  FFFA     350   ld r5,#(KN LXOR K)
0540 2105  0000     351   ld r5,#(KN LXOR KN)
0544 2105  FFF5     352   ld r5,#(KN LXOR SIZEOF REC)
0548 2105  0000     353   ld r5,#(KN LXOR back)
             **** ERROR  110
054C 2105  0000     354   ld r5,#(KN LXOR fwd)
             **** ERROR  110
0550 2105  0000     355   ld r5,#(KN LXOR xdat)
             **** ERROR  110
0554 2105  0000     356   ld r5,#(KN LXOR other)
             **** ERROR  110
0558 2105  FFDC     357   ld r5,#(KN LXOR 33)
055C 2105  FFED     358   ld r5,#(KN LXOR 16)
0560 2105  FFDD     359   ld r5,#(KN LXOR 32)
0564 2105  0008     360   ld r5,#(SIZEOF REC LXOR 0)
0568 2105  0009     361   ld r5,#(SIZEOF REC LXOR 1)
056C 2105  000D     362   ld r5,#(SIZEOF REC LXOR 5)
0570 2105  FFF3     363   ld r5,#(SIZEOF REC LXOR -5)
0574 2105  0077     364   ld r5,#(SIZEOF REC LXOR %7F)
0578 2105  00F7     365   ld r5,#(SIZEOF REC LXOR %FF)
057C 2105  7FF7     366   ld r5,#(SIZEOF REC LXOR %7FFF)
0580 2105  FFF7     367   ld r5,#(SIZEOF REC LXOR %FFFF)
0584 2105  8008     368   ld r5,#(SIZEOF REC LXOR %8000)
0588 2105  5670     369   ld r5,#(SIZEOF REC LXOR %12345678)
058C 2105  FFF7     370   ld r5,#(SIZEOF REC LXOR %FFFFFFFF)
0590 2105  0049     371   ld r5,#(SIZEOF REC LXOR 'A')
0594 2105  414A     372   ld r5,#(SIZEOF REC LXOR 'AB')
0598 2105  000F     373   ld r5,#(SIZEOF REC LXOR K)
059C 2105  FFF5     374   ld r5,#(SIZEOF REC LXOR KN)
05A0 2105  0000     375   ld r5,#(SIZEOF REC LXOR SIZEOF REC)
05A4 2105  0000     376   ld r5,#(SIZEOF REC LXOR back)
             **** ERROR  110
05A8 2105  0000     377   ld r5,#(SIZEOF REC LXOR fwd)
             **** ERROR  110
05AC 2105  0000     378   ld r5,#(SIZEOF REC LXOR xdat)
             **** ERROR  110
05B0 2105  0000     379   ld r5,#(SIZEOF REC LXOR other)
             **** ERROR  110
05B4 2105  0029     380   ld r5,#(SIZEOF REC LXOR 33)
05B8 2105  0018     381   ld r5,#(SIZEOF REC LXOR 16)
05BC 2105  0028     382   ld r5,#(SIZEOF REC LXOR 32)
05C0 2105  0000     383   ld r5,#(back LXOR 0)
             **** ERROR  110
05C4 2105  0000     384   ld r5,#(back LXOR 1)
             **** ERROR  110
05C8 2105  0000     385   ld r5,#(back LXOR 5)
             **** ERROR  110
05CC 2105  0000     386   ld r5,#(back LXOR -5)
             **** ERROR  110
05D0 2105  0000     387   ld r5,#(back LXOR %7F)
             **** ERROR  110
05D4 2105  0000     388   ld r5,#(back LXOR %FF)
             **** ERROR  110
05D8 2105  0000     389   ld r5,#(back LXOR %7FFF)
             **** ERROR  110
05DC 2105  0000     390   ld r5,#(back LXOR %FFFF)
             **** ERROR  110
05E0 2105  0000     391   ld r5,#(back LXOR %8000)
             **** ERROR  110
05E4 2105  0000     392   ld r5,#(back LXOR %12345678)
             **** ERROR  110
05E8 2105  0000     393   ld r5,#(back LXOR %FFFFFFFF)
             **** ERROR  110
05EC 2105  0000     394   ld r5,#(back LXOR 'A')
             **** ERROR  110
05F0 2105  0000     395   ld r5,#(back LXOR 'AB')
             **** ERROR  110
05F4 2105  0000     396   ld r5,#(back LXOR K)
             **** ERROR  110
05F8 2105  0000     397   ld r5,#(back LXOR KN)
             **** ERROR  110
05FC 2105  0000     398   ld r5,#(back LXOR SIZEOF REC)
             **** ERROR  110
0600 2105  0000     399   ld r5,#(back LXOR back)
             **** ERROR  110
0604 2105  0000     400   ld r5,#(back LXOR fwd)
             **** ERROR  110
0608 2105  0000     401   ld r5,#(back LXOR xdat)
             **** ERROR  110
060C 2105  0000     402   ld r5,#(back LXOR other)
             **** ERROR  110
0610 2105  0000     403   ld r5,#(back LXOR 33)
             **** ERROR  110
0614 2105  0000     404   ld r5,#(back LXOR 16)
             **** ERROR  110
0618 2105  0000     405   ld r5,#(back LXOR 32)
             **** ERROR  110
061C 2105  0000     406   ld r5,#(fwd LXOR 0)
             **** ERROR  110
0620 2105  0000     407   ld r5,#(fwd LXOR 1)
             **** ERROR  110
0624 2105  0000     408   ld r5,#(fwd LXOR 5)
             **** ERROR  110
0628 2105  0000     409   ld r5,#(fwd LXOR -5)
             **** ERROR  110
062C 2105  0000     410   ld r5,#(fwd LXOR %7F)
             **** ERROR  110
0630 2105  0000     411   ld r5,#(fwd LXOR %FF)
             **** ERROR  110
0634 2105  0000     412   ld r5,#(fwd LXOR %7FFF)
             **** ERROR  110
0638 2105  0000     413   ld r5,#(fwd LXOR %FFFF)
             **** ERROR  110
063C 2105  0000     414   ld r5,#(fwd LXOR %8000)
             **** ERROR  110
0640 2105  0000     415   ld r5,#(fwd LXOR %12345678)
             **** ERROR  110
0644 2105  0000     416   ld r5,#(fwd LXOR %FFFFFFFF)
             **** ERROR  110
0648 2105  0000     417   ld r5,#(fwd LXOR 'A')
             **** ERROR  110
064C 2105  0000     418   ld r5,#(fwd LXOR 'AB')
             **** ERROR  110
0650 2105  0000     419   ld r5,#(fwd LXOR K)
             **** ERROR  110
0654 2105  0000     420   ld r5,#(fwd LXOR KN)
             **** ERROR  110
0658 2105  0000     421   ld r5,#(fwd LXOR SIZEOF REC)
             **** ERROR  110
065C 2105  0000     422   ld r5,#(fwd LXOR back)
             **** ERROR  110
0660 2105  0000     423   ld r5,#(fwd LXOR fwd)
             **** ERROR  110
0664 2105  0000     424   ld r5,#(fwd LXOR xdat)
             **** ERROR  110
0668 2105  0000     425   ld r5,#(fwd LXOR other)
             **** ERROR  110
066C 2105  0000     426   ld r5,#(fwd LXOR 33)
             **** ERROR  110
0670 2105  0000     427   ld r5,#(fwd LXOR 16)
             **** ERROR  110
0674 2105  0000     428   ld r5,#(fwd LXOR 32)
             **** ERROR  110
0678 2105  0000     429   ld r5,#(xdat LXOR 0)
             **** ERROR  110
067C 2105  0000     430   ld r5,#(xdat LXOR 1)
             **** ERROR  110
0680 2105  0000     431   ld r5,#(xdat LXOR 5)
             **** ERROR  110
0684 2105  0000     432   ld r5,#(xdat LXOR -5)
             **** ERROR  110
0688 2105  0000     433   ld r5,#(xdat LXOR %7F)
             **** ERROR  110
068C 2105  0000     434   ld r5,#(xdat LXOR %FF)
             **** ERROR  110
0690 2105  0000     435   ld r5,#(xdat LXOR %7FFF)
             **** ERROR  110
0694 2105  0000     436   ld r5,#(xdat LXOR %FFFF)
             **** ERROR  110
0698 2105  0000     437   ld r5,#(xdat LXOR %8000)
             **** ERROR  110
069C 2105  0000     438   ld r5,#(xdat LXOR %12345678)
             **** ERROR  110
06A0 2105  0000     439   ld r5,#(xdat LXOR %FFFFFFFF)
             **** ERROR  110
06A4 2105  0000     440   ld r5,#(xdat LXOR 'A')
             **** ERROR  110
06A8 2105  0000     441   ld r5,#(xdat LXOR 'AB')
             **** ERROR  110
06AC 2105  0000     442   ld r5,#(xdat LXOR K)
             **** ERROR  110
06B0 2105  0000     443   ld r5,#(xdat LXOR KN)
             **** ERROR  110
06B4 2105  0000     444   ld r5,#(xdat LXOR SIZEOF REC)
             **** ERROR  110
06B8 2105  0000     445   ld r5,#(xdat LXOR back)
             **** ERROR  110
06BC 2105  0000     446   ld r5,#(xdat LXOR fwd)
             **** ERROR  110
06C0 2105  0000     447   ld r5,#(xdat LXOR xdat)
             **** ERROR  110
06C4 2105  0000     448   ld r5,#(xdat LXOR other)
             **** ERROR  110
06C8 2105  0000     449   ld r5,#(xdat LXOR 33)
             **** ERROR  110
06CC 2105  0000     450   ld r5,#(xdat LXOR 16)
             **** ERROR  110
06D0 2105  0000     451   ld r5,#(xdat LXOR 32)
             **** ERROR  110
06D4 2105  0000     452   ld r5,#(other LXOR 0)
             **** ERROR  110
06D8 2105  0000     453   ld r5,#(other LXOR 1)
             **** ERROR  110
06DC 2105  0000     454   ld r5,#(other LXOR 5)
             **** ERROR  110
06E0 2105  0000     455   ld r5,#(other LXOR -5)
             **** ERROR  110
06E4 2105  0000     456   ld r5,#(other LXOR %7F)
             **** ERROR  110
06E8 2105  0000     457   ld r5,#(other LXOR %FF)
             **** ERROR  110
06EC 2105  0000     458   ld r5,#(other LXOR %7FFF)
             **** ERROR  110
06F0 2105  0000     459   ld r5,#(other LXOR %FFFF)
             **** ERROR  110
06F4 2105  0000     460   ld r5,#(other LXOR %8000)
             **** ERROR  110
06F8 2105  0000     461   ld r5,#(other LXOR %12345678)
             **** ERROR  110
06FC 2105  0000     462   ld r5,#(other LXOR %FFFFFFFF)
             **** ERROR  110
0700 2105  0000     463   ld r5,#(other LXOR 'A')
             **** ERROR  110
0704 2105  0000     464   ld r5,#(other LXOR 'AB')
             **** ERROR  110
0708 2105  0000     465   ld r5,#(other LXOR K)
             **** ERROR  110
070C 2105  0000     466   ld r5,#(other LXOR KN)
             **** ERROR  110
0710 2105  0000     467   ld r5,#(other LXOR SIZEOF REC)
             **** ERROR  110
0714 2105  0000     468   ld r5,#(other LXOR back)
             **** ERROR  110
0718 2105  0000     469   ld r5,#(other LXOR fwd)
             **** ERROR  110
071C 2105  0000     470   ld r5,#(other LXOR xdat)
             **** ERROR  110
0720 2105  0000     471   ld r5,#(other LXOR other)
             **** ERROR  110
0724 2105  0000     472   ld r5,#(other LXOR 33)
             **** ERROR  110
0728 2105  0000     473   ld r5,#(other LXOR 16)
             **** ERROR  110
072C 2105  0000     474   ld r5,#(other LXOR 32)
             **** ERROR  110
0730 2105  0021     475   ld r5,#(33 LXOR 0)
0734 2105  0020     476   ld r5,#(33 LXOR 1)
0738 2105  0024     477   ld r5,#(33 LXOR 5)
073C 2105  FFDA     478   ld r5,#(33 LXOR -5)
0740 2105  005E     479   ld r5,#(33 LXOR %7F)
0744 2105  00DE     480   ld r5,#(33 LXOR %FF)
0748 2105  7FDE     481   ld r5,#(33 LXOR %7FFF)
074C 2105  FFDE     482   ld r5,#(33 LXOR %FFFF)
0750 2105  8021     483   ld r5,#(33 LXOR %8000)
0754 2105  5659     484   ld r5,#(33 LXOR %12345678)
0758 2105  FFDE     485   ld r5,#(33 LXOR %FFFFFFFF)
075C 2105  0060     486   ld r5,#(33 LXOR 'A')
0760 2105  4163     487   ld r5,#(33 LXOR 'AB')
0764 2105  0026     488   ld r5,#(33 LXOR K)
0768 2105  FFDC     489   ld r5,#(33 LXOR KN)
076C 2105  0029     490   ld r5,#(33 LXOR SIZEOF REC)
0770 2105  0000     491   ld r5,#(33 LXOR back)
             **** ERROR  110
0774 2105  0000     492   ld r5,#(33 LXOR fwd)
             **** ERROR  110
0778 2105  0000     493   ld r5,#(33 LXOR xdat)
             **** ERROR  110
077C 2105  0000     494   ld r5,#(33 LXOR other)
             **** ERROR  110
0780 2105  0000     495   ld r5,#(33 LXOR 33)
0784 2105  0031     496   ld r5,#(33 LXOR 16)
0788 2105  0001     497   ld r5,#(33 LXOR 32)
078C 2105  0010     498   ld r5,#(16 LXOR 0)
0790 2105  0011     499   ld r5,#(16 LXOR 1)
0794 2105  0015     500   ld r5,#(16 LXOR 5)
0798 2105  FFEB     501   ld r5,#(16 LXOR -5)
079C 2105  006F     502   ld r5,#(16 LXOR %7F)
07A0 2105  00EF     503   ld r5,#(16 LXOR %FF)
07A4 2105  7FEF     504   ld r5,#(16 LXOR %7FFF)
07A8 2105  FFEF     505   ld r5,#(16 LXOR %FFFF)
07AC 2105  8010     506   ld r5,#(16 LXOR %8000)
07B0 2105  5668     507   ld r5,#(16 LXOR %12345678)
07B4 2105  FFEF     508   ld r5,#(16 LXOR %FFFFFFFF)
07B8 2105  0051     509   ld r5,#(16 LXOR 'A')
07BC 2105  4152     510   ld r5,#(16 LXOR 'AB')
07C0 2105  0017     511   ld r5,#(16 LXOR K)
07C4 2105  FFED     512   ld r5,#(16 LXOR KN)
07C8 2105  0018     513   ld r5,#(16 LXOR SIZEOF REC)
07CC 2105  0000     514   ld r5,#(16 LXOR back)
             **** ERROR  110
07D0 2105  0000     515   ld r5,#(16 LXOR fwd)
             **** ERROR  110
07D4 2105  0000     516   ld r5,#(16 LXOR xdat)
             **** ERROR  110
07D8 2105  0000     517   ld r5,#(16 LXOR other)
             **** ERROR  110
07DC 2105  0031     518   ld r5,#(16 LXOR 33)
07E0 2105  0000     519   ld r5,#(16 LXOR 16)
07E4 2105  0030     520   ld r5,#(16 LXOR 32)
07E8 2105  0020     521   ld r5,#(32 LXOR 0)
07EC 2105  0021     522   ld r5,#(32 LXOR 1)
07F0 2105  0025     523   ld r5,#(32 LXOR 5)
07F4 2105  FFDB     524   ld r5,#(32 LXOR -5)
07F8 2105  005F     525   ld r5,#(32 LXOR %7F)
07FC 2105  00DF     526   ld r5,#(32 LXOR %FF)
0800 2105  7FDF     527   ld r5,#(32 LXOR %7FFF)
0804 2105  FFDF     528   ld r5,#(32 LXOR %FFFF)
0808 2105  8020     529   ld r5,#(32 LXOR %8000)
080C 2105  5658     530   ld r5,#(32 LXOR %12345678)
0810 2105  FFDF     531   ld r5,#(32 LXOR %FFFFFFFF)
0814 2105  0061     532   ld r5,#(32 LXOR 'A')
0818 2105  4162     533   ld r5,#(32 LXOR 'AB')
081C 2105  0027     534   ld r5,#(32 LXOR K)
0820 2105  FFDD     535   ld r5,#(32 LXOR KN)
0824 2105  0028     536   ld r5,#(32 LXOR SIZEOF REC)
0828 2105  0000     537   ld r5,#(32 LXOR back)
             **** ERROR  110
082C 2105  0000     538   ld r5,#(32 LXOR fwd)
             **** ERROR  110
0830 2105  0000     539   ld r5,#(32 LXOR xdat)
             **** ERROR  110
0834 2105  0000     540   ld r5,#(32 LXOR other)
             **** ERROR  110
0838 2105  0001     541   ld r5,#(32 LXOR 33)
083C 2105  0030     542   ld r5,#(32 LXOR 16)
0840 2105  0000     543   ld r5,#(32 LXOR 32)
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

 168 errors
Assembly complete
