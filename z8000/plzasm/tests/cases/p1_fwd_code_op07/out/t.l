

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
0000 2105  0000      15   ld r5,#(fwd LAND fwd)
             **** ERROR  110
0004 2105  0000      16   ld r5,#(fwd LAND fwd2)
             **** ERROR  110
0008 2105  0000      17   ld r5,#(fwd LAND (fwd + 2))
             **** ERROR  110
000C 2105  0000      18   ld r5,#(fwd LAND (2 + fwd2))
             **** ERROR  110
0010 2105  0000      19   ld r5,#(fwd LAND (fwd - 2))
             **** ERROR  110
0014 2105  0000      20   ld r5,#(fwd LAND (fwd - fwd2))
             **** ERROR  110
0018 2105  0000      21   ld r5,#(fwd LAND (fwd2 + 2 - fwd))
             **** ERROR  110
001C 2105  0000      22   ld r5,#(fwd LAND 3)
             **** ERROR  110
0020 2105  0000      23   ld r5,#(fwd LAND xdat)
             **** ERROR  110
0024 2105  0000      24   ld r5,#(fwd LAND (xdat + 1))
             **** ERROR  110
0028 2105  0000      25   ld r5,#(fwd LAND back)
             **** ERROR  110
002C 2105  0000      26   ld r5,#(fwd LAND (back + 2))
             **** ERROR  110
0030 2105  0000      27   ld r5,#(fwd2 LAND fwd)
             **** ERROR  110
0034 2105  0000      28   ld r5,#(fwd2 LAND fwd2)
             **** ERROR  110
0038 2105  0000      29   ld r5,#(fwd2 LAND (fwd + 2))
             **** ERROR  110
003C 2105  0000      30   ld r5,#(fwd2 LAND (2 + fwd2))
             **** ERROR  110
0040 2105  0000      31   ld r5,#(fwd2 LAND (fwd - 2))
             **** ERROR  110
0044 2105  0000      32   ld r5,#(fwd2 LAND (fwd - fwd2))
             **** ERROR  110
0048 2105  0000      33   ld r5,#(fwd2 LAND (fwd2 + 2 - fwd))
             **** ERROR  110
004C 2105  0000      34   ld r5,#(fwd2 LAND 3)
             **** ERROR  110
0050 2105  0000      35   ld r5,#(fwd2 LAND xdat)
             **** ERROR  110
0054 2105  0000      36   ld r5,#(fwd2 LAND (xdat + 1))
             **** ERROR  110
0058 2105  0000      37   ld r5,#(fwd2 LAND back)
             **** ERROR  110
005C 2105  0000      38   ld r5,#(fwd2 LAND (back + 2))
             **** ERROR  110
0060 2105  0000      39   ld r5,#((fwd + 2) LAND fwd)
             **** ERROR  110
0064 2105  0000      40   ld r5,#((fwd + 2) LAND fwd2)
             **** ERROR  110
0068 2105  0000      41   ld r5,#((fwd + 2) LAND (fwd + 2))
             **** ERROR  110
006C 2105  0000      42   ld r5,#((fwd + 2) LAND (2 + fwd2))
             **** ERROR  110
0070 2105  0000      43   ld r5,#((fwd + 2) LAND (fwd - 2))
             **** ERROR  110
0074 2105  0000      44   ld r5,#((fwd + 2) LAND (fwd - fwd2))
             **** ERROR  110
0078 2105  0000      45   ld r5,#((fwd + 2) LAND (fwd2 + 2 - fwd))
             **** ERROR  110
007C 2105  0000      46   ld r5,#((fwd + 2) LAND 3)
             **** ERROR  110
0080 2105  0000      47   ld r5,#((fwd + 2) LAND xdat)
             **** ERROR  110
0084 2105  0000      48   ld r5,#((fwd + 2) LAND (xdat + 1))
             **** ERROR  110
0088 2105  0000      49   ld r5,#((fwd + 2) LAND back)
             **** ERROR  110
008C 2105  0000      50   ld r5,#((fwd + 2) LAND (back + 2))
             **** ERROR  110
