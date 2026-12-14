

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
0000 2105  0000      15   ld r5,#(-0)
0004 2105  FFFF      16   ld r5,#(-1)
0008 2105  FFFB      17   ld r5,#(-5)
000C 2105  0005      18   ld r5,#(--5)
0010 2105  FF81      19   ld r5,#(-%7F)
0014 2105  FF01      20   ld r5,#(-%FF)
0018 2105  8001      21   ld r5,#(-%7FFF)
001C 2105  0001      22   ld r5,#(-%FFFF)
0020 2105  8000      23   ld r5,#(-%8000)
0024 2105  A988      24   ld r5,#(-%12345678)
0028 2105  0001      25   ld r5,#(-%FFFFFFFF)
002C 2105  FFBF      26   ld r5,#(-'A')
0030 2105  BEBE      27   ld r5,#(-'AB')
0034 2105  FFF9      28   ld r5,#(-K)
0038 2105  0003      29   ld r5,#(-KN)
003C 2105  FFF8      30   ld r5,#(-SIZEOF REC)
0040 2105  0000      31   ld r5,#(-back)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(-fwd)
             **** ERROR  110
0048 2105  0000      33   ld r5,#(-xdat)
             **** ERROR  110
004C 2105  0000      34   ld r5,#(-other)
             **** ERROR  110
0050 2105  FFDF      35   ld r5,#(-33)
0054 2105  FFF0      36   ld r5,#(-16)
0058 2105  FFE0      37   ld r5,#(-32)
005C 2105  0000      38   ld r5,#(+0)
0060 2105  0001      39   ld r5,#(+1)
0064 2105  0005      40   ld r5,#(+5)
0068 2105  FFFB      41   ld r5,#(+-5)
006C 2105  007F      42   ld r5,#(+%7F)
0070 2105  00FF      43   ld r5,#(+%FF)
0074 2105  7FFF      44   ld r5,#(+%7FFF)
0078 2105  FFFF      45   ld r5,#(+%FFFF)
007C 2105  8000      46   ld r5,#(+%8000)
0080 2105  5678      47   ld r5,#(+%12345678)
0084 2105  FFFF      48   ld r5,#(+%FFFFFFFF)
0088 2105  0041      49   ld r5,#(+'A')
008C 2105  4142      50   ld r5,#(+'AB')
0090 2105  0007      51   ld r5,#(+K)
0094 2105  FFFD      52   ld r5,#(+KN)
0098 2105  0008      53   ld r5,#(+SIZEOF REC)
009C 2105  0000'     54   ld r5,#(+back)
00A0 2105  0228'     55   ld r5,#(+fwd)
00A4 2105  0000*     56   ld r5,#(+xdat)
00A8 2105  0000'     57   ld r5,#(+other)
00AC 2105  0021      58   ld r5,#(+33)
00B0 2105  0010      59   ld r5,#(+16)
00B4 2105  0020      60   ld r5,#(+32)
00B8 2105  FFFF      61   ld r5,#(LNOT 0)
00BC 2105  FFFE      62   ld r5,#(LNOT 1)
00C0 2105  FFFA      63   ld r5,#(LNOT 5)
00C4 2105  0004      64   ld r5,#(LNOT -5)
00C8 2105  FF80      65   ld r5,#(LNOT %7F)
00CC 2105  FF00      66   ld r5,#(LNOT %FF)
00D0 2105  8000      67   ld r5,#(LNOT %7FFF)
00D4 2105  0000      68   ld r5,#(LNOT %FFFF)
00D8 2105  7FFF      69   ld r5,#(LNOT %8000)
00DC 2105  A987      70   ld r5,#(LNOT %12345678)
00E0 2105  0000      71   ld r5,#(LNOT %FFFFFFFF)
00E4 2105  FFBE      72   ld r5,#(LNOT 'A')
00E8 2105  BEBD      73   ld r5,#(LNOT 'AB')
00EC 2105  FFF8      74   ld r5,#(LNOT K)
00F0 2105  0002      75   ld r5,#(LNOT KN)
00F4 2105  FFF7      76   ld r5,#(LNOT SIZEOF REC)
00F8 2105  0000      77   ld r5,#(LNOT back)
             **** ERROR  110
00FC 2105  0000      78   ld r5,#(LNOT fwd)
             **** ERROR  110
0100 2105  0000      79   ld r5,#(LNOT xdat)
             **** ERROR  110
0104 2105  0000      80   ld r5,#(LNOT other)
             **** ERROR  110
