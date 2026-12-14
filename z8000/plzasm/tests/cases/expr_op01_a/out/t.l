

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
0000 6105  0000      15   ld r5,0 - 0
0004 6105  FFFF      16   ld r5,0 - 1
0008 6105  FFFB      17   ld r5,0 - 5
000C 6105  0005      18   ld r5,0 - -5
0010 6105  FF81      19   ld r5,0 - %7F
0014 6105  FF01      20   ld r5,0 - %FF
0018 6105  8001      21   ld r5,0 - %7FFF
001C 6105  0001      22   ld r5,0 - %FFFF
0020 6105  8000      23   ld r5,0 - %8000
0024 6105  A988      24   ld r5,0 - %12345678
0028 6105  0001      25   ld r5,0 - %FFFFFFFF
002C 6105  FFBF      26   ld r5,0 - 'A'
0030 6105  BEBE      27   ld r5,0 - 'AB'
0034 6105  FFF9      28   ld r5,0 - K
0038 6105  0003      29   ld r5,0 - KN
003C 6105  FFF8      30   ld r5,0 - SIZEOF REC
0040 6105  0000      31   ld r5,0 - back
             **** ERROR  110
0044 6105  0000      32   ld r5,0 - fwd
             **** ERROR  110
0048 6105  0000      33   ld r5,0 - xdat
             **** ERROR  110
004C 6105  0000      34   ld r5,0 - other
             **** ERROR  110
0050 6105  FFDF      35   ld r5,0 - 33
0054 6105  FFF0      36   ld r5,0 - 16
0058 6105  FFE0      37   ld r5,0 - 32
005C 6105  0001      38   ld r5,1 - 0
0060 6105  0000      39   ld r5,1 - 1
0064 6105  FFFC      40   ld r5,1 - 5
0068 6105  0006      41   ld r5,1 - -5
006C 6105  FF82      42   ld r5,1 - %7F
0070 6105  FF02      43   ld r5,1 - %FF
0074 6105  8002      44   ld r5,1 - %7FFF
0078 6105  0002      45   ld r5,1 - %FFFF
007C 6105  8001      46   ld r5,1 - %8000
0080 6105  A989      47   ld r5,1 - %12345678
0084 6105  0002      48   ld r5,1 - %FFFFFFFF
0088 6105  FFC0      49   ld r5,1 - 'A'
008C 6105  BEBF      50   ld r5,1 - 'AB'
0090 6105  FFFA      51   ld r5,1 - K
0094 6105  0004      52   ld r5,1 - KN
0098 6105  FFF9      53   ld r5,1 - SIZEOF REC
009C 6105  0000      54   ld r5,1 - back
             **** ERROR  110
00A0 6105  0000      55   ld r5,1 - fwd
             **** ERROR  110
00A4 6105  0000      56   ld r5,1 - xdat
             **** ERROR  110
00A8 6105  0000      57   ld r5,1 - other
             **** ERROR  110
00AC 6105  FFE0      58   ld r5,1 - 33
00B0 6105  FFF1      59   ld r5,1 - 16
00B4 6105  FFE1      60   ld r5,1 - 32
00B8 6105  0005      61   ld r5,5 - 0
00BC 6105  0004      62   ld r5,5 - 1
00C0 6105  0000      63   ld r5,5 - 5
00C4 6105  000A      64   ld r5,5 - -5
00C8 6105  FF86      65   ld r5,5 - %7F
00CC 6105  FF06      66   ld r5,5 - %FF
00D0 6105  8006      67   ld r5,5 - %7FFF
00D4 6105  0006      68   ld r5,5 - %FFFF
00D8 6105  8005      69   ld r5,5 - %8000
00DC 6105  A98D      70   ld r5,5 - %12345678
00E0 6105  0006      71   ld r5,5 - %FFFFFFFF
00E4 6105  FFC4      72   ld r5,5 - 'A'
00E8 6105  BEC3      73   ld r5,5 - 'AB'
00EC 6105  FFFE      74   ld r5,5 - K
00F0 6105  0008      75   ld r5,5 - KN
00F4 6105  FFFD      76   ld r5,5 - SIZEOF REC
00F8 6105  0000      77   ld r5,5 - back
             **** ERROR  110
00FC 6105  0000      78   ld r5,5 - fwd
             **** ERROR  110
0100 6105  0000      79   ld r5,5 - xdat
             **** ERROR  110
0104 6105  0000      80   ld r5,5 - other
             **** ERROR  110
