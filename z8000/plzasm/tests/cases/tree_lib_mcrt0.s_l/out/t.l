

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! mcrt0.s: the start-up code of a program with profiling (cc -p) !
                      2 
                      3 mcrt0_s module
                      4 
                      5 internal
0000                  6 foo		word
0002 4E  6F  20       7 msg		array [* byte] := 'No space for monitor buffer%r'
0005 73  70  61  
0008 63  65  20  
000B 66  6F  72  
000E 20  6D  6F  
0011 6E  69  74  
0014 6F  72  20  
0017 62  75  66  
001A 66  65  72  
001D 0D  
                      8 
                      9 external
                     10 _environ	word
                     11 countbase	word
                     12 _etext		procedure
                     13 _sbrk		procedure
                     14 _monitor	procedure
                     15 __cleanup	procedure
                     16 _main		procedure
                     17 
                     18 global
                     19 
0000                 20 start procedure
                     21 	entry
0000 7608  0000*     22 		lda	r8,_etext
0004 0308  0086'     23 		sub	r8,#eprol
0008 A986            24 		inc	r8,#7
000A B381  FFFD      25 		srl	r8,#3
000E 0108  0387      26 		add	r8,#%0387
0012 A187            27 		ld	r7,r8
0014 8187            28 		add	r7,r8
0016 5F00  0000*     29 		call	_sbrk
001A 0B02  FFFF      30 		cp	r2,#%FFFF
001E E621            31 		jr	eq,_nospace
0020 7607  0086'     32 		lda	r7,eprol
0024 7606  0000*     33 		lda	r6,_etext
0028 A125            34 		ld	r5,r2
002A A925            35 		inc	r2,#6
002C 6F02  0000*     36 		ld	countbase,r2
0030 A184            37 		ld	r4,r8
0032 2103  012C      38 		ld	r3,#300
0036 5F00  0000*     39 		call	_monitor
003A 21F7            40 		ld	r7,@r15
003C 76F6  0002      41 		lda	r6,%0000+2(r15)
0040 2162            42 		ld	r2,@r6
0042 4D28  FFFE      43 		clr	%0000-2(r2)
0046 A165            44 		ld	r5,r6
0048 9200            45 		subl	rr0,rr0
004A BB54  0106      46 		cpir	r0,@r5,r1,eq
004E 8B25            47 		cp	r5,r2
0050 E701            48 		jr	ult,_foo
0052 AB51            49 		dec	r5,#2
                     50 _foo:
0054 6F05  0000*     51 		ld	_environ,r5
0058 5F00  0000*     52 		call	_main
005C A128            53 		ld	r8,r2
005E 5F00  0078'     54 		call	_exit
                     55 _nospace:
0062 2100  0002      56 		ld	r0,#2
0066 7601  0002'     57 		lda	r1,msg
006A 2102  001C      58 		ld	r2,#28
006E 7F04            59 		sc	#4
0070 2108  FFFF      60 		ld	r8,#%FFFF
0074 5F00  0078'     61 		call	_exit
0078                 62 end start
                     63 
0078                 64 _exit procedure
                     65 	entry
0078 5F00  0000*     66 		call	__cleanup
007C BD70            67 		ldk	r7,#0
007E 5F00  0000*     68 		call	_monitor
0082 A180            69 		ld	r0,r8
0084 7F01            70 		sc	#1
                     71 eprol:
0086                 72 end _exit
                     73 end mcrt0_s

   0 errors
Assembly complete
