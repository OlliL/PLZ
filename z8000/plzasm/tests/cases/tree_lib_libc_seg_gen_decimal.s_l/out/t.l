

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] decimal.s	2.1  09/12/83 11:22:59 - 87wega3.2 !
                      2 
                      3 decimal module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _stkseg	procedure
                      9 
                     10   global
0000                 11     __deciml procedure
                     12       entry
0000 ABF3            13 	dec	r15,#4
0002 5DF8  0000*     14 	ldl	|_stkseg|(r15),rr8
0006 9468            15 	ldl	rr8,rr6
0008 9440            16 	ldl	rr0,rr4
000A 9222            17 	subl	rr2,rr2
000C 9424            18 	ldl	rr4,rr2
000E BD61            19 	ldk	r6,#1
0010 9C08            20 	testl	rr0
0012 E61A            21 	jr	z,L3
                     22 L1:
0014 B305  FFFF      23 	srll	rr0,#1
0018 EF0C            24 	jr	nc,L2
001A 80E4            25 	addb	rh4,rl6
001C B040            26 	dab	rh4
001E B46B            27 	adcb	rl3,rh6
0020 B0B0            28 	dab	rl3
0022 B4D3            29 	adcb	rh3,rl5
0024 B030            30 	dab	rh3
0026 B45A            31 	adcb	rl2,rh5
0028 B0A0            32 	dab	rl2
002A B4C2            33 	adcb	rh2,rl4
002C B020            34 	dab	rh2
002E 9C08            35 	testl	rr0
0030 E60B            36 	jr	z,L3
                     37 L2:
0032 80EE            38 	addb	rl6,rl6
0034 B0E0            39 	dab	rl6
0036 B466            40 	adcb	rh6,rh6
0038 B060            41 	dab	rh6
003A B4DD            42 	adcb	rl5,rl5
003C B0D0            43 	dab	rl5
003E B455            44 	adcb	rh5,rh5
0040 B050            45 	dab	rh5
0042 B4CC            46 	adcb	rl4,rl4
0044 B0C0            47 	dab	rl4
0046 E8E6            48 	jr	L1
                     49 L3:
0048 1406  0000      50 	ldl	rr6,#%00000001
004C 0001  
004E C830            51 	ldb	rl0,#%30
0050 BC48            52 	rrdb	rl0,rh4
0052 2E88            53 	ldb	@rr8,rl0
0054 BC48            54 	rrdb	rl0,rh4
0056 9268            55 	subl	rr8,rr6
0058 2E88            56 	ldb	@rr8,rl0
005A BCB8            57 	rrdb	rl0,rl3
005C 9268            58 	subl	rr8,rr6
005E 2E88            59 	ldb	@rr8,rl0
0060 BCB8            60 	rrdb	rl0,rl3
0062 9268            61 	subl	rr8,rr6
0064 2E88            62 	ldb	@rr8,rl0
0066 BC38            63 	rrdb	rl0,rh3
0068 9268            64 	subl	rr8,rr6
006A 2E88            65 	ldb	@rr8,rl0
006C BC38            66 	rrdb	rl0,rh3
006E 9268            67 	subl	rr8,rr6
0070 2E88            68 	ldb	@rr8,rl0
0072 BCA8            69 	rrdb	rl0,rl2
0074 9268            70 	subl	rr8,rr6
0076 2E88            71 	ldb	@rr8,rl0
0078 BCA8            72 	rrdb	rl0,rl2
007A 9268            73 	subl	rr8,rr6
007C 2E88            74 	ldb	@rr8,rl0
007E BC28            75 	rrdb	rl0,rh2
0080 9268            76 	subl	rr8,rr6
0082 2E88            77 	ldb	@rr8,rl0
0084 BC28            78 	rrdb	rl0,rh2
0086 9268            79 	subl	rr8,rr6
0088 2E88            80 	ldb	@rr8,rl0
008A C830            81 	ldb	rl0,#%30
008C BD1A            82 	ldk	r1,#10
008E BA84  018E      83 	cpirb	rl0,@rr8,r1,nz
0092 9268            84 	subl	rr8,rr6
0094 9482            85 	ldl	rr2,rr8
0096 54F8  0000*     86 	ldl	rr8,|_stkseg|(r15)
009A A9F3            87 	inc	r15,#4
009C 9E08            88 	ret	
009E                 89   end __deciml
                     90 end decimal

   0 errors
Assembly complete
