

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
                     11 TYPE
                     12   TIN RECORD [fp fq BYTE fr WORD fs LONG]
                     13   TOUT RECORD [h BYTE i TIN j ARRAY [3 TIN] k ARRAY [2 3 WORD]]
                     14   TAR ARRAY [4 TOUT]
                     15   TAW ARRAY [5 WORD]
                     16 GLOBAL
0002                 17   vo TOUT
0030                 18   va TAR
00E8                 19   vw TAW
00F2                 20   vr ARRAY [3 TOUT]
017C                 21   vin TIN
0184                 22   vm ARRAY [2 4 LONG]
                     23 CONSTANT
                     24   z00 := SIZEOF vo
                     25   z01 := SIZEOF vo.h
                     26   z02 := SIZEOF vo.i
                     27   z03 := SIZEOF vo.i.fs
                     28   z04 := SIZEOF vo.j
                     29   z05 := SIZEOF vo.j[1]
                     30   z06 := SIZEOF vo.j[1].fr
                     31   z07 := SIZEOF vo.k
                     32   z08 := SIZEOF vo.k[1]
                     33   z09 := SIZEOF vo.k[1][2]
                     34   z10 := SIZEOF vo.k[1 2]
                     35   z11 := SIZEOF va
                     36   z12 := SIZEOF va[2]
                     37   z13 := SIZEOF va[2].i
                     38   z14 := SIZEOF va[2].j[0].fq
                     39   z15 := SIZEOF vw
                     40   z16 := SIZEOF vw[3]
                     41   z17 := SIZEOF vr[1].k[0]
                     42   z18 := SIZEOF vin.fs
                     43   z19 := SIZEOF vm
                     44   z20 := SIZEOF vm[1]
                     45   z21 := SIZEOF vm[1 3]
                     46   z22 := SIZEOF TOUT
                     47   z23 := SIZEOF TOUT.i
                     48   z24 := SIZEOF TOUT.j[1]
                     49   z25 := SIZEOF TOUT.k[0]
                     50   z26 := SIZEOF TAR
                     51   z27 := SIZEOF TAR[1]
                     52   z28 := SIZEOF TAR[1].j
                     53   z29 := SIZEOF TIN.fs
                     54   z30 := SIZEOF TAW[2]
                     55   z31 := SIZEOF REC
                     56   z32 := SIZEOF REC.l
                     57   z33 := SIZEOF vo.zz
                     58   z34 := SIZEOF vw.a
                     59   z35 := SIZEOF vin[1]
                     60   z36 := SIZEOF vo.j[1][2]
                     61 GLOBAL
01A4                 62   sz00 ARRAY [SIZEOF vo BYTE]
01D2                 63   sz01 ARRAY [SIZEOF vo.h BYTE]
01D3                 64   sz02 ARRAY [SIZEOF vo.i BYTE]
01DB                 65   sz03 ARRAY [SIZEOF vo.i.fs BYTE]
01DF                 66   sz04 ARRAY [SIZEOF vo.j BYTE]
01F7                 67   sz05 ARRAY [SIZEOF vo.j[1] BYTE]
01FF                 68   sz06 ARRAY [SIZEOF vo.j[1].fr BYTE]
0201                 69   sz07 ARRAY [SIZEOF vo.k BYTE]
020D                 70   sz08 ARRAY [SIZEOF vo.k[1] BYTE]
020F                 71   sz09 ARRAY [SIZEOF vo.k[1][2] BYTE]
0211                 72   sz10 ARRAY [SIZEOF vo.k[1 2] BYTE]
0213                 73   sz11 ARRAY [SIZEOF va BYTE]
02CB                 74   sz12 ARRAY [SIZEOF va[2] BYTE]
02F9                 75   sz13 ARRAY [SIZEOF va[2].i BYTE]
0301                 76   sz14 ARRAY [SIZEOF va[2].j[0].fq BYTE]
0302                 77   sz15 ARRAY [SIZEOF vw BYTE]
030C                 78   sz16 ARRAY [SIZEOF vw[3] BYTE]
030E                 79   sz17 ARRAY [SIZEOF vr[1].k[0] BYTE]
0310                 80   sz18 ARRAY [SIZEOF vin.fs BYTE]
0314                 81   sz19 ARRAY [SIZEOF vm BYTE]
0334                 82   sz20 ARRAY [SIZEOF vm[1] BYTE]
0338                 83   sz21 ARRAY [SIZEOF vm[1 3] BYTE]
033C                 84   sz22 ARRAY [SIZEOF TOUT BYTE]
036A                 85   sz23 ARRAY [SIZEOF TOUT.i BYTE]
0372                 86   sz24 ARRAY [SIZEOF TOUT.j[1] BYTE]
037A                 87   sz25 ARRAY [SIZEOF TOUT.k[0] BYTE]
037C                 88   sz26 ARRAY [SIZEOF TAR BYTE]
0434                 89   sz27 ARRAY [SIZEOF TAR[1] BYTE]
0462                 90   sz28 ARRAY [SIZEOF TAR[1].j BYTE]
047A                 91   sz29 ARRAY [SIZEOF TIN.fs BYTE]
047E                 92   sz30 ARRAY [SIZEOF TAW[2] BYTE]
0480                 93   sz31 ARRAY [SIZEOF REC BYTE]
0488                 94   sz32 ARRAY [SIZEOF REC.l BYTE]
048C                 95   sz33 ARRAY [SIZEOF vo.zz BYTE]
048C                 96   sz34 ARRAY [SIZEOF vw.a BYTE]
048D                 97   sz35 ARRAY [SIZEOF vin[1] BYTE]
0495                 98   sz36 ARRAY [SIZEOF vo.j[1][2] BYTE]
0000                 99 tproc PROCEDURE
                    100 ENTRY
