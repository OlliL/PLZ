

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! bstream.s: member bstream.o of /usr/lib/libp.a (PLZ/ASM, Zilog 11/09/81), written from the member;
                      2   the SCCS line as in WEGA (Zilog, Inc. patched to 87wega3.2c.) !
                      3 
                      4 Bstream MODULE
                      5 
                      6 INTERNAL
0000 40  5B  24       7 sccsid ARRAY [* BYTE] := '@[$]bstream.s%T1.1 11/09/81 12:06:04 - 87wega3.2c.%00'
0003 5D  62  73  
0006 74  72  65  
0009 61  6D  2E  
000C 73  09  31  
000F 2E  31  20  
0012 31  31  2F  
0015 30  39  2F  
0018 38  31  20  
001B 31  32  3A  
001E 30  36  3A  
0021 30  34  20  
0024 2D  20  38  
0027 37  77  65  
002A 67  61  33  
002D 2E  32  63  
0030 2E  00  
                      8 
                      9 EXTERNAL
                     10 _LuTable ARRAY [20 WORD]
                     11 
                     12 GLOBAL
0000                 13 bstream PROCEDURE
                     14 ENTRY
0000 A171            15 	ld r1,r7
0002 8811            16 	xorb rh1,rh1
0004 B319  0001      17 	sla r1,#1
0008 6117  0000*     18 	ld r7,_LuTable(r1)
000C 93F5            19 	push @r15,r5
000E 1F30            20 	call @r3
0010 97F5            21 	pop r5,@r15
0012 A120            22 	ld r0,r2
0014 2101  0080      23 	ld r1,#%80
0018 8B50            24 	cp r0,r5
001A E609            25 	IF NE THEN
001C 0B00  FFFF      26 		cp r0,#%FFFF
0020 EE04            27 		IF EQ THEN
0022 8900            28 			xor r0,r0
0024 2101  00C6      29 			ld r1,#%C6
0028 E802            30 		ELSE
002A 2101  00C9      31 			ld r1,#%C9
                     32 		FI
                     33 	FI
002E A102            34 	ld r2,r0
0030 A113            35 	ld r3,r1
0032 9E08            36 	ret
0034                 37 END bstream
                     38 
                     39 END Bstream

   0 errors
Assembly complete
