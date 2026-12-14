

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
0000 BB4A  0626      15   cpsd @r2,@r4,r6,eq
0004 BB4A  0628      16   cpsd @r2,@r4,r6,nt
0008 BB4A  0627      17   cpsd @r2,@r4,r6,ult
000C BB4A  062E      18   cpsd @r2,@r4,r6,nz
0010 FFFF  FFFF      19   cpsd @r2,@r4,r6
             **** ERROR   91
0014 FFFF  FFFF      20   cpsd rh1,@r4,r6,eq
             **** ERROR   91
0018 FFFF  FFFF      21   cpsd @r2,@r4,rr6,eq
             **** ERROR   91
001C BA4A  0626      22   cpsdb @r2,@r4,r6,eq
0020 BA4A  0628      23   cpsdb @r2,@r4,r6,nt
0024 BA4A  0627      24   cpsdb @r2,@r4,r6,ult
0028 BA4A  062E      25   cpsdb @r2,@r4,r6,nz
002C FFFF  FFFF      26   cpsdb @r2,@r4,r6
             **** ERROR   91
0030 FFFF  FFFF      27   cpsdb rh1,@r4,r6,eq
             **** ERROR   91
0034 FFFF  FFFF      28   cpsdb @r2,@r4,rr6,eq
             **** ERROR   91
0038 BB42  0626      29   cpsi @r2,@r4,r6,eq
003C BB42  0628      30   cpsi @r2,@r4,r6,nt
0040 BB42  0627      31   cpsi @r2,@r4,r6,ult
0044 BB42  062E      32   cpsi @r2,@r4,r6,nz
0048 FFFF  FFFF      33   cpsi @r2,@r4,r6
             **** ERROR   91
004C FFFF  FFFF      34   cpsi rh1,@r4,r6,eq
             **** ERROR   91
0050 FFFF  FFFF      35   cpsi @r2,@r4,rr6,eq
             **** ERROR   91
0054 BA42  0626      36   cpsib @r2,@r4,r6,eq
0058 BA42  0628      37   cpsib @r2,@r4,r6,nt
005C BA42  0627      38   cpsib @r2,@r4,r6,ult
0060 BA42  062E      39   cpsib @r2,@r4,r6,nz
0064 FFFF  FFFF      40   cpsib @r2,@r4,r6
             **** ERROR   91
0068 FFFF  FFFF      41   cpsib rh1,@r4,r6,eq
             **** ERROR   91
006C FFFF  FFFF      42   cpsib @r2,@r4,rr6,eq
             **** ERROR   91
0070 BB4E  0626      43   cpsdr @r2,@r4,r6,eq
0074 BB4E  0628      44   cpsdr @r2,@r4,r6,nt
0078 BB4E  0627      45   cpsdr @r2,@r4,r6,ult
007C BB4E  062E      46   cpsdr @r2,@r4,r6,nz
0080 FFFF  FFFF      47   cpsdr @r2,@r4,r6
             **** ERROR   91
0084 FFFF  FFFF      48   cpsdr rh1,@r4,r6,eq
             **** ERROR   91
0088 FFFF  FFFF      49   cpsdr @r2,@r4,rr6,eq
             **** ERROR   91
008C BA4E  0626      50   cpsdrb @r2,@r4,r6,eq
0090 BA4E  0628      51   cpsdrb @r2,@r4,r6,nt
0094 BA4E  0627      52   cpsdrb @r2,@r4,r6,ult
0098 BA4E  062E      53   cpsdrb @r2,@r4,r6,nz
009C FFFF  FFFF      54   cpsdrb @r2,@r4,r6
             **** ERROR   91
00A0 FFFF  FFFF      55   cpsdrb rh1,@r4,r6,eq
             **** ERROR   91
00A4 FFFF  FFFF      56   cpsdrb @r2,@r4,rr6,eq
             **** ERROR   91
00A8 BB46  0626      57   cpsir @r2,@r4,r6,eq
00AC BB46  0628      58   cpsir @r2,@r4,r6,nt
00B0 BB46  0627      59   cpsir @r2,@r4,r6,ult
00B4 BB46  062E      60   cpsir @r2,@r4,r6,nz
00B8 FFFF  FFFF      61   cpsir @r2,@r4,r6
             **** ERROR   91
00BC FFFF  FFFF      62   cpsir rh1,@r4,r6,eq
             **** ERROR   91
