

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] scrt0.s		Rev : 3.2	09/12/83 00:05:11 !
                      2 
                      3 scrt0 module
                      4 
                      5 $segmented
                      6 
                      7 internal
0000                  8 foo		word
                      9 
                     10 external
                     11 _stkseg		procedure
                     12 _environ	long
                     13 __callex	procedure
                     14 _exit		procedure
                     15 _main		procedure
                     16 
                     17 global
                     18 
0000                 19 start procedure
                     20 	entry
0000 ABF3            21 		dec	r15,#4
0002 5DF8  0000*     22 		ldl	|_stkseg|(r15),rr8
0006 61F7  0004*     23 		ld	r7,|_stkseg+4|(r15)
000A 76F4  0006*     24 		lda	rr4,|_stkseg+6|(r15)
000E 1442            25 		ldl	rr2,@rr4
0010 0303  0002      26 		sub	r3,#2
0014 0D28            27 		clr	@rr2
0016 0103  0002      28 		add	r3,#2
001A A178            29 		ld	r8,r7
001C A980            30 		inc	r8,#1
001E B389  0002      31 		sla	r8,#2
0022 9442            32 		ldl	rr2,rr4
0024 8183            33 		add	r3,r8
0026 5D02  0000      34 		ldl	_environ,rr2
002A 0000* 
002C 54F8  0000*     35 		ldl	rr8,|_stkseg|(r15)
0030 A9F3            36 		inc	r15,#4
0032 5F00  0000      37 		call	_main
0036 0000* 
0038 A127            38 		ld	r7,r2
003A 5F00  0000      39 		call	__callex
003E 0000* 
0040 7F01            40 		sc	#1
0042                 41 end start
                     42 end scrt0

   0 errors
Assembly complete
