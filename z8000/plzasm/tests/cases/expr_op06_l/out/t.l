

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
0000 1404  0000      15   ldl rr4,#(0 SHR 1)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 SHR 5)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 SHR K)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 SHR SIZEOF REC)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 SHR 16)
001C 0000  
001E 1404  0000      20   ldl rr4,#(1 SHR 1)
0022 0000  
0024 1404  0000      21   ldl rr4,#(1 SHR 5)
0028 0000  
002A 1404  0000      22   ldl rr4,#(1 SHR K)
002E 0000  
0030 1404  0000      23   ldl rr4,#(1 SHR SIZEOF REC)
0034 0000  
0036 1404  0000      24   ldl rr4,#(1 SHR 16)
003A 0000  
003C 1404  0000      25   ldl rr4,#(5 SHR 1)
0040 0002  
0042 1404  0000      26   ldl rr4,#(5 SHR 5)
0046 0000  
0048 1404  0000      27   ldl rr4,#(5 SHR K)
004C 0000  
004E 1404  0000      28   ldl rr4,#(5 SHR SIZEOF REC)
0052 0000  
0054 1404  0000      29   ldl rr4,#(5 SHR 16)
0058 0000  
005A 1404  7FFF      30   ldl rr4,#(-5 SHR 1)
005E FFFD  
0060 1404  07FF      31   ldl rr4,#(-5 SHR 5)
0064 FFFF  
0066 1404  01FF      32   ldl rr4,#(-5 SHR K)
006A FFFF  
006C 1404  00FF      33   ldl rr4,#(-5 SHR SIZEOF REC)
0070 FFFF  
0072 1404  0000      34   ldl rr4,#(-5 SHR 16)
0076 FFFF  
0078 1404  0000      35   ldl rr4,#(%7F SHR 1)
007C 003F  
007E 1404  0000      36   ldl rr4,#(%7F SHR 5)
0082 0003  
0084 1404  0000      37   ldl rr4,#(%7F SHR K)
0088 0000  
008A 1404  0000      38   ldl rr4,#(%7F SHR SIZEOF REC)
008E 0000  
0090 1404  0000      39   ldl rr4,#(%7F SHR 16)
0094 0000  
0096 1404  0000      40   ldl rr4,#(%FF SHR 1)
009A 007F  
009C 1404  0000      41   ldl rr4,#(%FF SHR 5)
00A0 0007  
00A2 1404  0000      42   ldl rr4,#(%FF SHR K)
00A6 0001  
00A8 1404  0000      43   ldl rr4,#(%FF SHR SIZEOF REC)
00AC 0000  
00AE 1404  0000      44   ldl rr4,#(%FF SHR 16)
00B2 0000  
00B4 1404  0000      45   ldl rr4,#(%7FFF SHR 1)
00B8 3FFF  
00BA 1404  0000      46   ldl rr4,#(%7FFF SHR 5)
00BE 03FF  
00C0 1404  0000      47   ldl rr4,#(%7FFF SHR K)
00C4 00FF  
00C6 1404  0000      48   ldl rr4,#(%7FFF SHR SIZEOF REC)
00CA 007F  
00CC 1404  0000      49   ldl rr4,#(%7FFF SHR 16)
00D0 0000  
00D2 1404  0000      50   ldl rr4,#(%FFFF SHR 1)
00D6 7FFF  
00D8 1404  0000      51   ldl rr4,#(%FFFF SHR 5)
00DC 07FF  
00DE 1404  0000      52   ldl rr4,#(%FFFF SHR K)
00E2 01FF  
00E4 1404  0000      53   ldl rr4,#(%FFFF SHR SIZEOF REC)
00E8 00FF  
00EA 1404  0000      54   ldl rr4,#(%FFFF SHR 16)
00EE 0000  
00F0 1404  0000      55   ldl rr4,#(%8000 SHR 1)
00F4 4000  
00F6 1404  0000      56   ldl rr4,#(%8000 SHR 5)
00FA 0400  
00FC 1404  0000      57   ldl rr4,#(%8000 SHR K)
0100 0100  
0102 1404  0000      58   ldl rr4,#(%8000 SHR SIZEOF REC)
0106 0080  
0108 1404  0000      59   ldl rr4,#(%8000 SHR 16)
010C 0000  
010E 1404  091A      60   ldl rr4,#(%12345678 SHR 1)
0112 2B3C  
0114 1404  0091      61   ldl rr4,#(%12345678 SHR 5)
0118 A2B3  
011A 1404  0024      62   ldl rr4,#(%12345678 SHR K)
011E 68AC  
0120 1404  0012      63   ldl rr4,#(%12345678 SHR SIZEOF REC)
0124 3456  
0126 1404  0000      64   ldl rr4,#(%12345678 SHR 16)
012A 1234  
012C 1404  7FFF      65   ldl rr4,#(%FFFFFFFF SHR 1)
0130 FFFF  
0132 1404  07FF      66   ldl rr4,#(%FFFFFFFF SHR 5)
0136 FFFF  
0138 1404  01FF      67   ldl rr4,#(%FFFFFFFF SHR K)
013C FFFF  
013E 1404  00FF      68   ldl rr4,#(%FFFFFFFF SHR SIZEOF REC)
0142 FFFF  
0144 1404  0000      69   ldl rr4,#(%FFFFFFFF SHR 16)
0148 FFFF  
014A 1404  0000      70   ldl rr4,#('A' SHR 1)
014E 0020  
0150 1404  0000      71   ldl rr4,#('A' SHR 5)
0154 0002  
0156 1404  0000      72   ldl rr4,#('A' SHR K)
015A 0000  
015C 1404  0000      73   ldl rr4,#('A' SHR SIZEOF REC)
0160 0000  
0162 1404  0000      74   ldl rr4,#('A' SHR 16)
0166 0000  
0168 1404  0000      75   ldl rr4,#('AB' SHR 1)
016C 20A1  
016E 1404  0000      76   ldl rr4,#('AB' SHR 5)
0172 020A  
0174 1404  0000      77   ldl rr4,#('AB' SHR K)
0178 0082  
017A 1404  0000      78   ldl rr4,#('AB' SHR SIZEOF REC)
017E 0041  
0180 1404  0000      79   ldl rr4,#('AB' SHR 16)
0184 0000  
0186 1404  0000      80   ldl rr4,#(K SHR 1)
018A 0003  
018C 1404  0000      81   ldl rr4,#(K SHR 5)
0190 0000  
0192 1404  0000      82   ldl rr4,#(K SHR K)
0196 0000  
0198 1404  0000      83   ldl rr4,#(K SHR SIZEOF REC)
019C 0000  
019E 1404  0000      84   ldl rr4,#(K SHR 16)
01A2 0000  
01A4 1404  7FFF      85   ldl rr4,#(KN SHR 1)
01A8 FFFE  
01AA 1404  07FF      86   ldl rr4,#(KN SHR 5)
01AE FFFF  
01B0 1404  01FF      87   ldl rr4,#(KN SHR K)
01B4 FFFF  
01B6 1404  00FF      88   ldl rr4,#(KN SHR SIZEOF REC)
01BA FFFF  
01BC 1404  0000      89   ldl rr4,#(KN SHR 16)
01C0 FFFF  
01C2 1404  0000      90   ldl rr4,#(SIZEOF REC SHR 1)
01C6 0004  
01C8 1404  0000      91   ldl rr4,#(SIZEOF REC SHR 5)
01CC 0000  
01CE 1404  0000      92   ldl rr4,#(SIZEOF REC SHR K)
01D2 0000  
01D4 1404  0000      93   ldl rr4,#(SIZEOF REC SHR SIZEOF REC)
01D8 0000  
01DA 1404  0000      94   ldl rr4,#(SIZEOF REC SHR 16)
01DE 0000  
01E0 1404  0000      95   ldl rr4,#(back SHR 1)
             **** ERROR  110
