

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 BB4A  0626      16   cpsd @rr2,@rr4,r6,eq
0004 BB4A  0628      17   cpsd @rr2,@rr4,r6,nt
0008 BB4A  0627      18   cpsd @rr2,@rr4,r6,ult
000C BB4A  062E      19   cpsd @rr2,@rr4,r6,nz
0010 FFFF  FFFF      20   cpsd @rr2,@rr4,r6
             **** ERROR   91
0014 FFFF  FFFF      21   cpsd rh1,@rr4,r6,eq
             **** ERROR   91
0018 FFFF  FFFF      22   cpsd @rr2,@rr4,rr6,eq
             **** ERROR   91
001C BA4A  0626      23   cpsdb @rr2,@rr4,r6,eq
0020 BA4A  0628      24   cpsdb @rr2,@rr4,r6,nt
0024 BA4A  0627      25   cpsdb @rr2,@rr4,r6,ult
0028 BA4A  062E      26   cpsdb @rr2,@rr4,r6,nz
002C FFFF  FFFF      27   cpsdb @rr2,@rr4,r6
             **** ERROR   91
0030 FFFF  FFFF      28   cpsdb rh1,@rr4,r6,eq
             **** ERROR   91
0034 FFFF  FFFF      29   cpsdb @rr2,@rr4,rr6,eq
             **** ERROR   91
0038 BB42  0626      30   cpsi @rr2,@rr4,r6,eq
003C BB42  0628      31   cpsi @rr2,@rr4,r6,nt
0040 BB42  0627      32   cpsi @rr2,@rr4,r6,ult
0044 BB42  062E      33   cpsi @rr2,@rr4,r6,nz
0048 FFFF  FFFF      34   cpsi @rr2,@rr4,r6
             **** ERROR   91
004C FFFF  FFFF      35   cpsi rh1,@rr4,r6,eq
             **** ERROR   91
0050 FFFF  FFFF      36   cpsi @rr2,@rr4,rr6,eq
             **** ERROR   91
0054 BA42  0626      37   cpsib @rr2,@rr4,r6,eq
0058 BA42  0628      38   cpsib @rr2,@rr4,r6,nt
005C BA42  0627      39   cpsib @rr2,@rr4,r6,ult
0060 BA42  062E      40   cpsib @rr2,@rr4,r6,nz
0064 FFFF  FFFF      41   cpsib @rr2,@rr4,r6
             **** ERROR   91
0068 FFFF  FFFF      42   cpsib rh1,@rr4,r6,eq
             **** ERROR   91
006C FFFF  FFFF      43   cpsib @rr2,@rr4,rr6,eq
             **** ERROR   91
0070 BB4E  0626      44   cpsdr @rr2,@rr4,r6,eq
0074 BB4E  0628      45   cpsdr @rr2,@rr4,r6,nt
0078 BB4E  0627      46   cpsdr @rr2,@rr4,r6,ult
007C BB4E  062E      47   cpsdr @rr2,@rr4,r6,nz
0080 FFFF  FFFF      48   cpsdr @rr2,@rr4,r6
             **** ERROR   91
0084 FFFF  FFFF      49   cpsdr rh1,@rr4,r6,eq
             **** ERROR   91
0088 FFFF  FFFF      50   cpsdr @rr2,@rr4,rr6,eq
             **** ERROR   91
008C BA4E  0626      51   cpsdrb @rr2,@rr4,r6,eq
0090 BA4E  0628      52   cpsdrb @rr2,@rr4,r6,nt
0094 BA4E  0627      53   cpsdrb @rr2,@rr4,r6,ult
0098 BA4E  062E      54   cpsdrb @rr2,@rr4,r6,nz
009C FFFF  FFFF      55   cpsdrb @rr2,@rr4,r6
             **** ERROR   91
00A0 FFFF  FFFF      56   cpsdrb rh1,@rr4,r6,eq
             **** ERROR   91
00A4 FFFF  FFFF      57   cpsdrb @rr2,@rr4,rr6,eq
             **** ERROR   91
00A8 BB46  0626      58   cpsir @rr2,@rr4,r6,eq
00AC BB46  0628      59   cpsir @rr2,@rr4,r6,nt
00B0 BB46  0627      60   cpsir @rr2,@rr4,r6,ult
00B4 BB46  062E      61   cpsir @rr2,@rr4,r6,nz
00B8 FFFF  FFFF      62   cpsir @rr2,@rr4,r6
             **** ERROR   91
00BC FFFF  FFFF      63   cpsir rh1,@rr4,r6,eq
             **** ERROR   91