00C0 FFFF  FFFF      63   cpsir @r2,@r4,rr6,eq
             **** ERROR   91
00C4 BA46  0626      64   cpsirb @r2,@r4,r6,eq
00C8 BA46  0628      65   cpsirb @r2,@r4,r6,nt
00CC BA46  0627      66   cpsirb @r2,@r4,r6,ult
00D0 BA46  062E      67   cpsirb @r2,@r4,r6,nz
00D4 FFFF  FFFF      68   cpsirb @r2,@r4,r6
             **** ERROR   91
00D8 FFFF  FFFF      69   cpsirb rh1,@r4,r6,eq
             **** ERROR   91
00DC FFFF  FFFF      70   cpsirb @r2,@r4,rr6,eq
             **** ERROR   91
00E0 BB49  0628      71   ldd @r2,@r4,r6
00E4 BB49  0028      72   ldd @r2,@r4,r0
00E8 FFFF  FFFF      73   ldd @r2,@r4
             **** ERROR   91
00EC FFFF  FFFF      74   ldd r1,@r4,r6
             **** ERROR   91
00F0 FFFF  FFFF      75   ldd @r2,@r4,#3
             **** ERROR   91
00F4 BA49  0628      76   lddb @r2,@r4,r6
00F8 BA49  0028      77   lddb @r2,@r4,r0
00FC FFFF  FFFF      78   lddb @r2,@r4
             **** ERROR   91
0100 FFFF  FFFF      79   lddb r1,@r4,r6
             **** ERROR   91
0104 FFFF  FFFF      80   lddb @r2,@r4,#3
             **** ERROR   91
0108 BB41  0628      81   ldi @r2,@r4,r6
010C BB41  0028      82   ldi @r2,@r4,r0
0110 FFFF  FFFF      83   ldi @r2,@r4
             **** ERROR   91
0114 FFFF  FFFF      84   ldi r1,@r4,r6
             **** ERROR   91
0118 FFFF  FFFF      85   ldi @r2,@r4,#3
             **** ERROR   91
011C BA41  0628      86   ldib @r2,@r4,r6
0120 BA41  0028      87   ldib @r2,@r4,r0
0124 FFFF  FFFF      88   ldib @r2,@r4
             **** ERROR   91
0128 FFFF  FFFF      89   ldib r1,@r4,r6
             **** ERROR   91
012C FFFF  FFFF      90   ldib @r2,@r4,#3
             **** ERROR   91
0130 BB49  0620      91   lddr @r2,@r4,r6
0134 BB49  0020      92   lddr @r2,@r4,r0
0138 FFFF  FFFF      93   lddr @r2,@r4
             **** ERROR   91
013C FFFF  FFFF      94   lddr r1,@r4,r6
             **** ERROR   91
0140 FFFF  FFFF      95   lddr @r2,@r4,#3
             **** ERROR   91
0144 BA49  0620      96   lddrb @r2,@r4,r6
0148 BA49  0020      97   lddrb @r2,@r4,r0
014C FFFF  FFFF      98   lddrb @r2,@r4
             **** ERROR   91
0150 FFFF  FFFF      99   lddrb r1,@r4,r6
             **** ERROR   91
0154 FFFF  FFFF     100   lddrb @r2,@r4,#3
             **** ERROR   91
0158 BB41  0620     101   ldir @r2,@r4,r6
015C BB41  0020     102   ldir @r2,@r4,r0
0160 FFFF  FFFF     103   ldir @r2,@r4
             **** ERROR   91
0164 FFFF  FFFF     104   ldir r1,@r4,r6
             **** ERROR   91
0168 FFFF  FFFF     105   ldir @r2,@r4,#3
             **** ERROR   91
016C BA41  0620     106   ldirb @r2,@r4,r6
0170 BA41  0020     107   ldirb @r2,@r4,r0
0174 FFFF  FFFF     108   ldirb @r2,@r4
             **** ERROR   91
0178 FFFF  FFFF     109   ldirb r1,@r4,r6
             **** ERROR   91
017C FFFF  FFFF     110   ldirb @r2,@r4,#3
             **** ERROR   91
0180 B828  0640     111   trdb @r2,@r4,r6
0184 B828  0040     112   trdb @r2,@r4,r0
0188 FFFF  FFFF     113   trdb @r2,@r4
             **** ERROR   91
