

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
0000 6105  0000      15   ld r5,0 LXOR 0
0004 6105  0001      16   ld r5,0 LXOR 1
0008 6105  0005      17   ld r5,0 LXOR 5
000C 6105  FFFB      18   ld r5,0 LXOR -5
0010 6105  007F      19   ld r5,0 LXOR %7F
0014 6105  00FF      20   ld r5,0 LXOR %FF
0018 6105  7FFF      21   ld r5,0 LXOR %7FFF
001C 6105  FFFF      22   ld r5,0 LXOR %FFFF
0020 6105  8000      23   ld r5,0 LXOR %8000
0024 6105  5678      24   ld r5,0 LXOR %12345678
0028 6105  FFFF      25   ld r5,0 LXOR %FFFFFFFF
002C 6105  0041      26   ld r5,0 LXOR 'A'
0030 6105  4142      27   ld r5,0 LXOR 'AB'
0034 6105  0007      28   ld r5,0 LXOR K
0038 6105  FFFD      29   ld r5,0 LXOR KN
003C 6105  0008      30   ld r5,0 LXOR SIZEOF REC
0040 6105  0000      31   ld r5,0 LXOR back
             **** ERROR  110
0044 6105  0000      32   ld r5,0 LXOR fwd
             **** ERROR  110
0048 6105  0000      33   ld r5,0 LXOR xdat
             **** ERROR  110
004C 6105  0000      34   ld r5,0 LXOR other
             **** ERROR  110
0050 6105  0021      35   ld r5,0 LXOR 33
0054 6105  0010      36   ld r5,0 LXOR 16
0058 6105  0020      37   ld r5,0 LXOR 32
005C 6105  0001      38   ld r5,1 LXOR 0
0060 6105  0000      39   ld r5,1 LXOR 1
0064 6105  0004      40   ld r5,1 LXOR 5
0068 6105  FFFA      41   ld r5,1 LXOR -5
006C 6105  007E      42   ld r5,1 LXOR %7F
0070 6105  00FE      43   ld r5,1 LXOR %FF
0074 6105  7FFE      44   ld r5,1 LXOR %7FFF
0078 6105  FFFE      45   ld r5,1 LXOR %FFFF
007C 6105  8001      46   ld r5,1 LXOR %8000
0080 6105  5679      47   ld r5,1 LXOR %12345678
0084 6105  FFFE      48   ld r5,1 LXOR %FFFFFFFF
0088 6105  0040      49   ld r5,1 LXOR 'A'
008C 6105  4143      50   ld r5,1 LXOR 'AB'
0090 6105  0006      51   ld r5,1 LXOR K
0094 6105  FFFC      52   ld r5,1 LXOR KN
0098 6105  0009      53   ld r5,1 LXOR SIZEOF REC
009C 6105  0000      54   ld r5,1 LXOR back
             **** ERROR  110
00A0 6105  0000      55   ld r5,1 LXOR fwd
             **** ERROR  110
00A4 6105  0000      56   ld r5,1 LXOR xdat
             **** ERROR  110
00A8 6105  0000      57   ld r5,1 LXOR other
             **** ERROR  110
00AC 6105  0020      58   ld r5,1 LXOR 33
00B0 6105  0011      59   ld r5,1 LXOR 16
00B4 6105  0021      60   ld r5,1 LXOR 32
00B8 6105  0005      61   ld r5,5 LXOR 0
00BC 6105  0004      62   ld r5,5 LXOR 1
00C0 6105  0000      63   ld r5,5 LXOR 5
00C4 6105  FFFE      64   ld r5,5 LXOR -5
00C8 6105  007A      65   ld r5,5 LXOR %7F
00CC 6105  00FA      66   ld r5,5 LXOR %FF
00D0 6105  7FFA      67   ld r5,5 LXOR %7FFF
00D4 6105  FFFA      68   ld r5,5 LXOR %FFFF
00D8 6105  8005      69   ld r5,5 LXOR %8000
00DC 6105  567D      70   ld r5,5 LXOR %12345678
00E0 6105  FFFA      71   ld r5,5 LXOR %FFFFFFFF
00E4 6105  0044      72   ld r5,5 LXOR 'A'
00E8 6105  4147      73   ld r5,5 LXOR 'AB'
00EC 6105  0002      74   ld r5,5 LXOR K
00F0 6105  FFF8      75   ld r5,5 LXOR KN
00F4 6105  000D      76   ld r5,5 LXOR SIZEOF REC
00F8 6105  0000      77   ld r5,5 LXOR back
             **** ERROR  110
00FC 6105  0000      78   ld r5,5 LXOR fwd
             **** ERROR  110
0100 6105  0000      79   ld r5,5 LXOR xdat
             **** ERROR  110
0104 6105  0000      80   ld r5,5 LXOR other
             **** ERROR  110