0108 6105  FFE4      81   ld r5,5 - 33
010C 6105  FFF5      82   ld r5,5 - 16
0110 6105  FFE5      83   ld r5,5 - 32
0114 6105  FFFB      84   ld r5,-5 - 0
0118 6105  FFFA      85   ld r5,-5 - 1
011C 6105  FFF6      86   ld r5,-5 - 5
0120 6105  0000      87   ld r5,-5 - -5
0124 6105  FF7C      88   ld r5,-5 - %7F
0128 6105  FEFC      89   ld r5,-5 - %FF
012C 6105  7FFC      90   ld r5,-5 - %7FFF
0130 6105  FFFC      91   ld r5,-5 - %FFFF
0134 6105  7FFB      92   ld r5,-5 - %8000
0138 6105  A983      93   ld r5,-5 - %12345678
013C 6105  FFFC      94   ld r5,-5 - %FFFFFFFF
0140 6105  FFBA      95   ld r5,-5 - 'A'
0144 6105  BEB9      96   ld r5,-5 - 'AB'
0148 6105  FFF4      97   ld r5,-5 - K
014C 6105  FFFE      98   ld r5,-5 - KN
0150 6105  FFF3      99   ld r5,-5 - SIZEOF REC
0154 6105  0000     100   ld r5,-5 - back
             **** ERROR  110
0158 6105  0000     101   ld r5,-5 - fwd
             **** ERROR  110
015C 6105  0000     102   ld r5,-5 - xdat
             **** ERROR  110
0160 6105  0000     103   ld r5,-5 - other
             **** ERROR  110
0164 6105  FFDA     104   ld r5,-5 - 33
0168 6105  FFEB     105   ld r5,-5 - 16
016C 6105  FFDB     106   ld r5,-5 - 32
0170 6105  007F     107   ld r5,%7F - 0
0174 6105  007E     108   ld r5,%7F - 1
0178 6105  007A     109   ld r5,%7F - 5
017C 6105  0084     110   ld r5,%7F - -5
0180 6105  0000     111   ld r5,%7F - %7F
0184 6105  FF80     112   ld r5,%7F - %FF
0188 6105  8080     113   ld r5,%7F - %7FFF
018C 6105  0080     114   ld r5,%7F - %FFFF
0190 6105  807F     115   ld r5,%7F - %8000
0194 6105  AA07     116   ld r5,%7F - %12345678
0198 6105  0080     117   ld r5,%7F - %FFFFFFFF
019C 6105  003E     118   ld r5,%7F - 'A'
01A0 6105  BF3D     119   ld r5,%7F - 'AB'
01A4 6105  0078     120   ld r5,%7F - K
01A8 6105  0082     121   ld r5,%7F - KN
01AC 6105  0077     122   ld r5,%7F - SIZEOF REC
01B0 6105  0000     123   ld r5,%7F - back
             **** ERROR  110
01B4 6105  0000     124   ld r5,%7F - fwd
             **** ERROR  110
01B8 6105  0000     125   ld r5,%7F - xdat
             **** ERROR  110
01BC 6105  0000     126   ld r5,%7F - other
             **** ERROR  110
01C0 6105  005E     127   ld r5,%7F - 33
01C4 6105  006F     128   ld r5,%7F - 16
01C8 6105  005F     129   ld r5,%7F - 32
01CC 6105  00FF     130   ld r5,%FF - 0
01D0 6105  00FE     131   ld r5,%FF - 1
01D4 6105  00FA     132   ld r5,%FF - 5
01D8 6105  0104     133   ld r5,%FF - -5
01DC 6105  0080     134   ld r5,%FF - %7F
01E0 6105  0000     135   ld r5,%FF - %FF
01E4 6105  8100     136   ld r5,%FF - %7FFF
01E8 6105  0100     137   ld r5,%FF - %FFFF
01EC 6105  80FF     138   ld r5,%FF - %8000
01F0 6105  AA87     139   ld r5,%FF - %12345678
01F4 6105  0100     140   ld r5,%FF - %FFFFFFFF
01F8 6105  00BE     141   ld r5,%FF - 'A'
01FC 6105  BFBD     142   ld r5,%FF - 'AB'
0200 6105  00F8     143   ld r5,%FF - K
0204 6105  0102     144   ld r5,%FF - KN
0208 6105  00F7     145   ld r5,%FF - SIZEOF REC
020C 6105  0000     146   ld r5,%FF - back
             **** ERROR  110
0210 6105  0000     147   ld r5,%FF - fwd
             **** ERROR  110
0214 6105  0000     148   ld r5,%FF - xdat
             **** ERROR  110