018C FFFF  FFFF     114   trdb r1,@r4,r6
             **** ERROR   91
0190 FFFF  FFFF     115   trdb @r2,@r4,#3
             **** ERROR   91
0194 B820  0640     116   trib @r2,@r4,r6
0198 B820  0040     117   trib @r2,@r4,r0
019C FFFF  FFFF     118   trib @r2,@r4
             **** ERROR   91
01A0 FFFF  FFFF     119   trib r1,@r4,r6
             **** ERROR   91
01A4 FFFF  FFFF     120   trib @r2,@r4,#3
             **** ERROR   91
01A8 B82C  0640     121   trdrb @r2,@r4,r6
01AC B82C  0040     122   trdrb @r2,@r4,r0
01B0 FFFF  FFFF     123   trdrb @r2,@r4
             **** ERROR   91
01B4 FFFF  FFFF     124   trdrb r1,@r4,r6
             **** ERROR   91
01B8 FFFF  FFFF     125   trdrb @r2,@r4,#3
             **** ERROR   91
01BC B824  0640     126   trirb @r2,@r4,r6
01C0 B824  0040     127   trirb @r2,@r4,r0
01C4 FFFF  FFFF     128   trirb @r2,@r4
             **** ERROR   91
01C8 FFFF  FFFF     129   trirb r1,@r4,r6
             **** ERROR   91
01CC FFFF  FFFF     130   trirb @r2,@r4,#3
             **** ERROR   91
01D0 B82A  0640     131   trtdb @r2,@r4,r6
01D4 B82A  0040     132   trtdb @r2,@r4,r0
01D8 FFFF  FFFF     133   trtdb @r2,@r4
             **** ERROR   91
01DC FFFF  FFFF     134   trtdb r1,@r4,r6
             **** ERROR   91
01E0 FFFF  FFFF     135   trtdb @r2,@r4,#3
             **** ERROR   91
01E4 B822  0640     136   trtib @r2,@r4,r6
01E8 B822  0040     137   trtib @r2,@r4,r0
01EC FFFF  FFFF     138   trtib @r2,@r4
             **** ERROR   91
01F0 FFFF  FFFF     139   trtib r1,@r4,r6
             **** ERROR   91
01F4 FFFF  FFFF     140   trtib @r2,@r4,#3
             **** ERROR   91
01F8 B82E  064E     141   trtdrb @r2,@r4,r6
01FC B82E  004E     142   trtdrb @r2,@r4,r0
0200 FFFF  FFFF     143   trtdrb @r2,@r4
             **** ERROR   91
0204 FFFF  FFFF     144   trtdrb r1,@r4,r6
             **** ERROR   91
0208 FFFF  FFFF     145   trtdrb @r2,@r4,#3
             **** ERROR   91
020C B826  064E     146   trtirb @r2,@r4,r6
0210 B826  004E     147   trtirb @r2,@r4,r0
0214 FFFF  FFFF     148   trtirb @r2,@r4
             **** ERROR   91
0218 FFFF  FFFF     149   trtirb r1,@r4,r6
             **** ERROR   91
021C FFFF  FFFF     150   trtirb @r2,@r4,#3
             **** ERROR   91
0220 3B58  0628     151   ind @r2,@r5,r6
0224 3B28  0658     152   ind @r5,@r2,r6
0228 3B08  0628     153   ind @r2,@r0,r6
             **** ERROR   92
022C FFFF  FFFF     154   ind @r2,@r4
             **** ERROR   91
0230 FFFF  FFFF     155   ind @r2,#5,r6
             **** ERROR   91
0234 3A58  0628     156   indb @r2,@r5,r6
0238 3A28  0658     157   indb @r5,@r2,r6
023C 3A08  0628     158   indb @r2,@r0,r6
             **** ERROR   92
0240 FFFF  FFFF     159   indb @r2,@r4
             **** ERROR   91
0244 FFFF  FFFF     160   indb @r2,#5,r6
             **** ERROR   91
0248 3B50  0628     161   ini @r2,@r5,r6
024C 3B20  0658     162   ini @r5,@r2,r6
0250 3B00  0628     163   ini @r2,@r0,r6
             **** ERROR   92
0254 FFFF  FFFF     164   ini @r2,@r4
             **** ERROR   91