0108 6105  0024      81   ld r5,5 LXOR 33
010C 6105  0015      82   ld r5,5 LXOR 16
0110 6105  0025      83   ld r5,5 LXOR 32
0114 6105  FFFB      84   ld r5,-5 LXOR 0
0118 6105  FFFA      85   ld r5,-5 LXOR 1
011C 6105  FFFE      86   ld r5,-5 LXOR 5
0120 6105  0000      87   ld r5,-5 LXOR -5
0124 6105  FF84      88   ld r5,-5 LXOR %7F
0128 6105  FF04      89   ld r5,-5 LXOR %FF
012C 6105  8004      90   ld r5,-5 LXOR %7FFF
0130 6105  0004      91   ld r5,-5 LXOR %FFFF
0134 6105  7FFB      92   ld r5,-5 LXOR %8000
0138 6105  A983      93   ld r5,-5 LXOR %12345678
013C 6105  0004      94   ld r5,-5 LXOR %FFFFFFFF
0140 6105  FFBA      95   ld r5,-5 LXOR 'A'
0144 6105  BEB9      96   ld r5,-5 LXOR 'AB'
0148 6105  FFFC      97   ld r5,-5 LXOR K
014C 6105  0006      98   ld r5,-5 LXOR KN
0150 6105  FFF3      99   ld r5,-5 LXOR SIZEOF REC
0154 6105  0000     100   ld r5,-5 LXOR back
             **** ERROR  110
0158 6105  0000     101   ld r5,-5 LXOR fwd
             **** ERROR  110
015C 6105  0000     102   ld r5,-5 LXOR xdat
             **** ERROR  110
0160 6105  0000     103   ld r5,-5 LXOR other
             **** ERROR  110
0164 6105  FFDA     104   ld r5,-5 LXOR 33
0168 6105  FFEB     105   ld r5,-5 LXOR 16
016C 6105  FFDB     106   ld r5,-5 LXOR 32
0170 6105  007F     107   ld r5,%7F LXOR 0
0174 6105  007E     108   ld r5,%7F LXOR 1
0178 6105  007A     109   ld r5,%7F LXOR 5
017C 6105  FF84     110   ld r5,%7F LXOR -5
0180 6105  0000     111   ld r5,%7F LXOR %7F
0184 6105  0080     112   ld r5,%7F LXOR %FF
0188 6105  7F80     113   ld r5,%7F LXOR %7FFF
018C 6105  FF80     114   ld r5,%7F LXOR %FFFF
0190 6105  807F     115   ld r5,%7F LXOR %8000
0194 6105  5607     116   ld r5,%7F LXOR %12345678
0198 6105  FF80     117   ld r5,%7F LXOR %FFFFFFFF
019C 6105  003E     118   ld r5,%7F LXOR 'A'
01A0 6105  413D     119   ld r5,%7F LXOR 'AB'
01A4 6105  0078     120   ld r5,%7F LXOR K
01A8 6105  FF82     121   ld r5,%7F LXOR KN
01AC 6105  0077     122   ld r5,%7F LXOR SIZEOF REC
01B0 6105  0000     123   ld r5,%7F LXOR back
             **** ERROR  110
01B4 6105  0000     124   ld r5,%7F LXOR fwd
             **** ERROR  110
01B8 6105  0000     125   ld r5,%7F LXOR xdat
             **** ERROR  110
01BC 6105  0000     126   ld r5,%7F LXOR other
             **** ERROR  110
01C0 6105  005E     127   ld r5,%7F LXOR 33
01C4 6105  006F     128   ld r5,%7F LXOR 16
01C8 6105  005F     129   ld r5,%7F LXOR 32
01CC 6105  00FF     130   ld r5,%FF LXOR 0
01D0 6105  00FE     131   ld r5,%FF LXOR 1
01D4 6105  00FA     132   ld r5,%FF LXOR 5
01D8 6105  FF04     133   ld r5,%FF LXOR -5
01DC 6105  0080     134   ld r5,%FF LXOR %7F
01E0 6105  0000     135   ld r5,%FF LXOR %FF
01E4 6105  7F00     136   ld r5,%FF LXOR %7FFF
01E8 6105  FF00     137   ld r5,%FF LXOR %FFFF
01EC 6105  80FF     138   ld r5,%FF LXOR %8000
01F0 6105  5687     139   ld r5,%FF LXOR %12345678
01F4 6105  FF00     140   ld r5,%FF LXOR %FFFFFFFF
01F8 6105  00BE     141   ld r5,%FF LXOR 'A'
01FC 6105  41BD     142   ld r5,%FF LXOR 'AB'
0200 6105  00F8     143   ld r5,%FF LXOR K
0204 6105  FF02     144   ld r5,%FF LXOR KN
0208 6105  00F7     145   ld r5,%FF LXOR SIZEOF REC
020C 6105  0000     146   ld r5,%FF LXOR back
             **** ERROR  110
0210 6105  0000     147   ld r5,%FF LXOR fwd
             **** ERROR  110
0214 6105  0000     148   ld r5,%FF LXOR xdat
             **** ERROR  110
0218 6105  0000     149   ld r5,%FF LXOR other
             **** ERROR  110
