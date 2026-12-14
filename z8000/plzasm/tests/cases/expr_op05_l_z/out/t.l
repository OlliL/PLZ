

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
0000 1404  0000      15   ldl rr4,#(0 SHL 1)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 SHL 5)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 SHL K)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 SHL SIZEOF REC)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 SHL 16)
001C 0000  
001E 1404  0000      20   ldl rr4,#(1 SHL 1)
0022 0002  
0024 1404  0000      21   ldl rr4,#(1 SHL 5)
0028 0020  
002A 1404  0000      22   ldl rr4,#(1 SHL K)
002E 0080  
0030 1404  0000      23   ldl rr4,#(1 SHL SIZEOF REC)
0034 0100  
0036 1404  0001      24   ldl rr4,#(1 SHL 16)
003A 0000  
003C 1404  0000      25   ldl rr4,#(5 SHL 1)
0040 000A  
0042 1404  0000      26   ldl rr4,#(5 SHL 5)
0046 00A0  
0048 1404  0000      27   ldl rr4,#(5 SHL K)
004C 0280  
004E 1404  0000      28   ldl rr4,#(5 SHL SIZEOF REC)
0052 0500  
0054 1404  0005      29   ldl rr4,#(5 SHL 16)
0058 0000  
005A 1404  FFFF      30   ldl rr4,#(-5 SHL 1)
005E FFF6  
0060 1404  FFFF      31   ldl rr4,#(-5 SHL 5)
0064 FF60  
0066 1404  FFFF      32   ldl rr4,#(-5 SHL K)
006A FD80  
006C 1404  FFFF      33   ldl rr4,#(-5 SHL SIZEOF REC)
0070 FB00  
0072 1404  FFFB      34   ldl rr4,#(-5 SHL 16)
0076 0000  
0078 1404  0000      35   ldl rr4,#(%7F SHL 1)
007C 00FE  
007E 1404  0000      36   ldl rr4,#(%7F SHL 5)
0082 0FE0  
0084 1404  0000      37   ldl rr4,#(%7F SHL K)
0088 3F80  
008A 1404  0000      38   ldl rr4,#(%7F SHL SIZEOF REC)
008E 7F00  
0090 1404  007F      39   ldl rr4,#(%7F SHL 16)
0094 0000  
0096 1404  0000      40   ldl rr4,#(%FF SHL 1)
009A 01FE  
009C 1404  0000      41   ldl rr4,#(%FF SHL 5)
00A0 1FE0  
00A2 1404  0000      42   ldl rr4,#(%FF SHL K)
00A6 7F80  
00A8 1404  0000      43   ldl rr4,#(%FF SHL SIZEOF REC)
00AC FF00  
00AE 1404  00FF      44   ldl rr4,#(%FF SHL 16)
00B2 0000  
00B4 1404  0000      45   ldl rr4,#(%7FFF SHL 1)
00B8 FFFE  
00BA 1404  000F      46   ldl rr4,#(%7FFF SHL 5)
00BE FFE0  
00C0 1404  003F      47   ldl rr4,#(%7FFF SHL K)
00C4 FF80  
00C6 1404  007F      48   ldl rr4,#(%7FFF SHL SIZEOF REC)
00CA FF00  
00CC 1404  7FFF      49   ldl rr4,#(%7FFF SHL 16)
00D0 0000  
00D2 1404  0001      50   ldl rr4,#(%FFFF SHL 1)
00D6 FFFE  
00D8 1404  001F      51   ldl rr4,#(%FFFF SHL 5)
00DC FFE0  
00DE 1404  007F      52   ldl rr4,#(%FFFF SHL K)
00E2 FF80  
00E4 1404  00FF      53   ldl rr4,#(%FFFF SHL SIZEOF REC)
00E8 FF00  
00EA 1404  FFFF      54   ldl rr4,#(%FFFF SHL 16)
00EE 0000  
00F0 1404  0001      55   ldl rr4,#(%8000 SHL 1)
00F4 0000  
00F6 1404  0010      56   ldl rr4,#(%8000 SHL 5)
00FA 0000  
00FC 1404  0040      57   ldl rr4,#(%8000 SHL K)
0100 0000  
0102 1404  0080      58   ldl rr4,#(%8000 SHL SIZEOF REC)
0106 0000  
0108 1404  8000      59   ldl rr4,#(%8000 SHL 16)
010C 0000  
010E 1404  2468      60   ldl rr4,#(%12345678 SHL 1)
0112 ACF0  
0114 1404  468A      61   ldl rr4,#(%12345678 SHL 5)
0118 CF00  
011A 1404  1A2B      62   ldl rr4,#(%12345678 SHL K)
011E 3C00  
0120 1404  3456      63   ldl rr4,#(%12345678 SHL SIZEOF REC)
0124 7800  
0126 1404  5678      64   ldl rr4,#(%12345678 SHL 16)
012A 0000  
012C 1404  FFFF      65   ldl rr4,#(%FFFFFFFF SHL 1)
0130 FFFE  
0132 1404  FFFF      66   ldl rr4,#(%FFFFFFFF SHL 5)
0136 FFE0  
0138 1404  FFFF      67   ldl rr4,#(%FFFFFFFF SHL K)
013C FF80  
013E 1404  FFFF      68   ldl rr4,#(%FFFFFFFF SHL SIZEOF REC)
0142 FF00  
0144 1404  FFFF      69   ldl rr4,#(%FFFFFFFF SHL 16)
0148 0000  
014A 1404  0000      70   ldl rr4,#('A' SHL 1)
014E 0082  
0150 1404  0000      71   ldl rr4,#('A' SHL 5)
0154 0820  
0156 1404  0000      72   ldl rr4,#('A' SHL K)
015A 2080  
015C 1404  0000      73   ldl rr4,#('A' SHL SIZEOF REC)
0160 4100  
0162 1404  0041      74   ldl rr4,#('A' SHL 16)
0166 0000  
0168 1404  0000      75   ldl rr4,#('AB' SHL 1)
016C 8284  
016E 1404  0008      76   ldl rr4,#('AB' SHL 5)
0172 2840  
0174 1404  0020      77   ldl rr4,#('AB' SHL K)
0178 A100  
017A 1404  0041      78   ldl rr4,#('AB' SHL SIZEOF REC)
017E 4200  
0180 1404  4142      79   ldl rr4,#('AB' SHL 16)
0184 0000  
0186 1404  0000      80   ldl rr4,#(K SHL 1)
018A 000E  
018C 1404  0000      81   ldl rr4,#(K SHL 5)
0190 00E0  
0192 1404  0000      82   ldl rr4,#(K SHL K)
0196 0380  
0198 1404  0000      83   ldl rr4,#(K SHL SIZEOF REC)
019C 0700  
019E 1404  0007      84   ldl rr4,#(K SHL 16)
01A2 0000  
01A4 1404  FFFF      85   ldl rr4,#(KN SHL 1)
01A8 FFFA  
01AA 1404  FFFF      86   ldl rr4,#(KN SHL 5)
01AE FFA0  
01B0 1404  FFFF      87   ldl rr4,#(KN SHL K)
01B4 FE80  
01B6 1404  FFFF      88   ldl rr4,#(KN SHL SIZEOF REC)
01BA FD00  
01BC 1404  FFFD      89   ldl rr4,#(KN SHL 16)
01C0 0000  
01C2 1404  0000      90   ldl rr4,#(SIZEOF REC SHL 1)
01C6 0010  
01C8 1404  0000      91   ldl rr4,#(SIZEOF REC SHL 5)
01CC 0100  
01CE 1404  0000      92   ldl rr4,#(SIZEOF REC SHL K)
01D2 0400  
01D4 1404  0000      93   ldl rr4,#(SIZEOF REC SHL SIZEOF REC)
01D8 0800  
01DA 1404  0008      94   ldl rr4,#(SIZEOF REC SHL 16)
01DE 0000  
01E0 1404  0000      95   ldl rr4,#(back SHL 1)
             **** ERROR  110
