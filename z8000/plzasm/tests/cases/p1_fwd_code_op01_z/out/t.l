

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
0000 2105  0000      15   ld r5,#(fwd - fwd)
0004 2105  0002      16   ld r5,#(fwd - fwd2)
0008 2105  FFFE      17   ld r5,#(fwd - (fwd + 2))
000C 2105  0000      18   ld r5,#(fwd - (2 + fwd2))
0010 2105  0002      19   ld r5,#(fwd - (fwd - 2))
0014 2105  0240'     20   ld r5,#(fwd - (fwd - fwd2))
0018 2105  0242'     21   ld r5,#(fwd - (fwd2 + 2 - fwd))
001C 2105  023F'     22   ld r5,#(fwd - 3)
0020 2105  0242'     23   ld r5,#(fwd - xdat)
0024 2105  0242'     24   ld r5,#(fwd - (xdat + 1))
0028 2105  0242      25   ld r5,#(fwd - back)
002C 2105  0240      26   ld r5,#(fwd - (back + 2))
0030 2105  FFFE      27   ld r5,#(fwd2 - fwd)
0034 2105  0000      28   ld r5,#(fwd2 - fwd2)
0038 2105  FFFC      29   ld r5,#(fwd2 - (fwd + 2))
003C 2105  FFFE      30   ld r5,#(fwd2 - (2 + fwd2))
0040 2105  0000      31   ld r5,#(fwd2 - (fwd - 2))
0044 2105  023E'     32   ld r5,#(fwd2 - (fwd - fwd2))
0048 2105  0240'     33   ld r5,#(fwd2 - (fwd2 + 2 - fwd))
004C 2105  023D'     34   ld r5,#(fwd2 - 3)
0050 2105  0240'     35   ld r5,#(fwd2 - xdat)
0054 2105  0240'     36   ld r5,#(fwd2 - (xdat + 1))
0058 2105  0240      37   ld r5,#(fwd2 - back)
005C 2105  023E      38   ld r5,#(fwd2 - (back + 2))
0060 2105  0002      39   ld r5,#((fwd + 2) - fwd)
0064 2105  0004      40   ld r5,#((fwd + 2) - fwd2)
0068 2105  0000      41   ld r5,#((fwd + 2) - (fwd + 2))
006C 2105  0002      42   ld r5,#((fwd + 2) - (2 + fwd2))
0070 2105  0004      43   ld r5,#((fwd + 2) - (fwd - 2))
0074 2105  0242'     44   ld r5,#((fwd + 2) - (fwd - fwd2))
0078 2105  0244'     45   ld r5,#((fwd + 2) - (fwd2 + 2 - fwd))
007C 2105  0241'     46   ld r5,#((fwd + 2) - 3)
0080 2105  0244'     47   ld r5,#((fwd + 2) - xdat)
0084 2105  0244'     48   ld r5,#((fwd + 2) - (xdat + 1))
0088 2105  0244      49   ld r5,#((fwd + 2) - back)
008C 2105  0242      50   ld r5,#((fwd + 2) - (back + 2))
0090 2105  0000      51   ld r5,#((2 + fwd2) - fwd)
0094 2105  0002      52   ld r5,#((2 + fwd2) - fwd2)
0098 2105  FFFE      53   ld r5,#((2 + fwd2) - (fwd + 2))
009C 2105  0000      54   ld r5,#((2 + fwd2) - (2 + fwd2))
00A0 2105  0002      55   ld r5,#((2 + fwd2) - (fwd - 2))
00A4 2105  0240'     56   ld r5,#((2 + fwd2) - (fwd - fwd2))
00A8 2105  0242'     57   ld r5,#((2 + fwd2) - (fwd2 + 2 - fwd))
00AC 2105  023F'     58   ld r5,#((2 + fwd2) - 3)
00B0 2105  0242'     59   ld r5,#((2 + fwd2) - xdat)
00B4 2105  0242'     60   ld r5,#((2 + fwd2) - (xdat + 1))
00B8 2105  0242      61   ld r5,#((2 + fwd2) - back)
00BC 2105  0240      62   ld r5,#((2 + fwd2) - (back + 2))
00C0 2105  FFFE      63   ld r5,#((fwd - 2) - fwd)
00C4 2105  0000      64   ld r5,#((fwd - 2) - fwd2)
00C8 2105  FFFC      65   ld r5,#((fwd - 2) - (fwd + 2))
00CC 2105  FFFE      66   ld r5,#((fwd - 2) - (2 + fwd2))
00D0 2105  0000      67   ld r5,#((fwd - 2) - (fwd - 2))
00D4 2105  023E'     68   ld r5,#((fwd - 2) - (fwd - fwd2))
00D8 2105  0240'     69   ld r5,#((fwd - 2) - (fwd2 + 2 - fwd))
00DC 2105  023D'     70   ld r5,#((fwd - 2) - 3)
00E0 2105  0240'     71   ld r5,#((fwd - 2) - xdat)
00E4 2105  0240'     72   ld r5,#((fwd - 2) - (xdat + 1))
00E8 2105  0240      73   ld r5,#((fwd - 2) - back)
00EC 2105  023E      74   ld r5,#((fwd - 2) - (back + 2))
00F0 2105  0000      75   ld r5,#((fwd - fwd2) - fwd)
             **** ERROR  110