021C 6105  00DE     150   ld r5,%FF LXOR 33
0220 6105  00EF     151   ld r5,%FF LXOR 16
0224 6105  00DF     152   ld r5,%FF LXOR 32
0228 6105  7FFF     153   ld r5,%7FFF LXOR 0
022C 6105  7FFE     154   ld r5,%7FFF LXOR 1
0230 6105  7FFA     155   ld r5,%7FFF LXOR 5
0234 6105  8004     156   ld r5,%7FFF LXOR -5
0238 6105  7F80     157   ld r5,%7FFF LXOR %7F
023C 6105  7F00     158   ld r5,%7FFF LXOR %FF
0240 6105  0000     159   ld r5,%7FFF LXOR %7FFF
0244 6105  8000     160   ld r5,%7FFF LXOR %FFFF
0248 6105  FFFF     161   ld r5,%7FFF LXOR %8000
024C 6105  2987     162   ld r5,%7FFF LXOR %12345678
0250 6105  8000     163   ld r5,%7FFF LXOR %FFFFFFFF
0254 6105  7FBE     164   ld r5,%7FFF LXOR 'A'
0258 6105  3EBD     165   ld r5,%7FFF LXOR 'AB'
025C 6105  7FF8     166   ld r5,%7FFF LXOR K
0260 6105  8002     167   ld r5,%7FFF LXOR KN
0264 6105  7FF7     168   ld r5,%7FFF LXOR SIZEOF REC
0268 6105  0000     169   ld r5,%7FFF LXOR back
             **** ERROR  110
026C 6105  0000     170   ld r5,%7FFF LXOR fwd
             **** ERROR  110
0270 6105  0000     171   ld r5,%7FFF LXOR xdat
             **** ERROR  110
0274 6105  0000     172   ld r5,%7FFF LXOR other
             **** ERROR  110
0278 6105  7FDE     173   ld r5,%7FFF LXOR 33
027C 6105  7FEF     174   ld r5,%7FFF LXOR 16
0280 6105  7FDF     175   ld r5,%7FFF LXOR 32
0284 6105  FFFF     176   ld r5,%FFFF LXOR 0
0288 6105  FFFE     177   ld r5,%FFFF LXOR 1
028C 6105  FFFA     178   ld r5,%FFFF LXOR 5
0290 6105  0004     179   ld r5,%FFFF LXOR -5
0294 6105  FF80     180   ld r5,%FFFF LXOR %7F
0298 6105  FF00     181   ld r5,%FFFF LXOR %FF
029C 6105  8000     182   ld r5,%FFFF LXOR %7FFF
02A0 6105  0000     183   ld r5,%FFFF LXOR %FFFF
02A4 6105  7FFF     184   ld r5,%FFFF LXOR %8000
02A8 6105  A987     185   ld r5,%FFFF LXOR %12345678
02AC 6105  0000     186   ld r5,%FFFF LXOR %FFFFFFFF
02B0 6105  FFBE     187   ld r5,%FFFF LXOR 'A'
02B4 6105  BEBD     188   ld r5,%FFFF LXOR 'AB'
02B8 6105  FFF8     189   ld r5,%FFFF LXOR K
02BC 6105  0002     190   ld r5,%FFFF LXOR KN
02C0 6105  FFF7     191   ld r5,%FFFF LXOR SIZEOF REC
02C4 6105  0000     192   ld r5,%FFFF LXOR back
             **** ERROR  110
02C8 6105  0000     193   ld r5,%FFFF LXOR fwd
             **** ERROR  110
02CC 6105  0000     194   ld r5,%FFFF LXOR xdat
             **** ERROR  110
02D0 6105  0000     195   ld r5,%FFFF LXOR other
             **** ERROR  110
02D4 6105  FFDE     196   ld r5,%FFFF LXOR 33
02D8 6105  FFEF     197   ld r5,%FFFF LXOR 16
02DC 6105  FFDF     198   ld r5,%FFFF LXOR 32
02E0 6105  8000     199   ld r5,%8000 LXOR 0
02E4 6105  8001     200   ld r5,%8000 LXOR 1
02E8 6105  8005     201   ld r5,%8000 LXOR 5
02EC 6105  7FFB     202   ld r5,%8000 LXOR -5
02F0 6105  807F     203   ld r5,%8000 LXOR %7F
02F4 6105  80FF     204   ld r5,%8000 LXOR %FF
02F8 6105  FFFF     205   ld r5,%8000 LXOR %7FFF
02FC 6105  7FFF     206   ld r5,%8000 LXOR %FFFF
0300 6105  0000     207   ld r5,%8000 LXOR %8000
0304 6105  D678     208   ld r5,%8000 LXOR %12345678
0308 6105  7FFF     209   ld r5,%8000 LXOR %FFFFFFFF
030C 6105  8041     210   ld r5,%8000 LXOR 'A'
0310 6105  C142     211   ld r5,%8000 LXOR 'AB'
0314 6105  8007     212   ld r5,%8000 LXOR K
0318 6105  7FFD     213   ld r5,%8000 LXOR KN
031C 6105  8008     214   ld r5,%8000 LXOR SIZEOF REC
0320 6105  0000     215   ld r5,%8000 LXOR back
             **** ERROR  110
0324 6105  0000     216   ld r5,%8000 LXOR fwd
             **** ERROR  110
0328 6105  0000     217   ld r5,%8000 LXOR xdat
             **** ERROR  110
032C 6105  0000     218   ld r5,%8000 LXOR other
             **** ERROR  110