0218 6105  0000     149   ld r5,%FF - other
             **** ERROR  110
021C 6105  00DE     150   ld r5,%FF - 33
0220 6105  00EF     151   ld r5,%FF - 16
0224 6105  00DF     152   ld r5,%FF - 32
0228 6105  7FFF     153   ld r5,%7FFF - 0
022C 6105  7FFE     154   ld r5,%7FFF - 1
0230 6105  7FFA     155   ld r5,%7FFF - 5
0234 6105  8004     156   ld r5,%7FFF - -5
0238 6105  7F80     157   ld r5,%7FFF - %7F
023C 6105  7F00     158   ld r5,%7FFF - %FF
0240 6105  0000     159   ld r5,%7FFF - %7FFF
0244 6105  8000     160   ld r5,%7FFF - %FFFF
0248 6105  FFFF     161   ld r5,%7FFF - %8000
024C 6105  2987     162   ld r5,%7FFF - %12345678
0250 6105  8000     163   ld r5,%7FFF - %FFFFFFFF
0254 6105  7FBE     164   ld r5,%7FFF - 'A'
0258 6105  3EBD     165   ld r5,%7FFF - 'AB'
025C 6105  7FF8     166   ld r5,%7FFF - K
0260 6105  8002     167   ld r5,%7FFF - KN
0264 6105  7FF7     168   ld r5,%7FFF - SIZEOF REC
0268 6105  0000     169   ld r5,%7FFF - back
             **** ERROR  110
026C 6105  0000     170   ld r5,%7FFF - fwd
             **** ERROR  110
0270 6105  0000     171   ld r5,%7FFF - xdat
             **** ERROR  110
0274 6105  0000     172   ld r5,%7FFF - other
             **** ERROR  110
0278 6105  7FDE     173   ld r5,%7FFF - 33
027C 6105  7FEF     174   ld r5,%7FFF - 16
0280 6105  7FDF     175   ld r5,%7FFF - 32
0284 6105  FFFF     176   ld r5,%FFFF - 0
0288 6105  FFFE     177   ld r5,%FFFF - 1
028C 6105  FFFA     178   ld r5,%FFFF - 5
0290 6105  0004     179   ld r5,%FFFF - -5
0294 6105  FF80     180   ld r5,%FFFF - %7F
0298 6105  FF00     181   ld r5,%FFFF - %FF
029C 6105  8000     182   ld r5,%FFFF - %7FFF
02A0 6105  0000     183   ld r5,%FFFF - %FFFF
02A4 6105  7FFF     184   ld r5,%FFFF - %8000
02A8 6105  A987     185   ld r5,%FFFF - %12345678
02AC 6105  0000     186   ld r5,%FFFF - %FFFFFFFF
02B0 6105  FFBE     187   ld r5,%FFFF - 'A'
02B4 6105  BEBD     188   ld r5,%FFFF - 'AB'
02B8 6105  FFF8     189   ld r5,%FFFF - K
02BC 6105  0002     190   ld r5,%FFFF - KN
02C0 6105  FFF7     191   ld r5,%FFFF - SIZEOF REC
02C4 6105  0000     192   ld r5,%FFFF - back
             **** ERROR  110
02C8 6105  0000     193   ld r5,%FFFF - fwd
             **** ERROR  110
02CC 6105  0000     194   ld r5,%FFFF - xdat
             **** ERROR  110
02D0 6105  0000     195   ld r5,%FFFF - other
             **** ERROR  110
02D4 6105  FFDE     196   ld r5,%FFFF - 33
02D8 6105  FFEF     197   ld r5,%FFFF - 16
02DC 6105  FFDF     198   ld r5,%FFFF - 32
02E0 6105  8000     199   ld r5,%8000 - 0
02E4 6105  7FFF     200   ld r5,%8000 - 1
02E8 6105  7FFB     201   ld r5,%8000 - 5
02EC 6105  8005     202   ld r5,%8000 - -5
02F0 6105  7F81     203   ld r5,%8000 - %7F
02F4 6105  7F01     204   ld r5,%8000 - %FF
02F8 6105  0001     205   ld r5,%8000 - %7FFF
02FC 6105  8001     206   ld r5,%8000 - %FFFF
0300 6105  0000     207   ld r5,%8000 - %8000
0304 6105  2988     208   ld r5,%8000 - %12345678
0308 6105  8001     209   ld r5,%8000 - %FFFFFFFF
030C 6105  7FBF     210   ld r5,%8000 - 'A'
0310 6105  3EBE     211   ld r5,%8000 - 'AB'
0314 6105  7FF9     212   ld r5,%8000 - K
0318 6105  8003     213   ld r5,%8000 - KN
031C 6105  7FF8     214   ld r5,%8000 - SIZEOF REC
0320 6105  0000     215   ld r5,%8000 - back
             **** ERROR  110
