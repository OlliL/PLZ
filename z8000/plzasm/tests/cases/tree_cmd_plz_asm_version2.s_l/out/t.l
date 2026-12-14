

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! version2.s: /lib/as2d and /lib/asz2d data 0x02d0..0x03d8 (PLZ/ASM, data only): version.s with the copyright
                      2   line as WEGA patched it in the data files of pass 2 ("COPYRIGHT by ZILOG, INC." made "COPYRIGHT by 87wega3.2 ."
                      3   there, dots in /bin/as); the SCCS line, the head of a listing page (_plineb: the version for
                      4   -v, from 18 on the string of -d). The head is cut into four arrays: a string longer than about 80 characters is
                      5   error 230 of as. !
                      6 
                      7 version MODULE
                      8 
                      9 GLOBAL
0000 70  6C  7A      10 copyright ARRAY [* BYTE] := 'plzasm    1.6 800206 COPYRIGHT by 87wega3.2 . 1978, 1979, 1980, 1981, 1982'
0003 61  73  6D  
0006 20  20  20  
0009 20  31  2E  
000C 36  20  38  
000F 30  30  32  
0012 30  36  20  
0015 43  4F  50  
0018 59  52  49  
001B 47  48  54  
001E 20  62  79  
0021 20  38  37  
0024 77  65  67  
0027 61  33  2E  
002A 32  20  2E  
002D 20  31  39  
0030 37  38  2C  
0033 20  31  39  
0036 37  39  2C  
0039 20  31  39  
003C 38  30  2C  
003F 20  31  39  
0042 38  31  2C  
0045 20  31  39  
0048 38  32  
004A 40  5B  24      11 sccsid ARRAY [* BYTE] := '@[$]S8K.VERSION.S%T1.6 05/10/82 17:22:19 87wega3.2%00'
004D 5D  53  38  
0050 4B  2E  56  
0053 45  52  53  
0056 49  4F  4E  
0059 2E  53  09  
005C 31  2E  36  
005F 20  30  35  
0062 2F  31  30  
0065 2F  38  32  
0068 20  31  37  
006B 3A  32  32  
006E 3A  31  39  
0071 20  38  37  
0074 77  65  67  
0077 61  33  2E  
007A 32  00  
007C 70  6C  7A      12 _plineb ARRAY [* BYTE] := 'plzasm    1.6                                  %R'
007F 61  73  6D  
0082 20  20  20  
0085 20  31  2E  
0088 36  20  20  
008B 20  20  20  
008E 20  20  20  
0091 20  20  20  
0094 20  20  20  
0097 20  20  20  
009A 20  20  20  
009D 20  20  20  
00A0 20  20  20  
00A3 20  20  20  
00A6 20  20  20  
00A9 20  20  0D  
00AC 20  20  20      13 header2 ARRAY [* BYTE] := '                                           '
00AF 20  20  20  
00B2 20  20  20  
00B5 20  20  20  
00B8 20  20  20  
00BB 20  20  20  
00BE 20  20  20  
00C1 20  20  20  
00C4 20  20  20  
00C7 20  20  20  
00CA 20  20  20  
00CD 20  20  20  
00D0 20  20  20  
00D3 20  20  20  
00D6 20  
00D7 20  20  20      14 header3 ARRAY [* BYTE] := '                                            '
00DA 20  20  20  
00DD 20  20  20  
00E0 20  20  20  
00E3 20  20  20  
00E6 20  20  20  
00E9 20  20  20  
00EC 20  20  20  
00EF 20  20  20  
00F2 20  20  20  
00F5 20  20  20  
00F8 20  20  20  
00FB 20  20  20  
00FE 20  20  20  
0101 20  20  
0103                 15 header4 ARRAY [5 BYTE]
                     16 
                     17 END version

   0 errors
Assembly complete