0330 6105  8021     219   ld r5,%8000 LXOR 33
0334 6105  8010     220   ld r5,%8000 LXOR 16
0338 6105  8020     221   ld r5,%8000 LXOR 32
033C 6105  5678     222   ld r5,%12345678 LXOR 0
0340 6105  5679     223   ld r5,%12345678 LXOR 1
0344 6105  567D     224   ld r5,%12345678 LXOR 5
0348 6105  A983     225   ld r5,%12345678 LXOR -5
034C 6105  5607     226   ld r5,%12345678 LXOR %7F
0350 6105  5687     227   ld r5,%12345678 LXOR %FF
0354 6105  2987     228   ld r5,%12345678 LXOR %7FFF
0358 6105  A987     229   ld r5,%12345678 LXOR %FFFF
035C 6105  D678     230   ld r5,%12345678 LXOR %8000
0360 6105  0000     231   ld r5,%12345678 LXOR %12345678
0364 6105  A987     232   ld r5,%12345678 LXOR %FFFFFFFF
0368 6105  5639     233   ld r5,%12345678 LXOR 'A'
036C 6105  173A     234   ld r5,%12345678 LXOR 'AB'
0370 6105  567F     235   ld r5,%12345678 LXOR K
0374 6105  A985     236   ld r5,%12345678 LXOR KN
0378 6105  5670     237   ld r5,%12345678 LXOR SIZEOF REC
037C 6105  0000     238   ld r5,%12345678 LXOR back
             **** ERROR  110
0380 6105  0000     239   ld r5,%12345678 LXOR fwd
             **** ERROR  110
0384 6105  0000     240   ld r5,%12345678 LXOR xdat
             **** ERROR  110
0388 6105  0000     241   ld r5,%12345678 LXOR other
             **** ERROR  110
038C 6105  5659     242   ld r5,%12345678 LXOR 33
0390 6105  5668     243   ld r5,%12345678 LXOR 16
0394 6105  5658     244   ld r5,%12345678 LXOR 32
0398 6105  FFFF     245   ld r5,%FFFFFFFF LXOR 0
039C 6105  FFFE     246   ld r5,%FFFFFFFF LXOR 1
03A0 6105  FFFA     247   ld r5,%FFFFFFFF LXOR 5
03A4 6105  0004     248   ld r5,%FFFFFFFF LXOR -5
03A8 6105  FF80     249   ld r5,%FFFFFFFF LXOR %7F
03AC 6105  FF00     250   ld r5,%FFFFFFFF LXOR %FF
03B0 6105  8000     251   ld r5,%FFFFFFFF LXOR %7FFF
03B4 6105  0000     252   ld r5,%FFFFFFFF LXOR %FFFF
03B8 6105  7FFF     253   ld r5,%FFFFFFFF LXOR %8000
03BC 6105  A987     254   ld r5,%FFFFFFFF LXOR %12345678
03C0 6105  0000     255   ld r5,%FFFFFFFF LXOR %FFFFFFFF
03C4 6105  FFBE     256   ld r5,%FFFFFFFF LXOR 'A'
03C8 6105  BEBD     257   ld r5,%FFFFFFFF LXOR 'AB'
03CC 6105  FFF8     258   ld r5,%FFFFFFFF LXOR K
03D0 6105  0002     259   ld r5,%FFFFFFFF LXOR KN
03D4 6105  FFF7     260   ld r5,%FFFFFFFF LXOR SIZEOF REC
03D8 6105  0000     261   ld r5,%FFFFFFFF LXOR back
             **** ERROR  110
03DC 6105  0000     262   ld r5,%FFFFFFFF LXOR fwd
             **** ERROR  110
03E0 6105  0000     263   ld r5,%FFFFFFFF LXOR xdat
             **** ERROR  110
03E4 6105  0000     264   ld r5,%FFFFFFFF LXOR other
             **** ERROR  110
03E8 6105  FFDE     265   ld r5,%FFFFFFFF LXOR 33
03EC 6105  FFEF     266   ld r5,%FFFFFFFF LXOR 16
03F0 6105  FFDF     267   ld r5,%FFFFFFFF LXOR 32
03F4 6105  0041     268   ld r5,'A' LXOR 0
03F8 6105  0040     269   ld r5,'A' LXOR 1
03FC 6105  0044     270   ld r5,'A' LXOR 5
0400 6105  FFBA     271   ld r5,'A' LXOR -5
0404 6105  003E     272   ld r5,'A' LXOR %7F
0408 6105  00BE     273   ld r5,'A' LXOR %FF
040C 6105  7FBE     274   ld r5,'A' LXOR %7FFF
0410 6105  FFBE     275   ld r5,'A' LXOR %FFFF
0414 6105  8041     276   ld r5,'A' LXOR %8000
0418 6105  5639     277   ld r5,'A' LXOR %12345678
041C 6105  FFBE     278   ld r5,'A' LXOR %FFFFFFFF
0420 6105  0000     279   ld r5,'A' LXOR 'A'
0424 6105  4103     280   ld r5,'A' LXOR 'AB'
0428 6105  0046     281   ld r5,'A' LXOR K
042C 6105  FFBC     282   ld r5,'A' LXOR KN
0430 6105  0049     283   ld r5,'A' LXOR SIZEOF REC
0434 6105  0000     284   ld r5,'A' LXOR back
             **** ERROR  110
0438 6105  0000     285   ld r5,'A' LXOR fwd
             **** ERROR  110