01E4 0000  FFFF  
01E8 FFFF  
01EA 1404  0000      96   ldl rr4,#(back SHR 5)
             **** ERROR  110
01EE 0000  FFFF  
01F2 FFFF  
01F4 1404  0000      97   ldl rr4,#(back SHR K)
             **** ERROR  110
01F8 0000  FFFF  
01FC FFFF  
01FE 1404  0000      98   ldl rr4,#(back SHR SIZEOF REC)
             **** ERROR  110
0202 0000  FFFF  
0206 FFFF  
0208 1404  0000      99   ldl rr4,#(back SHR 16)
             **** ERROR  110
020C 0000  FFFF  
0210 FFFF  
0212 1404  0000     100   ldl rr4,#(fwd SHR 1)
             **** ERROR  110
0216 0000  FFFF  
021A FFFF  
021C 1404  0000     101   ldl rr4,#(fwd SHR 5)
             **** ERROR  110
0220 0000  FFFF  
0224 FFFF  
0226 1404  0000     102   ldl rr4,#(fwd SHR K)
             **** ERROR  110
022A 0000  FFFF  
022E FFFF  
0230 1404  0000     103   ldl rr4,#(fwd SHR SIZEOF REC)
             **** ERROR  110
0234 0000  FFFF  
0238 FFFF  
023A 1404  0000     104   ldl rr4,#(fwd SHR 16)
             **** ERROR  110
