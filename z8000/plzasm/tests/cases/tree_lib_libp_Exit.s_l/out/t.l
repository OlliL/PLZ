

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! Exit.s: member Exit.o of /usr/lib/libp.a (PLZ/ASM, Zilog 11/09/81), written from the member;
                      2   the SCCS line as in WEGA (Zilog, Inc. patched to 87wega3.2c.) !
                      3 
                      4 Exit MODULE
                      5 
                      6 EXTERNAL
                      7 _exit PROCEDURE
                      8 
                      9 INTERNAL
0000 40  5B  24      10 sccsid ARRAY [* BYTE] := '@[$]Exit.s%T1.1 11/09/81 12:05:50 - 87wega3.2c.%00'
0003 5D  45  78  
0006 69  74  2E  
0009 73  09  31  
000C 2E  31  20  
000F 31  31  2F  
0012 30  39  2F  
0015 38  31  20  
0018 31  32  3A  
001B 30  35  3A  
001E 35  30  20  
0021 2D  20  38  
0024 37  77  65  
0027 67  61  33  
002A 2E  32  63  
002D 2E  00  
                     11 
                     12 GLOBAL
0000                 13 _Exit PROCEDURE
                     14 ENTRY
0000 5F00  0000*     15 	call _exit
0004                 16 END _Exit
                     17 
                     18 END Exit

   0 errors
Assembly complete