0324 6105  0000     216   ld r5,%8000 - fwd
             **** ERROR  110
0328 6105  0000     217   ld r5,%8000 - xdat
             **** ERROR  110
032C 6105  0000     218   ld r5,%8000 - other
             **** ERROR  110
0330 6105  7FDF     219   ld r5,%8000 - 33
0334 6105  7FF0     220   ld r5,%8000 - 16
0338 6105  7FE0     221   ld r5,%8000 - 32
033C 6105  5678     222   ld r5,%12345678 - 0
0340 6105  5677     223   ld r5,%12345678 - 1
0344 6105  5673     224   ld r5,%12345678 - 5
0348 6105  567D     225   ld r5,%12345678 - -5
034C 6105  55F9     226   ld r5,%12345678 - %7F
0350 6105  5579     227   ld r5,%12345678 - %FF
0354 6105  D679     228   ld r5,%12345678 - %7FFF
0358 6105  5679     229   ld r5,%12345678 - %FFFF
035C 6105  D678     230   ld r5,%12345678 - %8000
0360 6105  0000     231   ld r5,%12345678 - %12345678
0364 6105  5679     232   ld r5,%12345678 - %FFFFFFFF
0368 6105  5637     233   ld r5,%12345678 - 'A'
036C 6105  1536     234   ld r5,%12345678 - 'AB'
0370 6105  5671     235   ld r5,%12345678 - K
0374 6105  567B     236   ld r5,%12345678 - KN
0378 6105  5670     237   ld r5,%12345678 - SIZEOF REC
037C 6105  0000     238   ld r5,%12345678 - back
             **** ERROR  110
0380 6105  0000     239   ld r5,%12345678 - fwd
             **** ERROR  110
0384 6105  0000     240   ld r5,%12345678 - xdat
             **** ERROR  110
0388 6105  0000     241   ld r5,%12345678 - other
             **** ERROR  110
038C 6105  5657     242   ld r5,%12345678 - 33
0390 6105  5668     243   ld r5,%12345678 - 16
0394 6105  5658     244   ld r5,%12345678 - 32
0398 6105  FFFF     245   ld r5,%FFFFFFFF - 0
039C 6105  FFFE     246   ld r5,%FFFFFFFF - 1
03A0 6105  FFFA     247   ld r5,%FFFFFFFF - 5
03A4 6105  0004     248   ld r5,%FFFFFFFF - -5
03A8 6105  FF80     249   ld r5,%FFFFFFFF - %7F
03AC 6105  FF00     250   ld r5,%FFFFFFFF - %FF
03B0 6105  8000     251   ld r5,%FFFFFFFF - %7FFF
03B4 6105  0000     252   ld r5,%FFFFFFFF - %FFFF
03B8 6105  7FFF     253   ld r5,%FFFFFFFF - %8000
03BC 6105  A987     254   ld r5,%FFFFFFFF - %12345678
03C0 6105  0000     255   ld r5,%FFFFFFFF - %FFFFFFFF
03C4 6105  FFBE     256   ld r5,%FFFFFFFF - 'A'
03C8 6105  BEBD     257   ld r5,%FFFFFFFF - 'AB'
03CC 6105  FFF8     258   ld r5,%FFFFFFFF - K
03D0 6105  0002     259   ld r5,%FFFFFFFF - KN
03D4 6105  FFF7     260   ld r5,%FFFFFFFF - SIZEOF REC
03D8 6105  0000     261   ld r5,%FFFFFFFF - back
             **** ERROR  110
03DC 6105  0000     262   ld r5,%FFFFFFFF - fwd
             **** ERROR  110
03E0 6105  0000     263   ld r5,%FFFFFFFF - xdat
             **** ERROR  110
03E4 6105  0000     264   ld r5,%FFFFFFFF - other
             **** ERROR  110
