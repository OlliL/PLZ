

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
0000 2105  0000      15   ld r5,#(0 MOD 0)
0004 2105  0000      16   ld r5,#(0 MOD 1)
0008 2105  0000      17   ld r5,#(0 MOD 5)
000C 2105  0000      18   ld r5,#(0 MOD -5)
0010 2105  0000      19   ld r5,#(0 MOD %7F)
0014 2105  0000      20   ld r5,#(0 MOD %FF)
0018 2105  0000      21   ld r5,#(0 MOD %7FFF)
001C 2105  0000      22   ld r5,#(0 MOD %FFFF)
0020 2105  0000      23   ld r5,#(0 MOD %8000)
0024 2105  0000      24   ld r5,#(0 MOD %12345678)
0028 2105  0000      25   ld r5,#(0 MOD %FFFFFFFF)
002C 2105  0000      26   ld r5,#(0 MOD 'A')
0030 2105  0000      27   ld r5,#(0 MOD 'AB')
0034 2105  0000      28   ld r5,#(0 MOD K)
0038 2105  0000      29   ld r5,#(0 MOD KN)
003C 2105  0000      30   ld r5,#(0 MOD SIZEOF REC)
0040 2105  0000      31   ld r5,#(0 MOD back)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(0 MOD fwd)
             **** ERROR  110
0048 2105  0000      33   ld r5,#(0 MOD xdat)
             **** ERROR  110
004C 2105  0000      34   ld r5,#(0 MOD other)
             **** ERROR  110
0050 2105  0000      35   ld r5,#(0 MOD 33)
0054 2105  0000      36   ld r5,#(0 MOD 16)
0058 2105  0000      37   ld r5,#(0 MOD 32)
005C 2105  0000      38   ld r5,#(1 MOD 0)
0060 2105  0000      39   ld r5,#(1 MOD 1)
0064 2105  0001      40   ld r5,#(1 MOD 5)
0068 2105  0001      41   ld r5,#(1 MOD -5)
006C 2105  0001      42   ld r5,#(1 MOD %7F)
0070 2105  0001      43   ld r5,#(1 MOD %FF)
0074 2105  0001      44   ld r5,#(1 MOD %7FFF)
0078 2105  0001      45   ld r5,#(1 MOD %FFFF)
007C 2105  0001      46   ld r5,#(1 MOD %8000)
0080 2105  0001      47   ld r5,#(1 MOD %12345678)
0084 2105  0001      48   ld r5,#(1 MOD %FFFFFFFF)
0088 2105  0001      49   ld r5,#(1 MOD 'A')
008C 2105  0001      50   ld r5,#(1 MOD 'AB')
0090 2105  0001      51   ld r5,#(1 MOD K)
0094 2105  0001      52   ld r5,#(1 MOD KN)
0098 2105  0001      53   ld r5,#(1 MOD SIZEOF REC)
009C 2105  0000      54   ld r5,#(1 MOD back)
             **** ERROR  110
00A0 2105  0000      55   ld r5,#(1 MOD fwd)
             **** ERROR  110
00A4 2105  0000      56   ld r5,#(1 MOD xdat)
             **** ERROR  110
00A8 2105  0000      57   ld r5,#(1 MOD other)
             **** ERROR  110
00AC 2105  0001      58   ld r5,#(1 MOD 33)
00B0 2105  0001      59   ld r5,#(1 MOD 16)
00B4 2105  0001      60   ld r5,#(1 MOD 32)
00B8 2105  0000      61   ld r5,#(5 MOD 0)
00BC 2105  0000      62   ld r5,#(5 MOD 1)
00C0 2105  0000      63   ld r5,#(5 MOD 5)
00C4 2105  0005      64   ld r5,#(5 MOD -5)
00C8 2105  0005      65   ld r5,#(5 MOD %7F)
00CC 2105  0005      66   ld r5,#(5 MOD %FF)
00D0 2105  0005      67   ld r5,#(5 MOD %7FFF)
00D4 2105  0005      68   ld r5,#(5 MOD %FFFF)
00D8 2105  0005      69   ld r5,#(5 MOD %8000)
00DC 2105  0005      70   ld r5,#(5 MOD %12345678)
00E0 2105  0005      71   ld r5,#(5 MOD %FFFFFFFF)
00E4 2105  0005      72   ld r5,#(5 MOD 'A')
00E8 2105  0005      73   ld r5,#(5 MOD 'AB')
00EC 2105  0005      74   ld r5,#(5 MOD K)
00F0 2105  0005      75   ld r5,#(5 MOD KN)
00F4 2105  0005      76   ld r5,#(5 MOD SIZEOF REC)
00F8 2105  0000      77   ld r5,#(5 MOD back)
             **** ERROR  110
00FC 2105  0000      78   ld r5,#(5 MOD fwd)
             **** ERROR  110
0100 2105  0000      79   ld r5,#(5 MOD xdat)
             **** ERROR  110
0104 2105  0000      80   ld r5,#(5 MOD other)
             **** ERROR  110
