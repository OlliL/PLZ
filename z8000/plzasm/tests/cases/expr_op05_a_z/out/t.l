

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
0000 6105  0000      15   ld r5,0 SHL 0
0004 6105  0000      16   ld r5,0 SHL 1
0008 6105  0000      17   ld r5,0 SHL 5
000C 6105  0000      18   ld r5,0 SHL 'A'
0010 6105  0000      19   ld r5,0 SHL K
0014 6105  0000      20   ld r5,0 SHL SIZEOF REC
0018 6105  0000      21   ld r5,0 SHL 33
001C 6105  0000      22   ld r5,0 SHL 16
0020 6105  0000      23   ld r5,0 SHL 32
0024 6105  0001      24   ld r5,1 SHL 0
0028 6105  0002      25   ld r5,1 SHL 1
002C 6105  0020      26   ld r5,1 SHL 5
0030 6105  0000      27   ld r5,1 SHL 'A'
0034 6105  0080      28   ld r5,1 SHL K
0038 6105  0100      29   ld r5,1 SHL SIZEOF REC
003C 6105  0000      30   ld r5,1 SHL 33
0040 6105  0000      31   ld r5,1 SHL 16
0044 6105  0000      32   ld r5,1 SHL 32
0048 6105  0005      33   ld r5,5 SHL 0
004C 6105  000A      34   ld r5,5 SHL 1
0050 6105  00A0      35   ld r5,5 SHL 5
0054 6105  0000      36   ld r5,5 SHL 'A'
0058 6105  0280      37   ld r5,5 SHL K
005C 6105  0500      38   ld r5,5 SHL SIZEOF REC
0060 6105  0000      39   ld r5,5 SHL 33
0064 6105  0000      40   ld r5,5 SHL 16
0068 6105  0000      41   ld r5,5 SHL 32
006C 6105  FFFB      42   ld r5,-5 SHL 0
0070 6105  FFF6      43   ld r5,-5 SHL 1
0074 6105  FF60      44   ld r5,-5 SHL 5
0078 6105  0000      45   ld r5,-5 SHL 'A'
007C 6105  FD80      46   ld r5,-5 SHL K
0080 6105  FB00      47   ld r5,-5 SHL SIZEOF REC
0084 6105  0000      48   ld r5,-5 SHL 33
0088 6105  0000      49   ld r5,-5 SHL 16
008C 6105  0000      50   ld r5,-5 SHL 32
0090 6105  007F      51   ld r5,%7F SHL 0
0094 6105  00FE      52   ld r5,%7F SHL 1
0098 6105  0FE0      53   ld r5,%7F SHL 5
009C 6105  0000      54   ld r5,%7F SHL 'A'
00A0 6105  3F80      55   ld r5,%7F SHL K
00A4 6105  7F00      56   ld r5,%7F SHL SIZEOF REC
00A8 6105  0000      57   ld r5,%7F SHL 33
00AC 6105  0000      58   ld r5,%7F SHL 16
00B0 6105  0000      59   ld r5,%7F SHL 32
00B4 6105  00FF      60   ld r5,%FF SHL 0
00B8 6105  01FE      61   ld r5,%FF SHL 1
00BC 6105  1FE0      62   ld r5,%FF SHL 5
00C0 6105  0000      63   ld r5,%FF SHL 'A'
00C4 6105  7F80      64   ld r5,%FF SHL K
00C8 6105  FF00      65   ld r5,%FF SHL SIZEOF REC
00CC 6105  0000      66   ld r5,%FF SHL 33
00D0 6105  0000      67   ld r5,%FF SHL 16
00D4 6105  0000      68   ld r5,%FF SHL 32
00D8 6105  7FFF      69   ld r5,%7FFF SHL 0
00DC 6105  FFFE      70   ld r5,%7FFF SHL 1
00E0 6105  FFE0      71   ld r5,%7FFF SHL 5
00E4 6105  0000      72   ld r5,%7FFF SHL 'A'
00E8 6105  FF80      73   ld r5,%7FFF SHL K
00EC 6105  FF00      74   ld r5,%7FFF SHL SIZEOF REC
00F0 6105  0000      75   ld r5,%7FFF SHL 33
00F4 6105  0000      76   ld r5,%7FFF SHL 16
00F8 6105  0000      77   ld r5,%7FFF SHL 32
00FC 6105  FFFF      78   ld r5,%FFFF SHL 0
0100 6105  FFFE      79   ld r5,%FFFF SHL 1
0104 6105  FFE0      80   ld r5,%FFFF SHL 5
0108 6105  0000      81   ld r5,%FFFF SHL 'A'
010C 6105  FF80      82   ld r5,%FFFF SHL K
0110 6105  FF00      83   ld r5,%FFFF SHL SIZEOF REC
0114 6105  0000      84   ld r5,%FFFF SHL 33
0118 6105  0000      85   ld r5,%FFFF SHL 16
011C 6105  0000      86   ld r5,%FFFF SHL 32
0120 6105  8000      87   ld r5,%8000 SHL 0
0124 6105  0000      88   ld r5,%8000 SHL 1
0128 6105  0000      89   ld r5,%8000 SHL 5
012C 6105  0000      90   ld r5,%8000 SHL 'A'
0130 6105  0000      91   ld r5,%8000 SHL K
0134 6105  0000      92   ld r5,%8000 SHL SIZEOF REC
0138 6105  0000      93   ld r5,%8000 SHL 33
013C 6105  0000      94   ld r5,%8000 SHL 16
0140 6105  0000      95   ld r5,%8000 SHL 32
0144 6105  5678      96   ld r5,%12345678 SHL 0
0148 6105  ACF0      97   ld r5,%12345678 SHL 1
014C 6105  CF00      98   ld r5,%12345678 SHL 5
0150 6105  0000      99   ld r5,%12345678 SHL 'A'
0154 6105  3C00     100   ld r5,%12345678 SHL K
0158 6105  7800     101   ld r5,%12345678 SHL SIZEOF REC
015C 6105  0000     102   ld r5,%12345678 SHL 33
0160 6105  0000     103   ld r5,%12345678 SHL 16
0164 6105  0000     104   ld r5,%12345678 SHL 32
0168 6105  FFFF     105   ld r5,%FFFFFFFF SHL 0
016C 6105  FFFE     106   ld r5,%FFFFFFFF SHL 1
0170 6105  FFE0     107   ld r5,%FFFFFFFF SHL 5
0174 6105  0000     108   ld r5,%FFFFFFFF SHL 'A'
0178 6105  FF80     109   ld r5,%FFFFFFFF SHL K
017C 6105  FF00     110   ld r5,%FFFFFFFF SHL SIZEOF REC
0180 6105  0000     111   ld r5,%FFFFFFFF SHL 33
0184 6105  0000     112   ld r5,%FFFFFFFF SHL 16
0188 6105  0000     113   ld r5,%FFFFFFFF SHL 32
018C 6105  0041     114   ld r5,'A' SHL 0
0190 6105  0082     115   ld r5,'A' SHL 1
0194 6105  0820     116   ld r5,'A' SHL 5
0198 6105  0000     117   ld r5,'A' SHL 'A'
019C 6105  2080     118   ld r5,'A' SHL K
01A0 6105  4100     119   ld r5,'A' SHL SIZEOF REC
01A4 6105  0000     120   ld r5,'A' SHL 33
01A8 6105  0000     121   ld r5,'A' SHL 16
01AC 6105  0000     122   ld r5,'A' SHL 32
01B0 6105  4142     123   ld r5,'AB' SHL 0
01B4 6105  8284     124   ld r5,'AB' SHL 1
01B8 6105  2840     125   ld r5,'AB' SHL 5
01BC 6105  0000     126   ld r5,'AB' SHL 'A'
01C0 6105  A100     127   ld r5,'AB' SHL K
01C4 6105  4200     128   ld r5,'AB' SHL SIZEOF REC
01C8 6105  0000     129   ld r5,'AB' SHL 33
01CC 6105  0000     130   ld r5,'AB' SHL 16
01D0 6105  0000     131   ld r5,'AB' SHL 32
01D4 6105  0007     132   ld r5,K SHL 0
01D8 6105  000E     133   ld r5,K SHL 1
01DC 6105  00E0     134   ld r5,K SHL 5
01E0 6105  0000     135   ld r5,K SHL 'A'
01E4 6105  0380     136   ld r5,K SHL K
01E8 6105  0700     137   ld r5,K SHL SIZEOF REC
01EC 6105  0000     138   ld r5,K SHL 33
01F0 6105  0000     139   ld r5,K SHL 16
01F4 6105  0000     140   ld r5,K SHL 32
01F8 6105  FFFD     141   ld r5,KN SHL 0
01FC 6105  FFFA     142   ld r5,KN SHL 1
0200 6105  FFA0     143   ld r5,KN SHL 5
0204 6105  0000     144   ld r5,KN SHL 'A'
0208 6105  FE80     145   ld r5,KN SHL K
020C 6105  FD00     146   ld r5,KN SHL SIZEOF REC
0210 6105  0000     147   ld r5,KN SHL 33
0214 6105  0000     148   ld r5,KN SHL 16
0218 6105  0000     149   ld r5,KN SHL 32
021C 6105  0008     150   ld r5,SIZEOF REC SHL 0
0220 6105  0010     151   ld r5,SIZEOF REC SHL 1
0224 6105  0100     152   ld r5,SIZEOF REC SHL 5
0228 6105  0000     153   ld r5,SIZEOF REC SHL 'A'
022C 6105  0400     154   ld r5,SIZEOF REC SHL K
0230 6105  0800     155   ld r5,SIZEOF REC SHL SIZEOF REC
0234 6105  0000     156   ld r5,SIZEOF REC SHL 33
0238 6105  0000     157   ld r5,SIZEOF REC SHL 16
023C 6105  0000     158   ld r5,SIZEOF REC SHL 32
0240 6105  0000     159   ld r5,back SHL 0
             **** ERROR  110