00C0 FFFF  FFFF      64   cpsir @rr2,@rr4,rr6,eq
             **** ERROR   91
00C4 BA46  0626      65   cpsirb @rr2,@rr4,r6,eq
00C8 BA46  0628      66   cpsirb @rr2,@rr4,r6,nt
00CC BA46  0627      67   cpsirb @rr2,@rr4,r6,ult
00D0 BA46  062E      68   cpsirb @rr2,@rr4,r6,nz
00D4 FFFF  FFFF      69   cpsirb @rr2,@rr4,r6
             **** ERROR   91
00D8 FFFF  FFFF      70   cpsirb rh1,@rr4,r6,eq
             **** ERROR   91
00DC FFFF  FFFF      71   cpsirb @rr2,@rr4,rr6,eq
             **** ERROR   91
00E0 BB49  0628      72   ldd @rr2,@rr4,r6
00E4 BB49  0028      73   ldd @rr2,@rr4,r0
00E8 FFFF  FFFF      74   ldd @rr2,@rr4
             **** ERROR   91
00EC FFFF  FFFF      75   ldd r1,@rr4,r6
             **** ERROR   91
00F0 FFFF  FFFF      76   ldd @rr2,@rr4,#3
             **** ERROR   91
00F4 BA49  0628      77   lddb @rr2,@rr4,r6
00F8 BA49  0028      78   lddb @rr2,@rr4,r0
00FC FFFF  FFFF      79   lddb @rr2,@rr4
             **** ERROR   91
0100 FFFF  FFFF      80   lddb r1,@rr4,r6
             **** ERROR   91
0104 FFFF  FFFF      81   lddb @rr2,@rr4,#3
             **** ERROR   91
0108 BB41  0628      82   ldi @rr2,@rr4,r6
010C BB41  0028      83   ldi @rr2,@rr4,r0
0110 FFFF  FFFF      84   ldi @rr2,@rr4
             **** ERROR   91
0114 FFFF  FFFF      85   ldi r1,@rr4,r6
             **** ERROR   91
0118 FFFF  FFFF      86   ldi @rr2,@rr4,#3
             **** ERROR   91
011C BA41  0628      87   ldib @rr2,@rr4,r6
0120 BA41  0028      88   ldib @rr2,@rr4,r0
0124 FFFF  FFFF      89   ldib @rr2,@rr4
             **** ERROR   91
0128 FFFF  FFFF      90   ldib r1,@rr4,r6
             **** ERROR   91
012C FFFF  FFFF      91   ldib @rr2,@rr4,#3
             **** ERROR   91
0130 BB49  0620      92   lddr @rr2,@rr4,r6
0134 BB49  0020      93   lddr @rr2,@rr4,r0
0138 FFFF  FFFF      94   lddr @rr2,@rr4
             **** ERROR   91
013C FFFF  FFFF      95   lddr r1,@rr4,r6
             **** ERROR   91
0140 FFFF  FFFF      96   lddr @rr2,@rr4,#3
             **** ERROR   91
0144 BA49  0620      97   lddrb @rr2,@rr4,r6
0148 BA49  0020      98   lddrb @rr2,@rr4,r0
014C FFFF  FFFF      99   lddrb @rr2,@rr4
             **** ERROR   91
0150 FFFF  FFFF     100   lddrb r1,@rr4,r6
             **** ERROR   91
0154 FFFF  FFFF     101   lddrb @rr2,@rr4,#3
             **** ERROR   91
0158 BB41  0620     102   ldir @rr2,@rr4,r6
015C BB41  0020     103   ldir @rr2,@rr4,r0
0160 FFFF  FFFF     104   ldir @rr2,@rr4
             **** ERROR   91
0164 FFFF  FFFF     105   ldir r1,@rr4,r6
             **** ERROR   91
0168 FFFF  FFFF     106   ldir @rr2,@rr4,#3
             **** ERROR   91
016C BA41  0620     107   ldirb @rr2,@rr4,r6
0170 BA41  0020     108   ldirb @rr2,@rr4,r0
0174 FFFF  FFFF     109   ldirb @rr2,@rr4
             **** ERROR   91
0178 FFFF  FFFF     110   ldirb r1,@rr4,r6
             **** ERROR   91
017C FFFF  FFFF     111   ldirb @rr2,@rr4,#3
             **** ERROR   91
0180 B828  0640     112   trdb @rr2,@rr4,r6
0184 B828  0040     113   trdb @rr2,@rr4,r0
0188 FFFF  FFFF     114   trdb @rr2,@rr4
             **** ERROR   91