01E4 0000  FFFF  
01E8 FFFF  
01EA 1404  0000      96   ldl rr4,#(back SHL 5)
             **** ERROR  110
01EE 0000  FFFF  
01F2 FFFF  
01F4 1404  0000      97   ldl rr4,#(back SHL K)
             **** ERROR  110
01F8 0000  FFFF  
01FC FFFF  
01FE 1404  0000      98   ldl rr4,#(back SHL SIZEOF REC)
             **** ERROR  110
0202 0000  FFFF  
0206 FFFF  
0208 1404  0000      99   ldl rr4,#(back SHL 16)
             **** ERROR  110
020C 0000  FFFF  
0210 FFFF  
0212 1404  0000     100   ldl rr4,#(fwd SHL 1)
             **** ERROR  110
0216 0000  FFFF  
021A FFFF  
021C 1404  0000     101   ldl rr4,#(fwd SHL 5)
             **** ERROR  110
0220 0000  FFFF  
0224 FFFF  
0226 1404  0000     102   ldl rr4,#(fwd SHL K)
             **** ERROR  110
022A 0000  FFFF  
022E FFFF  
0230 1404  0000     103   ldl rr4,#(fwd SHL SIZEOF REC)
             **** ERROR  110
0234 0000  FFFF  
0238 FFFF  
023A 1404  0000     104   ldl rr4,#(fwd SHL 16)
             **** ERROR  110