043C 6105  0000     286   ld r5,'A' LXOR xdat
             **** ERROR  110
0440 6105  0000     287   ld r5,'A' LXOR other
             **** ERROR  110
0444 6105  0060     288   ld r5,'A' LXOR 33
0448 6105  0051     289   ld r5,'A' LXOR 16
044C 6105  0061     290   ld r5,'A' LXOR 32
0450 6105  4142     291   ld r5,'AB' LXOR 0
0454 6105  4143     292   ld r5,'AB' LXOR 1
0458 6105  4147     293   ld r5,'AB' LXOR 5
045C 6105  BEB9     294   ld r5,'AB' LXOR -5
0460 6105  413D     295   ld r5,'AB' LXOR %7F
0464 6105  41BD     296   ld r5,'AB' LXOR %FF
0468 6105  3EBD     297   ld r5,'AB' LXOR %7FFF
046C 6105  BEBD     298   ld r5,'AB' LXOR %FFFF
0470 6105  C142     299   ld r5,'AB' LXOR %8000
0474 6105  173A     300   ld r5,'AB' LXOR %12345678
0478 6105  BEBD     301   ld r5,'AB' LXOR %FFFFFFFF
047C 6105  4103     302   ld r5,'AB' LXOR 'A'
0480 6105  0000     303   ld r5,'AB' LXOR 'AB'
0484 6105  4145     304   ld r5,'AB' LXOR K
0488 6105  BEBF     305   ld r5,'AB' LXOR KN
048C 6105  414A     306   ld r5,'AB' LXOR SIZEOF REC
0490 6105  0000     307   ld r5,'AB' LXOR back
             **** ERROR  110
0494 6105  0000     308   ld r5,'AB' LXOR fwd
             **** ERROR  110
0498 6105  0000     309   ld r5,'AB' LXOR xdat
             **** ERROR  110
049C 6105  0000     310   ld r5,'AB' LXOR other
             **** ERROR  110
04A0 6105  4163     311   ld r5,'AB' LXOR 33
04A4 6105  4152     312   ld r5,'AB' LXOR 16
04A8 6105  4162     313   ld r5,'AB' LXOR 32
04AC 6105  0007     314   ld r5,K LXOR 0
04B0 6105  0006     315   ld r5,K LXOR 1
04B4 6105  0002     316   ld r5,K LXOR 5
04B8 6105  FFFC     317   ld r5,K LXOR -5
04BC 6105  0078     318   ld r5,K LXOR %7F
04C0 6105  00F8     319   ld r5,K LXOR %FF
04C4 6105  7FF8     320   ld r5,K LXOR %7FFF
04C8 6105  FFF8     321   ld r5,K LXOR %FFFF
04CC 6105  8007     322   ld r5,K LXOR %8000
04D0 6105  567F     323   ld r5,K LXOR %12345678
04D4 6105  FFF8     324   ld r5,K LXOR %FFFFFFFF
04D8 6105  0046     325   ld r5,K LXOR 'A'
04DC 6105  4145     326   ld r5,K LXOR 'AB'
04E0 6105  0000     327   ld r5,K LXOR K
04E4 6105  FFFA     328   ld r5,K LXOR KN
04E8 6105  000F     329   ld r5,K LXOR SIZEOF REC
04EC 6105  0000     330   ld r5,K LXOR back
             **** ERROR  110
04F0 6105  0000     331   ld r5,K LXOR fwd
             **** ERROR  110
04F4 6105  0000     332   ld r5,K LXOR xdat
             **** ERROR  110
04F8 6105  0000     333   ld r5,K LXOR other
             **** ERROR  110
04FC 6105  0026     334   ld r5,K LXOR 33
0500 6105  0017     335   ld r5,K LXOR 16
0504 6105  0027     336   ld r5,K LXOR 32
0508 6105  FFFD     337   ld r5,KN LXOR 0
050C 6105  FFFC     338   ld r5,KN LXOR 1
0510 6105  FFF8     339   ld r5,KN LXOR 5
0514 6105  0006     340   ld r5,KN LXOR -5
0518 6105  FF82     341   ld r5,KN LXOR %7F
051C 6105  FF02     342   ld r5,KN LXOR %FF
0520 6105  8002     343   ld r5,KN LXOR %7FFF
0524 6105  0002     344   ld r5,KN LXOR %FFFF
0528 6105  7FFD     345   ld r5,KN LXOR %8000
052C 6105  A985     346   ld r5,KN LXOR %12345678
0530 6105  0002     347   ld r5,KN LXOR %FFFFFFFF
0534 6105  FFBC     348   ld r5,KN LXOR 'A'
0538 6105  BEBF     349   ld r5,KN LXOR 'AB'
053C 6105  FFFA     350   ld r5,KN LXOR K
0540 6105  0000     351   ld r5,KN LXOR KN
0544 6105  FFF5     352   ld r5,KN LXOR SIZEOF REC
0548 6105  0000     353   ld r5,KN LXOR back
             **** ERROR  110
054C 6105  0000     354   ld r5,KN LXOR fwd
             **** ERROR  110
0550 6105  0000     355   ld r5,KN LXOR xdat
             **** ERROR  110
0554 6105  0000     356   ld r5,KN LXOR other
             **** ERROR  110