0244 6105  0000     160   ld r5,back SHL 1
             **** ERROR  110
0248 6105  0000     161   ld r5,back SHL 5
             **** ERROR  110
024C 6105  0000     162   ld r5,back SHL 'A'
             **** ERROR  110
0250 6105  0000     163   ld r5,back SHL K
             **** ERROR  110
0254 6105  0000     164   ld r5,back SHL SIZEOF REC
             **** ERROR  110
0258 6105  0000     165   ld r5,back SHL 33
             **** ERROR  110
025C 6105  0000     166   ld r5,back SHL 16
             **** ERROR  110
0260 6105  0000     167   ld r5,back SHL 32
             **** ERROR  110
0264 6105  0000     168   ld r5,fwd SHL 0
             **** ERROR  110
0268 6105  0000     169   ld r5,fwd SHL 1
             **** ERROR  110
026C 6105  0000     170   ld r5,fwd SHL 5
             **** ERROR  110
0270 6105  0000     171   ld r5,fwd SHL 'A'
             **** ERROR  110
0274 6105  0000     172   ld r5,fwd SHL K
             **** ERROR  110
0278 6105  0000     173   ld r5,fwd SHL SIZEOF REC
             **** ERROR  110
027C 6105  0000     174   ld r5,fwd SHL 33
             **** ERROR  110
