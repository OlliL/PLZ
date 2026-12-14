

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] pow10.s	2.2  09/12/83 11:29:05 - 87wega3.2 !
                      2 
                      3 pow10 module
                      4 
                      5 $segmented
                      6   INTERNAL
                      7     MAP:
0000 0D80             8 	WORD := %0d80
0002 6CD7             9 	WORD := %6cd7
0004 BFCE            10 	WORD := %bfce
0006 0F5A            11 	WORD := %0f5a
0008 B8A6            12 	WORD := %b8a6
000A 761E            13 	WORD := %761e
000C 06C0            14 	WORD := %06c0
000E 555D            15 	WORD := %555d
0010 9CB0            16 	WORD := %9cb0
0012 0BFD            17 	WORD := %0bfd
0014 6F02            18 	WORD := %6f02
0016 5339            19 	WORD := %5339
0018 0360            20 	WORD := %0360
001A 4B25            21 	WORD := %4b25
001C 8D9E            22 	WORD := %8d9e
001E 89D1            23 	WORD := %89d1
0020 1346            24 	WORD := %1346
0022 BDA5            25 	WORD := %bda5
0024 01B0            26 	WORD := %01b0	
0026 459A            27 	WORD := %459a
0028 86A3            28 	WORD := %86a3
002A 364E            29 	WORD := %364e
002C A62C            30 	WORD := %a62c
002E 672D            31 	WORD := %672d
0030 00D8            32 	WORD := %00d8
0032 42CC            33 	WORD := %42cc
0034 B9A7            34 	WORD := %b9a7
0036 4A06            35 	WORD := %4a06
0038 37CE            36 	WORD := %37ce
003A 2EE1            37 	WORD := %2ee1
003C 006C            38 	WORD := %006c
003E 4165            39 	WORD := %4165
0040 DA01            40 	WORD := %da01
0042 EE64            41 	WORD := %ee64
0044 1A70            42 	WORD := %1a70
0046 8DEA            43 	WORD := %8dea
0048 0036            44 	WORD := %0036
004A 40B2            45 	WORD := %40b2
004C A70C            46 	WORD := %a70c
004E 3C40            47 	WORD := %3c40
0050 A64E            48 	WORD := %a64e
0052 6C52            49 	WORD := %6c52
0054 001B            50 	WORD := %001b
0056 4058            51 	WORD := %4058
0058 CECB            52 	WORD := %cecb
005A 8F27            53 	WORD := %8f27
005C F420            54 	WORD := %f420
005E 0F3A            55 	WORD := %0f3a
                     56 
                     57   global
0000                 58     __pow10 procedure
                     59       entry
0000 ABF3            60 	dec	r15,#4
                     61 	fldctl	@rr14,fflags
             **** ERROR   91
                     62 	fsetmode	rn
             **** ERROR   91
0002 1402  3F80      63 	ldl	rr2,#%3f800000
0006 0000  
0008 0B07  1388      64 	cp	r7,#%1388
000C E703            65 	jr	c,L1
000E A52E            66 	set	r2,#14
                     67 	flds	f0,r2
             **** ERROR   91
0010 A9F3            68 	inc	r15,#4
0012 9E08            69 	ret
                     70 L1:
                     71 	flds	f0,r2
             **** ERROR   91
0014 0B07  001B      72 	cp	r7,#%001b
0018 E20A            73 	jr	le,L4
001A 7602  8100'     74 	lda	rr2,MAP
001E 0000' 
0020 BD18            75 	ldk	r1,#8
                     76 L2:
0022 9720            77 	pop	r0,@rr2
0024 8B07            78 	cp	r7,r0
0026 E701            79 	jr	ult,L3
                     80 	fmul	f0,@rr2
             **** ERROR   91
0028 8307            81 	sub	r7,r0
                     82 L3:
002A A939            83 	inc	r3,#10
002C F186            84 	djnz	r1,L2
                     85 L4:
002E 1402  3F80      86 	ldl	rr2,#%3f800000
0032 0000  
                     87 	flds	f1,r2
             **** ERROR   91
0034 2102  4120      88 	ld	r2,#%4120
                     89 	flds	f2,r2
             **** ERROR   91
0038 8577            90 	or	r7,r7
003A E605            91 	jr	eq,L7
                     92 L5:
003C A770            93 	bit	r7,#0
003E E600            94 	jr	eq,L6
                     95 	fmul	f1,f2
             **** ERROR   91
                     96 L6:
                     97 	fmul	f2,f2
             **** ERROR   91
0040 A370            98 	res	r7,#0
0042 B374            99 	rr	r7
0044 EEFB           100 	jr	ne,L5
                    101 L7:
                    102 	fldctl	fflags,@rr14
             **** ERROR   91
0046 A9F3           103 	inc	r15,#4
                    104 	fmul	f0,f1
             **** ERROR   91
0048 9E08           105 	ret
004A                106     end __pow10
                    107 end pow10

  11 errors
Assembly complete