0108 2105  0005      81   ld r5,#(5 MOD 33)
010C 2105  0005      82   ld r5,#(5 MOD 16)
0110 2105  0005      83   ld r5,#(5 MOD 32)
0114 2105  0000      84   ld r5,#(-5 MOD 0)
0118 2105  0000      85   ld r5,#(-5 MOD 1)
011C 2105  0001      86   ld r5,#(-5 MOD 5)
0120 2105  0000      87   ld r5,#(-5 MOD -5)
0124 2105  000B      88   ld r5,#(-5 MOD %7F)
0128 2105  00FB      89   ld r5,#(-5 MOD %FF)
012C 2105  7FFE      90   ld r5,#(-5 MOD %7FFF)
0130 2105  FFFB      91   ld r5,#(-5 MOD %FFFF)
0134 2105  7FFB      92   ld r5,#(-5 MOD %8000)
0138 2105  456B      93   ld r5,#(-5 MOD %12345678)
013C 2105  FFFB      94   ld r5,#(-5 MOD %FFFFFFFF)
0140 2105  0038      95   ld r5,#(-5 MOD 'A')
0144 2105  13B5      96   ld r5,#(-5 MOD 'AB')
0148 2105  0006      97   ld r5,#(-5 MOD K)
014C 2105  FFFB      98   ld r5,#(-5 MOD KN)
0150 2105  0003      99   ld r5,#(-5 MOD SIZEOF REC)
0154 2105  0000     100   ld r5,#(-5 MOD back)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(-5 MOD fwd)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(-5 MOD xdat)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(-5 MOD other)
             **** ERROR  110
0164 2105  0020     104   ld r5,#(-5 MOD 33)
0168 2105  000B     105   ld r5,#(-5 MOD 16)
016C 2105  001B     106   ld r5,#(-5 MOD 32)
0170 2105  0000     107   ld r5,#(%7F MOD 0)
0174 2105  0000     108   ld r5,#(%7F MOD 1)
0178 2105  0002     109   ld r5,#(%7F MOD 5)
017C 2105  007F     110   ld r5,#(%7F MOD -5)
0180 2105  0000     111   ld r5,#(%7F MOD %7F)
0184 2105  007F     112   ld r5,#(%7F MOD %FF)
0188 2105  007F     113   ld r5,#(%7F MOD %7FFF)
018C 2105  007F     114   ld r5,#(%7F MOD %FFFF)
0190 2105  007F     115   ld r5,#(%7F MOD %8000)
0194 2105  007F     116   ld r5,#(%7F MOD %12345678)
0198 2105  007F     117   ld r5,#(%7F MOD %FFFFFFFF)
019C 2105  003E     118   ld r5,#(%7F MOD 'A')
01A0 2105  007F     119   ld r5,#(%7F MOD 'AB')
01A4 2105  0001     120   ld r5,#(%7F MOD K)
01A8 2105  007F     121   ld r5,#(%7F MOD KN)
01AC 2105  0007     122   ld r5,#(%7F MOD SIZEOF REC)
01B0 2105  0000     123   ld r5,#(%7F MOD back)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#(%7F MOD fwd)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#(%7F MOD xdat)
             **** ERROR  110
01BC 2105  0000     126   ld r5,#(%7F MOD other)
             **** ERROR  110
01C0 2105  001C     127   ld r5,#(%7F MOD 33)
01C4 2105  000F     128   ld r5,#(%7F MOD 16)
01C8 2105  001F     129   ld r5,#(%7F MOD 32)
01CC 2105  0000     130   ld r5,#(%FF MOD 0)
01D0 2105  0000     131   ld r5,#(%FF MOD 1)
01D4 2105  0000     132   ld r5,#(%FF MOD 5)
01D8 2105  00FF     133   ld r5,#(%FF MOD -5)
01DC 2105  0001     134   ld r5,#(%FF MOD %7F)
01E0 2105  0000     135   ld r5,#(%FF MOD %FF)
01E4 2105  00FF     136   ld r5,#(%FF MOD %7FFF)
01E8 2105  00FF     137   ld r5,#(%FF MOD %FFFF)
01EC 2105  00FF     138   ld r5,#(%FF MOD %8000)
01F0 2105  00FF     139   ld r5,#(%FF MOD %12345678)
01F4 2105  00FF     140   ld r5,#(%FF MOD %FFFFFFFF)
01F8 2105  003C     141   ld r5,#(%FF MOD 'A')
01FC 2105  00FF     142   ld r5,#(%FF MOD 'AB')
0200 2105  0003     143   ld r5,#(%FF MOD K)
0204 2105  00FF     144   ld r5,#(%FF MOD KN)
0208 2105  0007     145   ld r5,#(%FF MOD SIZEOF REC)
020C 2105  0000     146   ld r5,#(%FF MOD back)
             **** ERROR  110
0210 2105  0000     147   ld r5,#(%FF MOD fwd)
             **** ERROR  110
0214 2105  0000     148   ld r5,#(%FF MOD xdat)
             **** ERROR  110
0218 2105  0000     149   ld r5,#(%FF MOD other)
             **** ERROR  110