03E8 6105  FFDE     265   ld r5,%FFFFFFFF - 33
03EC 6105  FFEF     266   ld r5,%FFFFFFFF - 16
03F0 6105  FFDF     267   ld r5,%FFFFFFFF - 32
03F4 6105  0041     268   ld r5,'A' - 0
03F8 6105  0040     269   ld r5,'A' - 1
03FC 6105  003C     270   ld r5,'A' - 5
0400 6105  0046     271   ld r5,'A' - -5
0404 6105  FFC2     272   ld r5,'A' - %7F
0408 6105  FF42     273   ld r5,'A' - %FF
040C 6105  8042     274   ld r5,'A' - %7FFF
0410 6105  0042     275   ld r5,'A' - %FFFF
0414 6105  8041     276   ld r5,'A' - %8000
0418 6105  A9C9     277   ld r5,'A' - %12345678
041C 6105  0042     278   ld r5,'A' - %FFFFFFFF
0420 6105  0000     279   ld r5,'A' - 'A'
0424 6105  BEFF     280   ld r5,'A' - 'AB'
0428 6105  003A     281   ld r5,'A' - K
042C 6105  0044     282   ld r5,'A' - KN
0430 6105  0039     283   ld r5,'A' - SIZEOF REC
0434 6105  0000     284   ld r5,'A' - back
             **** ERROR  110
0438 6105  0000     285   ld r5,'A' - fwd
             **** ERROR  110
043C 6105  0000     286   ld r5,'A' - xdat
             **** ERROR  110
0440 6105  0000     287   ld r5,'A' - other
             **** ERROR  110
0444 6105  0020     288   ld r5,'A' - 33
0448 6105  0031     289   ld r5,'A' - 16
044C 6105  0021     290   ld r5,'A' - 32
0450 6105  4142     291   ld r5,'AB' - 0
0454 6105  4141     292   ld r5,'AB' - 1
0458 6105  413D     293   ld r5,'AB' - 5
045C 6105  4147     294   ld r5,'AB' - -5
0460 6105  40C3     295   ld r5,'AB' - %7F
0464 6105  4043     296   ld r5,'AB' - %FF
0468 6105  C143     297   ld r5,'AB' - %7FFF
046C 6105  4143     298   ld r5,'AB' - %FFFF
0470 6105  C142     299   ld r5,'AB' - %8000
0474 6105  EACA     300   ld r5,'AB' - %12345678
0478 6105  4143     301   ld r5,'AB' - %FFFFFFFF
047C 6105  4101     302   ld r5,'AB' - 'A'
0480 6105  0000     303   ld r5,'AB' - 'AB'
0484 6105  413B     304   ld r5,'AB' - K
0488 6105  4145     305   ld r5,'AB' - KN
048C 6105  413A     306   ld r5,'AB' - SIZEOF REC
0490 6105  0000     307   ld r5,'AB' - back
             **** ERROR  110
0494 6105  0000     308   ld r5,'AB' - fwd
             **** ERROR  110
0498 6105  0000     309   ld r5,'AB' - xdat
             **** ERROR  110
049C 6105  0000     310   ld r5,'AB' - other
             **** ERROR  110
04A0 6105  4121     311   ld r5,'AB' - 33
04A4 6105  4132     312   ld r5,'AB' - 16
04A8 6105  4122     313   ld r5,'AB' - 32
04AC 6105  0007     314   ld r5,K - 0
04B0 6105  0006     315   ld r5,K - 1
04B4 6105  0002     316   ld r5,K - 5
04B8 6105  000C     317   ld r5,K - -5
04BC 6105  FF88     318   ld r5,K - %7F
04C0 6105  FF08     319   ld r5,K - %FF
04C4 6105  8008     320   ld r5,K - %7FFF
04C8 6105  0008     321   ld r5,K - %FFFF
04CC 6105  8007     322   ld r5,K - %8000
04D0 6105  A98F     323   ld r5,K - %12345678
04D4 6105  0008     324   ld r5,K - %FFFFFFFF
04D8 6105  FFC6     325   ld r5,K - 'A'
04DC 6105  BEC5     326   ld r5,K - 'AB'
04E0 6105  0000     327   ld r5,K - K
04E4 6105  000A     328   ld r5,K - KN
04E8 6105  FFFF     329   ld r5,K - SIZEOF REC
04EC 6105  0000     330   ld r5,K - back
             **** ERROR  110
04F0 6105  0000     331   ld r5,K - fwd
             **** ERROR  110
04F4 6105  0000     332   ld r5,K - xdat
             **** ERROR  110
04F8 6105  0000     333   ld r5,K - other
             **** ERROR  110
