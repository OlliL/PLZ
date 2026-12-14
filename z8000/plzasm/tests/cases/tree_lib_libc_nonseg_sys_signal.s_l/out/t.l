

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] signal.s	2.1  09/12/83 11:43:15 - 87wega3.2 !
                      2 
                      3 signal module
                      4 
                      5 $SECTION signal_b
                      6 
                      7   internal
0000                  8     L1
                      9       ARRAY [20 WORD]
                     10 
                     11 $SDEFAULT
                     12 
                     13   external
                     14     cerror	procedure
                     15 
                     16   global
0000                 17     _signal procedure
                     18       entry
0000 2102  0016      19 	ld	r2,#22
0004 A170            20 	ld	r0,r7
0006 A161            21 	ld	r1,r6
0008 0B00  0014      22 	cp	r0,#%0014
000C 5E09  0000*     23 	jp	ge,cerror
0010 A103            24 	ld	r3,r0
0012 B339  0001      25 	sla	r3,#1
0016 6132  0000'     26 	ld	r2,L1(r3)
001A 6F31  0000'     27 	ld	L1(r3),r1
001E B314            28 	rr	r1,#1
0020 B310            29 	rl	r1,#1
0022 E302            30 	jr	ule,L2
0024 7631  0036'     31 	lda	r1,L5(r3)
                     32 L2:
0028 7F30            33 	sc	#48
002A A740            34 	bit	r4,#0
002C E601            35 	jr	z,L4
002E A142            36 	ld	r2,r4
                     37 L4:
0030 9E0F            38 	ret	nc
0032 5E08  0000*     39 	jp	cerror
                     40 L5:
0036 DFED            41 	calr	L7
                     42 L6:
0038 DFEE            43 	calr	L7
003A DFEF            44 	calr	L7
003C DFF0            45 	calr	L7
003E DFF1            46 	calr	L7
0040 DFF2            47 	calr	L7
0042 DFF3            48 	calr	L7
0044 DFF4            49 	calr	L7
0046 DFF5            50 	calr	L7
0048 DFF6            51 	calr	L7
004A DFF7            52 	calr	L7
004C DFF8            53 	calr	L7
004E DFF9            54 	calr	L7
0050 DFFA            55 	calr	L7
0052 DFFB            56 	calr	L7
0054 DFFC            57 	calr	L7
0056 DFFD            58 	calr	L7
0058 DFFE            59 	calr	L7
005A DFFF            60 	calr	L7
005C D000            61 	calr	L7
                     62 L7:
                     63 
005E 030F  001E      64 	sub	r15,#30
0062 1CF9  000E      65 	ldm	@r15,r0,#15
0066 61F7  001E      66 	ld	r7,30(r15)
006A 0307  0038'     67 	sub	r7,#L6
006E 6172  0000'     68 	ld	r2,L1(r7)
0072 B371  FFFF      69 	srl	r7,#1
0076 1F20            70 	call	@r2
0078 1CF1  000E      71 	ldm	r0,@r15,#15
007C 010F  0020      72 	add	r15,#32
0080 7F00            73 	sc	#0
0082                 74     end _signal
                     75 end signal

   0 errors
Assembly complete