00F4 2105  0000      76   ld r5,#((fwd - fwd2) - fwd2)
             **** ERROR  110
00F8 2105  0000      77   ld r5,#((fwd - fwd2) - (fwd + 2))
             **** ERROR  110
00FC 2105  0000      78   ld r5,#((fwd - fwd2) - (2 + fwd2))
             **** ERROR  110
0100 2105  0000      79   ld r5,#((fwd - fwd2) - (fwd - 2))
             **** ERROR  110
0104 2105  0000      80   ld r5,#((fwd - fwd2) - (fwd - fwd2))
0108 2105  0002      81   ld r5,#((fwd - fwd2) - (fwd2 + 2 - fwd))
010C 2105  FFFF      82   ld r5,#((fwd - fwd2) - 3)
0110 2105  0000      83   ld r5,#((fwd - fwd2) - xdat)
             **** ERROR  110
0114 2105  0000      84   ld r5,#((fwd - fwd2) - (xdat + 1))
             **** ERROR  110
0118 2105  0000      85   ld r5,#((fwd - fwd2) - back)
             **** ERROR  110
011C 2105  0000      86   ld r5,#((fwd - fwd2) - (back + 2))
             **** ERROR  110
0120 2105  0000      87   ld r5,#((fwd2 + 2 - fwd) - fwd)
             **** ERROR  110
0124 2105  0000      88   ld r5,#((fwd2 + 2 - fwd) - fwd2)
             **** ERROR  110
0128 2105  0000      89   ld r5,#((fwd2 + 2 - fwd) - (fwd + 2))
             **** ERROR  110
012C 2105  0000      90   ld r5,#((fwd2 + 2 - fwd) - (2 + fwd2))
             **** ERROR  110
0130 2105  0000      91   ld r5,#((fwd2 + 2 - fwd) - (fwd - 2))
             **** ERROR  110
0134 2105  FFFE      92   ld r5,#((fwd2 + 2 - fwd) - (fwd - fwd2))
0138 2105  0000      93   ld r5,#((fwd2 + 2 - fwd) - (fwd2 + 2 - fwd))
013C 2105  FFFD      94   ld r5,#((fwd2 + 2 - fwd) - 3)
0140 2105  0000      95   ld r5,#((fwd2 + 2 - fwd) - xdat)
             **** ERROR  110
0144 2105  0000      96   ld r5,#((fwd2 + 2 - fwd) - (xdat + 1))
             **** ERROR  110
0148 2105  0000      97   ld r5,#((fwd2 + 2 - fwd) - back)
             **** ERROR  110
014C 2105  0000      98   ld r5,#((fwd2 + 2 - fwd) - (back + 2))
             **** ERROR  110
0150 2105  0000      99   ld r5,#(3 - fwd)
             **** ERROR  110
0154 2105  0000     100   ld r5,#(3 - fwd2)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(3 - (fwd + 2))
             **** ERROR  110
015C 2105  0000     102   ld r5,#(3 - (2 + fwd2))
             **** ERROR  110
0160 2105  0000     103   ld r5,#(3 - (fwd - 2))
             **** ERROR  110
0164 2105  0001     104   ld r5,#(3 - (fwd - fwd2))
0168 2105  0003     105   ld r5,#(3 - (fwd2 + 2 - fwd))
016C 2105  0000     106   ld r5,#(3 - 3)
0170 2105  0000     107   ld r5,#(3 - xdat)
             **** ERROR  110
0174 2105  0000     108   ld r5,#(3 - (xdat + 1))
             **** ERROR  110
0178 2105  0000     109   ld r5,#(3 - back)
             **** ERROR  110