018C FFFF  FFFF     115   trdb r1,@rr4,r6
             **** ERROR   91
0190 FFFF  FFFF     116   trdb @rr2,@rr4,#3
             **** ERROR   91
0194 B820  0640     117   trib @rr2,@rr4,r6
0198 B820  0040     118   trib @rr2,@rr4,r0
019C FFFF  FFFF     119   trib @rr2,@rr4
             **** ERROR   91
01A0 FFFF  FFFF     120   trib r1,@rr4,r6
             **** ERROR   91
01A4 FFFF  FFFF     121   trib @rr2,@rr4,#3
             **** ERROR   91
01A8 B82C  0640     122   trdrb @rr2,@rr4,r6
01AC B82C  0040     123   trdrb @rr2,@rr4,r0
01B0 FFFF  FFFF     124   trdrb @rr2,@rr4
             **** ERROR   91
01B4 FFFF  FFFF     125   trdrb r1,@rr4,r6
             **** ERROR   91
01B8 FFFF  FFFF     126   trdrb @rr2,@rr4,#3
             **** ERROR   91
01BC B824  0640     127   trirb @rr2,@rr4,r6
01C0 B824  0040     128   trirb @rr2,@rr4,r0
01C4 FFFF  FFFF     129   trirb @rr2,@rr4
             **** ERROR   91
01C8 FFFF  FFFF     130   trirb r1,@rr4,r6
             **** ERROR   91
01CC FFFF  FFFF     131   trirb @rr2,@rr4,#3
             **** ERROR   91
01D0 B82A  0640     132   trtdb @rr2,@rr4,r6
01D4 B82A  0040     133   trtdb @rr2,@rr4,r0
01D8 FFFF  FFFF     134   trtdb @rr2,@rr4
             **** ERROR   91
01DC FFFF  FFFF     135   trtdb r1,@rr4,r6
             **** ERROR   91
01E0 FFFF  FFFF     136   trtdb @rr2,@rr4,#3
             **** ERROR   91
01E4 B822  0640     137   trtib @rr2,@rr4,r6
01E8 B822  0040     138   trtib @rr2,@rr4,r0
01EC FFFF  FFFF     139   trtib @rr2,@rr4
             **** ERROR   91
01F0 FFFF  FFFF     140   trtib r1,@rr4,r6
             **** ERROR   91
01F4 FFFF  FFFF     141   trtib @rr2,@rr4,#3
             **** ERROR   91
01F8 B82E  064E     142   trtdrb @rr2,@rr4,r6
01FC B82E  004E     143   trtdrb @rr2,@rr4,r0
0200 FFFF  FFFF     144   trtdrb @rr2,@rr4
             **** ERROR   91
0204 FFFF  FFFF     145   trtdrb r1,@rr4,r6
             **** ERROR   91
0208 FFFF  FFFF     146   trtdrb @rr2,@rr4,#3
             **** ERROR   91
020C B826  064E     147   trtirb @rr2,@rr4,r6
0210 B826  004E     148   trtirb @rr2,@rr4,r0
0214 FFFF  FFFF     149   trtirb @rr2,@rr4
             **** ERROR   91
0218 FFFF  FFFF     150   trtirb r1,@rr4,r6
             **** ERROR   91
021C FFFF  FFFF     151   trtirb @rr2,@rr4,#3
             **** ERROR   91
0220 3B58  0628     152   ind @rr2,@r5,r6
0224 FFFF  FFFF     153   ind @r5,@rr2,r6
             **** ERROR   91
0228 3B08  0628     154   ind @rr2,@r0,r6
             **** ERROR   92
022C FFFF  FFFF     155   ind @rr2,@rr4
             **** ERROR   91
0230 FFFF  FFFF     156   ind @rr2,#5,r6
             **** ERROR   91
0234 3A58  0628     157   indb @rr2,@r5,r6
0238 FFFF  FFFF     158   indb @r5,@rr2,r6
             **** ERROR   91
023C 3A08  0628     159   indb @rr2,@r0,r6
             **** ERROR   92
0240 FFFF  FFFF     160   indb @rr2,@rr4
             **** ERROR   91
0244 FFFF  FFFF     161   indb @rr2,#5,r6
             **** ERROR   91
0248 3B50  0628     162   ini @rr2,@r5,r6
024C FFFF  FFFF     163   ini @r5,@rr2,r6
             **** ERROR   91
0250 3B00  0628     164   ini @rr2,@r0,r6
             **** ERROR   92
0254 FFFF  FFFF     165   ini @rr2,@rr4
             **** ERROR   91
