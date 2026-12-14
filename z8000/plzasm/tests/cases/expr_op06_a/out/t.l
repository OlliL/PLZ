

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
0000 6105  0000      15   ld r5,0 SHR 1
0004 6105  0000      16   ld r5,0 SHR 5
0008 6105  0000      17   ld r5,0 SHR K
000C 6105  0000      18   ld r5,0 SHR SIZEOF REC
0010 6105  0000      19   ld r5,0 SHR 16
0014 6105  0000      20   ld r5,1 SHR 1
0018 6105  0000      21   ld r5,1 SHR 5
001C 6105  0000      22   ld r5,1 SHR K
0020 6105  0000      23   ld r5,1 SHR SIZEOF REC
0024 6105  0000      24   ld r5,1 SHR 16
0028 6105  0002      25   ld r5,5 SHR 1
002C 6105  0000      26   ld r5,5 SHR 5
0030 6105  0000      27   ld r5,5 SHR K
0034 6105  0000      28   ld r5,5 SHR SIZEOF REC
0038 6105  0000      29   ld r5,5 SHR 16
003C 6105  FFFD      30   ld r5,-5 SHR 1
0040 6105  FFFF      31   ld r5,-5 SHR 5
0044 6105  FFFF      32   ld r5,-5 SHR K
0048 6105  FFFF      33   ld r5,-5 SHR SIZEOF REC
004C 6105  FFFF      34   ld r5,-5 SHR 16
0050 6105  003F      35   ld r5,%7F SHR 1
0054 6105  0003      36   ld r5,%7F SHR 5
0058 6105  0000      37   ld r5,%7F SHR K
005C 6105  0000      38   ld r5,%7F SHR SIZEOF REC
0060 6105  0000      39   ld r5,%7F SHR 16
0064 6105  007F      40   ld r5,%FF SHR 1
0068 6105  0007      41   ld r5,%FF SHR 5
006C 6105  0001      42   ld r5,%FF SHR K
0070 6105  0000      43   ld r5,%FF SHR SIZEOF REC
0074 6105  0000      44   ld r5,%FF SHR 16
0078 6105  3FFF      45   ld r5,%7FFF SHR 1
007C 6105  03FF      46   ld r5,%7FFF SHR 5
0080 6105  00FF      47   ld r5,%7FFF SHR K
0084 6105  007F      48   ld r5,%7FFF SHR SIZEOF REC
0088 6105  0000      49   ld r5,%7FFF SHR 16
008C 6105  7FFF      50   ld r5,%FFFF SHR 1
0090 6105  07FF      51   ld r5,%FFFF SHR 5
0094 6105  01FF      52   ld r5,%FFFF SHR K
0098 6105  00FF      53   ld r5,%FFFF SHR SIZEOF REC
009C 6105  0000      54   ld r5,%FFFF SHR 16
00A0 6105  4000      55   ld r5,%8000 SHR 1
00A4 6105  0400      56   ld r5,%8000 SHR 5
00A8 6105  0100      57   ld r5,%8000 SHR K
00AC 6105  0080      58   ld r5,%8000 SHR SIZEOF REC
00B0 6105  0000      59   ld r5,%8000 SHR 16
00B4 6105  2B3C      60   ld r5,%12345678 SHR 1
00B8 6105  A2B3      61   ld r5,%12345678 SHR 5
00BC 6105  68AC      62   ld r5,%12345678 SHR K
00C0 6105  3456      63   ld r5,%12345678 SHR SIZEOF REC
00C4 6105  1234      64   ld r5,%12345678 SHR 16
00C8 6105  FFFF      65   ld r5,%FFFFFFFF SHR 1
00CC 6105  FFFF      66   ld r5,%FFFFFFFF SHR 5
00D0 6105  FFFF      67   ld r5,%FFFFFFFF SHR K
00D4 6105  FFFF      68   ld r5,%FFFFFFFF SHR SIZEOF REC
00D8 6105  FFFF      69   ld r5,%FFFFFFFF SHR 16
00DC 6105  0020      70   ld r5,'A' SHR 1
00E0 6105  0002      71   ld r5,'A' SHR 5
00E4 6105  0000      72   ld r5,'A' SHR K
00E8 6105  0000      73   ld r5,'A' SHR SIZEOF REC
00EC 6105  0000      74   ld r5,'A' SHR 16
00F0 6105  20A1      75   ld r5,'AB' SHR 1
00F4 6105  020A      76   ld r5,'AB' SHR 5
00F8 6105  0082      77   ld r5,'AB' SHR K
00FC 6105  0041      78   ld r5,'AB' SHR SIZEOF REC
0100 6105  0000      79   ld r5,'AB' SHR 16
0104 6105  0003      80   ld r5,K SHR 1
0108 6105  0000      81   ld r5,K SHR 5
010C 6105  0000      82   ld r5,K SHR K
0110 6105  0000      83   ld r5,K SHR SIZEOF REC
0114 6105  0000      84   ld r5,K SHR 16
0118 6105  FFFE      85   ld r5,KN SHR 1
011C 6105  FFFF      86   ld r5,KN SHR 5
0120 6105  FFFF      87   ld r5,KN SHR K
0124 6105  FFFF      88   ld r5,KN SHR SIZEOF REC
0128 6105  FFFF      89   ld r5,KN SHR 16
012C 6105  0004      90   ld r5,SIZEOF REC SHR 1
0130 6105  0000      91   ld r5,SIZEOF REC SHR 5
0134 6105  0000      92   ld r5,SIZEOF REC SHR K
0138 6105  0000      93   ld r5,SIZEOF REC SHR SIZEOF REC
013C 6105  0000      94   ld r5,SIZEOF REC SHR 16
0140 6105  0000      95   ld r5,back SHR 1
             **** ERROR  110