0558 6105  FFDC     357   ld r5,KN LXOR 33
055C 6105  FFED     358   ld r5,KN LXOR 16
0560 6105  FFDD     359   ld r5,KN LXOR 32
0564 6105  0008     360   ld r5,SIZEOF REC LXOR 0
0568 6105  0009     361   ld r5,SIZEOF REC LXOR 1
056C 6105  000D     362   ld r5,SIZEOF REC LXOR 5
0570 6105  FFF3     363   ld r5,SIZEOF REC LXOR -5
0574 6105  0077     364   ld r5,SIZEOF REC LXOR %7F
0578 6105  00F7     365   ld r5,SIZEOF REC LXOR %FF
057C 6105  7FF7     366   ld r5,SIZEOF REC LXOR %7FFF
0580 6105  FFF7     367   ld r5,SIZEOF REC LXOR %FFFF
0584 6105  8008     368   ld r5,SIZEOF REC LXOR %8000
0588 6105  5670     369   ld r5,SIZEOF REC LXOR %12345678
058C 6105  FFF7     370   ld r5,SIZEOF REC LXOR %FFFFFFFF
0590 6105  0049     371   ld r5,SIZEOF REC LXOR 'A'
0594 6105  414A     372   ld r5,SIZEOF REC LXOR 'AB'
0598 6105  000F     373   ld r5,SIZEOF REC LXOR K
059C 6105  FFF5     374   ld r5,SIZEOF REC LXOR KN
05A0 6105  0000     375   ld r5,SIZEOF REC LXOR SIZEOF REC
05A4 6105  0000     376   ld r5,SIZEOF REC LXOR back
             **** ERROR  110
05A8 6105  0000     377   ld r5,SIZEOF REC LXOR fwd
             **** ERROR  110
05AC 6105  0000     378   ld r5,SIZEOF REC LXOR xdat
             **** ERROR  110
05B0 6105  0000     379   ld r5,SIZEOF REC LXOR other
             **** ERROR  110
05B4 6105  0029     380   ld r5,SIZEOF REC LXOR 33
05B8 6105  0018     381   ld r5,SIZEOF REC LXOR 16
05BC 6105  0028     382   ld r5,SIZEOF REC LXOR 32
05C0 6105  0000     383   ld r5,back LXOR 0
             **** ERROR  110
05C4 6105  0000     384   ld r5,back LXOR 1
             **** ERROR  110
05C8 6105  0000     385   ld r5,back LXOR 5
             **** ERROR  110
05CC 6105  0000     386   ld r5,back LXOR -5
             **** ERROR  110
05D0 6105  0000     387   ld r5,back LXOR %7F
             **** ERROR  110
05D4 6105  0000     388   ld r5,back LXOR %FF
             **** ERROR  110
05D8 6105  0000     389   ld r5,back LXOR %7FFF
             **** ERROR  110
05DC 6105  0000     390   ld r5,back LXOR %FFFF
             **** ERROR  110
05E0 6105  0000     391   ld r5,back LXOR %8000
             **** ERROR  110
05E4 6105  0000     392   ld r5,back LXOR %12345678
             **** ERROR  110
05E8 6105  0000     393   ld r5,back LXOR %FFFFFFFF
             **** ERROR  110
05EC 6105  0000     394   ld r5,back LXOR 'A'
             **** ERROR  110
05F0 6105  0000     395   ld r5,back LXOR 'AB'
             **** ERROR  110
05F4 6105  0000     396   ld r5,back LXOR K
             **** ERROR  110
05F8 6105  0000     397   ld r5,back LXOR KN
             **** ERROR  110
05FC 6105  0000     398   ld r5,back LXOR SIZEOF REC
             **** ERROR  110
0600 6105  0000     399   ld r5,back LXOR back
             **** ERROR  110
0604 6105  0000     400   ld r5,back LXOR fwd
             **** ERROR  110
0608 6105  0000     401   ld r5,back LXOR xdat
             **** ERROR  110
060C 6105  0000     402   ld r5,back LXOR other
             **** ERROR  110
0610 6105  0000     403   ld r5,back LXOR 33
             **** ERROR  110
0614 6105  0000     404   ld r5,back LXOR 16
             **** ERROR  110
0618 6105  0000     405   ld r5,back LXOR 32
             **** ERROR  110
061C 6105  0000     406   ld r5,fwd LXOR 0
             **** ERROR  110
0620 6105  0000     407   ld r5,fwd LXOR 1
             **** ERROR  110
0624 6105  0000     408   ld r5,fwd LXOR 5
             **** ERROR  110
0628 6105  0000     409   ld r5,fwd LXOR -5
             **** ERROR  110
062C 6105  0000     410   ld r5,fwd LXOR %7F
             **** ERROR  110
0630 6105  0000     411   ld r5,fwd LXOR %FF
             **** ERROR  110
0634 6105  0000     412   ld r5,fwd LXOR %7FFF
             **** ERROR  110
0638 6105  0000     413   ld r5,fwd LXOR %FFFF
             **** ERROR  110
063C 6105  0000     414   ld r5,fwd LXOR %8000
             **** ERROR  110
0640 6105  0000     415   ld r5,fwd LXOR %12345678
             **** ERROR  110