0258 FFFF  FFFF     166   ini @rr2,#5,r6
             **** ERROR   91
025C 3A50  0628     167   inib @rr2,@r5,r6
0260 FFFF  FFFF     168   inib @r5,@rr2,r6
             **** ERROR   91
0264 3A00  0628     169   inib @rr2,@r0,r6
             **** ERROR   92
0268 FFFF  FFFF     170   inib @rr2,@rr4
             **** ERROR   91
026C FFFF  FFFF     171   inib @rr2,#5,r6
             **** ERROR   91
0270 3B58  0620     172   indr @rr2,@r5,r6
0274 FFFF  FFFF     173   indr @r5,@rr2,r6
             **** ERROR   91
0278 3B08  0620     174   indr @rr2,@r0,r6
             **** ERROR   92
027C FFFF  FFFF     175   indr @rr2,@rr4
             **** ERROR   91
0280 FFFF  FFFF     176   indr @rr2,#5,r6
             **** ERROR   91
0284 3A58  0620     177   indrb @rr2,@r5,r6
0288 FFFF  FFFF     178   indrb @r5,@rr2,r6
             **** ERROR   91
028C 3A08  0620     179   indrb @rr2,@r0,r6
             **** ERROR   92
0290 FFFF  FFFF     180   indrb @rr2,@rr4
             **** ERROR   91
0294 FFFF  FFFF     181   indrb @rr2,#5,r6
             **** ERROR   91
0298 3B50  0620     182   inir @rr2,@r5,r6
029C FFFF  FFFF     183   inir @r5,@rr2,r6
             **** ERROR   91
02A0 3B00  0620     184   inir @rr2,@r0,r6
             **** ERROR   92
02A4 FFFF  FFFF     185   inir @rr2,@rr4
             **** ERROR   91
02A8 FFFF  FFFF     186   inir @rr2,#5,r6
             **** ERROR   91
02AC 3A50  0620     187   inirb @rr2,@r5,r6
02B0 FFFF  FFFF     188   inirb @r5,@rr2,r6
             **** ERROR   91
02B4 3A00  0620     189   inirb @rr2,@r0,r6
             **** ERROR   92
02B8 FFFF  FFFF     190   inirb @rr2,@rr4
             **** ERROR   91
02BC FFFF  FFFF     191   inirb @rr2,#5,r6
             **** ERROR   91
02C0 FFFF  FFFF     192   outd @rr2,@r5,r6
             **** ERROR   91
02C4 3B2A  0658     193   outd @r5,@rr2,r6
02C8 FFFF  FFFF     194   outd @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
02CC FFFF  FFFF     195   outd @rr2,@rr4
             **** ERROR   91
02D0 FFFF  FFFF     196   outd @rr2,#5,r6
             **** ERROR   91
02D4 FFFF  FFFF     197   outdb @rr2,@r5,r6
             **** ERROR   91
02D8 3A2A  0658     198   outdb @r5,@rr2,r6
02DC FFFF  FFFF     199   outdb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
02E0 FFFF  FFFF     200   outdb @rr2,@rr4
             **** ERROR   91
02E4 FFFF  FFFF     201   outdb @rr2,#5,r6
             **** ERROR   91
02E8 FFFF  FFFF     202   outi @rr2,@r5,r6
             **** ERROR   91
02EC 3B22  0658     203   outi @r5,@rr2,r6
02F0 FFFF  FFFF     204   outi @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
02F4 FFFF  FFFF     205   outi @rr2,@rr4
             **** ERROR   91
02F8 FFFF  FFFF     206   outi @rr2,#5,r6
             **** ERROR   91
02FC FFFF  FFFF     207   outib @rr2,@r5,r6
             **** ERROR   91
0300 3A22  0658     208   outib @r5,@rr2,r6
0304 FFFF  FFFF     209   outib @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0308 FFFF  FFFF     210   outib @rr2,@rr4
             **** ERROR   91
030C FFFF  FFFF     211   outib @rr2,#5,r6
             **** ERROR   91
0310 FFFF  FFFF     212   otdr @rr2,@r5,r6
             **** ERROR   91
0314 3B2A  0650     213   otdr @r5,@rr2,r6
0318 FFFF  FFFF     214   otdr @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
031C FFFF  FFFF     215   otdr @rr2,@rr4
             **** ERROR   91
0320 FFFF  FFFF     216   otdr @rr2,#5,r6
             **** ERROR   91
0324 FFFF  FFFF     217   otdrb @rr2,@r5,r6
             **** ERROR   91
