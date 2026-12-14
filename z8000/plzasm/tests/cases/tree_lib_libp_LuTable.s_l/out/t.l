

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! LuTable.s: member LuTable.o of /usr/lib/libp.a (PLZ/ASM, Zilog 11/09/81), written from the member;
                      2   the SCCS line as in WEGA (Zilog, Inc. patched to 87wega3.2c.) !
                      3 
                      4 LuTable MODULE
                      5 
                      6 INTERNAL
0000 40  5B  24       7 sccsid ARRAY [* BYTE] := '@[$]LuTable.s%T1.1 11/09/81 12:05:53 - 87wega3.2c.%00'
0003 5D  4C  75  
0006 54  61  62  
0009 6C  65  2E  
000C 73  09  31  
000F 2E  31  20  
0012 31  31  2F  
0015 30  39  2F  
0018 38  31  20  
001B 31  32  3A  
001E 30  35  3A  
0021 35  33  20  
0024 2D  20  38  
0027 37  77  65  
002A 67  61  33  
002D 2E  32  63  
0030 2E  00  
                      8 
                      9 GLOBAL
0032 0000  0001      10 _LuTable ARRAY [16 WORD] := [0 1 1 %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF]
0036 0001  FFFF  
003A FFFF  FFFF  
003E FFFF  FFFF  
0042 FFFF  FFFF  
0046 FFFF  FFFF  
004A FFFF  FFFF  
004E FFFF  FFFF  
                     11 
                     12 END LuTable

   0 errors
Assembly complete
