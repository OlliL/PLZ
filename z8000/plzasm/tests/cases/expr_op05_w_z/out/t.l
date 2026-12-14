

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
0000 2105  0000      15   ld r5,#(0 SHL 1)
0004 2105  0000      16   ld r5,#(0 SHL 5)
0008 2105  0000      17   ld r5,#(0 SHL K)
000C 2105  0000      18   ld r5,#(0 SHL SIZEOF REC)
0010 2105  0000      19   ld r5,#(0 SHL 16)
0014 2105  0002      20   ld r5,#(1 SHL 1)
0018 2105  0020      21   ld r5,#(1 SHL 5)
001C 2105  0080      22   ld r5,#(1 SHL K)
0020 2105  0100      23   ld r5,#(1 SHL SIZEOF REC)
0024 2105  0000      24   ld r5,#(1 SHL 16)
0028 2105  000A      25   ld r5,#(5 SHL 1)
002C 2105  00A0      26   ld r5,#(5 SHL 5)
0030 2105  0280      27   ld r5,#(5 SHL K)
0034 2105  0500      28   ld r5,#(5 SHL SIZEOF REC)
0038 2105  0000      29   ld r5,#(5 SHL 16)
003C 2105  FFF6      30   ld r5,#(-5 SHL 1)
0040 2105  FF60      31   ld r5,#(-5 SHL 5)
0044 2105  FD80      32   ld r5,#(-5 SHL K)
0048 2105  FB00      33   ld r5,#(-5 SHL SIZEOF REC)
004C 2105  0000      34   ld r5,#(-5 SHL 16)
0050 2105  00FE      35   ld r5,#(%7F SHL 1)
0054 2105  0FE0      36   ld r5,#(%7F SHL 5)
0058 2105  3F80      37   ld r5,#(%7F SHL K)
005C 2105  7F00      38   ld r5,#(%7F SHL SIZEOF REC)
0060 2105  0000      39   ld r5,#(%7F SHL 16)
0064 2105  01FE      40   ld r5,#(%FF SHL 1)
0068 2105  1FE0      41   ld r5,#(%FF SHL 5)
006C 2105  7F80      42   ld r5,#(%FF SHL K)
0070 2105  FF00      43   ld r5,#(%FF SHL SIZEOF REC)
0074 2105  0000      44   ld r5,#(%FF SHL 16)
0078 2105  FFFE      45   ld r5,#(%7FFF SHL 1)
007C 2105  FFE0      46   ld r5,#(%7FFF SHL 5)
0080 2105  FF80      47   ld r5,#(%7FFF SHL K)
0084 2105  FF00      48   ld r5,#(%7FFF SHL SIZEOF REC)
0088 2105  0000      49   ld r5,#(%7FFF SHL 16)
008C 2105  FFFE      50   ld r5,#(%FFFF SHL 1)
0090 2105  FFE0      51   ld r5,#(%FFFF SHL 5)
0094 2105  FF80      52   ld r5,#(%FFFF SHL K)
0098 2105  FF00      53   ld r5,#(%FFFF SHL SIZEOF REC)
009C 2105  0000      54   ld r5,#(%FFFF SHL 16)
00A0 2105  0000      55   ld r5,#(%8000 SHL 1)
00A4 2105  0000      56   ld r5,#(%8000 SHL 5)
00A8 2105  0000      57   ld r5,#(%8000 SHL K)
00AC 2105  0000      58   ld r5,#(%8000 SHL SIZEOF REC)
00B0 2105  0000      59   ld r5,#(%8000 SHL 16)
00B4 2105  ACF0      60   ld r5,#(%12345678 SHL 1)
00B8 2105  CF00      61   ld r5,#(%12345678 SHL 5)
00BC 2105  3C00      62   ld r5,#(%12345678 SHL K)
00C0 2105  7800      63   ld r5,#(%12345678 SHL SIZEOF REC)
00C4 2105  0000      64   ld r5,#(%12345678 SHL 16)
00C8 2105  FFFE      65   ld r5,#(%FFFFFFFF SHL 1)
00CC 2105  FFE0      66   ld r5,#(%FFFFFFFF SHL 5)
00D0 2105  FF80      67   ld r5,#(%FFFFFFFF SHL K)
00D4 2105  FF00      68   ld r5,#(%FFFFFFFF SHL SIZEOF REC)
00D8 2105  0000      69   ld r5,#(%FFFFFFFF SHL 16)
00DC 2105  0082      70   ld r5,#('A' SHL 1)
00E0 2105  0820      71   ld r5,#('A' SHL 5)
00E4 2105  2080      72   ld r5,#('A' SHL K)
00E8 2105  4100      73   ld r5,#('A' SHL SIZEOF REC)
00EC 2105  0000      74   ld r5,#('A' SHL 16)
00F0 2105  8284      75   ld r5,#('AB' SHL 1)
00F4 2105  2840      76   ld r5,#('AB' SHL 5)
00F8 2105  A100      77   ld r5,#('AB' SHL K)
00FC 2105  4200      78   ld r5,#('AB' SHL SIZEOF REC)
0100 2105  0000      79   ld r5,#('AB' SHL 16)
0104 2105  000E      80   ld r5,#(K SHL 1)
0108 2105  00E0      81   ld r5,#(K SHL 5)
010C 2105  0380      82   ld r5,#(K SHL K)
0110 2105  0700      83   ld r5,#(K SHL SIZEOF REC)
0114 2105  0000      84   ld r5,#(K SHL 16)
0118 2105  FFFA      85   ld r5,#(KN SHL 1)
011C 2105  FFA0      86   ld r5,#(KN SHL 5)
0120 2105  FE80      87   ld r5,#(KN SHL K)
0124 2105  FD00      88   ld r5,#(KN SHL SIZEOF REC)
0128 2105  0000      89   ld r5,#(KN SHL 16)
012C 2105  0010      90   ld r5,#(SIZEOF REC SHL 1)
0130 2105  0100      91   ld r5,#(SIZEOF REC SHL 5)
0134 2105  0400      92   ld r5,#(SIZEOF REC SHL K)
0138 2105  0800      93   ld r5,#(SIZEOF REC SHL SIZEOF REC)
013C 2105  0000      94   ld r5,#(SIZEOF REC SHL 16)
0140 2105  0000      95   ld r5,#(back SHL 1)
             **** ERROR  110