023E 0000  FFFF  
0242 FFFF  
0244 1404  0000     105   ldl rr4,#(xdat SHR 1)
             **** ERROR  110
0248 0000  FFFF  
024C FFFF  
024E 1404  0000     106   ldl rr4,#(xdat SHR 5)
             **** ERROR  110
0252 0000  FFFF  
0256 FFFF  
0258 1404  0000     107   ldl rr4,#(xdat SHR K)
             **** ERROR  110
025C 0000  FFFF  
0260 FFFF  
0262 1404  0000     108   ldl rr4,#(xdat SHR SIZEOF REC)
             **** ERROR  110
0266 0000  FFFF  
026A FFFF  
026C 1404  0000     109   ldl rr4,#(xdat SHR 16)
             **** ERROR  110
0270 0000  FFFF  
0274 FFFF  
0276 1404  0000     110   ldl rr4,#(other SHR 1)
             **** ERROR  110
027A 0000  FFFF  
027E FFFF  
0280 1404  0000     111   ldl rr4,#(other SHR 5)
             **** ERROR  110
0284 0000  FFFF  
0288 FFFF  
028A 1404  0000     112   ldl rr4,#(other SHR K)
             **** ERROR  110
028E 0000  FFFF  
0292 FFFF  
0294 1404  0000     113   ldl rr4,#(other SHR SIZEOF REC)
             **** ERROR  110
0298 0000  FFFF  
029C FFFF  
029E 1404  0000     114   ldl rr4,#(other SHR 16)
             **** ERROR  110
02A2 0000  FFFF  
02A6 FFFF  
02A8 1404  0000     115   ldl rr4,#(33 SHR 1)
02AC 0010  
02AE 1404  0000     116   ldl rr4,#(33 SHR 5)
02B2 0001  
02B4 1404  0000     117   ldl rr4,#(33 SHR K)
02B8 0000  
02BA 1404  0000     118   ldl rr4,#(33 SHR SIZEOF REC)
02BE 0000  
02C0 1404  0000     119   ldl rr4,#(33 SHR 16)
02C4 0000  
02C6 1404  0000     120   ldl rr4,#(16 SHR 1)
02CA 0008  
02CC 1404  0000     121   ldl rr4,#(16 SHR 5)
02D0 0000  
02D2 1404  0000     122   ldl rr4,#(16 SHR K)
02D6 0000  
02D8 1404  0000     123   ldl rr4,#(16 SHR SIZEOF REC)
02DC 0000  
02DE 1404  0000     124   ldl rr4,#(16 SHR 16)
02E2 0000  
02E4 1404  0000     125   ldl rr4,#(32 SHR 1)
02E8 0010  
02EA 1404  0000     126   ldl rr4,#(32 SHR 5)
02EE 0001  
02F0 1404  0000     127   ldl rr4,#(32 SHR K)
02F4 0000  
02F6 1404  0000     128   ldl rr4,#(32 SHR SIZEOF REC)
02FA 0000  
02FC 1404  0000     129   ldl rr4,#(32 SHR 16)
0300 0000  
                    130 fwd:
0302 9E08           131   ret
02B4                132 END tproc
                    133 END t

  20 errors
Assembly complete