0258 FFFF  FFFF     165   ini @r2,#5,r6
             **** ERROR   91
025C 3A50  0628     166   inib @r2,@r5,r6
0260 3A20  0658     167   inib @r5,@r2,r6
0264 3A00  0628     168   inib @r2,@r0,r6
             **** ERROR   92
0268 FFFF  FFFF     169   inib @r2,@r4
             **** ERROR   91
026C FFFF  FFFF     170   inib @r2,#5,r6
             **** ERROR   91
0270 3B58  0620     171   indr @r2,@r5,r6
0274 3B28  0650     172   indr @r5,@r2,r6
0278 3B08  0620     173   indr @r2,@r0,r6
             **** ERROR   92
027C FFFF  FFFF     174   indr @r2,@r4
             **** ERROR   91
0280 FFFF  FFFF     175   indr @r2,#5,r6
             **** ERROR   91
0284 3A58  0620     176   indrb @r2,@r5,r6
0288 3A28  0650     177   indrb @r5,@r2,r6
028C 3A08  0620     178   indrb @r2,@r0,r6
             **** ERROR   92
0290 FFFF  FFFF     179   indrb @r2,@r4
             **** ERROR   91
0294 FFFF  FFFF     180   indrb @r2,#5,r6
             **** ERROR   91
0298 3B50  0620     181   inir @r2,@r5,r6
029C 3B20  0650     182   inir @r5,@r2,r6
02A0 3B00  0620     183   inir @r2,@r0,r6
             **** ERROR   92
02A4 FFFF  FFFF     184   inir @r2,@r4
             **** ERROR   91
02A8 FFFF  FFFF     185   inir @r2,#5,r6
             **** ERROR   91
02AC 3A50  0620     186   inirb @r2,@r5,r6
02B0 3A20  0650     187   inirb @r5,@r2,r6
02B4 3A00  0620     188   inirb @r2,@r0,r6
             **** ERROR   92
02B8 FFFF  FFFF     189   inirb @r2,@r4
             **** ERROR   91
02BC FFFF  FFFF     190   inirb @r2,#5,r6
             **** ERROR   91
02C0 3B5A  0628     191   outd @r2,@r5,r6
02C4 3B2A  0658     192   outd @r5,@r2,r6
02C8 3B0A  0628     193   outd @r2,@r0,r6
             **** ERROR   92
02CC FFFF  FFFF     194   outd @r2,@r4
             **** ERROR   91
02D0 FFFF  FFFF     195   outd @r2,#5,r6
             **** ERROR   91
02D4 3A5A  0628     196   outdb @r2,@r5,r6
02D8 3A2A  0658     197   outdb @r5,@r2,r6
02DC 3A0A  0628     198   outdb @r2,@r0,r6
             **** ERROR   92
02E0 FFFF  FFFF     199   outdb @r2,@r4
             **** ERROR   91
02E4 FFFF  FFFF     200   outdb @r2,#5,r6
             **** ERROR   91
02E8 3B52  0628     201   outi @r2,@r5,r6
02EC 3B22  0658     202   outi @r5,@r2,r6
02F0 3B02  0628     203   outi @r2,@r0,r6
             **** ERROR   92
02F4 FFFF  FFFF     204   outi @r2,@r4
             **** ERROR   91
02F8 FFFF  FFFF     205   outi @r2,#5,r6
             **** ERROR   91
02FC 3A52  0628     206   outib @r2,@r5,r6
0300 3A22  0658     207   outib @r5,@r2,r6
0304 3A02  0628     208   outib @r2,@r0,r6
             **** ERROR   92
0308 FFFF  FFFF     209   outib @r2,@r4
             **** ERROR   91
030C FFFF  FFFF     210   outib @r2,#5,r6
             **** ERROR   91
0310 3B5A  0620     211   otdr @r2,@r5,r6
0314 3B2A  0650     212   otdr @r5,@r2,r6
0318 3B0A  0620     213   otdr @r2,@r0,r6
             **** ERROR   92
031C FFFF  FFFF     214   otdr @r2,@r4
             **** ERROR   91
0320 FFFF  FFFF     215   otdr @r2,#5,r6
             **** ERROR   91
0324 3A5A  0620     216   otdrb @r2,@r5,r6
0328 3A2A  0650     217   otdrb @r5,@r2,r6
032C 3A0A  0620     218   otdrb @r2,@r0,r6
             **** ERROR   92