021C 2105  0018     150   ld r5,#(%FF MOD 33)
0220 2105  000F     151   ld r5,#(%FF MOD 16)
0224 2105  001F     152   ld r5,#(%FF MOD 32)
0228 2105  0000     153   ld r5,#(%7FFF MOD 0)
022C 2105  0000     154   ld r5,#(%7FFF MOD 1)
0230 2105  0002     155   ld r5,#(%7FFF MOD 5)
0234 2105  7FFF     156   ld r5,#(%7FFF MOD -5)
0238 2105  0001     157   ld r5,#(%7FFF MOD %7F)
023C 2105  007F     158   ld r5,#(%7FFF MOD %FF)
0240 2105  0000     159   ld r5,#(%7FFF MOD %7FFF)
0244 2105  7FFF     160   ld r5,#(%7FFF MOD %FFFF)
0248 2105  7FFF     161   ld r5,#(%7FFF MOD %8000)
024C 2105  7FFF     162   ld r5,#(%7FFF MOD %12345678)
0250 2105  7FFF     163   ld r5,#(%7FFF MOD %FFFFFFFF)
0254 2105  0007     164   ld r5,#(%7FFF MOD 'A')
0258 2105  3EBD     165   ld r5,#(%7FFF MOD 'AB')
025C 2105  0000     166   ld r5,#(%7FFF MOD K)
0260 2105  7FFF     167   ld r5,#(%7FFF MOD KN)
0264 2105  0007     168   ld r5,#(%7FFF MOD SIZEOF REC)
0268 2105  0000     169   ld r5,#(%7FFF MOD back)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(%7FFF MOD fwd)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(%7FFF MOD xdat)
             **** ERROR  110
0274 2105  0000     172   ld r5,#(%7FFF MOD other)
             **** ERROR  110
0278 2105  001F     173   ld r5,#(%7FFF MOD 33)
027C 2105  000F     174   ld r5,#(%7FFF MOD 16)
0280 2105  001F     175   ld r5,#(%7FFF MOD 32)
0284 2105  0000     176   ld r5,#(%FFFF MOD 0)
0288 2105  0000     177   ld r5,#(%FFFF MOD 1)
028C 2105  0000     178   ld r5,#(%FFFF MOD 5)
0290 2105  FFFF     179   ld r5,#(%FFFF MOD -5)
0294 2105  0003     180   ld r5,#(%FFFF MOD %7F)
0298 2105  0000     181   ld r5,#(%FFFF MOD %FF)
029C 2105  0001     182   ld r5,#(%FFFF MOD %7FFF)
02A0 2105  0000     183   ld r5,#(%FFFF MOD %FFFF)
02A4 2105  7FFF     184   ld r5,#(%FFFF MOD %8000)
02A8 2105  FFFF     185   ld r5,#(%FFFF MOD %12345678)
02AC 2105  FFFF     186   ld r5,#(%FFFF MOD %FFFFFFFF)
02B0 2105  000F     187   ld r5,#(%FFFF MOD 'A')
02B4 2105  3C39     188   ld r5,#(%FFFF MOD 'AB')
02B8 2105  0001     189   ld r5,#(%FFFF MOD K)
02BC 2105  FFFF     190   ld r5,#(%FFFF MOD KN)
02C0 2105  0007     191   ld r5,#(%FFFF MOD SIZEOF REC)
02C4 2105  0000     192   ld r5,#(%FFFF MOD back)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(%FFFF MOD fwd)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(%FFFF MOD xdat)
             **** ERROR  110
02D0 2105  0000     195   ld r5,#(%FFFF MOD other)
             **** ERROR  110
02D4 2105  001E     196   ld r5,#(%FFFF MOD 33)
02D8 2105  000F     197   ld r5,#(%FFFF MOD 16)
02DC 2105  001F     198   ld r5,#(%FFFF MOD 32)
02E0 2105  0000     199   ld r5,#(%8000 MOD 0)
02E4 2105  0000     200   ld r5,#(%8000 MOD 1)
02E8 2105  0003     201   ld r5,#(%8000 MOD 5)
02EC 2105  8000     202   ld r5,#(%8000 MOD -5)
02F0 2105  0002     203   ld r5,#(%8000 MOD %7F)
02F4 2105  0080     204   ld r5,#(%8000 MOD %FF)
02F8 2105  0001     205   ld r5,#(%8000 MOD %7FFF)
02FC 2105  8000     206   ld r5,#(%8000 MOD %FFFF)
0300 2105  0000     207   ld r5,#(%8000 MOD %8000)
0304 2105  8000     208   ld r5,#(%8000 MOD %12345678)
0308 2105  8000     209   ld r5,#(%8000 MOD %FFFFFFFF)
030C 2105  0008     210   ld r5,#(%8000 MOD 'A')
0310 2105  3EBE     211   ld r5,#(%8000 MOD 'AB')
0314 2105  0001     212   ld r5,#(%8000 MOD K)
0318 2105  8000     213   ld r5,#(%8000 MOD KN)
031C 2105  0000     214   ld r5,#(%8000 MOD SIZEOF REC)
0320 2105  0000     215   ld r5,#(%8000 MOD back)
             **** ERROR  110
0324 2105  0000     216   ld r5,#(%8000 MOD fwd)
             **** ERROR  110
0328 2105  0000     217   ld r5,#(%8000 MOD xdat)
             **** ERROR  110
032C 2105  0000     218   ld r5,#(%8000 MOD other)
             **** ERROR  110
