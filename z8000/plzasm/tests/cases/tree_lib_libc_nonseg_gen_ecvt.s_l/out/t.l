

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
001C 8F30  8804      58 	fld	r8,f3
0020 A78F            59 	bit	r8,#15
0022 E603            60 	jr	z,L1
0024 2530            61 	set	@r3,#0
0026 8E34  8380      62 	fabs	f3,f3
                     63 L1:
002A A38F            64 	res	r8,#15
002C 0B08  7FFF      65 	cp	r8,#%7FFF
0030 EE2D            66 	jr	nz,L6
0032 85A9            67 	or	r9,r10
0034 85B9            68 	or	r9,r11
0036 85C9            69 	or	r9,r12
0038 EE09            70 	jr	nz,L2
003A 7603  0000'     71 	lda	r3,D0000
003E 7605  0020'     72 	lda	r5,D0020
0042 BD14            73 	ldk	r1,#4
0044 BA51  0130      74 	ldirb	@r3,@r5,r1
0048 5E08  01A0'     75 	jp	L24
                     76 L2:
004C 7603  0000'     77 	lda	r3,D0000
0050 7605  0024'     78 	lda	r5,D0024
0054 BD14            79 	ldk	r1,#4
0056 BA51  0130      80 	ldirb	@r3,@r5,r1
005A 8F30  8401      81 	flds	r4,f3
005E A347            82 	res	r4,#7
0060 BD16            83 	ldk	r1,#6
                     84 L3:
0062 8244            85 	subb	rh4,rh4
0064 BEC4            86 	rldb	rh4,rl4
0066 BE5C            87 	rldb	rl4,rh5
0068 BED5            88 	rldb	rh5,rl5
006A 0A04  0909      89 	cpb	rh4,#%09
006E EA03            90 	jr	gt,L4
0070 0404  3030      91 	orb	rh4,#%30
0074 E802            92 	jr	L5
                     93 L4:
0076 0004  3636      94 	addb	rh4,#%36
                     95 L5:
007A 2E34            96 	ldb	@r3,rh4
007C A930            97 	inc	r3,#1
007E F18F            98 	djnz	r1,L3
0080 0C35  2929      99 	ldb	@r3,#%29
0084 A930           100 	inc	r3,#1
0086 0C38           101 	clrb	@r3
0088 5E08  01A0'    102 	jp	L24
                    103 L6:
008C 8E30  0010     104 	fcpz	f3
0090 EE06           105 	jr	nz,L8
                    106 L7:
0092 2102  3000     107 	ld	r2,#%3000
0096 6F02  0000'    108 	ld	D0000,r2
009A 5E08  01A0'    109 	jp	L24
                    110 L8:
009E 91F4           111 	pushl	@r15,rr4
00A0 ABF9           112 	dec	r15,#10
00A2 0FFC  8504     113 	fld	@r15,f5
00A6 ABF9           114 	dec	r15,#10
00A8 0FFC  8404     115 	fld	@r15,f4
00AC 8E44  8300     116 	fld	f4,f3
00B0 8366           117 	sub	r6,r6
00B2 8577           118 	or	r7,r7
00B4 E20D           119 	jr	le,L10
00B6 8F30  8004     120 	fld	r0,f3
00BA 0300  3FFF     121 	sub	r0,#%3FFF
00BE A71F           122 	bit	r1,#15
00C0 EE01           123 	jr	nz,L9
00C2 8311           124 	sub	r1,r1
                    125 L9:
00C4 8111           126 	add	r1,r1
00C6 1402  4D10     127 	ldl	rr2,#%4D104D42
00CA 4D42  
00CC 9800           128 	multl	rq0,rr0
00CE A106           129 	ld	r6,r0
                    130 L10:
00D0 A175           131 	ld	r5,r7
00D2 8555           132 	or	r5,r5
00D4 EA03           133 	jr	gt,L11
00D6 8D52           134 	neg	r5
00D8 A154           135 	ld	r4,r5
00DA E80B           136 	jr	L13
                    137 L11:
00DC 0B05  0013     138 	cp	r5,#%0013
00E0 E203           139 	jr	le,L12
00E2 2105  0013     140 	ld	r5,#%0013
00E6 A157           141 	ld	r7,r5
                    142 L12:
00E8 8365           143 	sub	r5,r6
00EA AB50           144 	dec	r5,#1
00EC A154           145 	ld	r4,r5
00EE ED01           146 	jr	pl,L13
00F0 8D42           147 	neg	r4
                    148 L13:
00F2 91F6           149 	pushl	@r15,rr6
00F4 93F5           150 	push	@r15,r5
00F6 A147           151 	ld	r7,r4
00F8 5F00  0000*    152 	call	__pow10
00FC 8E14  8400     153 	fld	f1,f4
0100 97F5           154 	pop	r5,@r15
0102 A75F           155 	bit	r5,#15
0104 EE03           156 	jr	nz,L14
0106 8E14  40B0     157 	fmul	f1,f0
010A E802           158 	jr	L15
                    159 L14:
010C 8E14  40A0     160 	fdiv	f1,f0
                    161 L15:
0110 8E14  81D0     162 	fint	f1,f1
0114 8E54  8100     163 	fld	f5,f1
0118 95F6           164 	popl	rr6,@r15
011A 8577           165 	or	r7,r7
011C E210           166 	jr	le,L17
011E 91F6           167 	pushl	@r15,rr6
0120 5F00  0000*    168 	call	__pow10
0124 95F6           169 	popl	rr6,@r15
0126 8E50  4010     170 	fcpf	f5,f0
012A E709           171 	jr	c,L17
012C E602           172 	jr	z,L16
012E A960           173 	inc	r6,#1
0130 E8CF           174 	jr	L10
                    175 L16:
0132 A960           176 	inc	r6,#1
0134 1400  4120     177 	ldl	rr0,#%41200000
0138 0000  
013A 8F58  40A1     178 	fdivs	f5,r0
                    179 L17:
013E 8E04  8500     180 	fld	f0,f5
0142 0FF4  8404     181 	fld	f4,@r15
0146 A9F9           182 	inc	r15,#10
0148 0FF4  8504     183 	fld	f5,@r15
014C A9F9           184 	inc	r15,#10
014E 8F00  8014     185 	fldbcd	r0,f0
0152 0600  0F0F     186 	andb	rh0,#%0F
0156 760B  0000'    187 	lda	r11,D0000
015A 95F8           188 	popl	rr8,@r15
015C A960           189 	inc	r6,#1
015E 2F96           190 	ld	@r9,r6
0160 8577           191 	or	r7,r7
0162 EA11           192 	jr	gt,L20
0164 8E00  0010     193 	fcpz	f0
0168 E694           194 	jr	z,L7
016A 8366           195 	sub	r6,r6
                    196 L18:
016C 8400           197 	orb	rh0,rh0
016E EE03           198 	jr	nz,L19
0170 DFE2           199 	calr	L25
0172 A960           200 	inc	r6,#1
0174 E8FB           201 	jr	L18
                    202 L19:
0176 0306  0013     203 	sub	r6,#%0013
017A 8367           204 	sub	r7,r6
017C 2F97           205 	ld	@r9,r7
017E A167           206 	ld	r7,r6
0180 8D72           207 	neg	r7
0182 8366           208 	sub	r6,r6
0184 E803           209 	jr	L21
                    210 L20:
0186 A176           211 	ld	r6,r7
0188 0306  0013     212 	sub	r6,#%0013
                    213 L21:
018C 0400  3030     214 	orb	rh0,#%30
                    215 L22:
0190 A960           216 	inc	r6,#1
0192 E202           217 	jr	le,L23
0194 2EB0           218 	ldb	@r11,rh0
0196 A9B0           219 	inc	r11,#1
                    220 L23:
0198 DFF6           221 	calr	L25
019A 8B76           222 	cp	r6,r7
019C E1F9           223 	jr	lt,L22
019E 0CB8           224 	clrb	@r11
                    225 L24:
01A0 7603  0000'    226 	lda	r3,D0000
01A4 A132           227 	ld	r2,r3
01A6 1CF1  0805     228 	ldm	r8,@r15,#6
01AA A9FB           229 	inc	r15,#12
01AC 9E08           230 	ret
                    231 L25:
01AE BE80           232 	rldb	rh0,rl0
01B0 BE18           233 	rldb	rl0,rh1
01B2 BE91           234 	rldb	rh1,rl1
01B4 BE29           235 	rldb	rl1,rh2
01B6 BEA2           236 	rldb	rh2,rl2
01B8 BE3A           237 	rldb	rl2,rh3
01BA BEB3           238 	rldb	rh3,rl3
01BC BE4B           239 	rldb	rl3,rh4
01BE BEC4           240 	rldb	rh4,rl4
01C0 9E08           241 	ret
01C2                242     end __cvt
                    243 
                    244 end ecvt

   0 errors
Assembly complete