0330 FFFF  FFFF     219   otdrb @r2,@r4
             **** ERROR   91
0334 FFFF  FFFF     220   otdrb @r2,#5,r6
             **** ERROR   91
0338 3B52  0620     221   otir @r2,@r5,r6
033C 3B22  0650     222   otir @r5,@r2,r6
0340 3B02  0620     223   otir @r2,@r0,r6
             **** ERROR   92
0344 FFFF  FFFF     224   otir @r2,@r4
             **** ERROR   91
0348 FFFF  FFFF     225   otir @r2,#5,r6
             **** ERROR   91
034C 3A52  0620     226   otirb @r2,@r5,r6
0350 3A22  0650     227   otirb @r5,@r2,r6
0354 3A02  0620     228   otirb @r2,@r0,r6
             **** ERROR   92
0358 FFFF  FFFF     229   otirb @r2,@r4
             **** ERROR   91
035C FFFF  FFFF     230   otirb @r2,#5,r6
             **** ERROR   91
0360 3B59  0628     231   sind @r2,@r5,r6
0364 3B29  0658     232   sind @r5,@r2,r6
0368 3B09  0628     233   sind @r2,@r0,r6
             **** ERROR   92
036C FFFF  FFFF     234   sind @r2,@r4
             **** ERROR   91
0370 FFFF  FFFF     235   sind @r2,#5,r6
             **** ERROR   91
0374 3A59  0628     236   sindb @r2,@r5,r6
0378 3A29  0658     237   sindb @r5,@r2,r6
037C 3A09  0628     238   sindb @r2,@r0,r6
             **** ERROR   92
0380 FFFF  FFFF     239   sindb @r2,@r4
             **** ERROR   91
0384 FFFF  FFFF     240   sindb @r2,#5,r6
             **** ERROR   91
0388 3B51  0628     241   sini @r2,@r5,r6
038C 3B21  0658     242   sini @r5,@r2,r6
0390 3B01  0628     243   sini @r2,@r0,r6
             **** ERROR   92
0394 FFFF  FFFF     244   sini @r2,@r4
             **** ERROR   91
0398 FFFF  FFFF     245   sini @r2,#5,r6
             **** ERROR   91
039C 3A51  0628     246   sinib @r2,@r5,r6
03A0 3A21  0658     247   sinib @r5,@r2,r6
03A4 3A01  0628     248   sinib @r2,@r0,r6
             **** ERROR   92
03A8 FFFF  FFFF     249   sinib @r2,@r4
             **** ERROR   91
03AC FFFF  FFFF     250   sinib @r2,#5,r6
             **** ERROR   91
03B0 3B59  0620     251   sindr @r2,@r5,r6
03B4 3B29  0650     252   sindr @r5,@r2,r6
03B8 3B09  0620     253   sindr @r2,@r0,r6
             **** ERROR   92
03BC FFFF  FFFF     254   sindr @r2,@r4
             **** ERROR   91
03C0 FFFF  FFFF     255   sindr @r2,#5,r6
             **** ERROR   91
03C4 3A59  0620     256   sindrb @r2,@r5,r6
03C8 3A29  0650     257   sindrb @r5,@r2,r6
03CC 3A09  0620     258   sindrb @r2,@r0,r6
             **** ERROR   92
03D0 FFFF  FFFF     259   sindrb @r2,@r4
             **** ERROR   91
03D4 FFFF  FFFF     260   sindrb @r2,#5,r6
             **** ERROR   91
03D8 3B51  0620     261   sinir @r2,@r5,r6
03DC 3B21  0650     262   sinir @r5,@r2,r6
03E0 3B01  0620     263   sinir @r2,@r0,r6
             **** ERROR   92
03E4 FFFF  FFFF     264   sinir @r2,@r4
             **** ERROR   91
03E8 FFFF  FFFF     265   sinir @r2,#5,r6
             **** ERROR   91
03EC 3A51  0620     266   sinirb @r2,@r5,r6
03F0 3A21  0650     267   sinirb @r5,@r2,r6
03F4 3A01  0620     268   sinirb @r2,@r0,r6
             **** ERROR   92
03F8 FFFF  FFFF     269   sinirb @r2,@r4
             **** ERROR   91
03FC FFFF  FFFF     270   sinirb @r2,#5,r6
             **** ERROR   91