0330 2105  0020     219   ld r5,#(%8000 MOD 33)
0334 2105  0000     220   ld r5,#(%8000 MOD 16)
0338 2105  0000     221   ld r5,#(%8000 MOD 32)
033C 2105  0000     222   ld r5,#(%12345678 MOD 0)
0340 2105  0000     223   ld r5,#(%12345678 MOD 1)
0344 2105  0001     224   ld r5,#(%12345678 MOD 5)
0348 2105  5678     225   ld r5,#(%12345678 MOD -5)
034C 2105  0009     226   ld r5,#(%12345678 MOD %7F)
0350 2105  0015     227   ld r5,#(%12345678 MOD %FF)
0354 2105  7AE0     228   ld r5,#(%12345678 MOD %7FFF)
0358 2105  68AC     229   ld r5,#(%12345678 MOD %FFFF)
035C 2105  5678     230   ld r5,#(%12345678 MOD %8000)
0360 2105  0000     231   ld r5,#(%12345678 MOD %12345678)
0364 2105  5678     232   ld r5,#(%12345678 MOD %FFFFFFFF)
0368 2105  0029     233   ld r5,#(%12345678 MOD 'A')
036C 2105  0324     234   ld r5,#(%12345678 MOD 'AB')
0370 2105  0005     235   ld r5,#(%12345678 MOD K)
0374 2105  5678     236   ld r5,#(%12345678 MOD KN)
0378 2105  0000     237   ld r5,#(%12345678 MOD SIZEOF REC)
037C 2105  0000     238   ld r5,#(%12345678 MOD back)
             **** ERROR  110
0380 2105  0000     239   ld r5,#(%12345678 MOD fwd)
             **** ERROR  110
0384 2105  0000     240   ld r5,#(%12345678 MOD xdat)
             **** ERROR  110
0388 2105  0000     241   ld r5,#(%12345678 MOD other)
             **** ERROR  110
038C 2105  000C     242   ld r5,#(%12345678 MOD 33)
0390 2105  0008     243   ld r5,#(%12345678 MOD 16)
0394 2105  0018     244   ld r5,#(%12345678 MOD 32)
0398 2105  0000     245   ld r5,#(%FFFFFFFF MOD 0)
039C 2105  0000     246   ld r5,#(%FFFFFFFF MOD 1)
03A0 2105  0000     247   ld r5,#(%FFFFFFFF MOD 5)
03A4 2105  0004     248   ld r5,#(%FFFFFFFF MOD -5)
03A8 2105  000F     249   ld r5,#(%FFFFFFFF MOD %7F)
03AC 2105  0000     250   ld r5,#(%FFFFFFFF MOD %FF)
03B0 2105  0003     251   ld r5,#(%FFFFFFFF MOD %7FFF)
03B4 2105  0000     252   ld r5,#(%FFFFFFFF MOD %FFFF)
03B8 2105  7FFF     253   ld r5,#(%FFFFFFFF MOD %8000)
03BC 2105  456F     254   ld r5,#(%FFFFFFFF MOD %12345678)
03C0 2105  0000     255   ld r5,#(%FFFFFFFF MOD %FFFFFFFF)
03C4 2105  003C     256   ld r5,#(%FFFFFFFF MOD 'A')
03C8 2105  13B9     257   ld r5,#(%FFFFFFFF MOD 'AB')
03CC 2105  0003     258   ld r5,#(%FFFFFFFF MOD K)
03D0 2105  0002     259   ld r5,#(%FFFFFFFF MOD KN)
03D4 2105  0007     260   ld r5,#(%FFFFFFFF MOD SIZEOF REC)
03D8 2105  0000     261   ld r5,#(%FFFFFFFF MOD back)
             **** ERROR  110
03DC 2105  0000     262   ld r5,#(%FFFFFFFF MOD fwd)
             **** ERROR  110
03E0 2105  0000     263   ld r5,#(%FFFFFFFF MOD xdat)
             **** ERROR  110
03E4 2105  0000     264   ld r5,#(%FFFFFFFF MOD other)
             **** ERROR  110
03E8 2105  0003     265   ld r5,#(%FFFFFFFF MOD 33)
03EC 2105  000F     266   ld r5,#(%FFFFFFFF MOD 16)
03F0 2105  001F     267   ld r5,#(%FFFFFFFF MOD 32)
03F4 2105  0000     268   ld r5,#('A' MOD 0)
03F8 2105  0000     269   ld r5,#('A' MOD 1)
03FC 2105  0000     270   ld r5,#('A' MOD 5)
0400 2105  0041     271   ld r5,#('A' MOD -5)
0404 2105  0041     272   ld r5,#('A' MOD %7F)
0408 2105  0041     273   ld r5,#('A' MOD %FF)
040C 2105  0041     274   ld r5,#('A' MOD %7FFF)
0410 2105  0041     275   ld r5,#('A' MOD %FFFF)
0414 2105  0041     276   ld r5,#('A' MOD %8000)
0418 2105  0041     277   ld r5,#('A' MOD %12345678)
041C 2105  0041     278   ld r5,#('A' MOD %FFFFFFFF)
0420 2105  0000     279   ld r5,#('A' MOD 'A')
0424 2105  0041     280   ld r5,#('A' MOD 'AB')
0428 2105  0002     281   ld r5,#('A' MOD K)
042C 2105  0041     282   ld r5,#('A' MOD KN)
0430 2105  0001     283   ld r5,#('A' MOD SIZEOF REC)
0434 2105  0000     284   ld r5,#('A' MOD back)
             **** ERROR  110
0438 2105  0000     285   ld r5,#('A' MOD fwd)
             **** ERROR  110
043C 2105  0000     286   ld r5,#('A' MOD xdat)
             **** ERROR  110
0440 2105  0000     287   ld r5,#('A' MOD other)
             **** ERROR  110