04FC 6105  FFE6     334   ld r5,K - 33
0500 6105  FFF7     335   ld r5,K - 16
0504 6105  FFE7     336   ld r5,K - 32
0508 6105  FFFD     337   ld r5,KN - 0
050C 6105  FFFC     338   ld r5,KN - 1
0510 6105  FFF8     339   ld r5,KN - 5
0514 6105  0002     340   ld r5,KN - -5
0518 6105  FF7E     341   ld r5,KN - %7F
051C 6105  FEFE     342   ld r5,KN - %FF
0520 6105  7FFE     343   ld r5,KN - %7FFF
0524 6105  FFFE     344   ld r5,KN - %FFFF
0528 6105  7FFD     345   ld r5,KN - %8000
052C 6105  A985     346   ld r5,KN - %12345678
0530 6105  FFFE     347   ld r5,KN - %FFFFFFFF
0534 6105  FFBC     348   ld r5,KN - 'A'
0538 6105  BEBB     349   ld r5,KN - 'AB'
053C 6105  FFF6     350   ld r5,KN - K
0540 6105  0000     351   ld r5,KN - KN
0544 6105  FFF5     352   ld r5,KN - SIZEOF REC
0548 6105  0000     353   ld r5,KN - back
             **** ERROR  110
054C 6105  0000     354   ld r5,KN - fwd
             **** ERROR  110
0550 6105  0000     355   ld r5,KN - xdat
             **** ERROR  110
0554 6105  0000     356   ld r5,KN - other
             **** ERROR  110
0558 6105  FFDC     357   ld r5,KN - 33
055C 6105  FFED     358   ld r5,KN - 16
0560 6105  FFDD     359   ld r5,KN - 32
0564 6105  0008     360   ld r5,SIZEOF REC - 0
0568 6105  0007     361   ld r5,SIZEOF REC - 1
056C 6105  0003     362   ld r5,SIZEOF REC - 5
0570 6105  000D     363   ld r5,SIZEOF REC - -5
0574 6105  FF89     364   ld r5,SIZEOF REC - %7F
0578 6105  FF09     365   ld r5,SIZEOF REC - %FF
057C 6105  8009     366   ld r5,SIZEOF REC - %7FFF
0580 6105  0009     367   ld r5,SIZEOF REC - %FFFF
0584 6105  8008     368   ld r5,SIZEOF REC - %8000
0588 6105  A990     369   ld r5,SIZEOF REC - %12345678
058C 6105  0009     370   ld r5,SIZEOF REC - %FFFFFFFF
0590 6105  FFC7     371   ld r5,SIZEOF REC - 'A'
0594 6105  BEC6     372   ld r5,SIZEOF REC - 'AB'
0598 6105  0001     373   ld r5,SIZEOF REC - K
059C 6105  000B     374   ld r5,SIZEOF REC - KN
05A0 6105  0000     375   ld r5,SIZEOF REC - SIZEOF REC
05A4 6105  0000     376   ld r5,SIZEOF REC - back
             **** ERROR  110
05A8 6105  0000     377   ld r5,SIZEOF REC - fwd
             **** ERROR  110
05AC 6105  0000     378   ld r5,SIZEOF REC - xdat
             **** ERROR  110
05B0 6105  0000     379   ld r5,SIZEOF REC - other
             **** ERROR  110