0090 2105  0000      51   ld r5,#((2 + fwd2) LAND fwd)
             **** ERROR  110
0094 2105  0000      52   ld r5,#((2 + fwd2) LAND fwd2)
             **** ERROR  110
0098 2105  0000      53   ld r5,#((2 + fwd2) LAND (fwd + 2))
             **** ERROR  110
009C 2105  0000      54   ld r5,#((2 + fwd2) LAND (2 + fwd2))
             **** ERROR  110
00A0 2105  0000      55   ld r5,#((2 + fwd2) LAND (fwd - 2))
             **** ERROR  110
00A4 2105  0000      56   ld r5,#((2 + fwd2) LAND (fwd - fwd2))
             **** ERROR  110
00A8 2105  0000      57   ld r5,#((2 + fwd2) LAND (fwd2 + 2 - fwd))
             **** ERROR  110
00AC 2105  0000      58   ld r5,#((2 + fwd2) LAND 3)
             **** ERROR  110
00B0 2105  0000      59   ld r5,#((2 + fwd2) LAND xdat)
             **** ERROR  110
00B4 2105  0000      60   ld r5,#((2 + fwd2) LAND (xdat + 1))
             **** ERROR  110
00B8 2105  0000      61   ld r5,#((2 + fwd2) LAND back)
             **** ERROR  110
00BC 2105  0000      62   ld r5,#((2 + fwd2) LAND (back + 2))
             **** ERROR  110
00C0 2105  0000      63   ld r5,#((fwd - 2) LAND fwd)
             **** ERROR  110
00C4 2105  0000      64   ld r5,#((fwd - 2) LAND fwd2)
             **** ERROR  110
00C8 2105  0000      65   ld r5,#((fwd - 2) LAND (fwd + 2))
             **** ERROR  110
00CC 2105  0000      66   ld r5,#((fwd - 2) LAND (2 + fwd2))
             **** ERROR  110
00D0 2105  0000      67   ld r5,#((fwd - 2) LAND (fwd - 2))
             **** ERROR  110
00D4 2105  0000      68   ld r5,#((fwd - 2) LAND (fwd - fwd2))
             **** ERROR  110
00D8 2105  0000      69   ld r5,#((fwd - 2) LAND (fwd2 + 2 - fwd))
             **** ERROR  110
00DC 2105  0000      70   ld r5,#((fwd - 2) LAND 3)
             **** ERROR  110
00E0 2105  0000      71   ld r5,#((fwd - 2) LAND xdat)
             **** ERROR  110
00E4 2105  0000      72   ld r5,#((fwd - 2) LAND (xdat + 1))
             **** ERROR  110
00E8 2105  0000      73   ld r5,#((fwd - 2) LAND back)
             **** ERROR  110
00EC 2105  0000      74   ld r5,#((fwd - 2) LAND (back + 2))
             **** ERROR  110
00F0 2105  0000      75   ld r5,#((fwd - fwd2) LAND fwd)
             **** ERROR  110
00F4 2105  0000      76   ld r5,#((fwd - fwd2) LAND fwd2)
             **** ERROR  110
00F8 2105  0000      77   ld r5,#((fwd - fwd2) LAND (fwd + 2))
             **** ERROR  110
00FC 2105  0000      78   ld r5,#((fwd - fwd2) LAND (2 + fwd2))
             **** ERROR  110
0100 2105  0000      79   ld r5,#((fwd - fwd2) LAND (fwd - 2))
             **** ERROR  110
0104 2105  0002      80   ld r5,#((fwd - fwd2) LAND (fwd - fwd2))
0108 2105  0000      81   ld r5,#((fwd - fwd2) LAND (fwd2 + 2 - fwd))
010C 2105  0002      82   ld r5,#((fwd - fwd2) LAND 3)
0110 2105  0000      83   ld r5,#((fwd - fwd2) LAND xdat)
             **** ERROR  110
0114 2105  0000      84   ld r5,#((fwd - fwd2) LAND (xdat + 1))
             **** ERROR  110
