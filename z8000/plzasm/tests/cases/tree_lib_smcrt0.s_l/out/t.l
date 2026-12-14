

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! smcrt0.s: the start-up code of a segmented program with profiling (scc -p) !
                      2 
                      3 smcrt0_s module
                      4 
                      5 $segmented
                      6 
                      7 internal
0000                  8 foo		word
0002 4E  6F  20       9 msg		array [* byte] := 'No space for monitor buffer%r'
0005 73  70  61  
0008 63  65  20  
000B 66  6F  72  
000E 20  6D  6F  
0011 6E  69  74  
0014 6F  72  20  
0017 62  75  66  
001A 66  65  72  
001D 0D  
                     10 
                     11 external
                     12 _stkseg		procedure
                     13 _environ	long
                     14 _sbuff		array [60 byte]
                     15 _segsizes	array [40 byte]
                     16 _sgstat		procedure
                     17 _segmon		procedure
                     18 __cleanup	procedure
                     19 _main		procedure
                     20 
                     21 global
                     22 
0000                 23 start procedure
                     24 	entry
0000 7606  0000      25 		lda	rr6,_segsizes
0004 0000* 
0006 5F00  0000      26 		call	_sgstat
000A 0000* 
000C 0B02  FFFF      27 		cp	r2,#%FFFF
0010 E643            28 		jr	eq,_nospace
0012 7602  0000      29 		lda	rr2,_segsizes
0016 0000* 
0018 7606  0000      30 		lda	rr6,_sbuff
001C 0000* 
                     31 _loop:
001E 1424            32 		ldl	rr4,@rr2
0020 1D64            33 		ldl	@rr6,rr4
0022 0A04  FFFF      34 		cpb	rh4,#%FF
0026 E610            35 		jr	eq,_done
0028 A973            36 		inc	r7,#4
002A 0D65  0000      37 		ld	@rr6,#0
002E 1002  0000      38 		cpl	rr2,#_segsizes
0032 0000* 
0034 EE04            39 		jr	ne,_next
0036 1400  8000'     40 		ldl	rr0,#eprol
003A 00D8' 
003C 2F61            41 		ld	@rr6,r1
                     42 _next:
003E A933            43 		inc	r3,#4
0040 A971            44 		inc	r7,#2
0042 5E08  8000'     45 		jp	_loop
0046 001E' 
                     46 _done:
0048 7606  0000      47 		lda	rr6,_sbuff
004C 0000* 
004E 2105  012C      48 		ld	r5,#300
0052 5F00  0000      49 		call	_segmon
0056 0000* 
0058 ABF3            50 		dec	r15,#4
005A 5DF8  0000*     51 		ldl	|_stkseg|(r15),rr8
005E 61F7  0004*     52 		ld	r7,|_stkseg+4|(r15)
0062 76F4  0006*     53 		lda	rr4,|_stkseg+6|(r15)
0066 1442            54 		ldl	rr2,@rr4
0068 0303  0002      55 		sub	r3,#2
006C 0D28            56 		clr	@rr2
006E 0103  0002      57 		add	r3,#2
0072 A178            58 		ld	r8,r7
0074 A980            59 		inc	r8,#1
0076 B389  0002      60 		sla	r8,#2
007A 9442            61 		ldl	rr2,rr4
007C 8183            62 		add	r3,r8
007E 5D02  0000      63 		ldl	_environ,rr2
0082 0000* 
0084 54F8  0000*     64 		ldl	rr8,|_stkseg|(r15)
0088 A9F3            65 		inc	r15,#4
008A 5F00  0000      66 		call	_main
008E 0000* 
0090 A128            67 		ld	r8,r2
0092 5F00  8000'     68 		call	_exit
0096 00B6' 
                     69 _nospace:
0098 2100  0002      70 		ld	r0,#2
009C 7602  8100'     71 		lda	rr2,msg
00A0 0002' 
00A2 A121            72 		ld	r1,r2
00A4 A132            73 		ld	r2,r3
00A6 2103  001C      74 		ld	r3,#28
00AA 7F04            75 		sc	#4
00AC 2107  FFFF      76 		ld	r7,#%FFFF
00B0 5F00  8000'     77 		call	_exit
00B4 00B6' 
00B6                 78 end start
                     79 
00B6                 80 _exit procedure
                     81 	entry
00B6 4D05  0000      82 		ld	_sbuff,#%FFFF
00BA 0000* FFFF  
00BE 7606  0000      83 		lda	rr6,_sbuff
00C2 0000* 
00C4 2105  0000      84 		ld	r5,#0
00C8 5F00  0000      85 		call	_segmon
00CC 0000* 
00CE 5F00  0000      86 		call	__cleanup
00D2 0000* 
00D4 A180            87 		ld	r0,r8
00D6 7F01            88 		sc	#1
                     89 eprol:
00D8                 90 end _exit
                     91 end smcrt0_s

   0 errors
Assembly complete