0328 3A2A  0650     218   otdrb @r5,@rr2,r6
032C FFFF  FFFF     219   otdrb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0330 FFFF  FFFF     220   otdrb @rr2,@rr4
             **** ERROR   91
0334 FFFF  FFFF     221   otdrb @rr2,#5,r6
             **** ERROR   91
0338 FFFF  FFFF     222   otir @rr2,@r5,r6
             **** ERROR   91
033C 3B22  0650     223   otir @r5,@rr2,r6
0340 FFFF  FFFF     224   otir @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0344 FFFF  FFFF     225   otir @rr2,@rr4
             **** ERROR   91
0348 FFFF  FFFF     226   otir @rr2,#5,r6
             **** ERROR   91
034C FFFF  FFFF     227   otirb @rr2,@r5,r6
             **** ERROR   91
0350 3A22  0650     228   otirb @r5,@rr2,r6
0354 FFFF  FFFF     229   otirb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0358 FFFF  FFFF     230   otirb @rr2,@rr4
             **** ERROR   91
035C FFFF  FFFF     231   otirb @rr2,#5,r6
             **** ERROR   91
0360 3B59  0628     232   sind @rr2,@r5,r6
0364 FFFF  FFFF     233   sind @r5,@rr2,r6
             **** ERROR   91
0368 3B09  0628     234   sind @rr2,@r0,r6
             **** ERROR   92
036C FFFF  FFFF     235   sind @rr2,@rr4
             **** ERROR   91
0370 FFFF  FFFF     236   sind @rr2,#5,r6
             **** ERROR   91
0374 3A59  0628     237   sindb @rr2,@r5,r6
0378 FFFF  FFFF     238   sindb @r5,@rr2,r6
             **** ERROR   91
037C 3A09  0628     239   sindb @rr2,@r0,r6
             **** ERROR   92
0380 FFFF  FFFF     240   sindb @rr2,@rr4
             **** ERROR   91
0384 FFFF  FFFF     241   sindb @rr2,#5,r6
             **** ERROR   91
0388 3B51  0628     242   sini @rr2,@r5,r6
038C FFFF  FFFF     243   sini @r5,@rr2,r6
             **** ERROR   91
0390 3B01  0628     244   sini @rr2,@r0,r6
             **** ERROR   92
0394 FFFF  FFFF     245   sini @rr2,@rr4
             **** ERROR   91
0398 FFFF  FFFF     246   sini @rr2,#5,r6
             **** ERROR   91
039C 3A51  0628     247   sinib @rr2,@r5,r6
03A0 FFFF  FFFF     248   sinib @r5,@rr2,r6
             **** ERROR   91
03A4 3A01  0628     249   sinib @rr2,@r0,r6
             **** ERROR   92
03A8 FFFF  FFFF     250   sinib @rr2,@rr4
             **** ERROR   91
03AC FFFF  FFFF     251   sinib @rr2,#5,r6
             **** ERROR   91
03B0 3B59  0620     252   sindr @rr2,@r5,r6
03B4 FFFF  FFFF     253   sindr @r5,@rr2,r6
             **** ERROR   91
03B8 3B09  0620     254   sindr @rr2,@r0,r6
             **** ERROR   92
03BC FFFF  FFFF     255   sindr @rr2,@rr4
             **** ERROR   91
03C0 FFFF  FFFF     256   sindr @rr2,#5,r6
             **** ERROR   91
03C4 3A59  0620     257   sindrb @rr2,@r5,r6
03C8 FFFF  FFFF     258   sindrb @r5,@rr2,r6
             **** ERROR   91
03CC 3A09  0620     259   sindrb @rr2,@r0,r6
             **** ERROR   92
03D0 FFFF  FFFF     260   sindrb @rr2,@rr4
             **** ERROR   91
03D4 FFFF  FFFF     261   sindrb @rr2,#5,r6
             **** ERROR   91
03D8 3B51  0620     262   sinir @rr2,@r5,r6
03DC FFFF  FFFF     263   sinir @r5,@rr2,r6
             **** ERROR   91
03E0 3B01  0620     264   sinir @rr2,@r0,r6
             **** ERROR   92
03E4 FFFF  FFFF     265   sinir @rr2,@rr4
             **** ERROR   91
03E8 FFFF  FFFF     266   sinir @rr2,#5,r6
             **** ERROR   91
03EC 3A51  0620     267   sinirb @rr2,@r5,r6
03F0 FFFF  FFFF     268   sinirb @r5,@rr2,r6
             **** ERROR   91