0400 3B5B  0628     271   soutd @r2,@r5,r6
0404 3B2B  0658     272   soutd @r5,@r2,r6
0408 3B0B  0628     273   soutd @r2,@r0,r6
             **** ERROR   92
040C FFFF  FFFF     274   soutd @r2,@r4
             **** ERROR   91
0410 FFFF  FFFF     275   soutd @r2,#5,r6
             **** ERROR   91
0414 3A5B  0628     276   soutdb @r2,@r5,r6
0418 3A2B  0658     277   soutdb @r5,@r2,r6
041C 3A0B  0628     278   soutdb @r2,@r0,r6
             **** ERROR   92
0420 FFFF  FFFF     279   soutdb @r2,@r4
             **** ERROR   91
0424 FFFF  FFFF     280   soutdb @r2,#5,r6
             **** ERROR   91
0428 3B53  0628     281   souti @r2,@r5,r6
042C 3B23  0658     282   souti @r5,@r2,r6
0430 3B03  0628     283   souti @r2,@r0,r6
             **** ERROR   92
0434 FFFF  FFFF     284   souti @r2,@r4
             **** ERROR   91
0438 FFFF  FFFF     285   souti @r2,#5,r6
             **** ERROR   91
043C 3A53  0628     286   soutib @r2,@r5,r6
0440 3A23  0658     287   soutib @r5,@r2,r6
0444 3A03  0628     288   soutib @r2,@r0,r6
             **** ERROR   92
0448 FFFF  FFFF     289   soutib @r2,@r4
             **** ERROR   91
044C FFFF  FFFF     290   soutib @r2,#5,r6
             **** ERROR   91
0450 3B5B  0620     291   sotdr @r2,@r5,r6
0454 3B2B  0650     292   sotdr @r5,@r2,r6
0458 3B0B  0620     293   sotdr @r2,@r0,r6
             **** ERROR   92
045C FFFF  FFFF     294   sotdr @r2,@r4
             **** ERROR   91
0460 FFFF  FFFF     295   sotdr @r2,#5,r6
             **** ERROR   91
0464 3A5B  0620     296   sotdrb @r2,@r5,r6
0468 3A2B  0650     297   sotdrb @r5,@r2,r6
046C 3A0B  0620     298   sotdrb @r2,@r0,r6
             **** ERROR   92
0470 FFFF  FFFF     299   sotdrb @r2,@r4
             **** ERROR   91
0474 FFFF  FFFF     300   sotdrb @r2,#5,r6
             **** ERROR   91
0478 3B53  0620     301   sotir @r2,@r5,r6
047C 3B23  0650     302   sotir @r5,@r2,r6
0480 3B03  0620     303   sotir @r2,@r0,r6
             **** ERROR   92
0484 FFFF  FFFF     304   sotir @r2,@r4
             **** ERROR   91
0488 FFFF  FFFF     305   sotir @r2,#5,r6
             **** ERROR   91
048C 3A53  0620     306   sotirb @r2,@r5,r6
0490 3A23  0650     307   sotirb @r5,@r2,r6
0494 3A03  0620     308   sotirb @r2,@r0,r6
             **** ERROR   92
0498 FFFF  FFFF     309   sotirb @r2,@r4
             **** ERROR   91
049C FFFF  FFFF     310   sotirb @r2,#5,r6
             **** ERROR   91
04A0 B34B  0600     311   sda r4,r6
04A4 B34B  0000     312   sda r4,r0
04A8 FFFF  FFFF     313   sda r4,#2
             **** ERROR   91
04AC FFFF  FFFF     314   sda r4,rr6
             **** ERROR   91
04B0 FFFF  FFFF     315   sda r4
             **** ERROR   91
04B4 B34B  0600     316   sda r4,r6
04B8 FFFF  FFFF     317   sda rh4,r6
             **** ERROR   91
04BC FFFF  FFFF     318   sda rr4,r6
             **** ERROR   91
04C0 B24B  0600     319   sdab rh4,r6
04C4 B24B  0000     320   sdab rh4,r0
04C8 FFFF  FFFF     321   sdab rh4,#2
             **** ERROR   91
04CC FFFF  FFFF     322   sdab rh4,rr6
             **** ERROR   91
04D0 FFFF  FFFF     323   sdab rh4
             **** ERROR   91
