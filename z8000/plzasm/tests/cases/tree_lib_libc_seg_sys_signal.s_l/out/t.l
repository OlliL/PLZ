

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] signal.s	2.1  09/12/83 11:43:15 - 87wega3.2 !
                      2 
                      3 signal module
                      4 
                      5 $segmented
                      6 
                      7 $SECTION signal_b
                      8 
                      9   internal
0000                 10     L1
                     11       ARRAY [20 LONG]
                     12 
                     13 $SDEFAULT
                     14 
                     15   external
                     16     cerror	procedure
                     17 
                     18   global
0000                 19     _signal procedure
                     20       entry
0000 A170            21 	ld	r0,r7
0002 0B00  0014      22 	cp	r0,#%0014
0006 5E09  0000      23 	jp	ge,cerror
000A 0000* 
000C A141            24 	ld	r1,r4
000E A152            25 	ld	r2,r5
0010 A103            26 	ld	r3,r0
0012 B339  0001      27 	sla	r3,#1
0016 B339  0001      28 	sla	r3,#1
001A 5436  8200'     29 	ldl	rr6,L1(r3)
001E 0000' 
0020 5D34  8200'     30 	ldl	L1(r3),rr4
0024 0000' 
0026 1004  0000      31 	cpl	rr4,#0
002A 0000  
002C E60E            32 	jr	z,L2
002E 1004  0000      33 	cpl	rr4,#1
0032 0001  
0034 E60A            34 	jr	z,L2
0036 B339  FFFF      35 	sra	r3,#1
003A 7634  8000'     36 	lda	rr4,L5(r3)
003E 005E' 
0040 B339  FFFF      37 	sra	r3,#1
0044 A130            38 	ld	r0,r3
0046 A141            39 	ld	r1,r4
0048 A152            40 	ld	r2,r5
                     41 L2:
004A 7F30            42 	sc	#48
004C A750            43 	bit	r5,#0
004E E602            44 	jr	z,L3
0050 9442            45 	ldl	rr2,rr4
0052 E801            46 	jr	L4
                     47 L3:
0054 9462            48 	ldl	rr2,rr6
                     49 L4:
0056 9E0F            50 	ret	nc
0058 5E08  0000      51 	jp	cerror
005C 0000* 
                     52 L5:
005E DFED            53 	calr	L7
                     54 L6:
0060 DFEE            55 	calr	L7
0062 DFEF            56 	calr	L7
0064 DFF0            57 	calr	L7
0066 DFF1            58 	calr	L7
0068 DFF2            59 	calr	L7
006A DFF3            60 	calr	L7
006C DFF4            61 	calr	L7
006E DFF5            62 	calr	L7
0070 DFF6            63 	calr	L7
0072 DFF7            64 	calr	L7
0074 DFF8            65 	calr	L7
0076 DFF9            66 	calr	L7
0078 DFFA            67 	calr	L7
007A DFFB            68 	calr	L7
007C DFFC            69 	calr	L7
007E DFFD            70 	calr	L7
0080 DFFE            71 	calr	L7
0082 DFFF            72 	calr	L7
0084 D000            73 	calr	L7
                     74 L7:
                     75 
0086 030F  001E      76 	sub	r15,#30
008A 1CE9  000E      77 	ldm	@rr14,r0,#15
008E 31E7  0020      78 	ld	r7,rr14(#32)
0092 1404  8000'     79 	ldl	rr4,#L6
0096 0060' 
0098 8357            80 	sub	r7,r5
009A B379  0001      81 	sla	r7,#1
009E 5472  8200'     82 	ldl	rr2,L1(r7)
00A2 0000' 
00A4 B371  FFFF      83 	srl	r7,#1
00A8 B371  FFFF      84 	srl	r7,#1
00AC 1F20            85 	call	@rr2
00AE 1CE1  000E      86 	ldm	r0,@rr14,#15
00B2 160E  0000      87 	addl	rr14,#34
00B6 0022  
00B8 7F00            88 	sc	#0
00BA                 89     end _signal
                     90 end signal

   0 errors
Assembly complete