0118 2105  0000      85   ld r5,#((fwd - fwd2) LAND back)
             **** ERROR  110
011C 2105  0000      86   ld r5,#((fwd - fwd2) LAND (back + 2))
             **** ERROR  110
0120 2105  0000      87   ld r5,#((fwd2 + 2 - fwd) LAND fwd)
             **** ERROR  110
0124 2105  0000      88   ld r5,#((fwd2 + 2 - fwd) LAND fwd2)
             **** ERROR  110
0128 2105  0000      89   ld r5,#((fwd2 + 2 - fwd) LAND (fwd + 2))
             **** ERROR  110
012C 2105  0000      90   ld r5,#((fwd2 + 2 - fwd) LAND (2 + fwd2))
             **** ERROR  110
0130 2105  0000      91   ld r5,#((fwd2 + 2 - fwd) LAND (fwd - 2))
             **** ERROR  110
0134 2105  0000      92   ld r5,#((fwd2 + 2 - fwd) LAND (fwd - fwd2))
0138 2105  0000      93   ld r5,#((fwd2 + 2 - fwd) LAND (fwd2 + 2 - fwd))
013C 2105  0000      94   ld r5,#((fwd2 + 2 - fwd) LAND 3)
0140 2105  0000      95   ld r5,#((fwd2 + 2 - fwd) LAND xdat)
             **** ERROR  110
0144 2105  0000      96   ld r5,#((fwd2 + 2 - fwd) LAND (xdat + 1))
             **** ERROR  110
0148 2105  0000      97   ld r5,#((fwd2 + 2 - fwd) LAND back)
             **** ERROR  110
014C 2105  0000      98   ld r5,#((fwd2 + 2 - fwd) LAND (back + 2))
             **** ERROR  110
0150 2105  0000      99   ld r5,#(3 LAND fwd)
             **** ERROR  110
0154 2105  0000     100   ld r5,#(3 LAND fwd2)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(3 LAND (fwd + 2))
             **** ERROR  110
015C 2105  0000     102   ld r5,#(3 LAND (2 + fwd2))
             **** ERROR  110
0160 2105  0000     103   ld r5,#(3 LAND (fwd - 2))
             **** ERROR  110
0164 2105  0002     104   ld r5,#(3 LAND (fwd - fwd2))
0168 2105  0000     105   ld r5,#(3 LAND (fwd2 + 2 - fwd))
016C 2105  0003     106   ld r5,#(3 LAND 3)
0170 2105  0000     107   ld r5,#(3 LAND xdat)
             **** ERROR  110
0174 2105  0000     108   ld r5,#(3 LAND (xdat + 1))
             **** ERROR  110
0178 2105  0000     109   ld r5,#(3 LAND back)
             **** ERROR  110
017C 2105  0000     110   ld r5,#(3 LAND (back + 2))
             **** ERROR  110
0180 2105  0000     111   ld r5,#(xdat LAND fwd)
             **** ERROR  110
0184 2105  0000     112   ld r5,#(xdat LAND fwd2)
             **** ERROR  110
0188 2105  0000     113   ld r5,#(xdat LAND (fwd + 2))
             **** ERROR  110
018C 2105  0000     114   ld r5,#(xdat LAND (2 + fwd2))
             **** ERROR  110
0190 2105  0000     115   ld r5,#(xdat LAND (fwd - 2))
             **** ERROR  110
0194 2105  0000     116   ld r5,#(xdat LAND (fwd - fwd2))
             **** ERROR  110
0198 2105  0000     117   ld r5,#(xdat LAND (fwd2 + 2 - fwd))
             **** ERROR  110
019C 2105  0000     118   ld r5,#(xdat LAND 3)
             **** ERROR  110
01A0 2105  0000     119   ld r5,#(xdat LAND xdat)
             **** ERROR  110
01A4 2105  0000     120   ld r5,#(xdat LAND (xdat + 1))
             **** ERROR  110
01A8 2105  0000     121   ld r5,#(xdat LAND back)
             **** ERROR  110
01AC 2105  0000     122   ld r5,#(xdat LAND (back + 2))
             **** ERROR  110