05B4 6105  FFE7     380   ld r5,SIZEOF REC - 33
05B8 6105  FFF8     381   ld r5,SIZEOF REC - 16
05BC 6105  FFE8     382   ld r5,SIZEOF REC - 32
05C0 6105  0000'    383   ld r5,back - 0
05C4 6105  FFFF'    384   ld r5,back - 1
05C8 6105  FFFB'    385   ld r5,back - 5
05CC 6105  0005'    386   ld r5,back - -5
05D0 6105  FF81'    387   ld r5,back - %7F
05D4 6105  FF01'    388   ld r5,back - %FF
05D8 6105  8001'    389   ld r5,back - %7FFF
05DC 6105  0001'    390   ld r5,back - %FFFF
05E0 6105  8000'    391   ld r5,back - %8000
05E4 6105  A988'    392   ld r5,back - %12345678
05E8 6105  0001'    393   ld r5,back - %FFFFFFFF
05EC 6105  FFBF'    394   ld r5,back - 'A'
05F0 6105  BEBE'    395   ld r5,back - 'AB'
05F4 6105  FFF9'    396   ld r5,back - K
05F8 6105  0003'    397   ld r5,back - KN
05FC 6105  FFF8'    398   ld r5,back - SIZEOF REC
0600 6105  0000     399   ld r5,back - back
0604 6105  F7BC     400   ld r5,back - fwd
0608 6105  0000'    401   ld r5,back - xdat
060C 6105  0000     402   ld r5,back - other
0610 6105  FFDF'    403   ld r5,back - 33
0614 6105  FFF0'    404   ld r5,back - 16
0618 6105  FFE0'    405   ld r5,back - 32
061C 6105  0844'    406   ld r5,fwd - 0
0620 6105  0843'    407   ld r5,fwd - 1
0624 6105  083F'    408   ld r5,fwd - 5
0628 6105  0849'    409   ld r5,fwd - -5
062C 6105  07C5'    410   ld r5,fwd - %7F
0630 6105  0745'    411   ld r5,fwd - %FF
0634 6105  8845'    412   ld r5,fwd - %7FFF
0638 6105  0845'    413   ld r5,fwd - %FFFF
063C 6105  8844'    414   ld r5,fwd - %8000
0640 6105  B1CC'    415   ld r5,fwd - %12345678
0644 6105  0845'    416   ld r5,fwd - %FFFFFFFF
0648 6105  0803'    417   ld r5,fwd - 'A'
064C 6105  C702'    418   ld r5,fwd - 'AB'
0650 6105  083D'    419   ld r5,fwd - K
0654 6105  0847'    420   ld r5,fwd - KN
0658 6105  083C'    421   ld r5,fwd - SIZEOF REC
065C 6105  0844     422   ld r5,fwd - back
0660 6105  0000     423   ld r5,fwd - fwd
0664 6105  0844'    424   ld r5,fwd - xdat
0668 6105  0844     425   ld r5,fwd - other
066C 6105  0823'    426   ld r5,fwd - 33
0670 6105  0834'    427   ld r5,fwd - 16
0674 6105  0824'    428   ld r5,fwd - 32
0678 6105  0000*    429   ld r5,xdat - 0
067C 6105  FFFF*    430   ld r5,xdat - 1
0680 6105  FFFB*    431   ld r5,xdat - 5
0684 6105  0005*    432   ld r5,xdat - -5
0688 6105  FF81*    433   ld r5,xdat - %7F
068C 6105  FF01*    434   ld r5,xdat - %FF
0690 6105  8001*    435   ld r5,xdat - %7FFF
0694 6105  0001*    436   ld r5,xdat - %FFFF
0698 6105  8000*    437   ld r5,xdat - %8000
069C 6105  A988*    438   ld r5,xdat - %12345678
06A0 6105  0001*    439   ld r5,xdat - %FFFFFFFF
06A4 6105  FFBF*    440   ld r5,xdat - 'A'
06A8 6105  BEBE*    441   ld r5,xdat - 'AB'
06AC 6105  FFF9*    442   ld r5,xdat - K
06B0 6105  0003*    443   ld r5,xdat - KN
06B4 6105  FFF8*    444   ld r5,xdat - SIZEOF REC
06B8 6105  0000     445   ld r5,xdat - back
             **** ERROR  110
06BC 6105  0000     446   ld r5,xdat - fwd
             **** ERROR  110
06C0 6105  0000     447   ld r5,xdat - xdat
             **** ERROR  110
06C4 6105  0000     448   ld r5,xdat - other
             **** ERROR  110
06C8 6105  FFDF*    449   ld r5,xdat - 33
06CC 6105  FFF0*    450   ld r5,xdat - 16
06D0 6105  FFE0*    451   ld r5,xdat - 32
06D4 6105  0000'    452   ld r5,other - 0
06D8 6105  FFFF'    453   ld r5,other - 1
06DC 6105  FFFB'    454   ld r5,other - 5
06E0 6105  0005'    455   ld r5,other - -5
06E4 6105  FF81'    456   ld r5,other - %7F
06E8 6105  FF01'    457   ld r5,other - %FF
06EC 6105  8001'    458   ld r5,other - %7FFF
06F0 6105  0001'    459   ld r5,other - %FFFF
06F4 6105  8000'    460   ld r5,other - %8000
06F8 6105  A988'    461   ld r5,other - %12345678
06FC 6105  0001'    462   ld r5,other - %FFFFFFFF
0700 6105  FFBF'    463   ld r5,other - 'A'
0704 6105  BEBE'    464   ld r5,other - 'AB'
0708 6105  FFF9'    465   ld r5,other - K
070C 6105  0003'    466   ld r5,other - KN
0710 6105  FFF8'    467   ld r5,other - SIZEOF REC
0714 6105  0000     468   ld r5,other - back
0718 6105  F7BC     469   ld r5,other - fwd
071C 6105  0000'    470   ld r5,other - xdat
0720 6105  0000     471   ld r5,other - other
0724 6105  FFDF'    472   ld r5,other - 33
0728 6105  FFF0'    473   ld r5,other - 16
072C 6105  FFE0'    474   ld r5,other - 32
0730 6105  0021     475   ld r5,33 - 0
0734 6105  0020     476   ld r5,33 - 1
0738 6105  001C     477   ld r5,33 - 5
073C 6105  0026     478   ld r5,33 - -5
0740 6105  FFA2     479   ld r5,33 - %7F
0744 6105  FF22     480   ld r5,33 - %FF
0748 6105  8022     481   ld r5,33 - %7FFF
074C 6105  0022     482   ld r5,33 - %FFFF
0750 6105  8021     483   ld r5,33 - %8000
0754 6105  A9A9     484   ld r5,33 - %12345678
0758 6105  0022     485   ld r5,33 - %FFFFFFFF
075C 6105  FFE0     486   ld r5,33 - 'A'
0760 6105  BEDF     487   ld r5,33 - 'AB'
0764 6105  001A     488   ld r5,33 - K
0768 6105  0024     489   ld r5,33 - KN
076C 6105  0019     490   ld r5,33 - SIZEOF REC
0770 6105  0000     491   ld r5,33 - back
             **** ERROR  110