03F4 3A01  0620     269   sinirb @rr2,@r0,r6
             **** ERROR   92
03F8 FFFF  FFFF     270   sinirb @rr2,@rr4
             **** ERROR   91
03FC FFFF  FFFF     271   sinirb @rr2,#5,r6
             **** ERROR   91
0400 FFFF  FFFF     272   soutd @rr2,@r5,r6
             **** ERROR   91
0404 3B2B  0658     273   soutd @r5,@rr2,r6
0408 FFFF  FFFF     274   soutd @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
040C FFFF  FFFF     275   soutd @rr2,@rr4
             **** ERROR   91
0410 FFFF  FFFF     276   soutd @rr2,#5,r6
             **** ERROR   91
0414 FFFF  FFFF     277   soutdb @rr2,@r5,r6
             **** ERROR   91
0418 3A2B  0658     278   soutdb @r5,@rr2,r6
041C FFFF  FFFF     279   soutdb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0420 FFFF  FFFF     280   soutdb @rr2,@rr4
             **** ERROR   91
0424 FFFF  FFFF     281   soutdb @rr2,#5,r6
             **** ERROR   91
0428 FFFF  FFFF     282   souti @rr2,@r5,r6
             **** ERROR   91
042C 3B23  0658     283   souti @r5,@rr2,r6
0430 FFFF  FFFF     284   souti @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0434 FFFF  FFFF     285   souti @rr2,@rr4
             **** ERROR   91
0438 FFFF  FFFF     286   souti @rr2,#5,r6
             **** ERROR   91
043C FFFF  FFFF     287   soutib @rr2,@r5,r6
             **** ERROR   91
0440 3A23  0658     288   soutib @r5,@rr2,r6
0444 FFFF  FFFF     289   soutib @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0448 FFFF  FFFF     290   soutib @rr2,@rr4
             **** ERROR   91
044C FFFF  FFFF     291   soutib @rr2,#5,r6
             **** ERROR   91
0450 FFFF  FFFF     292   sotdr @rr2,@r5,r6
             **** ERROR   91
0454 3B2B  0650     293   sotdr @r5,@rr2,r6
0458 FFFF  FFFF     294   sotdr @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
045C FFFF  FFFF     295   sotdr @rr2,@rr4
             **** ERROR   91
0460 FFFF  FFFF     296   sotdr @rr2,#5,r6
             **** ERROR   91
0464 FFFF  FFFF     297   sotdrb @rr2,@r5,r6
             **** ERROR   91
0468 3A2B  0650     298   sotdrb @r5,@rr2,r6
046C FFFF  FFFF     299   sotdrb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0470 FFFF  FFFF     300   sotdrb @rr2,@rr4
             **** ERROR   91
0474 FFFF  FFFF     301   sotdrb @rr2,#5,r6
             **** ERROR   91
0478 FFFF  FFFF     302   sotir @rr2,@r5,r6
             **** ERROR   91
047C 3B23  0650     303   sotir @r5,@rr2,r6
0480 FFFF  FFFF     304   sotir @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0484 FFFF  FFFF     305   sotir @rr2,@rr4
             **** ERROR   91
0488 FFFF  FFFF     306   sotir @rr2,#5,r6
             **** ERROR   91
048C FFFF  FFFF     307   sotirb @rr2,@r5,r6
             **** ERROR   91
0490 3A23  0650     308   sotirb @r5,@rr2,r6
0494 FFFF  FFFF     309   sotirb @rr2,@r0,r6
             **** ERROR   92
             **** ERROR   91
0498 FFFF  FFFF     310   sotirb @rr2,@rr4
             **** ERROR   91
049C FFFF  FFFF     311   sotirb @rr2,#5,r6
             **** ERROR   91
04A0 B34B  0600     312   sda r4,r6
04A4 B34B  0000     313   sda r4,r0
04A8 FFFF  FFFF     314   sda r4,#2
             **** ERROR   91
04AC FFFF  FFFF     315   sda r4,rr6
             **** ERROR   91
04B0 FFFF  FFFF     316   sda r4
             **** ERROR   91
04B4 B34B  0600     317   sda r4,r6
04B8 FFFF  FFFF     318   sda rh4,r6
             **** ERROR   91
04BC FFFF  FFFF     319   sda rr4,r6
             **** ERROR   91
04C0 B24B  0600     320   sdab rh4,r6
04C4 B24B  0000     321   sdab rh4,r0
04C8 FFFF  FFFF     322   sdab rh4,#2
             **** ERROR   91
04CC FFFF  FFFF     323   sdab rh4,rr6
             **** ERROR   91