0444 2105  0020     288   ld r5,#('A' MOD 33)
0448 2105  0001     289   ld r5,#('A' MOD 16)
044C 2105  0001     290   ld r5,#('A' MOD 32)
0450 2105  0000     291   ld r5,#('AB' MOD 0)
0454 2105  0000     292   ld r5,#('AB' MOD 1)
0458 2105  0001     293   ld r5,#('AB' MOD 5)
045C 2105  4142     294   ld r5,#('AB' MOD -5)
0460 2105  0045     295   ld r5,#('AB' MOD %7F)
0464 2105  0083     296   ld r5,#('AB' MOD %FF)
0468 2105  4142     297   ld r5,#('AB' MOD %7FFF)
046C 2105  4142     298   ld r5,#('AB' MOD %FFFF)
0470 2105  4142     299   ld r5,#('AB' MOD %8000)
0474 2105  4142     300   ld r5,#('AB' MOD %12345678)
0478 2105  4142     301   ld r5,#('AB' MOD %FFFFFFFF)
047C 2105  0001     302   ld r5,#('AB' MOD 'A')
0480 2105  0000     303   ld r5,#('AB' MOD 'AB')
0484 2105  0004     304   ld r5,#('AB' MOD K)
0488 2105  4142     305   ld r5,#('AB' MOD KN)
048C 2105  0002     306   ld r5,#('AB' MOD SIZEOF REC)
0490 2105  0000     307   ld r5,#('AB' MOD back)
             **** ERROR  110
0494 2105  0000     308   ld r5,#('AB' MOD fwd)
             **** ERROR  110
0498 2105  0000     309   ld r5,#('AB' MOD xdat)
             **** ERROR  110
049C 2105  0000     310   ld r5,#('AB' MOD other)
             **** ERROR  110
04A0 2105  0008     311   ld r5,#('AB' MOD 33)
04A4 2105  0002     312   ld r5,#('AB' MOD 16)
04A8 2105  0002     313   ld r5,#('AB' MOD 32)
04AC 2105  0000     314   ld r5,#(K MOD 0)
04B0 2105  0000     315   ld r5,#(K MOD 1)
04B4 2105  0002     316   ld r5,#(K MOD 5)
04B8 2105  0007     317   ld r5,#(K MOD -5)
04BC 2105  0007     318   ld r5,#(K MOD %7F)
04C0 2105  0007     319   ld r5,#(K MOD %FF)
04C4 2105  0007     320   ld r5,#(K MOD %7FFF)
04C8 2105  0007     321   ld r5,#(K MOD %FFFF)
04CC 2105  0007     322   ld r5,#(K MOD %8000)
04D0 2105  0007     323   ld r5,#(K MOD %12345678)
04D4 2105  0007     324   ld r5,#(K MOD %FFFFFFFF)
04D8 2105  0007     325   ld r5,#(K MOD 'A')
04DC 2105  0007     326   ld r5,#(K MOD 'AB')
04E0 2105  0000     327   ld r5,#(K MOD K)
04E4 2105  0007     328   ld r5,#(K MOD KN)
04E8 2105  0007     329   ld r5,#(K MOD SIZEOF REC)
04EC 2105  0000     330   ld r5,#(K MOD back)
             **** ERROR  110
04F0 2105  0000     331   ld r5,#(K MOD fwd)
             **** ERROR  110
04F4 2105  0000     332   ld r5,#(K MOD xdat)
             **** ERROR  110
04F8 2105  0000     333   ld r5,#(K MOD other)
             **** ERROR  110
04FC 2105  0007     334   ld r5,#(K MOD 33)
0500 2105  0007     335   ld r5,#(K MOD 16)
0504 2105  0007     336   ld r5,#(K MOD 32)
0508 2105  0000     337   ld r5,#(KN MOD 0)
050C 2105  0000     338   ld r5,#(KN MOD 1)
0510 2105  0003     339   ld r5,#(KN MOD 5)
0514 2105  0002     340   ld r5,#(KN MOD -5)
0518 2105  000D     341   ld r5,#(KN MOD %7F)
051C 2105  00FD     342   ld r5,#(KN MOD %FF)
0520 2105  0001     343   ld r5,#(KN MOD %7FFF)
0524 2105  FFFD     344   ld r5,#(KN MOD %FFFF)
0528 2105  7FFD     345   ld r5,#(KN MOD %8000)
052C 2105  456D     346   ld r5,#(KN MOD %12345678)
0530 2105  FFFD     347   ld r5,#(KN MOD %FFFFFFFF)
0534 2105  003A     348   ld r5,#(KN MOD 'A')
0538 2105  13B7     349   ld r5,#(KN MOD 'AB')
053C 2105  0001     350   ld r5,#(KN MOD K)
0540 2105  0000     351   ld r5,#(KN MOD KN)
0544 2105  0005     352   ld r5,#(KN MOD SIZEOF REC)
0548 2105  0000     353   ld r5,#(KN MOD back)
             **** ERROR  110
054C 2105  0000     354   ld r5,#(KN MOD fwd)
             **** ERROR  110
0550 2105  0000     355   ld r5,#(KN MOD xdat)
             **** ERROR  110
0554 2105  0000     356   ld r5,#(KN MOD other)
             **** ERROR  110