0644 6105  0000     416   ld r5,fwd LXOR %FFFFFFFF
             **** ERROR  110
0648 6105  0000     417   ld r5,fwd LXOR 'A'
             **** ERROR  110
064C 6105  0000     418   ld r5,fwd LXOR 'AB'
             **** ERROR  110
0650 6105  0000     419   ld r5,fwd LXOR K
             **** ERROR  110
0654 6105  0000     420   ld r5,fwd LXOR KN
             **** ERROR  110
0658 6105  0000     421   ld r5,fwd LXOR SIZEOF REC
             **** ERROR  110
065C 6105  0000     422   ld r5,fwd LXOR back
             **** ERROR  110
0660 6105  0000     423   ld r5,fwd LXOR fwd
             **** ERROR  110
0664 6105  0000     424   ld r5,fwd LXOR xdat
             **** ERROR  110
0668 6105  0000     425   ld r5,fwd LXOR other
             **** ERROR  110
066C 6105  0000     426   ld r5,fwd LXOR 33
             **** ERROR  110
0670 6105  0000     427   ld r5,fwd LXOR 16
             **** ERROR  110
0674 6105  0000     428   ld r5,fwd LXOR 32
             **** ERROR  110
0678 6105  0000     429   ld r5,xdat LXOR 0
             **** ERROR  110
067C 6105  0000     430   ld r5,xdat LXOR 1
             **** ERROR  110
0680 6105  0000     431   ld r5,xdat LXOR 5
             **** ERROR  110
0684 6105  0000     432   ld r5,xdat LXOR -5
             **** ERROR  110
0688 6105  0000     433   ld r5,xdat LXOR %7F
             **** ERROR  110
068C 6105  0000     434   ld r5,xdat LXOR %FF
             **** ERROR  110
0690 6105  0000     435   ld r5,xdat LXOR %7FFF
             **** ERROR  110
0694 6105  0000     436   ld r5,xdat LXOR %FFFF
             **** ERROR  110
0698 6105  0000     437   ld r5,xdat LXOR %8000
             **** ERROR  110
069C 6105  0000     438   ld r5,xdat LXOR %12345678
             **** ERROR  110
06A0 6105  0000     439   ld r5,xdat LXOR %FFFFFFFF
             **** ERROR  110
06A4 6105  0000     440   ld r5,xdat LXOR 'A'
             **** ERROR  110
06A8 6105  0000     441   ld r5,xdat LXOR 'AB'
             **** ERROR  110
06AC 6105  0000     442   ld r5,xdat LXOR K
             **** ERROR  110
06B0 6105  0000     443   ld r5,xdat LXOR KN
             **** ERROR  110
06B4 6105  0000     444   ld r5,xdat LXOR SIZEOF REC
             **** ERROR  110
06B8 6105  0000     445   ld r5,xdat LXOR back
             **** ERROR  110
06BC 6105  0000     446   ld r5,xdat LXOR fwd
             **** ERROR  110
06C0 6105  0000     447   ld r5,xdat LXOR xdat
             **** ERROR  110
06C4 6105  0000     448   ld r5,xdat LXOR other
             **** ERROR  110
06C8 6105  0000     449   ld r5,xdat LXOR 33
             **** ERROR  110
06CC 6105  0000     450   ld r5,xdat LXOR 16
             **** ERROR  110
06D0 6105  0000     451   ld r5,xdat LXOR 32
             **** ERROR  110
06D4 6105  0000     452   ld r5,other LXOR 0
             **** ERROR  110
06D8 6105  0000     453   ld r5,other LXOR 1
             **** ERROR  110
06DC 6105  0000     454   ld r5,other LXOR 5
             **** ERROR  110
06E0 6105  0000     455   ld r5,other LXOR -5
             **** ERROR  110
06E4 6105  0000     456   ld r5,other LXOR %7F
             **** ERROR  110
06E8 6105  0000     457   ld r5,other LXOR %FF
             **** ERROR  110
06EC 6105  0000     458   ld r5,other LXOR %7FFF
             **** ERROR  110
06F0 6105  0000     459   ld r5,other LXOR %FFFF
             **** ERROR  110
06F4 6105  0000     460   ld r5,other LXOR %8000
             **** ERROR  110
06F8 6105  0000     461   ld r5,other LXOR %12345678
             **** ERROR  110
06FC 6105  0000     462   ld r5,other LXOR %FFFFFFFF
             **** ERROR  110
0700 6105  0000     463   ld r5,other LXOR 'A'
             **** ERROR  110
0704 6105  0000     464   ld r5,other LXOR 'AB'
             **** ERROR  110
0708 6105  0000     465   ld r5,other LXOR K
             **** ERROR  110
070C 6105  0000     466   ld r5,other LXOR KN
             **** ERROR  110
0710 6105  0000     467   ld r5,other LXOR SIZEOF REC
             **** ERROR  110
0714 6105  0000     468   ld r5,other LXOR back
             **** ERROR  110
0718 6105  0000     469   ld r5,other LXOR fwd
             **** ERROR  110
071C 6105  0000     470   ld r5,other LXOR xdat
             **** ERROR  110
0720 6105  0000     471   ld r5,other LXOR other
             **** ERROR  110
