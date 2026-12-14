

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] pow10.s	2.2  09/12/83 11:29:05 - 87wega3.2 !
                      2 
                      3 pow10 module
                      4   INTERNAL
                      5     MAP:
0000 0D80             6 	WORD := %0d80
0002 6CD7             7 	WORD := %6cd7
0004 BFCE             8 	WORD := %bfce
0006 0F5A             9 	WORD := %0f5a
0008 B8A6            10 	WORD := %b8a6
000A 761E            11 	WORD := %761e
000C 06C0            12 	WORD := %06c0
000E 555D            13 	WORD := %555d
0010 9CB0            14 	WORD := %9cb0
0012 0BFD            15 	WORD := %0bfd
0014 6F02            16 	WORD := %6f02
0016 5339            17 	WORD := %5339
0018 0360            18 	WORD := %0360
001A 4B25            19 	WORD := %4b25
001C 8D9E            20 	WORD := %8d9e
001E 89D1            21 	WORD := %89d1
0020 1346            22 	WORD := %1346
0022 BDA5            23 	WORD := %bda5
0024 01B0            24 	WORD := %01b0	
0026 459A            25 	WORD := %459a
0028 86A3            26 	WORD := %86a3
002A 364E            27 	WORD := %364e
002C A62C            28 	WORD := %a62c
002E 672D            29 	WORD := %672d
0030 00D8            30 	WORD := %00d8
0032 42CC            31 	WORD := %42cc
0034 B9A7            32 	WORD := %b9a7
0036 4A06            33 	WORD := %4a06
0038 37CE            34 	WORD := %37ce
003A 2EE1            35 	WORD := %2ee1
003C 006C            36 	WORD := %006c
003E 4165            37 	WORD := %4165
0040 DA01            38 	WORD := %da01
0042 EE64            39 	WORD := %ee64
0044 1A70            40 	WORD := %1a70
0046 8DEA            41 	WORD := %8dea
0048 0036            42 	WORD := %0036
004A 40B2            43 	WORD := %40b2
004C A70C            44 	WORD := %a70c
004E 3C40            45 	WORD := %3c40
0050 A64E            46 	WORD := %a64e
0052 6C52            47 	WORD := %6c52
0054 001B            48 	WORD := %001b
0056 4058            49 	WORD := %4058
0058 CECB            50 	WORD := %cecb
005A 8F27            51 	WORD := %8f27
005C F420            52 	WORD := %f420
005E 0F3A            53 	WORD := %0f3a
                     54 
                     55   global
0000                 56     __pow10 procedure
                     57       entry
0000 ABF3            58 	dec	r15,#4
                     59 	fldctl	@r15,fflags
             **** ERROR   91
                     60 	fsetmode	rn
             **** ERROR   91
0002 1402  3F80      61 	ldl	rr2,#%3f800000
0006 0000  
0008 0B07  1388      62 	cp	r7,#%1388
000C E703            63 	jr	c,L1
000E A52E            64 	set	r2,#14
                     65 	flds	f0,r2
             **** ERROR   91
0010 A9F3            66 	inc	r15,#4
0012 9E08            67 	ret
                     68 L1:
                     69 	flds	f0,r2
             **** ERROR   91
0014 0B07  001B      70 	cp	r7,#%001b
0018 E209            71 	jr	le,L4
001A 7603  0000'     72 	lda	r3,MAP
001E BD18            73 	ldk	r1,#8
                     74 L2:
0020 9730            75 	pop	r0,@r3
0022 8B07            76 	cp	r7,r0
0024 E701            77 	jr	ult,L3
                     78 	fmul	f0,@r3
             **** ERROR   91
0026 8307            79 	sub	r7,r0
                     80 L3:
0028 A939            81 	inc	r3,#10
002A F186            82 	djnz	r1,L2
                     83 L4:
002C 1402  3F80      84 	ldl	rr2,#%3f800000
0030 0000  
                     85 	flds	f1,r2
             **** ERROR   91
0032 2102  4120      86 	ld	r2,#%4120
                     87 	flds	f2,r2
             **** ERROR   91
0036 8577            88 	or	r7,r7
0038 E605            89 	jr	eq,L7
                     90 L5:
003A A770            91 	bit	r7,#0
003C E600            92 	jr	eq,L6
                     93 	fmul	f1,f2
             **** ERROR   91
                     94 L6:
                     95 	fmul	f2,f2
             **** ERROR   91
003E A370            96 	res	r7,#0
0040 B374            97 	rr	r7
0042 EEFB            98 	jr	ne,L5
                     99 L7:
                    100 	fldctl	fflags,@r15
             **** ERROR   91
0044 A9F3           101 	inc	r15,#4
                    102 	fmul	f0,f1
             **** ERROR   91
0046 9E08           103 	ret
0048                104     end __pow10
                    105 end pow10

  11 errors
Assembly complete
