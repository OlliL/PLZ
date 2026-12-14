

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! ecvt.s  reconstructed from the shipped ecvt.o with host/tools/s2as.py !
                      2 
                      3 ecvt module
                      4 
                      5   external
                      6     __pow10	procedure
                      7 
                      8   internal
                      9     D0000:
0000 0000            10 	WORD := %0000
0002 0000            11 	WORD := %0000
0004 0000            12 	WORD := %0000
0006 0000            13 	WORD := %0000
0008 0000            14 	WORD := %0000
000A 0000            15 	WORD := %0000
000C 0000            16 	WORD := %0000
000E 0000            17 	WORD := %0000
0010 0000            18 	WORD := %0000
0012 0000            19 	WORD := %0000
0014 0000            20 	WORD := %0000
0016 0000            21 	WORD := %0000
0018 0000            22 	WORD := %0000
001A 0000            23 	WORD := %0000
001C 0000            24 	WORD := %0000
001E 0000            25 	WORD := %0000
                     26     D0020:
0020 494E            27 	WORD := %494e
0022 4600            28 	WORD := %4600
                     29     D0024:
0024 4E41            30 	WORD := %4e41
0026 4E28            31 	WORD := %4e28
0028 3030            32 	WORD := %3030
002A 3030            33 	WORD := %3030
002C 3000            34 	WORD := %3000
                     35 
                     36   global
0000                 37     _ecvt procedure
                     38       entry
0000 5F00  000E'     39 	call	__cvt
0004 9E08            40 	ret
0006                 41     end _ecvt
                     42 
0006                 43     _fcvt procedure
                     44       entry
0006 8D72            45 	neg	r7
0008 5F00  000E'     46 	call	__cvt
000C 9E08            47 	ret
000E                 48     end _fcvt
                     49 
000E                 50     __cvt procedure
                     51       entry
000E ABFB            52 	dec	r15,#12
0010 1CF9  0805      53 	ldm	@r15,r8,#6
0014 A153            54 	ld	r3,r5
0016 A165            55 	ld	r5,r6
0018 0D38            56 	clr	@r3
001A 0D58            57 	clr	@r5
                     58 	fld	r8,f3
             **** ERROR   91
001C A78F            59 	bit	r8,#15
001E E601            60 	jr	z,L1
0020 2530            61 	set	@r3,#0
                     62 	fabs	f3,f3
             **** ERROR   91
                     63 L1:
0022 A38F            64 	res	r8,#15
0024 0B08  7FFF      65 	cp	r8,#%7FFF
0028 EE2B            66 	jr	nz,L6
002A 85A9            67 	or	r9,r10
002C 85B9            68 	or	r9,r11
002E 85C9            69 	or	r9,r12
0030 EE09            70 	jr	nz,L2
0032 7603  0000'     71 	lda	r3,D0000
0036 7605  0020'     72 	lda	r5,D0020
003A BD14            73 	ldk	r1,#4
003C BA51  0130      74 	ldirb	@r3,@r5,r1
0040 5E08  0150'     75 	jp	L24
                     76 L2:
0044 7603  0000'     77 	lda	r3,D0000
0048 7605  0024'     78 	lda	r5,D0024
004C BD14            79 	ldk	r1,#4
004E BA51  0130      80 	ldirb	@r3,@r5,r1
                     81 	flds	r4,f3
             **** ERROR   91
0052 A347            82 	res	r4,#7
0054 BD16            83 	ldk	r1,#6
                     84 L3:
0056 8244            85 	subb	rh4,rh4
0058 BEC4            86 	rldb	rh4,rl4
005A BE5C            87 	rldb	rl4,rh5
005C BED5            88 	rldb	rh5,rl5
005E 0A04  0909      89 	cpb	rh4,#%09
0062 EA03            90 	jr	gt,L4
0064 0404  3030      91 	orb	rh4,#%30
0068 E802            92 	jr	L5
                     93 L4:
006A 0004  3636      94 	addb	rh4,#%36
                     95 L5:
006E 2E34            96 	ldb	@r3,rh4
0070 A930            97 	inc	r3,#1
0072 F18F            98 	djnz	r1,L3
0074 0C35  2929      99 	ldb	@r3,#%29
0078 A930           100 	inc	r3,#1
007A 0C38           101 	clrb	@r3
007C 5E08  0150'    102 	jp	L24
                    103 L6:
                    104 	fcpz	f3
             **** ERROR   91
0080 EE06           105 	jr	nz,L8
                    106 L7:
0082 2102  3000     107 	ld	r2,#%3000
0086 6F02  0000'    108 	ld	D0000,r2
008A 5E08  0150'    109 	jp	L24
                    110 L8:
008E 91F4           111 	pushl	@r15,rr4
0090 ABF9           112 	dec	r15,#10
                    113 	fld	@r15,f5
             **** ERROR   91
0092 ABF9           114 	dec	r15,#10
                    115 	fld	@r15,f4
             **** ERROR   91
                    116 	fld	f4,f3
             **** ERROR   91
0094 8366           117 	sub	r6,r6
0096 8577           118 	or	r7,r7
0098 E20B           119 	jr	le,L10
                    120 	fld	r0,f3
             **** ERROR   91
009A 0300  3FFF     121 	sub	r0,#%3FFF
009E A71F           122 	bit	r1,#15
00A0 EE01           123 	jr	nz,L9
00A2 8311           124 	sub	r1,r1
                    125 L9:
00A4 8111           126 	add	r1,r1
00A6 1402  4D10     127 	ldl	rr2,#%4D104D42
00AA 4D42  
00AC 9800           128 	multl	rq0,rr0
00AE A106           129 	ld	r6,r0
                    130 L10:
00B0 A175           131 	ld	r5,r7
00B2 8555           132 	or	r5,r5
00B4 EA03           133 	jr	gt,L11
00B6 8D52           134 	neg	r5
00B8 A154           135 	ld	r4,r5
00BA E80B           136 	jr	L13
                    137 L11:
00BC 0B05  0013     138 	cp	r5,#%0013
00C0 E203           139 	jr	le,L12
00C2 2105  0013     140 	ld	r5,#%0013
00C6 A157           141 	ld	r7,r5
                    142 L12:
00C8 8365           143 	sub	r5,r6
00CA AB50           144 	dec	r5,#1
00CC A154           145 	ld	r4,r5
00CE ED01           146 	jr	pl,L13
00D0 8D42           147 	neg	r4
                    148 L13:
00D2 91F6           149 	pushl	@r15,rr6
00D4 93F5           150 	push	@r15,r5
00D6 A147           151 	ld	r7,r4
00D8 5F00  0000*    152 	call	__pow10
                    153 	fld	f1,f4
             **** ERROR   91
00DC 97F5           154 	pop	r5,@r15
00DE A75F           155 	bit	r5,#15
00E0 EE01           156 	jr	nz,L14
                    157 	fmul	f1,f0
             **** ERROR   91
00E2 E800           158 	jr	L15
                    159 L14:
                    160 	fdiv	f1,f0
             **** ERROR   91
                    161 L15:
                    162 	fint	f1,f1
             **** ERROR   91
                    163 	fld	f5,f1
             **** ERROR   91
00E4 95F6           164 	popl	rr6,@r15
00E6 8577           165 	or	r7,r7
00E8 E20C           166 	jr	le,L17
00EA 91F6           167 	pushl	@r15,rr6
00EC 5F00  0000*    168 	call	__pow10
00F0 95F6           169 	popl	rr6,@r15
                    170 	fcpf	f5,f0
             **** ERROR   91
00F2 E707           171 	jr	c,L17
00F4 E602           172 	jr	z,L16
00F6 A960           173 	inc	r6,#1
00F8 E8DB           174 	jr	L10
                    175 L16:
00FA A960           176 	inc	r6,#1
00FC 1400  4120     177 	ldl	rr0,#%41200000
0100 0000  
                    178 	fdivs	f5,r0
             **** ERROR   91
                    179 L17:
                    180 	fld	f0,f5
             **** ERROR   91
                    181 	fld	f4,@r15
             **** ERROR   91
0102 A9F9           182 	inc	r15,#10
                    183 	fld	f5,@r15
             **** ERROR   91
0104 A9F9           184 	inc	r15,#10
                    185 	fldbcd	r0,f0
             **** ERROR   91
0106 0600  0F0F     186 	andb	rh0,#%0F
010A 760B  0000'    187 	lda	r11,D0000
010E 95F8           188 	popl	rr8,@r15
0110 A960           189 	inc	r6,#1
0112 2F96           190 	ld	@r9,r6
0114 8577           191 	or	r7,r7
0116 EA0F           192 	jr	gt,L20
                    193 	fcpz	f0
             **** ERROR   91
0118 E6B4           194 	jr	z,L7
011A 8366           195 	sub	r6,r6
                    196 L18:
011C 8400           197 	orb	rh0,rh0
011E EE03           198 	jr	nz,L19
0120 DFE2           199 	calr	L25
0122 A960           200 	inc	r6,#1
0124 E8FB           201 	jr	L18
                    202 L19:
0126 0306  0013     203 	sub	r6,#%0013
012A 8367           204 	sub	r7,r6
012C 2F97           205 	ld	@r9,r7
012E A167           206 	ld	r7,r6
0130 8D72           207 	neg	r7
0132 8366           208 	sub	r6,r6
0134 E803           209 	jr	L21
                    210 L20:
0136 A176           211 	ld	r6,r7
0138 0306  0013     212 	sub	r6,#%0013
                    213 L21:
013C 0400  3030     214 	orb	rh0,#%30
                    215 L22:
0140 A960           216 	inc	r6,#1
0142 E202           217 	jr	le,L23
0144 2EB0           218 	ldb	@r11,rh0
0146 A9B0           219 	inc	r11,#1
                    220 L23:
0148 DFF6           221 	calr	L25
014A 8B76           222 	cp	r6,r7
014C E1F9           223 	jr	lt,L22
014E 0CB8           224 	clrb	@r11
                    225 L24:
0150 7603  0000'    226 	lda	r3,D0000
0154 A132           227 	ld	r2,r3
0156 1CF1  0805     228 	ldm	r8,@r15,#6
015A A9FB           229 	inc	r15,#12
015C 9E08           230 	ret
                    231 L25:
015E BE80           232 	rldb	rh0,rl0
0160 BE18           233 	rldb	rl0,rh1
0162 BE91           234 	rldb	rh1,rl1
0164 BE29           235 	rldb	rl1,rh2
0166 BEA2           236 	rldb	rh2,rl2
0168 BE3A           237 	rldb	rl2,rh3
016A BEB3           238 	rldb	rh3,rl3
016C BE4B           239 	rldb	rl3,rh4
016E BEC4           240 	rldb	rh4,rl4
0170 9E08           241 	ret
0172                242     end __cvt
                    243 
                    244 end ecvt

  20 errors
Assembly complete
