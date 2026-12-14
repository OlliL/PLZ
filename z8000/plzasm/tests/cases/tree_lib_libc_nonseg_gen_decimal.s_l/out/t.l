

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] decimal.s	2.1  09/12/83 11:22:59 - 87wega3.2 !
                      2 
                      3 decimal module
                      4 
                      5   global
0000                  6     __deciml procedure
                      7       entry
0000 9440             8 	ldl	rr0,rr4
0002 9222             9 	subl	rr2,rr2
0004 9424            10 	ldl	rr4,rr2
0006 BD61            11 	ldk	r6,#1
0008 9C08            12 	testl	rr0
000A E61A            13 	jr	z,L3
                     14 L1:
000C B305  FFFF      15 	srll	rr0,#1
0010 EF0C            16 	jr	nc,L2
0012 80E4            17 	addb	rh4,rl6
0014 B040            18 	dab	rh4
0016 B46B            19 	adcb	rl3,rh6
0018 B0B0            20 	dab	rl3
001A B4D3            21 	adcb	rh3,rl5
001C B030            22 	dab	rh3
001E B45A            23 	adcb	rl2,rh5
0020 B0A0            24 	dab	rl2
0022 B4C2            25 	adcb	rh2,rl4
0024 B020            26 	dab	rh2
0026 9C08            27 	testl	rr0
0028 E60B            28 	jr	z,L3
                     29 L2:
002A 80EE            30 	addb	rl6,rl6
002C B0E0            31 	dab	rl6
002E B466            32 	adcb	rh6,rh6
0030 B060            33 	dab	rh6
0032 B4DD            34 	adcb	rl5,rl5
0034 B0D0            35 	dab	rl5
0036 B455            36 	adcb	rh5,rh5
0038 B050            37 	dab	rh5
003A B4CC            38 	adcb	rl4,rl4
003C B0C0            39 	dab	rl4
003E E8E6            40 	jr	L1
                     41 L3:
0040 A176            42 	ld	r6,r7
0042 C830            43 	ldb	rl0,#%30
0044 BC48            44 	rrdb	rl0,rh4
0046 2E68            45 	ldb	@r6,rl0
0048 BC48            46 	rrdb	rl0,rh4
004A AB60            47 	dec	r6,#1
004C 2E68            48 	ldb	@r6,rl0
004E BCB8            49 	rrdb	rl0,rl3
0050 AB60            50 	dec	r6,#1
0052 2E68            51 	ldb	@r6,rl0
0054 BCB8            52 	rrdb	rl0,rl3
0056 AB60            53 	dec	r6,#1
0058 2E68            54 	ldb	@r6,rl0
005A BC38            55 	rrdb	rl0,rh3
005C AB60            56 	dec	r6,#1
005E 2E68            57 	ldb	@r6,rl0
0060 BC38            58 	rrdb	rl0,rh3
0062 AB60            59 	dec	r6,#1
0064 2E68            60 	ldb	@r6,rl0
0066 BCA8            61 	rrdb	rl0,rl2
0068 AB60            62 	dec	r6,#1
006A 2E68            63 	ldb	@r6,rl0
006C BCA8            64 	rrdb	rl0,rl2
006E AB60            65 	dec	r6,#1
0070 2E68            66 	ldb	@r6,rl0
0072 BC28            67 	rrdb	rl0,rh2
0074 AB60            68 	dec	r6,#1
0076 2E68            69 	ldb	@r6,rl0
0078 BC28            70 	rrdb	rl0,rh2
007A AB60            71 	dec	r6,#1
007C 2E68            72 	ldb	@r6,rl0
007E C830            73 	ldb	rl0,#%30
0080 BD1A            74 	ldk	r1,#10
0082 BA64  018E      75 	cpirb	rl0,@r6,r1,nz
0086 AB60            76 	dec	r6,#1
0088 A162            77 	ld	r2,r6
008A 9E08            78 	ret	
008C                 79   end __deciml
                     80 end decimal

   0 errors
Assembly complete