0144 6105  0000      96   ld r5,back SHR 5
             **** ERROR  110
0148 6105  0000      97   ld r5,back SHR K
             **** ERROR  110
014C 6105  0000      98   ld r5,back SHR SIZEOF REC
             **** ERROR  110
0150 6105  0000      99   ld r5,back SHR 16
             **** ERROR  110
0154 6105  0000     100   ld r5,fwd SHR 1
             **** ERROR  110
0158 6105  0000     101   ld r5,fwd SHR 5
             **** ERROR  110
015C 6105  0000     102   ld r5,fwd SHR K
             **** ERROR  110
0160 6105  0000     103   ld r5,fwd SHR SIZEOF REC
             **** ERROR  110
0164 6105  0000     104   ld r5,fwd SHR 16
             **** ERROR  110
0168 6105  0000     105   ld r5,xdat SHR 1
             **** ERROR  110
016C 6105  0000     106   ld r5,xdat SHR 5
             **** ERROR  110
0170 6105  0000     107   ld r5,xdat SHR K
             **** ERROR  110
0174 6105  0000     108   ld r5,xdat SHR SIZEOF REC
             **** ERROR  110
0178 6105  0000     109   ld r5,xdat SHR 16
             **** ERROR  110
017C 6105  0000     110   ld r5,other SHR 1
             **** ERROR  110
0180 6105  0000     111   ld r5,other SHR 5
             **** ERROR  110
0184 6105  0000     112   ld r5,other SHR K
             **** ERROR  110
0188 6105  0000     113   ld r5,other SHR SIZEOF REC
             **** ERROR  110
018C 6105  0000     114   ld r5,other SHR 16
             **** ERROR  110
0190 6105  0010     115   ld r5,33 SHR 1
0194 6105  0001     116   ld r5,33 SHR 5
0198 6105  0000     117   ld r5,33 SHR K
019C 6105  0000     118   ld r5,33 SHR SIZEOF REC
01A0 6105  0000     119   ld r5,33 SHR 16
01A4 6105  0008     120   ld r5,16 SHR 1
01A8 6105  0000     121   ld r5,16 SHR 5
01AC 6105  0000     122   ld r5,16 SHR K
01B0 6105  0000     123   ld r5,16 SHR SIZEOF REC
01B4 6105  0000     124   ld r5,16 SHR 16
01B8 6105  0010     125   ld r5,32 SHR 1
01BC 6105  0001     126   ld r5,32 SHR 5
01C0 6105  0000     127   ld r5,32 SHR K
01C4 6105  0000     128   ld r5,32 SHR SIZEOF REC
01C8 6105  0000     129   ld r5,32 SHR 16
                    130 fwd:
01CC 9E08           131   ret
01CE                132 END tproc
                    133 END t

  20 errors
Assembly complete