0280 6105  0000     175   ld r5,fwd SHL 16
             **** ERROR  110
0284 6105  0000     176   ld r5,fwd SHL 32
             **** ERROR  110
0288 6105  0000     177   ld r5,xdat SHL 0
             **** ERROR  110
028C 6105  0000     178   ld r5,xdat SHL 1
             **** ERROR  110
0290 6105  0000     179   ld r5,xdat SHL 5
             **** ERROR  110
0294 6105  0000     180   ld r5,xdat SHL 'A'
             **** ERROR  110
0298 6105  0000     181   ld r5,xdat SHL K
             **** ERROR  110
029C 6105  0000     182   ld r5,xdat SHL SIZEOF REC
             **** ERROR  110
02A0 6105  0000     183   ld r5,xdat SHL 33
             **** ERROR  110
02A4 6105  0000     184   ld r5,xdat SHL 16
             **** ERROR  110
02A8 6105  0000     185   ld r5,xdat SHL 32
             **** ERROR  110
02AC 6105  0000     186   ld r5,other SHL 0
             **** ERROR  110
02B0 6105  0000     187   ld r5,other SHL 1
             **** ERROR  110
02B4 6105  0000     188   ld r5,other SHL 5
             **** ERROR  110
02B8 6105  0000     189   ld r5,other SHL 'A'
             **** ERROR  110
02BC 6105  0000     190   ld r5,other SHL K
             **** ERROR  110
02C0 6105  0000     191   ld r5,other SHL SIZEOF REC
             **** ERROR  110
02C4 6105  0000     192   ld r5,other SHL 33
             **** ERROR  110
02C8 6105  0000     193   ld r5,other SHL 16
             **** ERROR  110
02CC 6105  0000     194   ld r5,other SHL 32
             **** ERROR  110
02D0 6105  0021     195   ld r5,33 SHL 0
02D4 6105  0042     196   ld r5,33 SHL 1
02D8 6105  0420     197   ld r5,33 SHL 5
02DC 6105  0000     198   ld r5,33 SHL 'A'
02E0 6105  1080     199   ld r5,33 SHL K
02E4 6105  2100     200   ld r5,33 SHL SIZEOF REC
02E8 6105  0000     201   ld r5,33 SHL 33
02EC 6105  0000     202   ld r5,33 SHL 16
02F0 6105  0000     203   ld r5,33 SHL 32
02F4 6105  0010     204   ld r5,16 SHL 0
02F8 6105  0020     205   ld r5,16 SHL 1
02FC 6105  0200     206   ld r5,16 SHL 5
0300 6105  0000     207   ld r5,16 SHL 'A'
0304 6105  0800     208   ld r5,16 SHL K
0308 6105  1000     209   ld r5,16 SHL SIZEOF REC
030C 6105  0000     210   ld r5,16 SHL 33
0310 6105  0000     211   ld r5,16 SHL 16
0314 6105  0000     212   ld r5,16 SHL 32
0318 6105  0020     213   ld r5,32 SHL 0
031C 6105  0040     214   ld r5,32 SHL 1
0320 6105  0400     215   ld r5,32 SHL 5
0324 6105  0000     216   ld r5,32 SHL 'A'
0328 6105  1000     217   ld r5,32 SHL K
032C 6105  2000     218   ld r5,32 SHL SIZEOF REC
0330 6105  0000     219   ld r5,32 SHL 33
0334 6105  0000     220   ld r5,32 SHL 16
0338 6105  0000     221   ld r5,32 SHL 32
                    222 fwd:
033C 9E08           223   ret
033E                224 END tproc
                    225 END t

  36 errors
Assembly complete