0000 1404  0000     101   ldl rr4,#z00
0004 002E  
0006 1404  0000     102   ldl rr4,#z01
000A 0001  
000C 1404  0000     103   ldl rr4,#z02
0010 0008  
0012 1404  0000     104   ldl rr4,#z03
0016 0004  
0018 1404  0000     105   ldl rr4,#z04
001C 0018  
001E 1404  0000     106   ldl rr4,#z05
0022 0008  
0024 1404  0000     107   ldl rr4,#z06
0028 0002  
002A 1404  0000     108   ldl rr4,#z07
002E 000C  
0030 1404  0000     109   ldl rr4,#z08
0034 0002  
0036 1404  0000     110   ldl rr4,#z09
003A 0002  
003C 1404  0000     111   ldl rr4,#z10
0040 0002  
0042 1404  0000     112   ldl rr4,#z11
0046 00B8  
0048 1404  0000     113   ldl rr4,#z12
004C 002E  
004E 1404  0000     114   ldl rr4,#z13
0052 0008  
0054 1404  0000     115   ldl rr4,#z14
0058 0001  
005A 1404  0000     116   ldl rr4,#z15
005E 000A  
0060 1404  0000     117   ldl rr4,#z16
0064 0002  
0066 1404  0000     118   ldl rr4,#z17
006A 0002  
006C 1404  0000     119   ldl rr4,#z18
0070 0004  
0072 1404  0000     120   ldl rr4,#z19
0076 0020  
0078 1404  0000     121   ldl rr4,#z20
007C 0004  
007E 1404  0000     122   ldl rr4,#z21
0082 0004  
0084 1404  0000     123   ldl rr4,#z22
0088 002E  
008A 1404  0000     124   ldl rr4,#z23
008E 0008  
0090 1404  0000     125   ldl rr4,#z24
0094 0008  
0096 1404  0000     126   ldl rr4,#z25
009A 0002  
009C 1404  0000     127   ldl rr4,#z26
00A0 00B8  
00A2 1404  0000     128   ldl rr4,#z27
00A6 002E  
00A8 1404  0000     129   ldl rr4,#z28
00AC 0018  
00AE 1404  0000     130   ldl rr4,#z29
00B2 0004  
00B4 1404  0000     131   ldl rr4,#z30
00B8 0002  
00BA 1404  0000     132   ldl rr4,#z31
00BE 0008  
00C0 1404  0000     133   ldl rr4,#z32
00C4 0004  
00C6 1404  0000     134   ldl rr4,#z33
00CA 0000  
00CC 1404  0000     135   ldl rr4,#z34
00D0 0001  
00D2 1404  0000     136   ldl rr4,#z35
00D6 0008  
00D8 1404  0000     137   ldl rr4,#z36
00DC 0008  
00DE 2105  002E     138   ld r5,#SIZEOF vo
00E2 2105  0001     139   ld r5,#SIZEOF vo.h
00E6 2105  0008     140   ld r5,#SIZEOF vo.i
00EA 2105  0004     141   ld r5,#SIZEOF vo.i.fs
00EE 2105  0018     142   ld r5,#SIZEOF vo.j
00F2 2105  0008     143   ld r5,#SIZEOF vo.j[1]
00F6 2105  0002     144   ld r5,#SIZEOF vo.j[1].fr
00FA 2105  000C     145   ld r5,#SIZEOF vo.k
00FE 2105  0002     146   ld r5,#SIZEOF vo.k[1]
0102 2105  0002     147   ld r5,#SIZEOF vo.k[1][2]
0106 2105  0002     148   ld r5,#SIZEOF vo.k[1 2]
010A 2105  00B8     149   ld r5,#SIZEOF va
010E 2105  002E     150   ld r5,#SIZEOF va[2]
0112 2105  0008     151   ld r5,#SIZEOF va[2].i
0116 2105  0001     152   ld r5,#SIZEOF va[2].j[0].fq
011A 2105  000A     153   ld r5,#SIZEOF vw
011E 2105  0002     154   ld r5,#SIZEOF vw[3]
0122 2105  0002     155   ld r5,#SIZEOF vr[1].k[0]
0126 2105  0004     156   ld r5,#SIZEOF vin.fs
012A 2105  0020     157   ld r5,#SIZEOF vm
012E 2105  0004     158   ld r5,#SIZEOF vm[1]
0132 2105  0004     159   ld r5,#SIZEOF vm[1 3]
0136 2105  002E     160   ld r5,#SIZEOF TOUT
013A 2105  0008     161   ld r5,#SIZEOF TOUT.i
013E 2105  0008     162   ld r5,#SIZEOF TOUT.j[1]
0142 2105  0002     163   ld r5,#SIZEOF TOUT.k[0]
0146 2105  00B8     164   ld r5,#SIZEOF TAR
014A 2105  002E     165   ld r5,#SIZEOF TAR[1]
014E 2105  0018     166   ld r5,#SIZEOF TAR[1].j
0152 2105  0004     167   ld r5,#SIZEOF TIN.fs
0156 2105  0002     168   ld r5,#SIZEOF TAW[2]
015A 2105  0008     169   ld r5,#SIZEOF REC
015E 2105  0004     170   ld r5,#SIZEOF REC.l
0162 2105  0000     171   ld r5,#SIZEOF vo.zz
0166 2105  0001     172   ld r5,#SIZEOF vw.a
016A 2105  0008     173   ld r5,#SIZEOF vin[1]
016E 2105  0008     174   ld r5,#SIZEOF vo.j[1][2]
0172 9E08           175   ret
0174                176 END tproc
                    177 END t

   0 errors
Assembly complete