0558 2105  0001     357   ld r5,#(KN MOD 33)
055C 2105  000D     358   ld r5,#(KN MOD 16)
0560 2105  001D     359   ld r5,#(KN MOD 32)
0564 2105  0000     360   ld r5,#(SIZEOF REC MOD 0)
0568 2105  0000     361   ld r5,#(SIZEOF REC MOD 1)
056C 2105  0003     362   ld r5,#(SIZEOF REC MOD 5)
0570 2105  0008     363   ld r5,#(SIZEOF REC MOD -5)
0574 2105  0008     364   ld r5,#(SIZEOF REC MOD %7F)
0578 2105  0008     365   ld r5,#(SIZEOF REC MOD %FF)
057C 2105  0008     366   ld r5,#(SIZEOF REC MOD %7FFF)
0580 2105  0008     367   ld r5,#(SIZEOF REC MOD %FFFF)
0584 2105  0008     368   ld r5,#(SIZEOF REC MOD %8000)
0588 2105  0008     369   ld r5,#(SIZEOF REC MOD %12345678)
058C 2105  0008     370   ld r5,#(SIZEOF REC MOD %FFFFFFFF)
0590 2105  0008     371   ld r5,#(SIZEOF REC MOD 'A')
0594 2105  0008     372   ld r5,#(SIZEOF REC MOD 'AB')
0598 2105  0001     373   ld r5,#(SIZEOF REC MOD K)
059C 2105  0008     374   ld r5,#(SIZEOF REC MOD KN)
05A0 2105  0000     375   ld r5,#(SIZEOF REC MOD SIZEOF REC)
05A4 2105  0000     376   ld r5,#(SIZEOF REC MOD back)
             **** ERROR  110
05A8 2105  0000     377   ld r5,#(SIZEOF REC MOD fwd)
             **** ERROR  110
05AC 2105  0000     378   ld r5,#(SIZEOF REC MOD xdat)
             **** ERROR  110
05B0 2105  0000     379   ld r5,#(SIZEOF REC MOD other)
             **** ERROR  110
05B4 2105  0008     380   ld r5,#(SIZEOF REC MOD 33)
05B8 2105  0008     381   ld r5,#(SIZEOF REC MOD 16)
05BC 2105  0008     382   ld r5,#(SIZEOF REC MOD 32)
05C0 2105  0000     383   ld r5,#(back MOD 0)
             **** ERROR  110
05C4 2105  0000     384   ld r5,#(back MOD 1)
             **** ERROR  110
05C8 2105  0000     385   ld r5,#(back MOD 5)
             **** ERROR  110
05CC 2105  0000     386   ld r5,#(back MOD -5)
             **** ERROR  110
05D0 2105  0000     387   ld r5,#(back MOD %7F)
             **** ERROR  110
05D4 2105  0000     388   ld r5,#(back MOD %FF)
             **** ERROR  110
05D8 2105  0000     389   ld r5,#(back MOD %7FFF)
             **** ERROR  110
05DC 2105  0000     390   ld r5,#(back MOD %FFFF)
             **** ERROR  110
05E0 2105  0000     391   ld r5,#(back MOD %8000)
             **** ERROR  110
05E4 2105  0000     392   ld r5,#(back MOD %12345678)
             **** ERROR  110
05E8 2105  0000     393   ld r5,#(back MOD %FFFFFFFF)
             **** ERROR  110
05EC 2105  0000     394   ld r5,#(back MOD 'A')
             **** ERROR  110
05F0 2105  0000     395   ld r5,#(back MOD 'AB')
             **** ERROR  110
05F4 2105  0000     396   ld r5,#(back MOD K)
             **** ERROR  110
05F8 2105  0000     397   ld r5,#(back MOD KN)
             **** ERROR  110
05FC 2105  0000     398   ld r5,#(back MOD SIZEOF REC)
             **** ERROR  110
0600 2105  0000     399   ld r5,#(back MOD back)
             **** ERROR  110
0604 2105  0000     400   ld r5,#(back MOD fwd)
             **** ERROR  110
0608 2105  0000     401   ld r5,#(back MOD xdat)
             **** ERROR  110
060C 2105  0000     402   ld r5,#(back MOD other)
             **** ERROR  110
0610 2105  0000     403   ld r5,#(back MOD 33)
             **** ERROR  110
0614 2105  0000     404   ld r5,#(back MOD 16)
             **** ERROR  110
0618 2105  0000     405   ld r5,#(back MOD 32)
             **** ERROR  110
061C 2105  0000     406   ld r5,#(fwd MOD 0)
             **** ERROR  110
0620 2105  0000     407   ld r5,#(fwd MOD 1)
             **** ERROR  110
0624 2105  0000     408   ld r5,#(fwd MOD 5)
             **** ERROR  110
0628 2105  0000     409   ld r5,#(fwd MOD -5)
             **** ERROR  110
062C 2105  0000     410   ld r5,#(fwd MOD %7F)
             **** ERROR  110
0630 2105  0000     411   ld r5,#(fwd MOD %FF)
             **** ERROR  110
0634 2105  0000     412   ld r5,#(fwd MOD %7FFF)
             **** ERROR  110
0638 2105  0000     413   ld r5,#(fwd MOD %FFFF)
             **** ERROR  110
063C 2105  0000     414   ld r5,#(fwd MOD %8000)
             **** ERROR  110
0640 2105  0000     415   ld r5,#(fwd MOD %12345678)
             **** ERROR  110
0644 2105  0000     416   ld r5,#(fwd MOD %FFFFFFFF)
             **** ERROR  110
0648 2105  0000     417   ld r5,#(fwd MOD 'A')
             **** ERROR  110