0774 6105  0000     492   ld r5,33 - fwd
             **** ERROR  110
0778 6105  0000     493   ld r5,33 - xdat
             **** ERROR  110
077C 6105  0000     494   ld r5,33 - other
             **** ERROR  110
0780 6105  0000     495   ld r5,33 - 33
0784 6105  0011     496   ld r5,33 - 16
0788 6105  0001     497   ld r5,33 - 32
078C 6105  0010     498   ld r5,16 - 0
0790 6105  000F     499   ld r5,16 - 1
0794 6105  000B     500   ld r5,16 - 5
0798 6105  0015     501   ld r5,16 - -5
079C 6105  FF91     502   ld r5,16 - %7F
07A0 6105  FF11     503   ld r5,16 - %FF
07A4 6105  8011     504   ld r5,16 - %7FFF
07A8 6105  0011     505   ld r5,16 - %FFFF
07AC 6105  8010     506   ld r5,16 - %8000
07B0 6105  A998     507   ld r5,16 - %12345678
07B4 6105  0011     508   ld r5,16 - %FFFFFFFF
07B8 6105  FFCF     509   ld r5,16 - 'A'
07BC 6105  BECE     510   ld r5,16 - 'AB'
07C0 6105  0009     511   ld r5,16 - K
07C4 6105  0013     512   ld r5,16 - KN
07C8 6105  0008     513   ld r5,16 - SIZEOF REC
07CC 6105  0000     514   ld r5,16 - back
             **** ERROR  110
07D0 6105  0000     515   ld r5,16 - fwd
             **** ERROR  110
07D4 6105  0000     516   ld r5,16 - xdat
             **** ERROR  110
07D8 6105  0000     517   ld r5,16 - other
             **** ERROR  110
07DC 6105  FFEF     518   ld r5,16 - 33
07E0 6105  0000     519   ld r5,16 - 16
07E4 6105  FFF0     520   ld r5,16 - 32
07E8 6105  0020     521   ld r5,32 - 0
07EC 6105  001F     522   ld r5,32 - 1
07F0 6105  001B     523   ld r5,32 - 5
07F4 6105  0025     524   ld r5,32 - -5
07F8 6105  FFA1     525   ld r5,32 - %7F
07FC 6105  FF21     526   ld r5,32 - %FF
0800 6105  8021     527   ld r5,32 - %7FFF
0804 6105  0021     528   ld r5,32 - %FFFF
0808 6105  8020     529   ld r5,32 - %8000
080C 6105  A9A8     530   ld r5,32 - %12345678
0810 6105  0021     531   ld r5,32 - %FFFFFFFF
0814 6105  FFDF     532   ld r5,32 - 'A'
0818 6105  BEDE     533   ld r5,32 - 'AB'
081C 6105  0019     534   ld r5,32 - K
0820 6105  0023     535   ld r5,32 - KN
0824 6105  0018     536   ld r5,32 - SIZEOF REC
0828 6105  0000     537   ld r5,32 - back
             **** ERROR  110
082C 6105  0000     538   ld r5,32 - fwd
             **** ERROR  110
0830 6105  0000     539   ld r5,32 - xdat
             **** ERROR  110
0834 6105  0000     540   ld r5,32 - other
             **** ERROR  110
0838 6105  FFFF     541   ld r5,32 - 33
083C 6105  0010     542   ld r5,32 - 16
0840 6105  0000     543   ld r5,32 - 32
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

  80 errors
Assembly complete