0108 2105  FFDE      81   ld r5,#(LNOT 33)
010C 2105  FFEF      82   ld r5,#(LNOT 16)
0110 2105  FFDF      83   ld r5,#(LNOT 32)
0114 2105  0000      84   ld r5,#(- -0)
0118 2105  0001      85   ld r5,#(- -1)
011C 2105  0005      86   ld r5,#(- -5)
0120 2105  FFFB      87   ld r5,#(- --5)
0124 2105  007F      88   ld r5,#(- -%7F)
0128 2105  00FF      89   ld r5,#(- -%FF)
012C 2105  7FFF      90   ld r5,#(- -%7FFF)
0130 2105  FFFF      91   ld r5,#(- -%FFFF)
0134 2105  8000      92   ld r5,#(- -%8000)
0138 2105  5678      93   ld r5,#(- -%12345678)
013C 2105  FFFF      94   ld r5,#(- -%FFFFFFFF)
0140 2105  0041      95   ld r5,#(- -'A')
0144 2105  4142      96   ld r5,#(- -'AB')
0148 2105  0007      97   ld r5,#(- -K)
014C 2105  FFFD      98   ld r5,#(- -KN)
0150 2105  0008      99   ld r5,#(- -SIZEOF REC)
0154 2105  0000     100   ld r5,#(- -back)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(- -fwd)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(- -xdat)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(- -other)
             **** ERROR  110
0164 2105  0021     104   ld r5,#(- -33)
0168 2105  0010     105   ld r5,#(- -16)
016C 2105  0020     106   ld r5,#(- -32)
0170 2105  0000     107   ld r5,#(LNOT LNOT 0)
0174 2105  0001     108   ld r5,#(LNOT LNOT 1)
0178 2105  0005     109   ld r5,#(LNOT LNOT 5)
017C 2105  FFFB     110   ld r5,#(LNOT LNOT -5)
0180 2105  007F     111   ld r5,#(LNOT LNOT %7F)
0184 2105  00FF     112   ld r5,#(LNOT LNOT %FF)
0188 2105  7FFF     113   ld r5,#(LNOT LNOT %7FFF)
018C 2105  FFFF     114   ld r5,#(LNOT LNOT %FFFF)
0190 2105  8000     115   ld r5,#(LNOT LNOT %8000)
0194 2105  5678     116   ld r5,#(LNOT LNOT %12345678)
0198 2105  FFFF     117   ld r5,#(LNOT LNOT %FFFFFFFF)
019C 2105  0041     118   ld r5,#(LNOT LNOT 'A')
01A0 2105  4142     119   ld r5,#(LNOT LNOT 'AB')
01A4 2105  0007     120   ld r5,#(LNOT LNOT K)
01A8 2105  FFFD     121   ld r5,#(LNOT LNOT KN)
01AC 2105  0008     122   ld r5,#(LNOT LNOT SIZEOF REC)
01B0 2105  0000     123   ld r5,#(LNOT LNOT back)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#(LNOT LNOT fwd)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#(LNOT LNOT xdat)
             **** ERROR  110
01BC 2105  0000     126   ld r5,#(LNOT LNOT other)
             **** ERROR  110
01C0 2105  0021     127   ld r5,#(LNOT LNOT 33)
01C4 2105  0010     128   ld r5,#(LNOT LNOT 16)
01C8 2105  0020     129   ld r5,#(LNOT LNOT 32)
01CC 2105  0000     130   ld r5,#(-(0))
01D0 2105  FFFF     131   ld r5,#(-(1))
01D4 2105  FFFB     132   ld r5,#(-(5))
01D8 2105  0005     133   ld r5,#(-(-5))
01DC 2105  FF81     134   ld r5,#(-(%7F))
01E0 2105  FF01     135   ld r5,#(-(%FF))
01E4 2105  8001     136   ld r5,#(-(%7FFF))
01E8 2105  0001     137   ld r5,#(-(%FFFF))
01EC 2105  8000     138   ld r5,#(-(%8000))
01F0 2105  A988     139   ld r5,#(-(%12345678))
01F4 2105  0001     140   ld r5,#(-(%FFFFFFFF))
01F8 2105  FFBF     141   ld r5,#(-('A'))
01FC 2105  BEBE     142   ld r5,#(-('AB'))
0200 2105  FFF9     143   ld r5,#(-(K))
0204 2105  0003     144   ld r5,#(-(KN))
0208 2105  FFF8     145   ld r5,#(-(SIZEOF REC))
020C 2105  0000     146   ld r5,#(-(back))
             **** ERROR  110
0210 2105  0000     147   ld r5,#(-(fwd))
             **** ERROR  110
0214 2105  0000     148   ld r5,#(-(xdat))
             **** ERROR  110
0218 2105  0000     149   ld r5,#(-(other))
             **** ERROR  110
021C 2105  FFDF     150   ld r5,#(-(33))
0220 2105  FFF0     151   ld r5,#(-(16))
0224 2105  FFE0     152   ld r5,#(-(32))
                    153 fwd:
0228 9E08           154   ret
022A                155 END tproc
                    156 END t

  20 errors
Assembly complete