023E 0000  FFFF  
0242 FFFF  
0244 1404  0000     105   ldl rr4,#(xdat SHL 1)
             **** ERROR  110
0248 0000  FFFF  
024C FFFF  
024E 1404  0000     106   ldl rr4,#(xdat SHL 5)
             **** ERROR  110
0252 0000  FFFF  
0256 FFFF  
0258 1404  0000     107   ldl rr4,#(xdat SHL K)
             **** ERROR  110
025C 0000  FFFF  
0260 FFFF  
0262 1404  0000     108   ldl rr4,#(xdat SHL SIZEOF REC)
             **** ERROR  110
0266 0000  FFFF  
026A FFFF  
026C 1404  0000     109   ldl rr4,#(xdat SHL 16)
             **** ERROR  110
0270 0000  FFFF  
0274 FFFF  
0276 1404  0000     110   ldl rr4,#(other SHL 1)
             **** ERROR  110
027A 0000  FFFF  
027E FFFF  
0280 1404  0000     111   ldl rr4,#(other SHL 5)
             **** ERROR  110
0284 0000  FFFF  
0288 FFFF  
028A 1404  0000     112   ldl rr4,#(other SHL K)
             **** ERROR  110
028E 0000  FFFF  
0292 FFFF  
0294 1404  0000     113   ldl rr4,#(other SHL SIZEOF REC)
             **** ERROR  110
0298 0000  FFFF  
029C FFFF  
029E 1404  0000     114   ldl rr4,#(other SHL 16)
             **** ERROR  110
02A2 0000  FFFF  
02A6 FFFF  
02A8 1404  0000     115   ldl rr4,#(33 SHL 1)
02AC 0042  
02AE 1404  0000     116   ldl rr4,#(33 SHL 5)
02B2 0420  
02B4 1404  0000     117   ldl rr4,#(33 SHL K)
02B8 1080  
02BA 1404  0000     118   ldl rr4,#(33 SHL SIZEOF REC)
02BE 2100  
02C0 1404  0021     119   ldl rr4,#(33 SHL 16)
02C4 0000  
02C6 1404  0000     120   ldl rr4,#(16 SHL 1)
02CA 0020  
02CC 1404  0000     121   ldl rr4,#(16 SHL 5)
02D0 0200  
02D2 1404  0000     122   ldl rr4,#(16 SHL K)
02D6 0800  
02D8 1404  0000     123   ldl rr4,#(16 SHL SIZEOF REC)
02DC 1000  
02DE 1404  0010     124   ldl rr4,#(16 SHL 16)
02E2 0000  
02E4 1404  0000     125   ldl rr4,#(32 SHL 1)
02E8 0040  
02EA 1404  0000     126   ldl rr4,#(32 SHL 5)
02EE 0400  
02F0 1404  0000     127   ldl rr4,#(32 SHL K)
02F4 1000  
02F6 1404  0000     128   ldl rr4,#(32 SHL SIZEOF REC)
02FA 2000  
02FC 1404  0020     129   ldl rr4,#(32 SHL 16)
0300 0000  
                    130 fwd:
0302 9E08           131   ret
02B4                132 END tproc
                    133 END t

  20 errors
Assembly complete
