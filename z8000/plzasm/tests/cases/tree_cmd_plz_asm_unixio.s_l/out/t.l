

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! unixio.s: /bin/as 0x1624..0x1668 (PLZ/ASM; u8as: s.unixio), with its data 0x02a4..0x02c4: GETSEQ and PUTSEQ of the
                      2   bytes (bstream), Exit; the logical units LuTable. !
                      3 
                      4 unixio MODULE
                      5 
                      6 EXTERNAL
                      7 _read PROCEDURE
                      8 _write PROCEDURE
                      9 _exit PROCEDURE
                     10 
                     11 GLOBAL
0000 FFFF  0000      12 _LuTable ARRAY [16 WORD] := [%FFFF 0 1 1 %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF %FFFF]
0004 0001  0001  
0008 FFFF  FFFF  
000C FFFF  FFFF  
0010 FFFF  FFFF  
0014 FFFF  FFFF  
0018 FFFF  FFFF  
001C FFFF  FFFF  
                     13 
                     14 GLOBAL
0000                 15 _BGETSEQ PROCEDURE
                     16 ENTRY
0000 2103  0000*     17 	ld r3,#_read
0004 E803            18 	jr bstream
0006                 19 END _BGETSEQ
                     20 
0006                 21 _BPUTSEQ PROCEDURE
                     22 ENTRY
0006 2103  0000*     23 	ld r3,#_write
000A E800            24 	jr bstream
000C                 25 END _BPUTSEQ
                     26 
000C                 27 bstream PROCEDURE
                     28 ENTRY
000C A171            29 	ld r1,r7
000E 8811            30 	xorb rh1,rh1
0010 B319  0001      31 	sla r1,#1
0014 6117  0000'     32 	ld r7,_LuTable(r1)
0018 93F5            33 	push @r15,r5
001A 1F30            34 	call @r3
001C 97F5            35 	pop r5,@r15
001E A120            36 	ld r0,r2
0020 2101  0080      37 	ld r1,#%80
0024 8B50            38 	cp r0,r5
0026 E609            39 	IF NE THEN
0028 0B00  FFFF      40 		cp r0,#%FFFF
002C EE04            41 		IF EQ THEN
002E 8900            42 			xor r0,r0
0030 2101  00C6      43 			ld r1,#%C6
0034 E802            44 		ELSE
0036 2101  00C9      45 			ld r1,#%C9
                     46 		FI
                     47 	FI
003A A102            48 	ld r2,r0
003C A113            49 	ld r3,r1
003E 9E08            50 	ret
0040                 51 END bstream
                     52 
0040                 53 _Exit PROCEDURE
                     54 ENTRY
0040 5F00  0000*     55 	call _exit
0044                 56 END _Exit
                     57 
                     58 END unixio

   0 errors
Assembly complete