04D0 FFFF  FFFF     324   sdab rh4
             **** ERROR   91
04D4 FFFF  FFFF     325   sdab r4,r6
             **** ERROR   91
04D8 B24B  0600     326   sdab rh4,r6
04DC FFFF  FFFF     327   sdab rr4,r6
             **** ERROR   91
04E0 B34F  0600     328   sdal rr4,r6
04E4 B34F  0000     329   sdal rr4,r0
04E8 FFFF  FFFF     330   sdal rr4,#2
             **** ERROR   91
04EC FFFF  FFFF     331   sdal rr4,rr6
             **** ERROR   91
04F0 FFFF  FFFF     332   sdal rr4
             **** ERROR   91
04F4 FFFF  FFFF     333   sdal r4,r6
             **** ERROR   91
04F8 FFFF  FFFF     334   sdal rh4,r6
             **** ERROR   91
04FC B34F  0600     335   sdal rr4,r6
0500 B343  0600     336   sdl r4,r6
0504 B343  0000     337   sdl r4,r0
0508 FFFF  FFFF     338   sdl r4,#2
             **** ERROR   91
050C FFFF  FFFF     339   sdl r4,rr6
             **** ERROR   91
0510 FFFF  FFFF     340   sdl r4
             **** ERROR   91
0514 B343  0600     341   sdl r4,r6
0518 FFFF  FFFF     342   sdl rh4,r6
             **** ERROR   91
051C FFFF  FFFF     343   sdl rr4,r6
             **** ERROR   91
0520 B2C3  0600     344   sdlb rl4,r6
0524 B2C3  0000     345   sdlb rl4,r0
0528 FFFF  FFFF     346   sdlb rl4,#2
             **** ERROR   91
052C FFFF  FFFF     347   sdlb rl4,rr6
             **** ERROR   91
0530 FFFF  FFFF     348   sdlb rl4
             **** ERROR   91
0534 FFFF  FFFF     349   sdlb r4,r6
             **** ERROR   91
0538 B243  0600     350   sdlb rh4,r6
053C FFFF  FFFF     351   sdlb rr4,r6
             **** ERROR   91
0540 B347  0600     352   sdll rr4,r6
0544 B347  0000     353   sdll rr4,r0
0548 FFFF  FFFF     354   sdll rr4,#2
             **** ERROR   91
054C FFFF  FFFF     355   sdll rr4,rr6
             **** ERROR   91
0550 FFFF  FFFF     356   sdll rr4
             **** ERROR   91
0554 FFFF  FFFF     357   sdll r4,r6
             **** ERROR   91
0558 FFFF  FFFF     358   sdll rh4,r6
             **** ERROR   91
055C B347  0600     359   sdll rr4,r6
0560 1C41  0100     360   ldm r1,@rr4,#1
0564 1C49  0100     361   ldm @rr4,r1,#1
0568 5C01  0100     362   ldm r1,other,#1
056C 8100' 0000' 
0570 5C09  0100     363   ldm other,r1,#1
0574 8100' 0000' 
0578 5C51  0100     364   ldm r1,other(r5),#1
057C 8100' 0000' 
0580 5C59  0100     365   ldm other(r5),r1,#1
0584 8100' 0000' 
0588 1C41  0102     366   ldm r1,@rr4,#3
058C 1C49  0102     367   ldm @rr4,r1,#3
0590 5C01  0102     368   ldm r1,other,#3
0594 8100' 0000' 
0598 5C09  0102     369   ldm other,r1,#3
059C 8100' 0000' 
05A0 5C51  0102     370   ldm r1,other(r5),#3
05A4 8100' 0000' 
05A8 5C59  0102     371   ldm other(r5),r1,#3
05AC 8100' 0000' 
05B0 1C41  010F     372   ldm r1,@rr4,#16
05B4 1C49  010F     373   ldm @rr4,r1,#16
05B8 5C01  010F     374   ldm r1,other,#16
05BC 8100' 0000' 
05C0 5C09  010F     375   ldm other,r1,#16
05C4 8100' 0000' 
05C8 5C51  010F     376   ldm r1,other(r5),#16
05CC 8100' 0000' 
05D0 5C59  010F     377   ldm other(r5),r1,#16
05D4 8100' 0000' 
05D8 1C41  0100     378   ldm r1,@rr4,#17
             **** ERROR  120
05DC 1C49  0100     379   ldm @rr4,r1,#17
             **** ERROR  120
05E0 5C01  0100     380   ldm r1,other,#17
             **** ERROR  120