064C 2105  0000     418   ld r5,#(fwd MOD 'AB')
             **** ERROR  110
0650 2105  0000     419   ld r5,#(fwd MOD K)
             **** ERROR  110
0654 2105  0000     420   ld r5,#(fwd MOD KN)
             **** ERROR  110
0658 2105  0000     421   ld r5,#(fwd MOD SIZEOF REC)
             **** ERROR  110
065C 2105  0000     422   ld r5,#(fwd MOD back)
             **** ERROR  110
0660 2105  0000     423   ld r5,#(fwd MOD fwd)
             **** ERROR  110
0664 2105  0000     424   ld r5,#(fwd MOD xdat)
             **** ERROR  110
0668 2105  0000     425   ld r5,#(fwd MOD other)
             **** ERROR  110
066C 2105  0000     426   ld r5,#(fwd MOD 33)
             **** ERROR  110
0670 2105  0000     427   ld r5,#(fwd MOD 16)
             **** ERROR  110
0674 2105  0000     428   ld r5,#(fwd MOD 32)
             **** ERROR  110
0678 2105  0000     429   ld r5,#(xdat MOD 0)
             **** ERROR  110
067C 2105  0000     430   ld r5,#(xdat MOD 1)
             **** ERROR  110
0680 2105  0000     431   ld r5,#(xdat MOD 5)
             **** ERROR  110
0684 2105  0000     432   ld r5,#(xdat MOD -5)
             **** ERROR  110
0688 2105  0000     433   ld r5,#(xdat MOD %7F)
             **** ERROR  110
068C 2105  0000     434   ld r5,#(xdat MOD %FF)
             **** ERROR  110
0690 2105  0000     435   ld r5,#(xdat MOD %7FFF)
             **** ERROR  110
0694 2105  0000     436   ld r5,#(xdat MOD %FFFF)
             **** ERROR  110
0698 2105  0000     437   ld r5,#(xdat MOD %8000)
             **** ERROR  110
069C 2105  0000     438   ld r5,#(xdat MOD %12345678)
             **** ERROR  110
06A0 2105  0000     439   ld r5,#(xdat MOD %FFFFFFFF)
             **** ERROR  110
06A4 2105  0000     440   ld r5,#(xdat MOD 'A')
             **** ERROR  110
06A8 2105  0000     441   ld r5,#(xdat MOD 'AB')
             **** ERROR  110
06AC 2105  0000     442   ld r5,#(xdat MOD K)
             **** ERROR  110
06B0 2105  0000     443   ld r5,#(xdat MOD KN)
             **** ERROR  110
06B4 2105  0000     444   ld r5,#(xdat MOD SIZEOF REC)
             **** ERROR  110
06B8 2105  0000     445   ld r5,#(xdat MOD back)
             **** ERROR  110
06BC 2105  0000     446   ld r5,#(xdat MOD fwd)
             **** ERROR  110
06C0 2105  0000     447   ld r5,#(xdat MOD xdat)
             **** ERROR  110
06C4 2105  0000     448   ld r5,#(xdat MOD other)
             **** ERROR  110
06C8 2105  0000     449   ld r5,#(xdat MOD 33)
             **** ERROR  110
06CC 2105  0000     450   ld r5,#(xdat MOD 16)
             **** ERROR  110
06D0 2105  0000     451   ld r5,#(xdat MOD 32)
             **** ERROR  110
06D4 2105  0000     452   ld r5,#(other MOD 0)
             **** ERROR  110
06D8 2105  0000     453   ld r5,#(other MOD 1)
             **** ERROR  110
06DC 2105  0000     454   ld r5,#(other MOD 5)
             **** ERROR  110
06E0 2105  0000     455   ld r5,#(other MOD -5)
             **** ERROR  110
06E4 2105  0000     456   ld r5,#(other MOD %7F)
             **** ERROR  110
06E8 2105  0000     457   ld r5,#(other MOD %FF)
             **** ERROR  110
06EC 2105  0000     458   ld r5,#(other MOD %7FFF)
             **** ERROR  110
06F0 2105  0000     459   ld r5,#(other MOD %FFFF)
             **** ERROR  110
06F4 2105  0000     460   ld r5,#(other MOD %8000)
             **** ERROR  110
06F8 2105  0000     461   ld r5,#(other MOD %12345678)
             **** ERROR  110
06FC 2105  0000     462   ld r5,#(other MOD %FFFFFFFF)
             **** ERROR  110
0700 2105  0000     463   ld r5,#(other MOD 'A')
             **** ERROR  110
0704 2105  0000     464   ld r5,#(other MOD 'AB')
             **** ERROR  110
0708 2105  0000     465   ld r5,#(other MOD K)
             **** ERROR  110
070C 2105  0000     466   ld r5,#(other MOD KN)
             **** ERROR  110
0710 2105  0000     467   ld r5,#(other MOD SIZEOF REC)
             **** ERROR  110
0714 2105  0000     468   ld r5,#(other MOD back)
             **** ERROR  110
0718 2105  0000     469   ld r5,#(other MOD fwd)
             **** ERROR  110
071C 2105  0000     470   ld r5,#(other MOD xdat)
             **** ERROR  110
0720 2105  0000     471   ld r5,#(other MOD other)
             **** ERROR  110
0724 2105  0000     472   ld r5,#(other MOD 33)
             **** ERROR  110
0728 2105  0000     473   ld r5,#(other MOD 16)
             **** ERROR  110