04D4 FFFF  FFFF     324   sdab r4,r6
             **** ERROR   91
04D8 B24B  0600     325   sdab rh4,r6
04DC FFFF  FFFF     326   sdab rr4,r6
             **** ERROR   91
04E0 B34F  0600     327   sdal rr4,r6
04E4 B34F  0000     328   sdal rr4,r0
04E8 FFFF  FFFF     329   sdal rr4,#2
             **** ERROR   91
04EC FFFF  FFFF     330   sdal rr4,rr6
             **** ERROR   91
04F0 FFFF  FFFF     331   sdal rr4
             **** ERROR   91
04F4 FFFF  FFFF     332   sdal r4,r6
             **** ERROR   91
04F8 FFFF  FFFF     333   sdal rh4,r6
             **** ERROR   91
04FC B34F  0600     334   sdal rr4,r6
0500 B343  0600     335   sdl r4,r6
0504 B343  0000     336   sdl r4,r0
0508 FFFF  FFFF     337   sdl r4,#2
             **** ERROR   91
050C FFFF  FFFF     338   sdl r4,rr6
             **** ERROR   91
0510 FFFF  FFFF     339   sdl r4
             **** ERROR   91
0514 B343  0600     340   sdl r4,r6
0518 FFFF  FFFF     341   sdl rh4,r6
             **** ERROR   91
051C FFFF  FFFF     342   sdl rr4,r6
             **** ERROR   91
0520 B2C3  0600     343   sdlb rl4,r6
0524 B2C3  0000     344   sdlb rl4,r0
0528 FFFF  FFFF     345   sdlb rl4,#2
             **** ERROR   91
052C FFFF  FFFF     346   sdlb rl4,rr6
             **** ERROR   91
0530 FFFF  FFFF     347   sdlb rl4
             **** ERROR   91
0534 FFFF  FFFF     348   sdlb r4,r6
             **** ERROR   91
0538 B243  0600     349   sdlb rh4,r6
053C FFFF  FFFF     350   sdlb rr4,r6
             **** ERROR   91
0540 B347  0600     351   sdll rr4,r6
0544 B347  0000     352   sdll rr4,r0
0548 FFFF  FFFF     353   sdll rr4,#2
             **** ERROR   91
054C FFFF  FFFF     354   sdll rr4,rr6
             **** ERROR   91
0550 FFFF  FFFF     355   sdll rr4
             **** ERROR   91
0554 FFFF  FFFF     356   sdll r4,r6
             **** ERROR   91
0558 FFFF  FFFF     357   sdll rh4,r6
             **** ERROR   91
055C B347  0600     358   sdll rr4,r6
0560 1C41  0100     359   ldm r1,@r4,#1
0564 1C49  0100     360   ldm @r4,r1,#1
0568 5C01  0100     361   ldm r1,other,#1
056C 0000' 
056E 5C09  0100     362   ldm other,r1,#1
0572 0000' 
0574 5C51  0100     363   ldm r1,other(r5),#1
0578 0000' 
057A 5C59  0100     364   ldm other(r5),r1,#1
057E 0000' 
0580 1C41  0102     365   ldm r1,@r4,#3
0584 1C49  0102     366   ldm @r4,r1,#3
0588 5C01  0102     367   ldm r1,other,#3
058C 0000' 
058E 5C09  0102     368   ldm other,r1,#3
0592 0000' 
0594 5C51  0102     369   ldm r1,other(r5),#3
0598 0000' 
059A 5C59  0102     370   ldm other(r5),r1,#3
059E 0000' 
05A0 1C41  010F     371   ldm r1,@r4,#16
05A4 1C49  010F     372   ldm @r4,r1,#16
05A8 5C01  010F     373   ldm r1,other,#16
05AC 0000' 
05AE 5C09  010F     374   ldm other,r1,#16
05B2 0000' 
05B4 5C51  010F     375   ldm r1,other(r5),#16
05B8 0000' 
05BA 5C59  010F     376   ldm other(r5),r1,#16
05BE 0000' 
05C0 1C41  0100     377   ldm r1,@r4,#17
             **** ERROR  120
05C4 1C49  0100     378   ldm @r4,r1,#17
             **** ERROR  120
05C8 5C01  0100     379   ldm r1,other,#17
             **** ERROR  120
