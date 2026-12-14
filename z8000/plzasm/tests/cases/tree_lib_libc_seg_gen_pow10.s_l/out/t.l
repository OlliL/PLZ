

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
0002 0FEC  C401      61 	fldctl	@rr14,fflags
0006 8E04  C640      62 	fsetmode	rn
000A 1402  3F80      63 	ldl	rr2,#%3f800000
000E 0000  
0010 0B07  1388      64 	cp	r7,#%1388
0014 E705            65 	jr	c,L1
0016 A52E            66 	set	r2,#14
0018 8F08  8201      67 	flds	f0,r2
001C A9F3            68 	inc	r15,#4
001E 9E08            69 	ret
                     70 L1:
0020 8F08  8201      71 	flds	f0,r2
0024 0B07  001B      72 	cp	r7,#%001b
0028 E20C            73 	jr	le,L4
002A 7602  8100'     74 	lda	rr2,MAP
002E 0000' 
0030 BD18            75 	ldk	r1,#8
                     76 L2:
0032 9720            77 	pop	r0,@rr2
0034 8B07            78 	cp	r7,r0
0036 E703            79 	jr	ult,L3
0038 0F24  40B4      80 	fmul	f0,@rr2
003C 8307            81 	sub	r7,r0
                     82 L3:
003E A939            83 	inc	r3,#10
0040 F188            84 	djnz	r1,L2
                     85 L4:
0042 1402  3F80      86 	ldl	rr2,#%3f800000
0046 0000  
0048 8F18  8201      87 	flds	f1,r2
004C 2102  4120      88 	ld	r2,#%4120
0050 8F28  8201      89 	flds	f2,r2
0054 8577            90 	or	r7,r7
0056 E609            91 	jr	eq,L7
                     92 L5:
0058 A770            93 	bit	r7,#0
005A E602            94 	jr	eq,L6
005C 8E14  42B0      95 	fmul	f1,f2
                     96 L6:
0060 8E24  42B0      97 	fmul	f2,f2
0064 A370            98 	res	r7,#0
0066 B374            99 	rr	r7
0068 EEF7           100 	jr	ne,L5
                    101 L7:
006A 0FE4  C401     102 	fldctl	fflags,@rr14
006E A9F3           103 	inc	r15,#4
0070 8E04  41B0     104 	fmul	f0,f1
0074 9E08           105 	ret
0076                106     end __pow10
                    107 end pow10

   0 errors
Assembly complete