05E4 8100' 0000' 
05E8 5C09  0100     381   ldm other,r1,#17
             **** ERROR  120
05EC 8100' 0000' 
05F0 5C51  0100     382   ldm r1,other(r5),#17
             **** ERROR  120
05F4 8100' 0000' 
05F8 5C59  0100     383   ldm other(r5),r1,#17
             **** ERROR  120
05FC 8100' 0000' 
0600 1C41  0100     384   ldm r1,@rr4,#0
             **** ERROR  120
0604 1C49  0100     385   ldm @rr4,r1,#0
             **** ERROR  120
0608 5C01  0100     386   ldm r1,other,#0
             **** ERROR  120
060C 8100' 0000' 
0610 5C09  0100     387   ldm other,r1,#0
             **** ERROR  120
0614 8100' 0000' 
0618 5C51  0100     388   ldm r1,other(r5),#0
             **** ERROR  120
061C 8100' 0000' 
0620 5C59  0100     389   ldm other(r5),r1,#0
             **** ERROR  120
0624 8100' 0000' 
0628 1C41  0E02     390   ldm r14,@rr4,#3
062C FFFF  FFFF     391   ldm rr2,@rr4,#2
             **** ERROR   91
0630 F119           392   djnzb rh1,back
             **** ERROR   94
0632 FFFF  FFFF     393   djnzb r1,back
             **** ERROR   91
0636 FFFF  FFFF     394   djnz rh1,back
             **** ERROR   91
063A F91E           395   dbjnz rl1,back
             **** ERROR   94
                    396   clrl rr4
             **** ERROR   91
                    397   clrl r4
             **** ERROR   91
                    398   clrl other
             **** ERROR   91
                    399   clrl @r4
             **** ERROR   91
063C 7D15           400   ldctl r1,psap
063E 7D1D           401   ldctl psap,r1
0640 7D17           402   ldctl r1,nsp
0642 7D1F           403   ldctl nsp,r1
0644 7D14           404   ldctl r1,psapseg
0646 7D17           405   ldctl r1,nspoff
0648 5E08  8000'    406   jp nt,back
064C 0000' 
064E 9E08           407   ret nt
0650 AF48           408   tcc nt,r4
0652 E001           409   IF nt THEN
             **** ERROR   92
             **** ERROR   94
0654 8D07           410   nop
                    411   FI
0656 E8D4           412   jr nt,back
             **** ERROR  120
             **** ERROR   94
0658 FFFF  FFFF     413   fldm 
             **** ERROR   91
065C FFFF  FFFF     414   fldm f0
             **** ERROR   91
0660 FFFF  FFFF     415   fldm ff2
             **** ERROR   91
0664 FFFF  FFFF     416   fldm r4
             **** ERROR   91
0668 FFFF  FFFF     417   fldm @r4
             **** ERROR   91
066C FFFF  FFFF     418   fldm f0,@r4
             **** ERROR   91
0670 FFFF  FFFF     419   fldm @r4,f0
             **** ERROR   91
0674 FFFF  FFFF     420   fldm f0,@r4,#2
             **** ERROR   91
0678 FFFF  FFFF     421   fldm @r4,f0,#2
             **** ERROR   91
067C 4F04  8039     422   fldm f0,other,#2
0680 8100' 0000' 
0684 FFFF  FFFF     423   fldm ff4,@r4,#3
             **** ERROR   91
0688 8F08  8439     424   fldm f0,r4,#2
068C FFFF  FFFF     425   fld ff2,ff2
             **** ERROR   91
0690 FFFF  FFFF     426   fld ff2,ff4
             **** ERROR   91
0694 FFFF  FFFF     427   fld ff2,f1
             **** ERROR   91
0698 FFFF  FFFF     428   fld ff2,@r4
             **** ERROR   91
069C FFFF  FFFF     429   fld ff4,ff2
             **** ERROR   91
06A0 FFFF  FFFF     430   fld ff4,ff4
             **** ERROR   91
06A4 FFFF  FFFF     431   fld ff4,f1
             **** ERROR   91
06A8 FFFF  FFFF     432   fld ff4,@r4
             **** ERROR   91
06AC FFFF  FFFF     433   fld f0,ff2
             **** ERROR   91
06B0 FFFF  FFFF     434   fld f0,ff4
             **** ERROR   91
06B4 8E04  8100     435   fld f0,f1
06B8 FFFF  FFFF     436   fld f0,@r4
             **** ERROR   91
                    437 fwd:
06BC 9E08           438   ret
06BE 04  
06BE                439 END tproc
                    440 END t

 292 errors
Assembly complete
