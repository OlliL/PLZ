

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
0000 6105  0000'     15   ld r5,back
0004 6135  0000'     16   ld r5,back(r3)
0008 2105  0000'     17   ld r5,#back
000C 5E08  0000'     18   jp back
0010 7605  0000'     19   lda r5,back
0014 6105  0002'     20   ld r5,back+2
0018 6135  0002'     21   ld r5,back+2(r3)
001C 2105  0002'     22   ld r5,#back+2
0020 5E08  0002'     23   jp back+2
0024 7605  0002'     24   lda r5,back+2
0028 6105  FFFE'     25   ld r5,back-2
002C 6135  FFFE'     26   ld r5,back-2(r3)
0030 2105  FFFE'     27   ld r5,#back-2
0034 5E08  FFFE'     28   jp back-2
0038 7605  FFFE'     29   lda r5,back-2
003C 6105  0000      30   ld r5,back+fwd-back
             **** ERROR  110
0040 6135  0000      31   ld r5,back+fwd-back(r3)
             **** ERROR  110
0044 2105  0000      32   ld r5,#back+fwd-back
             **** ERROR  110
0048 5E08  0000      33   jp back+fwd-back
             **** ERROR  110
004C 7605  0000      34   lda r5,back+fwd-back
             **** ERROR  110
0050 6105  0230'     35   ld r5,back-back+fwd
0054 6135  0230'     36   ld r5,back-back+fwd(r3)
0058 2105  0230'     37   ld r5,#back-back+fwd
005C 5E08  0230'     38   jp back-back+fwd
0060 7605  0230'     39   lda r5,back-back+fwd
0064 6105  0000      40   ld r5,back*2
             **** ERROR  110
0068 6135  0000      41   ld r5,back*2(r3)
             **** ERROR  110
006C 2105  0000      42   ld r5,#back*2
             **** ERROR  110
0070 5E08  0000      43   jp back*2
             **** ERROR  110
0074 7605  0000      44   lda r5,back*2
             **** ERROR  110
0078 6105  0000'     45   ld r5,back+%10000
007C 6135  0000'     46   ld r5,back+%10000(r3)
0080 2105  0000'     47   ld r5,#back+%10000
0084 5E08  0000'     48   jp back+%10000
0088 7605  0000'     49   lda r5,back+%10000
008C 6105  0230'     50   ld r5,fwd
0090 6135  0230'     51   ld r5,fwd(r3)
0094 2105  0230'     52   ld r5,#fwd
0098 5E08  0230'     53   jp fwd
009C 7605  0230'     54   lda r5,fwd
00A0 6105  0232'     55   ld r5,fwd+2
00A4 6135  0232'     56   ld r5,fwd+2(r3)
00A8 2105  0232'     57   ld r5,#fwd+2
00AC 5E08  0232'     58   jp fwd+2
00B0 7605  0232'     59   lda r5,fwd+2
00B4 6105  022E'     60   ld r5,fwd-2
00B8 6135  022E'     61   ld r5,fwd-2(r3)
00BC 2105  022E'     62   ld r5,#fwd-2
00C0 5E08  022E'     63   jp fwd-2
00C4 7605  022E'     64   lda r5,fwd-2
00C8 6105  0000      65   ld r5,fwd+fwd-back
             **** ERROR  110
00CC 6135  0000      66   ld r5,fwd+fwd-back(r3)
             **** ERROR  110
00D0 2105  0000      67   ld r5,#fwd+fwd-back
             **** ERROR  110
00D4 5E08  0000      68   jp fwd+fwd-back
             **** ERROR  110
00D8 7605  0000      69   lda r5,fwd+fwd-back
             **** ERROR  110
00DC 6105  0460'     70   ld r5,fwd-back+fwd
00E0 6135  0460'     71   ld r5,fwd-back+fwd(r3)
00E4 2105  0460'     72   ld r5,#fwd-back+fwd
00E8 5E08  0460'     73   jp fwd-back+fwd
00EC 7605  0460'     74   lda r5,fwd-back+fwd
00F0 6105  0000      75   ld r5,fwd*2
             **** ERROR  110
00F4 6135  0000      76   ld r5,fwd*2(r3)
             **** ERROR  110
00F8 2105  0000      77   ld r5,#fwd*2
             **** ERROR  110
00FC 5E08  0000      78   jp fwd*2
             **** ERROR  110
0100 7605  0000      79   lda r5,fwd*2
             **** ERROR  110