0724 6105  0000     472   ld r5,other LXOR 33
             **** ERROR  110
0728 6105  0000     473   ld r5,other LXOR 16
             **** ERROR  110
072C 6105  0000     474   ld r5,other LXOR 32
             **** ERROR  110
0730 6105  0021     475   ld r5,33 LXOR 0
0734 6105  0020     476   ld r5,33 LXOR 1
0738 6105  0024     477   ld r5,33 LXOR 5
073C 6105  FFDA     478   ld r5,33 LXOR -5
0740 6105  005E     479   ld r5,33 LXOR %7F
0744 6105  00DE     480   ld r5,33 LXOR %FF
0748 6105  7FDE     481   ld r5,33 LXOR %7FFF
074C 6105  FFDE     482   ld r5,33 LXOR %FFFF
0750 6105  8021     483   ld r5,33 LXOR %8000
0754 6105  5659     484   ld r5,33 LXOR %12345678
0758 6105  FFDE     485   ld r5,33 LXOR %FFFFFFFF
075C 6105  0060     486   ld r5,33 LXOR 'A'
0760 6105  4163     487   ld r5,33 LXOR 'AB'
0764 6105  0026     488   ld r5,33 LXOR K
0768 6105  FFDC     489   ld r5,33 LXOR KN
076C 6105  0029     490   ld r5,33 LXOR SIZEOF REC
0770 6105  0000     491   ld r5,33 LXOR back
             **** ERROR  110
0774 6105  0000     492   ld r5,33 LXOR fwd
             **** ERROR  110
0778 6105  0000     493   ld r5,33 LXOR xdat
             **** ERROR  110
077C 6105  0000     494   ld r5,33 LXOR other
             **** ERROR  110
0780 6105  0000     495   ld r5,33 LXOR 33
0784 6105  0031     496   ld r5,33 LXOR 16
0788 6105  0001     497   ld r5,33 LXOR 32
078C 6105  0010     498   ld r5,16 LXOR 0
0790 6105  0011     499   ld r5,16 LXOR 1
0794 6105  0015     500   ld r5,16 LXOR 5
0798 6105  FFEB     501   ld r5,16 LXOR -5
079C 6105  006F     502   ld r5,16 LXOR %7F
07A0 6105  00EF     503   ld r5,16 LXOR %FF
07A4 6105  7FEF     504   ld r5,16 LXOR %7FFF
07A8 6105  FFEF     505   ld r5,16 LXOR %FFFF
07AC 6105  8010     506   ld r5,16 LXOR %8000
07B0 6105  5668     507   ld r5,16 LXOR %12345678
07B4 6105  FFEF     508   ld r5,16 LXOR %FFFFFFFF
07B8 6105  0051     509   ld r5,16 LXOR 'A'
07BC 6105  4152     510   ld r5,16 LXOR 'AB'
07C0 6105  0017     511   ld r5,16 LXOR K
07C4 6105  FFED     512   ld r5,16 LXOR KN
07C8 6105  0018     513   ld r5,16 LXOR SIZEOF REC
07CC 6105  0000     514   ld r5,16 LXOR back
             **** ERROR  110
07D0 6105  0000     515   ld r5,16 LXOR fwd
             **** ERROR  110
07D4 6105  0000     516   ld r5,16 LXOR xdat
             **** ERROR  110
07D8 6105  0000     517   ld r5,16 LXOR other
             **** ERROR  110
07DC 6105  0031     518   ld r5,16 LXOR 33
07E0 6105  0000     519   ld r5,16 LXOR 16
07E4 6105  0030     520   ld r5,16 LXOR 32
07E8 6105  0020     521   ld r5,32 LXOR 0
07EC 6105  0021     522   ld r5,32 LXOR 1
07F0 6105  0025     523   ld r5,32 LXOR 5
07F4 6105  FFDB     524   ld r5,32 LXOR -5
07F8 6105  005F     525   ld r5,32 LXOR %7F
07FC 6105  00DF     526   ld r5,32 LXOR %FF
0800 6105  7FDF     527   ld r5,32 LXOR %7FFF
0804 6105  FFDF     528   ld r5,32 LXOR %FFFF
0808 6105  8020     529   ld r5,32 LXOR %8000
080C 6105  5658     530   ld r5,32 LXOR %12345678
0810 6105  FFDF     531   ld r5,32 LXOR %FFFFFFFF
0814 6105  0061     532   ld r5,32 LXOR 'A'
0818 6105  4162     533   ld r5,32 LXOR 'AB'
081C 6105  0027     534   ld r5,32 LXOR K
0820 6105  FFDD     535   ld r5,32 LXOR KN
0824 6105  0028     536   ld r5,32 LXOR SIZEOF REC
0828 6105  0000     537   ld r5,32 LXOR back
             **** ERROR  110
082C 6105  0000     538   ld r5,32 LXOR fwd
             **** ERROR  110
0830 6105  0000     539   ld r5,32 LXOR xdat
             **** ERROR  110
0834 6105  0000     540   ld r5,32 LXOR other
             **** ERROR  110
0838 6105  0001     541   ld r5,32 LXOR 33
083C 6105  0030     542   ld r5,32 LXOR 16
0840 6105  0000     543   ld r5,32 LXOR 32
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

 168 errors
Assembly complete
