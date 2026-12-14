

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! bgetseq.s: member bgetseq.o of /usr/lib/libp.a (PLZ/ASM, Zilog 11/09/81), written from the member;
                      2   the SCCS line as in WEGA (Zilog, Inc. patched to 87wega3.2c.) !
                      3 
                      4 Bgetseq MODULE
                      5 
                      6 INTERNAL
0000 40  5B  24       7 sccsid ARRAY [* BYTE] := '@[$]bgetseq.s%T1.1 11/09/81 12:05:57 - 87wega3.2c.%00'
0003 5D  62  67  
0006 65  74  73  
0009 65  71  2E  
000C 73  09  31  
000F 2E  31  20  
0012 31  31  2F  
0015 30  39  2F  
0018 38  31  20  
001B 31  32  3A  
001E 30  35  3A  
0021 35  37  20  
0024 2D  20  38  
0027 37  77  65  
002A 67  61  33  
002D 2E  32  63  
0030 2E  00  
                      8 
                      9 EXTERNAL
                     10 bstream PROCEDURE
                     11 _read PROCEDURE
                     12 
                     13 GLOBAL
                     14 _BGETSEQ LABEL
0000                 15 _bgetseq PROCEDURE
                     16 ENTRY
                     17 _BGETSEQ:
0000 2103  0000*     18 	ld r3,#_read
0004 5F00  0000*     19 	call bstream
0008                 20 END _bgetseq
                     21 
                     22 END Bgetseq

   0 errors
Assembly complete