072C 2105  0000     474   ld r5,#(other MOD 32)
             **** ERROR  110
0730 2105  0000     475   ld r5,#(33 MOD 0)
0734 2105  0000     476   ld r5,#(33 MOD 1)
0738 2105  0003     477   ld r5,#(33 MOD 5)
073C 2105  0021     478   ld r5,#(33 MOD -5)
0740 2105  0021     479   ld r5,#(33 MOD %7F)
0744 2105  0021     480   ld r5,#(33 MOD %FF)
0748 2105  0021     481   ld r5,#(33 MOD %7FFF)
074C 2105  0021     482   ld r5,#(33 MOD %FFFF)
0750 2105  0021     483   ld r5,#(33 MOD %8000)
0754 2105  0021     484   ld r5,#(33 MOD %12345678)
0758 2105  0021     485   ld r5,#(33 MOD %FFFFFFFF)
075C 2105  0021     486   ld r5,#(33 MOD 'A')
0760 2105  0021     487   ld r5,#(33 MOD 'AB')
0764 2105  0005     488   ld r5,#(33 MOD K)
0768 2105  0021     489   ld r5,#(33 MOD KN)
076C 2105  0001     490   ld r5,#(33 MOD SIZEOF REC)
0770 2105  0000     491   ld r5,#(33 MOD back)
             **** ERROR  110
0774 2105  0000     492   ld r5,#(33 MOD fwd)
             **** ERROR  110
0778 2105  0000     493   ld r5,#(33 MOD xdat)
             **** ERROR  110
077C 2105  0000     494   ld r5,#(33 MOD other)
             **** ERROR  110
0780 2105  0000     495   ld r5,#(33 MOD 33)
0784 2105  0001     496   ld r5,#(33 MOD 16)
0788 2105  0001     497   ld r5,#(33 MOD 32)
078C 2105  0000     498   ld r5,#(16 MOD 0)
0790 2105  0000     499   ld r5,#(16 MOD 1)
0794 2105  0001     500   ld r5,#(16 MOD 5)
0798 2105  0010     501   ld r5,#(16 MOD -5)
079C 2105  0010     502   ld r5,#(16 MOD %7F)
07A0 2105  0010     503   ld r5,#(16 MOD %FF)
07A4 2105  0010     504   ld r5,#(16 MOD %7FFF)
07A8 2105  0010     505   ld r5,#(16 MOD %FFFF)
07AC 2105  0010     506   ld r5,#(16 MOD %8000)
07B0 2105  0010     507   ld r5,#(16 MOD %12345678)
07B4 2105  0010     508   ld r5,#(16 MOD %FFFFFFFF)
07B8 2105  0010     509   ld r5,#(16 MOD 'A')
07BC 2105  0010     510   ld r5,#(16 MOD 'AB')
07C0 2105  0002     511   ld r5,#(16 MOD K)
07C4 2105  0010     512   ld r5,#(16 MOD KN)
07C8 2105  0000     513   ld r5,#(16 MOD SIZEOF REC)
07CC 2105  0000     514   ld r5,#(16 MOD back)
             **** ERROR  110
07D0 2105  0000     515   ld r5,#(16 MOD fwd)
             **** ERROR  110
07D4 2105  0000     516   ld r5,#(16 MOD xdat)
             **** ERROR  110
07D8 2105  0000     517   ld r5,#(16 MOD other)
             **** ERROR  110
07DC 2105  0010     518   ld r5,#(16 MOD 33)
07E0 2105  0000     519   ld r5,#(16 MOD 16)
07E4 2105  0010     520   ld r5,#(16 MOD 32)
07E8 2105  0000     521   ld r5,#(32 MOD 0)
07EC 2105  0000     522   ld r5,#(32 MOD 1)
07F0 2105  0002     523   ld r5,#(32 MOD 5)
07F4 2105  0020     524   ld r5,#(32 MOD -5)
07F8 2105  0020     525   ld r5,#(32 MOD %7F)
07FC 2105  0020     526   ld r5,#(32 MOD %FF)
0800 2105  0020     527   ld r5,#(32 MOD %7FFF)
0804 2105  0020     528   ld r5,#(32 MOD %FFFF)
0808 2105  0020     529   ld r5,#(32 MOD %8000)
080C 2105  0020     530   ld r5,#(32 MOD %12345678)
0810 2105  0020     531   ld r5,#(32 MOD %FFFFFFFF)
0814 2105  0020     532   ld r5,#(32 MOD 'A')
0818 2105  0020     533   ld r5,#(32 MOD 'AB')
081C 2105  0004     534   ld r5,#(32 MOD K)
0820 2105  0020     535   ld r5,#(32 MOD KN)
0824 2105  0000     536   ld r5,#(32 MOD SIZEOF REC)
0828 2105  0000     537   ld r5,#(32 MOD back)
             **** ERROR  110
082C 2105  0000     538   ld r5,#(32 MOD fwd)
             **** ERROR  110
0830 2105  0000     539   ld r5,#(32 MOD xdat)
             **** ERROR  110
0834 2105  0000     540   ld r5,#(32 MOD other)
             **** ERROR  110
0838 2105  0020     541   ld r5,#(32 MOD 33)
083C 2105  0000     542   ld r5,#(32 MOD 16)
0840 2105  0000     543   ld r5,#(32 MOD 32)
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

 168 errors
Assembly complete