01B0 2105  0000     123   ld r5,#((xdat + 1) LAND fwd)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#((xdat + 1) LAND fwd2)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#((xdat + 1) LAND (fwd + 2))
             **** ERROR  110
01BC 2105  0000     126   ld r5,#((xdat + 1) LAND (2 + fwd2))
             **** ERROR  110
01C0 2105  0000     127   ld r5,#((xdat + 1) LAND (fwd - 2))
             **** ERROR  110
01C4 2105  0000     128   ld r5,#((xdat + 1) LAND (fwd - fwd2))
             **** ERROR  110
01C8 2105  0000     129   ld r5,#((xdat + 1) LAND (fwd2 + 2 - fwd))
             **** ERROR  110
01CC 2105  0000     130   ld r5,#((xdat + 1) LAND 3)
             **** ERROR  110
01D0 2105  0000     131   ld r5,#((xdat + 1) LAND xdat)
             **** ERROR  110
01D4 2105  0000     132   ld r5,#((xdat + 1) LAND (xdat + 1))
             **** ERROR  110
01D8 2105  0000     133   ld r5,#((xdat + 1) LAND back)
             **** ERROR  110
01DC 2105  0000     134   ld r5,#((xdat + 1) LAND (back + 2))
             **** ERROR  110
01E0 2105  0000     135   ld r5,#(back LAND fwd)
             **** ERROR  110
01E4 2105  0000     136   ld r5,#(back LAND fwd2)
             **** ERROR  110
01E8 2105  0000     137   ld r5,#(back LAND (fwd + 2))
             **** ERROR  110
01EC 2105  0000     138   ld r5,#(back LAND (2 + fwd2))
             **** ERROR  110
01F0 2105  0000     139   ld r5,#(back LAND (fwd - 2))
             **** ERROR  110
01F4 2105  0000     140   ld r5,#(back LAND (fwd - fwd2))
             **** ERROR  110
01F8 2105  0000     141   ld r5,#(back LAND (fwd2 + 2 - fwd))
             **** ERROR  110
01FC 2105  0000     142   ld r5,#(back LAND 3)
             **** ERROR  110
0200 2105  0000     143   ld r5,#(back LAND xdat)
             **** ERROR  110
0204 2105  0000     144   ld r5,#(back LAND (xdat + 1))
             **** ERROR  110
0208 2105  0000     145   ld r5,#(back LAND back)
             **** ERROR  110
020C 2105  0000     146   ld r5,#(back LAND (back + 2))
             **** ERROR  110
0210 2105  0000     147   ld r5,#((back + 2) LAND fwd)
             **** ERROR  110
0214 2105  0000     148   ld r5,#((back + 2) LAND fwd2)
             **** ERROR  110
0218 2105  0000     149   ld r5,#((back + 2) LAND (fwd + 2))
             **** ERROR  110
021C 2105  0000     150   ld r5,#((back + 2) LAND (2 + fwd2))
             **** ERROR  110
0220 2105  0000     151   ld r5,#((back + 2) LAND (fwd - 2))
             **** ERROR  110
0224 2105  0000     152   ld r5,#((back + 2) LAND (fwd - fwd2))
             **** ERROR  110
0228 2105  0000     153   ld r5,#((back + 2) LAND (fwd2 + 2 - fwd))
             **** ERROR  110
022C 2105  0000     154   ld r5,#((back + 2) LAND 3)
             **** ERROR  110
0230 2105  0000     155   ld r5,#((back + 2) LAND xdat)
             **** ERROR  110
0234 2105  0000     156   ld r5,#((back + 2) LAND (xdat + 1))
             **** ERROR  110
0238 2105  0000     157   ld r5,#((back + 2) LAND back)
             **** ERROR  110
023C 2105  0000     158   ld r5,#((back + 2) LAND (back + 2))
             **** ERROR  110
0240 8D07           159   fwd2: nop
                    160 fwd:
0242 9E08           161   ret
0244                162 END tproc
                    163 END t

 135 errors
Assembly complete