0144 2105  0000      96   ld r5,#(back SHL 5)
             **** ERROR  110
0148 2105  0000      97   ld r5,#(back SHL K)
             **** ERROR  110
014C 2105  0000      98   ld r5,#(back SHL SIZEOF REC)
             **** ERROR  110
0150 2105  0000      99   ld r5,#(back SHL 16)
             **** ERROR  110
0154 2105  0000     100   ld r5,#(fwd SHL 1)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(fwd SHL 5)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(fwd SHL K)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(fwd SHL SIZEOF REC)
             **** ERROR  110
0164 2105  0000     104   ld r5,#(fwd SHL 16)
             **** ERROR  110
0168 2105  0000     105   ld r5,#(xdat SHL 1)
             **** ERROR  110
016C 2105  0000     106   ld r5,#(xdat SHL 5)
             **** ERROR  110
0170 2105  0000     107   ld r5,#(xdat SHL K)
             **** ERROR  110
0174 2105  0000     108   ld r5,#(xdat SHL SIZEOF REC)
             **** ERROR  110
0178 2105  0000     109   ld r5,#(xdat SHL 16)
             **** ERROR  110
017C 2105  0000     110   ld r5,#(other SHL 1)
             **** ERROR  110
0180 2105  0000     111   ld r5,#(other SHL 5)
             **** ERROR  110
0184 2105  0000     112   ld r5,#(other SHL K)
             **** ERROR  110
0188 2105  0000     113   ld r5,#(other SHL SIZEOF REC)
             **** ERROR  110
018C 2105  0000     114   ld r5,#(other SHL 16)
             **** ERROR  110
0190 2105  0042     115   ld r5,#(33 SHL 1)
0194 2105  0420     116   ld r5,#(33 SHL 5)
0198 2105  1080     117   ld r5,#(33 SHL K)
019C 2105  2100     118   ld r5,#(33 SHL SIZEOF REC)
01A0 2105  0000     119   ld r5,#(33 SHL 16)
01A4 2105  0020     120   ld r5,#(16 SHL 1)
01A8 2105  0200     121   ld r5,#(16 SHL 5)
01AC 2105  0800     122   ld r5,#(16 SHL K)
01B0 2105  1000     123   ld r5,#(16 SHL SIZEOF REC)
01B4 2105  0000     124   ld r5,#(16 SHL 16)
01B8 2105  0040     125   ld r5,#(32 SHL 1)
01BC 2105  0400     126   ld r5,#(32 SHL 5)
01C0 2105  1000     127   ld r5,#(32 SHL K)
01C4 2105  2000     128   ld r5,#(32 SHL SIZEOF REC)
01C8 2105  0000     129   ld r5,#(32 SHL 16)
                    130 fwd:
01CC 9E08           131   ret
01CE                132 END tproc
                    133 END t

  20 errors
Assembly complete