0104 6105  0230'     80   ld r5,fwd+%10000
0108 6135  0230'     81   ld r5,fwd+%10000(r3)
010C 2105  0230'     82   ld r5,#fwd+%10000
0110 5E08  0230'     83   jp fwd+%10000
0114 7605  0230'     84   lda r5,fwd+%10000
0118 6105  0000*     85   ld r5,xdat
011C 6135  0000*     86   ld r5,xdat(r3)
0120 2105  0000*     87   ld r5,#xdat
0124 5E08  0000*     88   jp xdat
0128 7605  0000*     89   lda r5,xdat
012C 6105  0002*     90   ld r5,xdat+2
0130 6135  0002*     91   ld r5,xdat+2(r3)
0134 2105  0002*     92   ld r5,#xdat+2
0138 5E08  0002*     93   jp xdat+2
013C 7605  0002*     94   lda r5,xdat+2
0140 6105  FFFE*     95   ld r5,xdat-2
0144 6135  FFFE*     96   ld r5,xdat-2(r3)
0148 2105  FFFE*     97   ld r5,#xdat-2
014C 5E08  FFFE*     98   jp xdat-2
0150 7605  FFFE*     99   lda r5,xdat-2
0154 6105  0000     100   ld r5,xdat+fwd-back
             **** ERROR  110
0158 6135  0000     101   ld r5,xdat+fwd-back(r3)
             **** ERROR  110
015C 2105  0000     102   ld r5,#xdat+fwd-back
             **** ERROR  110
0160 5E08  0000     103   jp xdat+fwd-back
             **** ERROR  110
0164 7605  0000     104   lda r5,xdat+fwd-back
             **** ERROR  110
0168 6105  0000     105   ld r5,xdat-back+fwd
             **** ERROR  110
016C 6135  0000     106   ld r5,xdat-back+fwd(r3)
             **** ERROR  110
0170 2105  0000     107   ld r5,#xdat-back+fwd
             **** ERROR  110
0174 5E08  0000     108   jp xdat-back+fwd
             **** ERROR  110
0178 7605  0000     109   lda r5,xdat-back+fwd
             **** ERROR  110
017C 6105  0000     110   ld r5,xdat*2
             **** ERROR  110
0180 6135  0000     111   ld r5,xdat*2(r3)
             **** ERROR  110
0184 2105  0000     112   ld r5,#xdat*2
             **** ERROR  110
0188 5E08  0000     113   jp xdat*2
             **** ERROR  110
018C 7605  0000     114   lda r5,xdat*2
             **** ERROR  110
0190 6105  0000*    115   ld r5,xdat+%10000
0194 6135  0000*    116   ld r5,xdat+%10000(r3)
0198 2105  0000*    117   ld r5,#xdat+%10000
019C 5E08  0000*    118   jp xdat+%10000
01A0 7605  0000*    119   lda r5,xdat+%10000
01A4 6105  0000'    120   ld r5,other
01A8 6135  0000'    121   ld r5,other(r3)
01AC 2105  0000'    122   ld r5,#other
01B0 5E08  0000'    123   jp other
01B4 7605  0000'    124   lda r5,other
01B8 6105  0002'    125   ld r5,other+2
01BC 6135  0002'    126   ld r5,other+2(r3)
01C0 2105  0002'    127   ld r5,#other+2
01C4 5E08  0002'    128   jp other+2
01C8 7605  0002'    129   lda r5,other+2
01CC 6105  FFFE'    130   ld r5,other-2
01D0 6135  FFFE'    131   ld r5,other-2(r3)
01D4 2105  FFFE'    132   ld r5,#other-2
01D8 5E08  FFFE'    133   jp other-2
01DC 7605  FFFE'    134   lda r5,other-2
01E0 6105  0000     135   ld r5,other+fwd-back
             **** ERROR  110
01E4 6135  0000     136   ld r5,other+fwd-back(r3)
             **** ERROR  110
01E8 2105  0000     137   ld r5,#other+fwd-back
             **** ERROR  110
01EC 5E08  0000     138   jp other+fwd-back
             **** ERROR  110
01F0 7605  0000     139   lda r5,other+fwd-back
             **** ERROR  110
01F4 6105  0230'    140   ld r5,other-back+fwd
01F8 6135  0230'    141   ld r5,other-back+fwd(r3)
01FC 2105  0230'    142   ld r5,#other-back+fwd
0200 5E08  0230'    143   jp other-back+fwd
0204 7605  0230'    144   lda r5,other-back+fwd
0208 6105  0000     145   ld r5,other*2
             **** ERROR  110
020C 6135  0000     146   ld r5,other*2(r3)
             **** ERROR  110
0210 2105  0000     147   ld r5,#other*2
             **** ERROR  110
0214 5E08  0000     148   jp other*2
             **** ERROR  110
0218 7605  0000     149   lda r5,other*2
             **** ERROR  110
021C 6105  0000'    150   ld r5,other+%10000
0220 6135  0000'    151   ld r5,other+%10000(r3)
0224 2105  0000'    152   ld r5,#other+%10000
0228 5E08  0000'    153   jp other+%10000
022C 7605  0000'    154   lda r5,other+%10000
                    155 fwd:
0230 9E08           156   ret
0232                157 END tproc
                    158 END t

  45 errors
Assembly complete