05CC 0000' 
05CE 5C09  0100     380   ldm other,r1,#17
             **** ERROR  120
05D2 0000' 
05D4 5C51  0100     381   ldm r1,other(r5),#17
             **** ERROR  120
05D8 0000' 
05DA 5C59  0100     382   ldm other(r5),r1,#17
             **** ERROR  120
05DE 0000' 
05E0 1C41  0100     383   ldm r1,@r4,#0
             **** ERROR  120
05E4 1C49  0100     384   ldm @r4,r1,#0
             **** ERROR  120
05E8 5C01  0100     385   ldm r1,other,#0
             **** ERROR  120
05EC 0000' 
05EE 5C09  0100     386   ldm other,r1,#0
             **** ERROR  120
05F2 0000' 
05F4 5C51  0100     387   ldm r1,other(r5),#0
             **** ERROR  120
05F8 0000' 
05FA 5C59  0100     388   ldm other(r5),r1,#0
             **** ERROR  120
05FE 0000' 
0600 1C41  0E02     389   ldm r14,@r4,#3
0604 FFFF  FFFF     390   ldm rr2,@r4,#2
             **** ERROR   91
0608 F105           391   djnzb rh1,back
             **** ERROR   94
060A FFFF  FFFF     392   djnzb r1,back
             **** ERROR   91
060E FFFF  FFFF     393   djnz rh1,back
             **** ERROR   91
0612 F90A           394   dbjnz rl1,back
             **** ERROR   94
                    395   clrl rr4
             **** ERROR   91
                    396   clrl r4
             **** ERROR   91
                    397   clrl other
             **** ERROR   91
                    398   clrl @r4
             **** ERROR   91
0614 7D15           399   ldctl r1,psap
0616 7D1D           400   ldctl psap,r1
0618 7D17           401   ldctl r1,nsp
061A 7D1F           402   ldctl nsp,r1
061C 7D14           403   ldctl r1,psapseg
061E 7D17           404   ldctl r1,nspoff
0620 5E08  0000'    405   jp nt,back
0624 9E08           406   ret nt
0626 AF48           407   tcc nt,r4
0628 E001           408   IF nt THEN
             **** ERROR   92
             **** ERROR   94
062A 8D07           409   nop
                    410   FI
062C E8E9           411   jr nt,back
             **** ERROR  120
             **** ERROR   94
062E FFFF  FFFF     412   fldm 
             **** ERROR   91
0632 FFFF  FFFF     413   fldm f0
             **** ERROR   91
0636 FFFF  FFFF     414   fldm ff2
             **** ERROR   91
063A FFFF  FFFF     415   fldm r4
             **** ERROR   91
063E FFFF  FFFF     416   fldm @r4
             **** ERROR   91
0642 FFFF  FFFF     417   fldm f0,@r4
             **** ERROR   91
0646 FFFF  FFFF     418   fldm @r4,f0
             **** ERROR   91
064A 0F44  8039     419   fldm f0,@r4,#2
064E 0F4C  8039     420   fldm @r4,f0,#2
0652 4F04  8039     421   fldm f0,other,#2
0656 0000' 
0658 FFFF  FFFF     422   fldm ff4,@r4,#3
             **** ERROR   91
065C 8F08  8439     423   fldm f0,r4,#2
0660 FFFF  FFFF     424   fld ff2,ff2
             **** ERROR   91
0664 FFFF  FFFF     425   fld ff2,ff4
             **** ERROR   91
0668 FFFF  FFFF     426   fld ff2,f1
             **** ERROR   91
066C FFFF  FFFF     427   fld ff2,@r4
             **** ERROR   91
0670 FFFF  FFFF     428   fld ff4,ff2
             **** ERROR   91
0674 FFFF  FFFF     429   fld ff4,ff4
             **** ERROR   91
0678 FFFF  FFFF     430   fld ff4,f1
             **** ERROR   91
067C FFFF  FFFF     431   fld ff4,@r4
             **** ERROR   91
0680 FFFF  FFFF     432   fld f0,ff2
             **** ERROR   91
0684 FFFF  FFFF     433   fld f0,ff4
             **** ERROR   91
0688 8E04  8100     434   fld f0,f1
068C 0F44  8004     435   fld f0,@r4
                    436 fwd:
0690 9E08           437   ret
0692                438 END tproc
                    439 END t

 241 errors
Assembly complete