017C 2105  0000     110   ld r5,#(3 - (back + 2))
             **** ERROR  110
0180 2105  0000     111   ld r5,#(xdat - fwd)
             **** ERROR  110
0184 2105  0000     112   ld r5,#(xdat - fwd2)
             **** ERROR  110
0188 2105  0000     113   ld r5,#(xdat - (fwd + 2))
             **** ERROR  110
018C 2105  0000     114   ld r5,#(xdat - (2 + fwd2))
             **** ERROR  110
0190 2105  0000     115   ld r5,#(xdat - (fwd - 2))
             **** ERROR  110
0194 2105  FFFE*    116   ld r5,#(xdat - (fwd - fwd2))
0198 2105  0000*    117   ld r5,#(xdat - (fwd2 + 2 - fwd))
019C 2105  FFFD*    118   ld r5,#(xdat - 3)
01A0 2105  0000     119   ld r5,#(xdat - xdat)
             **** ERROR  110
01A4 2105  0000     120   ld r5,#(xdat - (xdat + 1))
             **** ERROR  110
01A8 2105  0000     121   ld r5,#(xdat - back)
             **** ERROR  110
01AC 2105  0000     122   ld r5,#(xdat - (back + 2))
             **** ERROR  110
01B0 2105  0000     123   ld r5,#((xdat + 1) - fwd)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#((xdat + 1) - fwd2)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#((xdat + 1) - (fwd + 2))
             **** ERROR  110
01BC 2105  0000     126   ld r5,#((xdat + 1) - (2 + fwd2))
             **** ERROR  110
01C0 2105  0000     127   ld r5,#((xdat + 1) - (fwd - 2))
             **** ERROR  110
01C4 2105  FFFF*    128   ld r5,#((xdat + 1) - (fwd - fwd2))
01C8 2105  0001*    129   ld r5,#((xdat + 1) - (fwd2 + 2 - fwd))
01CC 2105  FFFE*    130   ld r5,#((xdat + 1) - 3)
01D0 2105  0000     131   ld r5,#((xdat + 1) - xdat)
             **** ERROR  110
01D4 2105  0000     132   ld r5,#((xdat + 1) - (xdat + 1))
             **** ERROR  110
01D8 2105  0000     133   ld r5,#((xdat + 1) - back)
             **** ERROR  110
01DC 2105  0000     134   ld r5,#((xdat + 1) - (back + 2))
             **** ERROR  110
01E0 2105  FDBE     135   ld r5,#(back - fwd)
01E4 2105  FDC0     136   ld r5,#(back - fwd2)
01E8 2105  FDBC     137   ld r5,#(back - (fwd + 2))
01EC 2105  FDBE     138   ld r5,#(back - (2 + fwd2))
01F0 2105  FDC0     139   ld r5,#(back - (fwd - 2))
01F4 2105  FFFE'    140   ld r5,#(back - (fwd - fwd2))
01F8 2105  0000'    141   ld r5,#(back - (fwd2 + 2 - fwd))
01FC 2105  FFFD'    142   ld r5,#(back - 3)
0200 2105  0000'    143   ld r5,#(back - xdat)
0204 2105  0000'    144   ld r5,#(back - (xdat + 1))
0208 2105  0000     145   ld r5,#(back - back)
020C 2105  FFFE     146   ld r5,#(back - (back + 2))
0210 2105  FDC0     147   ld r5,#((back + 2) - fwd)
0214 2105  FDC2     148   ld r5,#((back + 2) - fwd2)
0218 2105  FDBE     149   ld r5,#((back + 2) - (fwd + 2))
021C 2105  FDC0     150   ld r5,#((back + 2) - (2 + fwd2))
0220 2105  FDC2     151   ld r5,#((back + 2) - (fwd - 2))
0224 2105  0000'    152   ld r5,#((back + 2) - (fwd - fwd2))
0228 2105  0002'    153   ld r5,#((back + 2) - (fwd2 + 2 - fwd))
022C 2105  FFFF'    154   ld r5,#((back + 2) - 3)
0230 2105  0002'    155   ld r5,#((back + 2) - xdat)
0234 2105  0002'    156   ld r5,#((back + 2) - (xdat + 1))
0238 2105  0002     157   ld r5,#((back + 2) - back)
023C 2105  0000     158   ld r5,#((back + 2) - (back + 2))
0240 8D07           159   fwd2: nop
                    160 fwd:
0242 9E08           161   ret
0244                162 END tproc
                    163 END t

  45 errors
Assembly complete
