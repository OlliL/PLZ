

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 fpe module
                      2 
                      3 $segmented
                      4 
                      5 constant
                      6 sp := r15
                      7 
                      8 stareg	:= %0000
                      9 staevnt	:= %0020
                     10 stafcw	:= %0022
                     11 stapcsg	:= %0024
                     12 
                     13 internal
                     14 !
                     15 freecpu procedure
                     16   entry
                     17 	ret
                     18 end freecpu
                     19 
                     20 needcpu procedure
                     21   entry
                     22 	ret
                     23 end needcpu
                     24 !
                     25 ! siehe mch.s
                     26 gettext procedure
                     27   entry
                     28 	ld	r1, rr8(#stafcw)
                     29 	bit	r1, #15
                     30 	jr	nz, L_002e
                     31 
                     32 	push	@rr14, #%0000
                     33 	ldl	rr4, rr14
                     34 	call	_fuiword
                     35 	pop	r3, @rr14
                     36 	ret
                     37 L_002e:
                     38 	push	@rr14, #%0000
                     39 	ldl	rr4, rr14
                     40 	call	_fuword
                     41 	pop	r3, @rr14
                     42 	ret
                     43 end gettext
                     44 
                     45 getmem procedure
                     46   entry
                     47 	ld	r1, rr8(#stafcw)
                     48 	bit	r1, #15
                     49 	jp	nz, _copyin
                     50 	call	_nsseg
                     51 	ld	r6, r2
                     52 	jp	_copyin
                     53 end getmem
                     54 
                     55 putmem procedure
                     56   entry
                     57 	ld	r1, rr8(#stafcw)
                     58 	bit	r1, #15
                     59 	jp	nz, _copyout
                     60 	ex	r4, r6
                     61 	ex	r5, r7
                     62 	call	_nsseg
                     63 	ex	r4, r6
                     64 	ex	r5, r7
                     65 	ld	r4, r2
                     66 	jp	_copyout
                     67 end putmem
                     68 !
                     69 
0000 8000' 0040'     70 actadd array [* long] := [ addno, addsrc0, ressrc, resnsrc,
0004 8000' 0036' 
0008 8000' 06EE' 
000C 8000' 0734' 
0010 8000' 00E0' 
0014 8000' 0040' 
0018 8000' 06EE' 
001C 8000' 0734' 
0020 8000' 06FA' 
0024 8000' 06FA' 
0028 8000' 0020' 
002C 8000' 0734' 
0030 8000' 072C' 
0034 8000' 072C' 
0038 8000' 072C' 
003C 8000' 072A' 
0040 8000' 06F0' 
                     71 			   adddst0, addno, ressrc, resnsrc,
                     72 			   resdst, resdst, addinf, resnsrc,
                     73 			   resndst, resndst, resndst, resprec,
                     74 			   dotrap ]
                     75 
0000                 76 Fcvt procedure
                     77   entry
                     78 Fsub:
                     79 bumpup:
0000 0504  3010      80 	or	r4, #%3010
0004 DD14            81 	callr	setup
0006 0906  8000      82 	xor	r6, #%8000
000A E803            83 	jr	L_00b8
                     84 Fadd:
000C 0504  3010      85 	or	r4, #%3010
0010 DD1A            86 	callr	setup
                     87 L_00b8:
0012 5412  8100'     88 	ldl	rr2, actadd(r1)
0016 0000' 
0018 1F20            89 	call	@rr2
001A 5E08  8000'     90 	jpr	delivery
001E 092A' 
0020                 91 end Fcvt
                     92 
0020                 93 addinf procedure
                     94   entry
0020 8D13            95 	resflg	p
0022 31C1  0060      96 	ld	r1, rr12(#%0060)
0026 8961            97 	xor	r1, r6
0028 34C2  005D      98 	lda	rr2, rr12(#%005d)
002C 2620            99 	bitb	@rr2, #0
002E 5E02  8000'    100 	jpr	le, resinv
0032 0718' 
0034 9E08           101 	ret
0036                102 end addinf
                    103 
0036                104 addsrc0 procedure
                    105   entry
0036 34C6  0060     106 	lda	rr6, rr12(#%0060)
003A 1C61  0605     107 	ldm	r6, @rr6, #6
003E E850           108 	jr	adddst0
0040                109  end addsrc0
                    110 
0040                111 addno procedure
                    112   entry
0040 91E4           113 	pushl	@rr14, rr4
0042 34C2  0060     114 	lda	rr2, rr12(#%0060)
0046 1C21  0005     115 	ldm	r0, @rr2, #6
004A 8860           116 	xorb	rh0, rh6
004C 8371           117 	sub	r1, r7
004E E618           118 	jr	z, L_0128
0050 B6E8           119 	sbcb	rl0, rl6
0052 E507           120 	jr	mi, L_010a
0054 35C6  0060     121 	ldl	rr6, rr12(#%0060)
0058 AD5B           122 	ex	r11, r5
005A AD4A           123 	ex	r10, r4
005C AD39           124 	ex	r9, r3
005E AD28           125 	ex	r8, r2
0060 E801           126 	jr	L_010c
                    127 L_010a:
0062 8D12           128 	neg	r1
                    129 L_010c:
0064 0B01  0042     130 	cp	r1, #%0042
0068 E302           131 	jr	ule, L_0116
006A 2101  0042     132 	ld	r1, #%0042
                    133 L_0116:
006E 8288           134 	subb	rl0, rl0
0070 B32C           135 	rrc	r2
0072 B33C           136 	rrc	r3
0074 B34C           137 	rrc	r4
0076 B35C           138 	rrc	r5
0078 B21C           139 	rrcb	rh1
007A AE17           140 	tccb	c, rh1
007C AA90           141 	decb	rl1
007E EEF7           142 	jr	nz, L_0116
                    143 L_0128:
0080 A607           144 	bitb	rh0, #7
0082 EE0C           145 	jr	nz, L_0148
0084 964A           146 	addl	rr10, rr4
0086 B539           147 	adc	r9, r3
0088 B528           148 	adc	r8, r2
008A 95E4           149 	popl	rr4, @rr14
008C A01D           150 	ldb	rl5, rh1
008E EF28           151 	jr	nc, adddst0
0090 BD01           152 	ldk	r0, #1
0092 DCA0           153 	callr	shiftdigs
0094 0107  0001     154 	add	r7, #%0001
0098 B40E           155 	adcb	rl6, rh0
009A E822           156 	jr	adddst0
                    157 L_0148:
009C 9028           158 	cpl	rr8, rr2
009E EB0A           159 	jr	ugt, L_0160
00A0 E703           160 	jr	c, L_0154
00A2 904A           161 	cpl	rr10, rr4
00A4 EB07           162 	jr	ugt, L_0160
00A6 E60F           163 	jr	z, L_0176
                    164 L_0154:
00A8 AD28           165 	ex	r8, r2
00AA AD39           166 	ex	r9, r3
00AC AD4A           167 	ex	r10, r4
00AE AD5B           168 	ex	r11, r5
00B0 0806  8080     169 	xorb	rh6, #%80
                    170 L_0160:
00B4 8219           171 	subb	rl1, rh1
00B6 B75B           172 	sbc	r11, r5
00B8 B74A           173 	sbc	r10, r4
00BA 95E4           174 	popl	rr4, @rr14
00BC A09D           175 	ldb	rl5, rl1
00BE B739           176 	sbc	r9, r3
00C0 B728           177 	sbc	r8, r2
00C2 DC9D           178 	callr	normdigs
00C4 E80D           179 	jr	adddst0
                    180 L_0176:
00C6 95E4           181 	popl	rr4, @rr14
00C8 92AA           182 	subl	rr10, rr10
00CA 94A8           183 	ldl	rr8, rr10
00CC 9486           184 	ldl	rr6, rr8
00CE 2101  0606     185 	ld	r1, #%0606
00D2 34C2  005D     186 	lda	rr2, rr12(#%005d)
00D6 0621           187 	andb	rh1, @rr2
00D8 8A91           188 	cpb	rh1, rl1
00DA 9E0E           189 	ret	nz
00DC A467           190 	setb	rh6, #7
00DE 9E08           191 	ret
00E0                192 end addno
                    193 
00E0                194 adddst0 procedure
                    195   entry
00E0 DC9A           196 	callr	under
00E2 DC7A           197 	callr	round
00E4 5E08  8000'    198 	jpr	over
00E8 08AA' 
00EA                199 end adddst0
                    200 
0044 8000' 010A'    201 actmul array [* long] := [ mulno, donone, donone, resnsrc,
0048 8000' 06EE' 
004C 8000' 06EE' 
0050 8000' 0734' 
0054 8000' 06FA' 
0058 8000' 06EE' 
005C 8000' 0718' 
0060 8000' 0734' 
0064 8000' 06FA' 
0068 8000' 0718' 
006C 8000' 06EE' 
0070 8000' 0734' 
0074 8000' 072C' 
0078 8000' 072C' 
007C 8000' 072C' 
0080 8000' 072A' 
0084 8000' 06F0' 
                    202 			   resdst, donone, resinv, resnsrc,
                    203 			   resdst, resinv, donone, resnsrc,
                    204 			   resndst, resndst, resndst, resprec,
                    205 			   dotrap ]
                    206 
00EA                207 Fmul procedure
                    208   entry
00EA 0504  3010     209 	or	r4, #%3010
00EE DD89           210 	callr	setup
00F0 31C0  0060     211 	ld	r0, rr12(#%0060)
00F4 8960           212 	xor	r0, r6
00F6 93E0           213 	push	@rr14, r0
00F8 5412  8100'    214 	ldl	rr2, actmul(r1)
00FC 0044' 
00FE 1F20           215 	call	@rr2
0100 97E0           216 	pop	r0, @rr14
0102 A006           217 	ldb	rh6, rh0
0104 5E08  8000'    218 	jpr	delivery
0108 092A' 
010A                219 end Fmul
                    220 
010A                221 mulno procedure
                    222   entry
010A 91E4           223 	pushl	@rr14, rr4
010C 35C0  0060     224 	ldl	rr0, rr12(#%0060)
0110 8806           225 	xorb	rh6, rh0
0112 9660           226 	addl	rr0, rr6
0114 1200  0000     227 	subl	rr0, #%00003ffe
0118 3FFE  
011A A060           228 	ldb	rh0, rh6
011C 91E0           229 	pushl	@rr14, rr0
011E 35C6  0068     230 	ldl	rr6, rr12(#%0068)
0122 9CA8           231 	testl	rr10
0124 EE07           232 	jr	nz, L_01f4
0126 0DE9  0000     233 	push	@rr14, #%0000
012A 9484           234 	ldl	rr4, rr8
012C 9288           235 	subl	rr8, rr8
012E 9C68           236 	testl	rr6
0130 E61F           237 	jr	z, L_0230
0132 E811           238 	jr	L_0216
                    239 L_01f4:
0134 94A4           240 	ldl	rr4, rr10
0136 DFCA           241 	calr	L_026e
0138 8533           242 	or	r3, r3
013A AF2E           243 	tcc	nz, r2
013C 93E2           244 	push	@rr14, r2
013E 940A           245 	ldl	rr10, rr0
0140 35C6  0064     246 	ldl	rr6, rr12(#%0064)
0144 DFD1           247 	calr	L_026e
0146 9484           248 	ldl	rr4, rr8
0148 9408           249 	ldl	rr8, rr0
014A 8366           250 	sub	r6, r6
014C 962A           251 	addl	rr10, rr2
014E B569           252 	adc	r9, r6
0150 B568           253 	adc	r8, r6
0152 35C6  0068     254 	ldl	rr6, rr12(#%0068)
                    255 L_0216:
0156 DFDA           256 	calr	L_026e
0158 96A2           257 	addl	rr2, rr10
015A 05E3           258 	or	r3, @rr14
015C AF2E           259 	tcc	nz, r2
015E 84AA           260 	orb	rl2, rl2
0160 AE2E           261 	tccb	nz, rh2
0162 2FE2           262 	ld	@rr14, r2
0164 B519           263 	adc	r9, r1
0166 B508           264 	adc	r8, r0
0168 948A           265 	ldl	rr10, rr8
016A BD90           266 	ldk	r9, #0
016C A198           267 	ld	r8, r9
016E B599           268 	adc	r9, r9
                    269 L_0230:
0170 35C6  0064     270 	ldl	rr6, rr12(#%0064)
0174 DFE9           271 	calr	L_026e
0176 962A           272 	addl	rr10, rr2
0178 B519           273 	adc	r9, r1
017A B508           274 	adc	r8, r0
017C 97E0           275 	pop	r0, @rr14
017E 95E6           276 	popl	rr6, @rr14
0180 A78F           277 	bit	r8, #15
0182 EE09           278 	jr	nz, L_0256
0184 8088           279 	addb	rl0, rl0
0186 B5BB           280 	adc	r11, r11
0188 B5AA           281 	adc	r10, r10
018A B599           282 	adc	r9, r9
018C B588           283 	adc	r8, r8
018E 8288           284 	subb	rl0, rl0
0190 0307  0001     285 	sub	r7, #%0001
0194 B68E           286 	sbcb	rl6, rl0
                    287 L_0256:
0196 95E4           288 	popl	rr4, @rr14
0198 840D           289 	orb	rl5, rh0
019A DCF7           290 	callr	under
019C DCD7           291 	callr	round
019E 5E08  8000'    292 	jpr	over
01A2 08AA' 
                    293 L_026e:
01A4 9462           294 	ldl	rr2, rr6
01A6 9840           295 	multl	rq0, rr4
01A8 9E06           296 	ret	z
                    297 L_0274:
01AA E504           298 	jr	mi, L_027e
01AC A74F           299 	bit	r4, #15
01AE 9E06           300 	ret	z
                    301 L_027a:
01B0 9660           302 	addl	rr0, rr6
01B2 E804           303 	jr	L_0286
                    304 L_027e:
01B4 A74F           305 	bit	r4, #15
01B6 E602           306 	jr	z, L_0286
01B8 9660           307 	addl	rr0, rr6
01BA 9E08           308 	ret
                    309 L_0286:
01BC 9640           310 	addl	rr0, rr4
01BE 9E08           311 	ret
01C0                312 end mulno
                    313 
0088 8000' 01E0'    314 actdiv array [* long] := [ divno, divdz, reszero, resnsrc,
008C 8000' 0240' 
0090 8000' 0704' 
0094 8000' 0734' 
0098 8000' 0704' 
009C 8000' 0718' 
00A0 8000' 0704' 
00A4 8000' 0734' 
00A8 8000' 06FA' 
00AC 8000' 06FA' 
00B0 8000' 0718' 
00B4 8000' 0734' 
00B8 8000' 072C' 
00BC 8000' 072C' 
00C0 8000' 072C' 
00C4 8000' 072A' 
00C8 8000' 06F0' 
                    315 			   reszero, resinv, reszero, resnsrc,
                    316 			   resdst, resdst, resinv, resnsrc,
                    317 			   resndst, resndst, resndst, resprec,
                    318 			   dotrap ]
                    319 
01C0                320 Fdiv procedure
                    321   entry
01C0 0504  3010     322 	or	r4, #%3010
01C4 DDF4           323 	callr	setup
01C6 31C0  0060     324 	ld	r0, rr12(#%0060)
01CA 8960           325 	xor	r0, r6
01CC 93E0           326 	push	@rr14, r0
01CE 5412  8100'    327 	ldl	rr2, actdiv(r1)
01D2 0088' 
01D4 1F20           328 	call	@rr2
01D6 97E0           329 	pop	r0, @rr14
01D8 A006           330 	ldb	rh6, rh0
01DA 5E08  8000'    331 	jpr	delivery
01DE 092A' 
01E0                332 end Fdiv
                    333 
01E0                334 divno procedure
                    335   entry
01E0 A78F           336 	bit	r8, #15
01E2 5E06  8000'    337 	jpr	z, resinv
01E6 0718' 
01E8 91E4           338 	pushl	@rr14, rr4
01EA 34C2  0060     339 	lda	rr2, rr12(#%0060)
01EE 1C21  0005     340 	ldm	r0, @rr2, #6
01F2 8806           341 	xorb	rh6, rh0
01F4 9260           342 	subl	rr0, rr6
01F6 1600  0000     343 	addl	rr0, #%00003fff
01FA 3FFF  
01FC 2107  0040     344 	ld	r7, #%0040
0200 9082           345 	cpl	rr2, rr8
0202 EE01           346 	jr	nz, L_02d6
0204 90A4           347 	cpl	rr4, rr10
                    348 L_02d6:
0206 EF04           349 	jr	nc, L_02e0
0208 A970           350 	inc	r7
020A 1200  0000     351 	subl	rr0, #%00000001
020E 0001  
                    352 L_02e0:
0210 A060           353 	ldb	rh0, rh6
0212 91E0           354 	pushl	@rr14, rr0
0214 91EC           355 	pushl	@rr14, rr12
0216 A170           356 	ld	r0, r7
0218 9446           357 	ldl	rr6, rr4
021A 9424           358 	ldl	rr4, rr2
021C 9482           359 	ldl	rr2, rr8
021E 94AC           360 	ldl	rr12, rr10
0220 DFED           361 	callr	nonrestore
0222 A7B0           362 	bit	r11, #0
0224 EE03           363 	jr	nz, L_0300
0226 96C6           364 	addl	rr6, rr12
0228 B535           365 	adc	r5, r3
022A B524           366 	adc	r4, r2
                    367 L_0300:
022C DFD4           368 	callr	remvsdiv
022E 95EC           369 	popl	rr12, @rr14
0230 95E6           370 	popl	rr6, @rr14
0232 95E4           371 	popl	rr4, @rr14
0234 848D           372 	orb	rl5, rl0
0236 DD45           373 	callr	under
0238 DD25           374 	callr	round
023A 5E08  8000'    375 	jpr	over
023E 08AA' 
0240                376 end divno
                    377 
0240                378 divdz procedure
                    379   entry
0240 A453           380 	setb	rh5, #3
0242 5E08  8000'    381 	jpr	resinf
0246 070C' 
0248                382 end divdz
                    383 
0248                384 nonrestore procedure
                    385   entry
0248 92AA           386 	subl	rr10, rr10
024A 94A8           387 	ldl	rr8, rr10
024C E80A           388 	jr	L_0344
                    389 L_0330:
024E A7B0           390 	bit	r11, #0
0250 EE08           391 	jr	nz, L_0344
0252 96C6           392 	addl	rr6, rr12
0254 B535           393 	adc	r5, r3
0256 B524           394 	adc	r4, r2
0258 EF0A           395 	jr	nc, L_0350
025A A78F           396 	bit	r8, #15
025C EE08           397 	jr	nz, L_0350
025E 8D85           398 	comflg	c
0260 E806           399 	jr	L_0350
                    400 L_0344:
0262 92C6           401 	subl	rr6, rr12
0264 B735           402 	sbc	r5, r3
0266 B724           403 	sbc	r4, r2
0268 A78F           404 	bit	r8, #15
026A EE01           405 	jr	nz, L_0350
026C 8D85           406 	comflg	c
                    407 L_0350:
026E B5BB           408 	adc	r11, r11
0270 B5AA           409 	adc	r10, r10
0272 B599           410 	adc	r9, r9
0274 B588           411 	adc	r8, r8
0276 AB00           412 	dec	r0
0278 9E06           413 	ret	z
                    414 L_035c:
027A 9666           415 	addl	rr6, rr6
027C B555           416 	adc	r5, r5
027E B544           417 	adc	r4, r4
0280 B588           418 	adc	r8, r8
0282 B384           419 	rr	r8
0284 E8E4           420 	jr	L_0330
0286                421 end nonrestore
                    422 
0286                423 remvsdiv procedure
                    424   entry
0286 C8C0           425 	ldb	rl0, #%c0
0288 A74F           426 	bit	r4, #15
028A 9E0E           427 	ret	nz
                    428 L_036e:
028C 9666           429 	addl	rr6, rr6
028E B555           430 	adc	r5, r5
0290 B544           431 	adc	r4, r4
0292 9024           432 	cpl	rr4, rr2
0294 EE01           433 	jr	nz, L_037a
0296 90C6           434 	cpl	rr6, rr12
                    435 L_037a:
0298 EB07           436 	jr	ugt, L_038a
029A E605           437 	jr	z, L_0388
029C A287           438 	resb	rl0, #7
029E 9C48           439 	testl	rr4
02A0 EE03           440 	jr	nz, L_038a
02A2 9C68           441 	testl	rr6
02A4 EE01           442 	jr	nz, L_038a
                    443 L_0388:
02A6 A286           444 	resb	rl0, #6
                    445 L_038a:
02A8 8D83           446 	resflg	c
02AA B34C           447 	rrc	r4
02AC B35C           448 	rrc	r5
02AE B36C           449 	rrc	r6
02B0 B37C           450 	rrc	r7
02B2 9E08           451 	ret
02B4                452 end remvsdiv
                    453 
00CC 8000' 0334'    454 cmpcase	array [* long] := [ cmpno, cmps0, cmpsinf, cmpunor,
00D0 8000' 032A' 
00D4 8000' 0310' 
00D8 8000' 02EC' 
00DC 8000' 0320' 
00E0 8000' 031C' 
00E4 8000' 0310' 
00E8 8000' 02EC' 
00EC 8000' 0304' 
00F0 8000' 0304' 
00F4 8000' 02F0' 
00F8 8000' 02EC' 
00FC 8000' 02EC' 
0100 8000' 02EC' 
0104 8000' 02EC' 
0108 8000' 02EC' 
010C 8000' 02EC' 
                    455 			    cmpd0, cmpeq, cmpsinf, cmpunor,
                    456 			    cmpdinf, cmpdinf, cmp2inf, cmpunor,
                    457 			    cmpunor, cmpunor, cmpunor, cmpunor,
                    458 			    cmpunor ]
                    459 
0110 8000' 032A'    460 cpzcase array [* long] := [ cmps0, cmpeq, cmpdinf, cmpunor,
0114 8000' 031C' 
0118 8000' 0304' 
011C 8000' 02EC' 
0120 8000' 06EE' 
0124 8000' 06EE' 
0128 8000' 06EE' 
012C 8000' 06EE' 
0130 8000' 06EE' 
0134 8000' 06EE' 
0138 8000' 06EE' 
013C 8000' 06EE' 
0140 8000' 06EE' 
0144 8000' 06EE' 
0148 8000' 06EE' 
014C 8000' 06EE' 
0150 8000' 02EC' 
                    461 			    donone, donone, donone, donone,
                    462 			    donone, donone, donone, donone,
                    463 			    donone, donone, donone, donone,
                    464 			    cmpunor ]
                    465 
02B4                466 Fcp procedure
                    467   entry
                    468 Fcpx:
02B4 0504  1010     469 	or	r4, #%1010
02B8 DE6E           470 	callr	setup
02BA 31C0  0060     471 	ld	r0, rr12(#%0060)
02BE 5412  8100'    472 	ldl	rr2, cmpcase(r1)
02C2 00CC' 
02C4 E807           473 	jr	L_03be
                    474 Fcpz:
                    475 Fcpzx:
02C6 0504  1000     476 	or	r4, #%1000
02CA DE77           477 	callr	setup
02CC A160           478 	ld	r0, r6
02CE 5412  8100'    479 	ldl	rr2, cpzcase(r1)
02D2 0110' 
                    480 L_03be:
02D4 1F20           481 	call	@rr2
02D6 0A0D  1010     482 	cpb	rl5, #%10
02DA EE05           483 	jr	nz, L_03d0
02DC 34C2  007A     484 	lda	rr2, rr12(#%007a)
02E0 2725           485 	bit	@rr2, #5
02E2 E601           486 	jr	z, L_03d0
02E4 A450           487 	setb	rh5, #0
                    488 L_03d0:
02E6 32CD  0059     489 	ldb	rr12(#%0059), rl5
02EA 9E08           490 	ret
02EC                491 end Fcp
                    492 
02EC                493 cmpunor procedure
                    494   entry
02EC CD10           495 	ldb	rl5, #%10
02EE 9E08           496 	ret
02F0                497 end cmpunor
                    498 
02F0                499 cmp2inf procedure
                    500   entry
02F0 8960           501 	xor	r0, r6
02F2 E502           502 	jr	mi, L_03e2
02F4 CD40           503 	ldb	rl5, #%40
02F6 9E08           504 	ret
                    505 L_03e2:
02F8 34C2  005D     506 	lda	rr2, rr12(#%005d)
02FC 2620           507 	bitb	@rr2, #0
02FE EE10           508 	jr	nz, cmpd0
0300 CD40           509 	ldb	rl5, #%40
0302 9E08           510 	ret
0304                511 end cmp2inf
                    512 
0304                513 cmpdinf procedure
                    514   entry
0304 34C2  005D     515 	lda	rr2, rr12(#%005d)
0308 2620           516 	bitb	@rr2, #0
030A EE0F           517 	jr	nz, cmps0
030C CD10           518 	ldb	rl5, #%10
030E 9E08           519 	ret
0310                520 end cmpdinf
                    521 
0310                522 cmpsinf procedure
                    523   entry
0310 34C2  005D     524 	lda	rr2, rr12(#%005d)
0314 2620           525 	bitb	@rr2, #0
0316 EE04           526 	jr	nz, cmpd0
0318 CD10           527 	ldb	rl5, #%10
031A 9E08           528 	ret
031C                529 end cmpsinf
                    530 
031C                531 cmpeq procedure
                    532   entry
031C CD40           533 	ldb	rl5, #%40
031E 9E08           534 	ret
0320                535 end cmpeq
                    536 
0320                537 cmpd0 procedure
                    538   entry
0320 CD08           539 	ldb	rl5, #%08
0322 A76F           540 	bit	r6, #15
0324 9E0E           541 	ret	nz
                    542 L_0410:
0326 CDA8           543 	ldb	rl5, #%a8
0328 9E08           544 	ret
032A                545 end cmpd0
                    546 
032A                547 cmps0 procedure
                    548   entry
032A CDA8           549 	ldb	rl5, #%a8
032C A70F           550 	bit	r0, #15
032E 9E0E           551 	ret	nz
                    552 L_041a:
0330 CD08           553 	ldb	rl5, #%08
0332 9E08           554 	ret
0334                555 end cmps0
                    556 
0334                557 cmpno procedure
                    558   entry
0334 8860           559 	xorb	rh0, rh6
0336 E5F4           560 	jr	mi, cmpd0
0338 91E4           561 	pushl	@rr14, rr4
033A 34C2  0062     562 	lda	rr2, rr12(#%0062)
033E 1C21  0104     563 	ldm	r1, @rr2, #5
0342 8B71           564 	cp	r1, r7
0344 9440           565 	ldl	rr0, rr4
0346 95E4           566 	popl	rr4, @rr14
0348 EA09           567 	jr	gt, L_0446
034A E10D           568 	jr	lt, L_0450
034C 9082           569 	cpl	rr2, rr8
034E EB06           570 	jr	ugt, L_0446
0350 E70A           571 	jr	c, L_0450
0352 90A0           572 	cpl	rr0, rr10
0354 EB03           573 	jr	ugt, L_0446
0356 E707           574 	jr	c, L_0450
0358 CD40           575 	ldb	rl5, #%40
035A 9E08           576 	ret
                    577 L_0446:
035C CD08           578 	ldb	rl5, #%08
035E A667           579 	bitb	rh6, #7
0360 9E06           580 	ret	z
                    581 L_044c:
0362 CDA8           582 	ldb	rl5, #%a8
0364 9E08           583 	ret
                    584 L_0450:
0366 CDA8           585 	ldb	rl5, #%a8
0368 A667           586 	bitb	rh6, #7
036A 9E06           587 	ret	z
                    588 L_0456:
036C CD08           589 	ldb	rl5, #%08
036E 9E08           590 	ret
0370                591 end cmpno
                    592 
0154 8000' 039A'    593 sqrcase	array [* long] := [ sqrno, donone, sqrin, resnsrc,
0158 8000' 06EE' 
015C 8000' 0384' 
0160 8000' 0734' 
0164 8000' 06EE' 
0168 8000' 06EE' 
016C 8000' 06EE' 
0170 8000' 06EE' 
0174 8000' 06EE' 
0178 8000' 06EE' 
017C 8000' 06EE' 
0180 8000' 06EE' 
0184 8000' 06EE' 
0188 8000' 06EE' 
018C 8000' 06EE' 
0190 8000' 06EE' 
0194 8000' 06F0' 
                    594 			    donone, donone, donone, donone,
                    595 			    donone, donone, donone, donone,
                    596 			    donone, donone, donone, donone,
                    597 			    dotrap ]
                    598 
0370                599 Fsqr procedure
                    600   entry
0370 0504  2010     601 	or	r4, #%2010
0374 DECC           602 	callr	setup
0376 5412  8100'    603 	ldl	rr2, sqrcase(r1)
037A 0154' 
037C 1F20           604 	call	@rr2
037E 5E08  8000'    605 	jpr	delivery
0382 092A' 
0384                606 end Fsqr
                    607 
0384                608 sqrin procedure
                    609   entry
0384 A667           610 	bitb	rh6, #7
0386 5E0E  8000'    611 	jpr	nz, resinv
038A 0718' 
038C 34C2  005D     612 	lda	rr2, rr12(#%005d)
0390 2620           613 	bitb	@rr2, #0
0392 5E06  8000'    614 	jpr	z, resinv
0396 0718' 
0398 9E08           615 	ret
039A                616 end sqrin
                    617 
039A                618 sqrno procedure
                    619   entry
039A A667           620 	bitb	rh6, #7
039C 5E0E  8000'    621 	jpr	nz, resinv
03A0 0718' 
03A2 A78F           622 	bit	r8, #15
03A4 5E06  8000'    623 	jpr	z, resinv
03A8 0718' 
03AA 91E4           624 	pushl	@rr14, rr4
03AC 91EC           625 	pushl	@rr14, rr12
03AE 8300           626 	sub	r0, r0
03B0 B2EC           627 	rrcb	rl6
03B2 B37C           628 	rrc	r7
03B4 8C01           629 	ldctlb	rh0, flags
03B6 EF03           630 	jr	nc, L_04ae
03B8 0107  0001     631 	add	r7, #%0001
03BC B48E           632 	adcb	rl6, rl0
                    633 L_04ae:
03BE 0107  1FFF     634 	add	r7, #%1fff
03C2 B48E           635 	adcb	rl6, rl0
03C4 91E6           636 	pushl	@rr14, rr6
03C6 9266           637 	subl	rr6, rr6
03C8 8C09           638 	ldctlb	flags, rh0
03CA E704           639 	jr	c, L_04c4
03CC 96AA           640 	addl	rr10, rr10
03CE B599           641 	adc	r9, r9
03D0 B588           642 	adc	r8, r8
03D2 B577           643 	adc	r7, r7
                    644 L_04c4:
03D4 96AA           645 	addl	rr10, rr10
03D6 B599           646 	adc	r9, r9
03D8 B588           647 	adc	r8, r8
03DA B577           648 	adc	r7, r7
03DC 9464           649 	ldl	rr4, rr6
03DE 9486           650 	ldl	rr6, rr8
03E0 94A8           651 	ldl	rr8, rr10
03E2 A14A           652 	ld	r10, r4
03E4 BDB5           653 	ldk	r11, #5
03E6 AB50           654 	dec	r5
03E8 C010           655 	ldb	rh0, #%10
                    656 L_04da:
03EA 9688           657 	addl	rr8, rr8
03EC B577           658 	adc	r7, r7
03EE B566           659 	adc	r6, r6
03F0 B555           660 	adc	r5, r5
03F2 B544           661 	adc	r4, r4
03F4 9688           662 	addl	rr8, rr8
03F6 B577           663 	adc	r7, r7
03F8 B566           664 	adc	r6, r6
03FA B555           665 	adc	r5, r5
03FC B544           666 	adc	r4, r4
03FE 9442           667 	ldl	rr2, rr4
0400 92A4           668 	subl	rr4, rr10
0402 ED02           669 	jr	pl, L_04f8
0404 9424           670 	ldl	rr4, rr2
0406 E801           671 	jr	L_04fa
                    672 L_04f8:
0408 A5B1           673 	set	r11, #1
                    674 L_04fa:
040A 96AA           675 	addl	rr10, rr10
040C ABB0           676 	dec	r11
040E AA00           677 	decb	rh0
0410 EEEC           678 	jr	nz, L_04da
0412 83DD           679 	sub	r13, r13
0414 C010           680 	ldb	rh0, #%10
                    681 L_0506:
0416 9666           682 	addl	rr6, rr6
0418 B555           683 	adc	r5, r5
041A B544           684 	adc	r4, r4
041C B5DD           685 	adc	r13, r13
041E 9666           686 	addl	rr6, rr6
0420 B555           687 	adc	r5, r5
0422 B544           688 	adc	r4, r4
0424 B5DD           689 	adc	r13, r13
0426 A1DC           690 	ld	r12, r13
0428 9442           691 	ldl	rr2, rr4
042A 92A4           692 	subl	rr4, rr10
042C B79D           693 	sbc	r13, r9
042E 8C81           694 	ldctlb	rl0, flags
0430 96AA           695 	addl	rr10, rr10
0432 B599           696 	adc	r9, r9
0434 A9B2           697 	inc	r11, #3
0436 8C89           698 	ldctlb	flags, rl0
0438 ED03           699 	jr	pl, L_0530
043A A1CD           700 	ld	r13, r12
043C 9424           701 	ldl	rr4, rr2
043E A3B2           702 	res	r11, #2
                    703 L_0530:
0440 AA00           704 	decb	rh0
0442 EEE9           705 	jr	nz, L_0506
0444 8D80           706 	com	r8
0446 8D90           707 	com	r9
0448 8DA0           708 	com	r10
044A 8DB0           709 	com	r11
044C 8D81           710 	setflg	c
044E B39C           711 	rrc	r9
0450 B3AC           712 	rrc	r10
0452 B3BC           713 	rrc	r11
0454 8D81           714 	setflg	c
0456 B39C           715 	rrc	r9
0458 B3AC           716 	rrc	r10
045A B3BC           717 	rrc	r11
045C 9446           718 	ldl	rr6, rr4
045E A1D5           719 	ld	r5, r13
0460 8344           720 	sub	r4, r4
0462 C01F           721 	ldb	rh0, #%1f
                    722 L_0554:
0464 944C           723 	ldl	rr12, rr4
0466 9462           724 	ldl	rr2, rr6
0468 96A6           725 	addl	rr6, rr10
046A B595           726 	adc	r5, r9
046C B584           727 	adc	r4, r8
046E E702           728 	jr	c, L_0564
0470 94C4           729 	ldl	rr4, rr12
0472 9426           730 	ldl	rr6, rr2
                    731 L_0564:
0474 8C81           732 	ldctlb	rl0, flags
0476 8D85           733 	comflg	c
0478 B5BB           734 	adc	r11, r11
047A B5AA           735 	adc	r10, r10
047C B599           736 	adc	r9, r9
047E B588           737 	adc	r8, r8
0480 8C89           738 	ldctlb	flags, rl0
0482 B577           739 	adc	r7, r7
0484 B566           740 	adc	r6, r6
0486 B555           741 	adc	r5, r5
0488 B544           742 	adc	r4, r4
048A 8C89           743 	ldctlb	flags, rl0
048C B577           744 	adc	r7, r7
048E B566           745 	adc	r6, r6
0490 B555           746 	adc	r5, r5
0492 B544           747 	adc	r4, r4
0494 AA00           748 	decb	rh0
0496 EEE6           749 	jr	nz, L_0554
0498 8C81           750 	ldctlb	rl0, flags
049A AE87           751 	tccb	c, rl0
049C E709           752 	jr	c, L_05a0
049E 944C           753 	ldl	rr12, rr4
04A0 9462           754 	ldl	rr2, rr6
04A2 96A6           755 	addl	rr6, rr10
04A4 B595           756 	adc	r5, r9
04A6 B584           757 	adc	r4, r8
04A8 E702           758 	jr	c, L_059e
04AA 94C4           759 	ldl	rr4, rr12
04AC 9426           760 	ldl	rr6, rr2
                    761 L_059e:
04AE 8C81           762 	ldctlb	rl0, flags
                    763 L_05a0:
04B0 8D80           764 	com	r8
04B2 8D90           765 	com	r9
04B4 8DA0           766 	com	r10
04B6 8DB0           767 	com	r11
04B8 0700  0081     768 	and	r0, #%0081
04BC 8554           769 	or	r4, r5
04BE 8564           770 	or	r4, r6
04C0 8574           771 	or	r4, r7
04C2 AE8E           772 	tccb	nz, rl0
04C4 95E6           773 	popl	rr6, @rr14
04C6 95EC           774 	popl	rr12, @rr14
04C8 95E4           775 	popl	rr4, @rr14
04CA A08D           776 	ldb	rl5, rl0
04CC 5E08  8000'    777 	jpr	round
04D0 07F0' 
04D2                778 end sqrno
                    779 
0198 8000' 0516'    780 actrem	array [* long] := [ remno, reminv, remnod, resnsrc,
019C 8000' 04FE' 
01A0 8000' 0512' 
01A4 8000' 0734' 
01A8 8000' 0504' 
01AC 8000' 04FE' 
01B0 8000' 0504' 
01B4 8000' 0734' 
01B8 8000' 04FE' 
01BC 8000' 04FE' 
01C0 8000' 04FE' 
01C4 8000' 0734' 
01C8 8000' 072C' 
01CC 8000' 072C' 
01D0 8000' 072C' 
01D4 8000' 072A' 
01D8 8000' 06F0' 
                    781 			    remnz, reminv, remnz, resnsrc,
                    782 			    reminv, reminv, reminv, resnsrc,
                    783 			    resndst, resndst, resndst, resprec,
                    784 			    dotrap ]
                    785 
04D2                786 Fremstep procedure
                    787   entry
04D2 0504  3010     788 	or	r4, #%3010
04D6 DF7D           789 	callr	setup
04D8 31C0  0060     790 	ld	r0, rr12(#%0060)
04DC 8860           791 	xorb	rh0, rh6
04DE 0600  8080     792 	andb	rh0, #%80
04E2 B204           793 	rrb	rh0
04E4 A407           794 	setb	rh0, #7
04E6 93E0           795 	push	@rr14, r0
04E8 5412  8100'    796 	ldl	rr2, actrem(r1)
04EC 0198' 
04EE 1F20           797 	call	@rr2
04F0 97E0           798 	pop	r0, @rr14
04F2 A00D           799 	ldb	rl5, rh0
04F4 32CD  0059     800 	ldb	rr12(#%0059), rl5
04F8 5E08  8000'    801 	jpr	delivery
04FC 092A' 
04FE                802 end Fremstep
                    803 
04FE                804 reminv procedure
                    805   entry
04FE 5E08  8000'    806 	jpr	resinv
0502 0718' 
0504                807 end reminv
                    808 
0504                809 remnz procedure
                    810   entry
0504 DF01           811 	callr	reszero
0506 31C0  0060     812 	ld	r0, rr12(#%0060)
050A 0600  8080     813 	andb	rh0, #%80
050E 8406           814 	orb	rh6, rh0
0510 9E08           815 	ret
0512                816 end remnz
                    817 
0512                818 remnod procedure
                    819   entry
0512 DF0D           820 	callr	resdst
0514 E852           821 	jr	L_06bc
0516                822 end remnod
                    823 
0516                824 remno procedure
                    825   entry
0516 A78F           826 	bit	r8, #15
0518 E6F2           827 	jr	z, reminv
051A 91EC           828 	pushl	@rr14, rr12
051C 91E4           829 	pushl	@rr14, rr4
051E 010D  0060     830 	add	r13, #%0060
0522 1CC1  0005     831 	ldm	r0, @rr12, #6
0526 93E0           832 	push	@rr14, r0
0528 A72F           833 	bit	r2, #15
052A EE05           834 	jr	nz, L_0638
                    835 L_062e:
052C AB10           836 	dec	r1
052E 9644           837 	addl	rr4, rr4
0530 B533           838 	adc	r3, r3
0532 B522           839 	adc	r2, r2
0534 EDFB           840 	jr	pl, L_062e
                    841 L_0638:
0536 B10A           842 	exts	rr0
0538 91E0           843 	pushl	@rr14, rr0
053A AB71           844 	dec	r7, #2
053C B16A           845 	exts	rr6
053E 9260           846 	subl	rr0, rr6
0540 EA05           847 	jr	gt, L_064e
0542 9446           848 	ldl	rr6, rr4
0544 9424           849 	ldl	rr4, rr2
0546 8300           850 	sub	r0, r0
0548 A10B           851 	ld	r11, r0
054A E827           852 	jr	L_069c
                    853 L_064e:
054C 0B01  007F     854 	cp	r1, #%007f
0550 E311           855 	jr	ule, L_0676
0552 34E6  0012     856 	lda	rr6, rr14(#%0012)
0556 2267           857 	resb	@rr6, #7
0558 9200           858 	subl	rr0, rr0
055A A516           859 	set	r1, #6
055C 14E6           860 	ldl	rr6, @rr14
055E 9206           861 	subl	rr6, rr0
0560 1DE6           862 	ldl	@rr14, rr6
0562 DFCF           863 	calr	L_06d6
0564 946A           864 	ldl	rr10, rr6
0566 9448           865 	ldl	rr8, rr4
0568 95E6           866 	popl	rr6, @rr14
056A 97E2           867 	pop	r2, @rr14
056C A026           868 	ldb	rh6, rh2
056E 95E4           869 	popl	rr4, @rr14
0570 95EC           870 	popl	rr12, @rr14
0572 9E08           871 	ret
                    872 L_0676:
0574 A970           873 	inc	r7
0576 B16A           874 	exts	rr6
0578 1DE6           875 	ldl	@rr14, rr6
057A DFDB           876 	calr	L_06d6
057C A7B0           877 	bit	r11, #0
057E E60D           878 	jr	z, L_069c
0580 9C48           879 	testl	rr4
0582 EE04           880 	jr	nz, L_068e
0584 9C68           881 	testl	rr6
0586 EE02           882 	jr	nz, L_068e
0588 A7B1           883 	bit	r11, #1
058A E602           884 	jr	z, L_0692
                    885 L_068e:
058C A9B1           886 	inc	r11, #2
058E A50F           887 	set	r0, #15
                    888 L_0692:
0590 926C           889 	subl	rr12, rr6
0592 B753           890 	sbc	r3, r5
0594 B742           891 	sbc	r2, r4
0596 94C6           892 	ldl	rr6, rr12
0598 9424           893 	ldl	rr4, rr2
                    894 L_069c:
059A BD1E           895 	ldk	r1, #14
059C 87B1           896 	and	r1, r11
059E 946A           897 	ldl	rr10, rr6
05A0 9448           898 	ldl	rr8, rr4
05A2 95E6           899 	popl	rr6, @rr14
05A4 97E2           900 	pop	r2, @rr14
05A6 95E4           901 	popl	rr4, @rr14
05A8 95EC           902 	popl	rr12, @rr14
05AA 30E1  0004     903 	ldb	rh1, rr14(#%0004)
05AE B292           904 	rlb	rl1, #2
05B0 8491           905 	orb	rh1, rl1
05B2 32E1  0004     906 	ldb	rr14(#%0004), rh1
05B6 8820           907 	xorb	rh0, rh2
05B8 A006           908 	ldb	rh6, rh0
                    909 L_06bc:
05BA DF1E           910 	callr	normordigs
05BC DF08           911 	callr	under
05BE DEE8           912 	callr	round
05C0 5E08  8000'    913 	jpr	over
05C4 08AA' 
                    914 L_06d6:
05C6 A110           915 	ld	r0, r1
05C8 9446           916 	ldl	rr6, rr4
05CA 9424           917 	ldl	rr4, rr2
05CC 9482           918 	ldl	rr2, rr8
05CE 94AC           919 	ldl	rr12, rr10
05D0 D1C5           920 	callr	nonrestore
05D2 A7B0           921 	bit	r11, #0
05D4 9E0E           922 	ret	nz
                    923 L_06ea:
05D6 96C6           924 	addl	rr6, rr12
05D8 B535           925 	adc	r5, r3
05DA B524           926 	adc	r4, r2
05DC 9E08           927 	ret
05DE                928 end remno
                    929 
05DE                930 setup procedure
                    931   entry
05DE 8311           932 	sub	r1, r1
05E0 A644           933 	bitb	rh4, #4
05E2 E607           934 	jr	z, L_0706
05E4 35C2  007C     935 	ldl	rr2, rr12(#%007c)
05E8 DFE9           936 	calr	L_072c
05EA 34C2  0060     937 	lda	rr2, rr12(#%0060)
05EE 1C29  0605     938 	ldm	@rr2, r6, #6
                    939 L_0706:
05F2 A6C4           940 	bitb	rl4, #4
05F4 E60A           941 	jr	z, L_071e
05F6 B312           942 	rl	r1, #2
05F8 ACC4           943 	exb	rh4, rl4
05FA 35C2  0080     944 	ldl	rr2, rr12(#%0080)
05FE DFF4           945 	calr	L_072c
0600 34C2  006C     946 	lda	rr2, rr12(#%006c)
0604 1C29  0605     947 	ldm	@rr2, r6, #6
0608 ACC4           948 	exb	rh4, rl4
                    949 L_071e:
060A 8611           950 	andb	rh1, rh1
060C E603           951 	jr	z, L_0728
060E A456           952 	setb	rh5, #6
0610 2101  0010     953 	ld	r1, #%0010
                    954 L_0728:
0614 B312           955 	rl	r1, #2
0616 9E08           956 	ret
                    957 L_072c:
0618 A642           958 	bitb	rh4, #2
061A E60F           959 	jr	z, L_074e
061C 1C21  0704     960 	ldm	r7, @rr2, #5
0620 2106  8000     961 	ld	r6, #%8000
0624 8676           962 	andb	rh6, rh7
0626 A37F           963 	res	r7, #15
0628 0B07  7FFF     964 	cp	r7, #%7fff
062C E63F           965 	jr	z, L_07c0
062E A78F           966 	bit	r8, #15
0630 9E0E           967 	ret	nz
                    968 L_0746:
0632 8D74           969 	test	r7
0634 E649           970 	jr	z, L_07dc
0636 A455           971 	setb	rh5, #5
0638 E847           972 	jr	L_07dc
                    973 L_074e:
063A A641           974 	bitb	rh4, #1
063C EE19           975 	jr	nz, L_0784
063E 1426           976 	ldl	rr6, @rr2
0640 9222           977 	subl	rr2, rr2
0642 AC6B           978 	exb	rl3, rh6
0644 ACE6           979 	exb	rh6, rl6
0646 AC7E           980 	exb	rl6, rh7
0648 ACF7           981 	exb	rh7, rl7
064A 9468           982 	ldl	rr8, rr6
064C 92AA           983 	subl	rr10, rr10
064E B380           984 	rl	r8
0650 B2B8           985 	rlcb	rl3
0652 B22C           986 	rrcb	rh2
0654 B38C           987 	rrc	r8
0656 9426           988 	ldl	rr6, rr2
0658 8577           989 	or	r7, r7
065A EE03           990 	jr	nz, L_0776
065C 2107  3F81     991 	ld	r7, #%3f81
0660 E833           992 	jr	L_07dc
                    993 L_0776:
0662 0B07  00FF     994 	cp	r7, #%00ff
0666 E622           995 	jr	z, L_07c0
0668 0107  3F80     996 	add	r7, #%3f80
066C A58F           997 	set	r8, #15
066E 9E08           998 	ret
                    999 L_0784:
0670 1C21  0703    1000 	ldm	r7, @rr2, #4
0674 8366          1001 	sub	r6, r6
0676 A16B          1002 	ld	r11, r6
0678 A467          1003 	setb	rh6, #7
067A 8676          1004 	andb	rh6, rh7
067C A37F          1005 	res	r7, #15
067E BD35          1006 	ldk	r3, #5
                   1007 L_0794:
0680 B37C          1008 	rrc	r7
0682 B38C          1009 	rrc	r8
0684 B39C          1010 	rrc	r9
0686 B3AC          1011 	rrc	r10
0688 B3BC          1012 	rrc	r11
068A AB30          1013 	dec	r3
068C EEF9          1014 	jr	nz, L_0794
068E B388          1015 	rlc	r8
0690 B378          1016 	rlc	r7
0692 B38C          1017 	rrc	r8
0694 8577          1018 	or	r7, r7
0696 EE03          1019 	jr	nz, L_07b2
0698 2107  3C01    1020 	ld	r7, #%3c01
069C E815          1021 	jr	L_07dc
                   1022 L_07b2:
069E 0B07  07FF    1023 	cp	r7, #%07ff
06A2 E604          1024 	jr	z, L_07c0
06A4 0107  3C00    1025 	add	r7, #%3c00
06A8 A58F          1026 	set	r8, #15
06AA 9E08          1027 	ret
                   1028 L_07c0:
06AC 2107  7FFF    1029 	ld	r7, #%7fff
06B0 9C88          1030 	testl	rr8
06B2 EE04          1031 	jr	nz, L_07d0
06B4 9CA8          1032 	testl	rr10
06B6 EE02          1033 	jr	nz, L_07d0
06B8 A511          1034 	set	r1, #1
06BA 9E08          1035 	ret
                   1036 L_07d0:
06BC 0501  0003    1037 	or	r1, #%0003
06C0 A78E          1038 	bit	r8, #14
06C2 9E0E          1039 	ret	nz
                   1040 L_07d8:
06C4 A518          1041 	set	r1, #8
06C6 9E08          1042 	ret
                   1043 L_07dc:
06C8 9C88          1044 	testl	rr8
06CA EE05          1045 	jr	nz, L_07ea
06CC 9CA8          1046 	testl	rr10
06CE EE03          1047 	jr	nz, L_07ea
06D0 8377          1048 	sub	r7, r7
06D2 A510          1049 	set	r1, #0
06D4 9E08          1050 	ret
                   1051 L_07ea:
06D6 A455          1052 	setb	rh5, #5
                   1053 L_07ec:
06D8 AB70          1054 	dec	r7
06DA 96AA          1055 	addl	rr10, rr10
06DC B599          1056 	adc	r9, r9
06DE B588          1057 	adc	r8, r8
06E0 EDFB          1058 	jr	pl, L_07ec
06E2 A77F          1059 	bit	r7, #15
06E4 9E06          1060 	ret	z
                   1061 L_07fa:
06E6 CEFF          1062 	ldb	rl6, #%ff
06E8 9E08          1063 	ret
06EA               1064 end setup
                   1065 
06EA               1066 Fnoop procedure
                   1067   entry
06EA 9E08          1068 	ret
06EC               1069 end Fnoop
                   1070 
06EC               1071 Fstp procedure
                   1072   entry
06EC 9E08          1073 	ret
06EE               1074 end Fstp
                   1075 
06EE               1076 donone procedure
                   1077   entry
                   1078 ressrc:
06EE 9E08          1079 	ret
06F0               1080 end donone
                   1081 
06F0               1082 dotrap procedure
                   1083   entry
06F0 30C0  005E    1084 	ldb	rh0, rr12(#%005e)
06F4 A606          1085 	bitb	rh0, #6
06F6 9E0E          1086 	ret	nz
                   1087 L_080c:
06F8 E810          1088 	jr	L_082e
                   1089 resdst:
06FA 34C6  0060    1090 	lda	rr6, rr12(#%0060)
06FE 1C61  0605    1091 	ldm	r6, @rr6, #6
0702 9E08          1092 	ret
                   1093 reszero:
0704 92AA          1094 	subl	rr10, rr10
0706 94A8          1095 	ldl	rr8, rr10
0708 94A6          1096 	ldl	rr6, rr10
070A 9E08          1097 	ret
                   1098 resinf:
070C 92AA          1099 	subl	rr10, rr10
070E 94A8          1100 	ldl	rr8, rr10
0710 1406  0000    1101 	ldl	rr6, #%00007fff
0714 7FFF  
0716 9E08          1102 	ret
                   1103 resinv:
0718 A450          1104 	setb	rh5, #0
                   1105 L_082e:
071A 92AA          1106 	subl	rr10, rr10
071C 1408  4000    1107 	ldl	rr8, #%40000000
0720 0000  
0722 1406  0000    1108 	ldl	rr6, #%00007fff
0726 7FFF  
0728 9E08          1109 	ret
                   1110 resprec:
072A E804          1111 	jpr	resnsrc
                   1112 resndst:
072C 34C6  0060    1113 	lda	rr6, rr12(#%0060)
0730 1C61  0605    1114 	ldm	r6, @rr6, #6
                   1115 resnsrc:
0734 A640          1116 	bitb	rh4, #0
0736 9E06          1117 	ret	z
                   1118 L_0850:
0738 A641          1119 	bitb	rh4, #1
073A EE06          1120 	jr	nz, L_0860
073C 9CA8          1121 	testl	rr10
073E EE08          1122 	jr	nz, L_0868
0740 2100  00FF    1123 	ld	r0, #%00ff
0744 8790          1124 	and	r0, r9
0746 9E06          1125 	ret	z
                   1126 L_0860:
0748 2100  07FF    1127 	ld	r0, #%07ff
074C 87B0          1128 	and	r0, r11
074E 9E06          1129 	ret	z
                   1130 L_0868:
0750 A450          1131 	setb	rh5, #0
0752 9E08          1132 	ret
0754               1133 end dotrap
                   1134 
0754               1135 shiftdigs procedure
                   1136   entry
0754 8700          1137 	and	r0, r0
0756 E50B          1138 	jr	mi, L_0886
0758 9E06          1139 	ret	z
                   1140 L_0872:
075A B38C          1141 	rrc	r8
075C B39C          1142 	rrc	r9
075E B3AC          1143 	rrc	r10
0760 B3BC          1144 	rrc	r11
0762 B2DC          1145 	rrcb	rl5
0764 AED7          1146 	tccb	c, rl5
0766 8D83          1147 	resflg	c
0768 AB00          1148 	dec	r0
076A EEF7          1149 	jr	nz, L_0872
076C 9E08          1150 	ret
                   1151 L_0886:
076E 8D83          1152 	resflg	c
0770 80DD          1153 	addb	rl5, rl5
0772 B5BB          1154 	adc	r11, r11
0774 B5AA          1155 	adc	r10, r10
0776 B599          1156 	adc	r9, r9
0778 B588          1157 	adc	r8, r8
077A A900          1158 	inc	r0
077C EEF8          1159 	jr	nz, L_0886
077E 9E08          1160 	ret
0780               1161 end shiftdigs
                   1162 
0780               1163 normordigs procedure
                   1164   entry
0780 A1B0          1165 	ld	r0, r11
0782 84D8          1166 	orb	rl0, rl5
0784 85A0          1167 	or	r0, r10
0786 8590          1168 	or	r0, r9
0788 8580          1169 	or	r0, r8
                   1170 normdigs:
078A 8700          1171 	and	r0, r0
078C EE03          1172 	jr	nz, L_08ac
078E A107          1173 	ld	r7, r0
0790 A08E          1174 	ldb	rl6, rl0
0792 9E08          1175 	ret
                   1176 L_08ac:
0794 BD01          1177 	ldk	r0, #1
0796 8200          1178 	subb	rh0, rh0
0798 8788          1179 	and	r8, r8
                   1180 L_08b2:
079A 9E05          1181 	ret	mi
                   1182 L_08b4:
079C 8307          1183 	sub	r7, r0
079E B60E          1184 	sbcb	rl6, rh0
07A0 8200          1185 	subb	rh0, rh0
07A2 80DD          1186 	addb	rl5, rl5
07A4 B5BB          1187 	adc	r11, r11
07A6 B5AA          1188 	adc	r10, r10
07A8 B599          1189 	adc	r9, r9
07AA B588          1190 	adc	r8, r8
07AC E8F6          1191 	jr	L_08b2
07AE               1192 end normordigs
                   1193 
07AE               1194 under procedure
                   1195   entry
07AE A642          1196 	bitb	rh4, #2
07B0 EE0A          1197 	jr	nz, L_08de
07B2 A641          1198 	bitb	rh4, #1
07B4 E604          1199 	jr	z, L_08d6
07B6 1400  3C01    1200 	ldl	rr0, #%3c010600
07BA 0600  
07BC E809          1201 	jr	L_08e8
                   1202 L_08d6:
07BE 1400  3F81    1203 	ldl	rr0, #%3f8100c0
07C2 00C0  
07C4 E805          1204 	jr	L_08e8
                   1205 L_08de:
07C6 1400  0000    1206 	ldl	rr0, #%00006000
07CA 6000  
07CC A6E0          1207 	bitb	rl6, #0
07CE EE02          1208 	jr	nz, itsunder
                   1209 L_08e8:
07D0 8B70          1210 	cp	r0, r7
07D2 9E03          1211 	ret	ule
                   1212 itsunder:
07D4 A452          1213 	setb	rh5, #2
07D6 82EE          1214 	subb	rl6, rl6
07D8 34C2  005E    1215 	lda	rr2, rr12(#%005e)
07DC 2622          1216 	bitb	@rr2, #2
07DE EE06          1217 	jr	nz, L_0908
07E0 A102          1218 	ld	r2, r0
07E2 8370          1219 	sub	r0, r7
07E4 8D83          1220 	resflg	c
07E6 D04A          1221 	callr	shiftdigs
07E8 A127          1222 	ld	r7, r2
07EA E801          1223 	jr	L_090a
                   1224 L_0908:
07EC 8117          1225 	add	r7, r1
                   1226 L_090a:
07EE 9E08          1227 	ret
07F0               1228 end under
                   1229 
07F0               1230 round procedure
                   1231   entry
07F0 30C0  005D    1232 	ldb	rh0, rr12(#%005d)
07F4 C80F          1233 	ldb	rl0, #%0f
07F6 8648          1234 	andb	rl0, rh4
                   1235 foolsround:
07F8 9222          1236 	subl	rr2, rr2
07FA A681          1237 	bitb	rl0, #1
07FC EE0D          1238 	jr	nz, L_0934
07FE A680          1239 	bitb	rl0, #0
0800 EE1C          1240 	jr	nz, L_0956
0802 2101  7FC0    1241 	ld	r1, #%7fc0
0806 86D1          1242 	andb	rh1, rl5
0808 E601          1243 	jr	z, L_0928
080A A4D6          1244 	setb	rl5, #6
                   1245 L_0928:
080C 869D          1246 	andb	rl5, rl1
080E B3B4          1247 	rr	r11
0810 B3B0          1248 	rl	r11
0812 B2DC          1249 	rrcb	rl5
0814 A530          1250 	set	r3, #0
0816 E823          1251 	jr	L_097a
                   1252 L_0934:
0818 2101  03FF    1253 	ld	r1, #%03ff
081C 87B1          1254 	and	r1, r11
081E 84D9          1255 	orb	rl1, rl5
0820 82DD          1256 	subb	rl5, rl5
0822 8511          1257 	or	r1, r1
0824 E601          1258 	jr	z, L_0944
0826 A4D5          1259 	setb	rl5, #5
                   1260 L_0944:
0828 2101  0C00    1261 	ld	r1, #%0c00
082C 87B1          1262 	and	r1, r11
082E BE19          1263 	rldb	rl1, rh1
0830 841D          1264 	orb	rl5, rh1
0832 070B  F800    1265 	and	r11, #%f800
0836 A53B          1266 	set	r3, #11
0838 E812          1267 	jr	L_097a
                   1268 L_0956:
083A 2101  007F    1269 	ld	r1, #%007f
083E 8791          1270 	and	r1, r9
0840 85A1          1271 	or	r1, r10
0842 84D9          1272 	orb	rl1, rl5
0844 82DD          1273 	subb	rl5, rl5
0846 85B1          1274 	or	r1, r11
0848 E601          1275 	jr	z, L_0968
084A A4D5          1276 	setb	rl5, #5
                   1277 L_0968:
084C 2101  0180    1278 	ld	r1, #%0180
0850 8791          1279 	and	r1, r9
0852 B314          1280 	rr	r1
0854 849D          1281 	orb	rl5, rl1
0856 92AA          1282 	subl	rr10, rr10
0858 0709  FF00    1283 	and	r9, #%ff00
085C A528          1284 	set	r2, #8
                   1285 L_097a:
085E C960          1286 	ldb	rl1, #%60
0860 86D9          1287 	andb	rl1, rl5
0862 E616          1288 	jr	z, L_09ac
0864 A454          1289 	setb	rh5, #4
0866 A602          1290 	bitb	rh0, #2
0868 EE03          1291 	jr	nz, L_098c
086A A601          1292 	bitb	rh0, #1
086C E60B          1293 	jr	z, L_09a0
086E E810          1294 	jr	L_09ac
                   1295 L_098c:
0870 A601          1296 	bitb	rh0, #1
0872 E604          1297 	jr	z, L_0998
0874 A667          1298 	bitb	rh6, #7
0876 E60C          1299 	jr	z, L_09ac
0878 A4D4          1300 	setb	rl5, #4
087A E80A          1301 	jr	L_09ac
                   1302 L_0998:
087C A667          1303 	bitb	rh6, #7
087E EE08          1304 	jr	nz, L_09ac
0880 A4D4          1305 	setb	rl5, #4
0882 E806          1306 	jr	L_09ac
                   1307 L_09a0:
0884 A6D6          1308 	bitb	rl5, #6
0886 E604          1309 	jr	z, L_09ac
0888 0A0D  4040    1310 	cpb	rl5, #%40
088C E601          1311 	jr	z, L_09ac
088E A4D4          1312 	setb	rl5, #4
                   1313 L_09ac:
0890 A6D4          1314 	bitb	rl5, #4
0892 9E06          1315 	ret	z
                   1316 L_09b0:
0894 8311          1317 	sub	r1, r1
0896 813B          1318 	add	r11, r3
0898 B51A          1319 	adc	r10, r1
089A B529          1320 	adc	r9, r2
089C B518          1321 	adc	r8, r1
089E 9E0F          1322 	ret	nc
                   1323 L_09bc:
08A0 A58F          1324 	set	r8, #15
08A2 0107  0001    1325 	add	r7, #%0001
08A6 B49E          1326 	adcb	rl6, rl1
08A8 9E08          1327 	ret
                   1328 over:
08AA A642          1329 	bitb	rh4, #2
08AC EE0A          1330 	jr	nz, L_09de
08AE A641          1331 	bitb	rh4, #1
08B0 E604          1332 	jr	z, L_09d6
08B2 1400  43FE    1333 	ldl	rr0, #%43fe0600
08B6 0600  
08B8 E807          1334 	jr	L_09e4
                   1335 L_09d6:
08BA 1400  407E    1336 	ldl	rr0, #%407e00c0
08BE 00C0  
08C0 E803          1337 	jr	L_09e4
                   1338 L_09de:
08C2 1400  7FFE    1339 	ldl	rr0, #%7ffe6000
08C6 6000  
                   1340 L_09e4:
08C8 8B70          1341 	cp	r0, r7
08CA 9E0F          1342 	ret	nc
                   1343 L_09e8:
08CC A451          1344 	setb	rh5, #1
08CE 34C2  005E    1345 	lda	rr2, rr12(#%005e)
08D2 2621          1346 	bitb	@rr2, #1
08D4 E602          1347 	jr	z, L_09f6
08D6 8317          1348 	sub	r7, r1
08D8 9E08          1349 	ret
                   1350 L_09f6:
08DA A454          1351 	setb	rh5, #4
08DC 0606  8080    1352 	andb	rh6, #%80
08E0 C106          1353 	ldb	rh1, #%06
08E2 34C2  005D    1354 	lda	rr2, rr12(#%005d)
08E6 0621          1355 	andb	rh1, @rr2
08E8 0A01  0000    1356 	cpb	rh1, #%00
08EC E619          1357 	jr	z, L_0a3c
08EE 8461          1358 	orb	rh1, rh6
08F0 0A01  0404    1359 	cpb	rh1, #%04
08F4 E615          1360 	jr	z, L_0a3c
08F6 0A01  8686    1361 	cpb	rh1, #%86
08FA E612          1362 	jr	z, L_0a3c
08FC A78F          1363 	bit	r8, #15
08FE E60E          1364 	jr	z, L_0a38
0900 140A  FFFF    1365 	ldl	rr10, #%ffffffff
0904 FFFF  
0906 94A8          1366 	ldl	rr8, rr10
0908 A640          1367 	bitb	rh4, #0
090A E608          1368 	jr	z, L_0a38
090C A641          1369 	bitb	rh4, #1
090E EE04          1370 	jr	nz, L_0a34
0910 92AA          1371 	subl	rr10, rr10
0912 2109  FF00    1372 	ld	r9, #%ff00
0916 E802          1373 	jr	L_0a38
                   1374 L_0a34:
0918 210B  F800    1375 	ld	r11, #%f800
                   1376 L_0a38:
091C A107          1377 	ld	r7, r0
091E 9E08          1378 	ret
                   1379 L_0a3c:
0920 92AA          1380 	subl	rr10, rr10
0922 94A8          1381 	ldl	rr8, rr10
0924 2107  7FFF    1382 	ld	r7, #%7fff
0928 9E08          1383 	ret
092A               1384 end round
                   1385 
092A               1386 delivery procedure
                   1387   entry
092A A642          1388 	bitb	rh4, #2
092C EE03          1389 	jr	nz, L_0a50
092E A641          1390 	bitb	rh4, #1
0930 EE2C          1391 	jr	nz, L_0aaa
0932 E80E          1392 	jr	L_0a70
                   1393 L_0a50:
0934 8577          1394 	or	r7, r7
0936 E604          1395 	jr	z, L_0a60
0938 0B07  7FFF    1396 	cp	r7, #%7fff
093C E601          1397 	jr	z, L_0a60
093E D0E0          1398 	callr	normordigs
                   1399 L_0a60:
0940 B378          1400 	rlc	r7
0942 B368          1401 	rlc	r6
0944 B37C          1402 	rrc	r7
0946 35C2  007C    1403 	ldl	rr2, rr12(#%007c)
094A 1C29  0704    1404 	ldm	@rr2, r7, #5
094E 9E08          1405 	ret
                   1406 L_0a70:
0950 8577          1407 	or	r7, r7
0952 EE03          1408 	jr	nz, L_0a7a
0954 2107  3F81    1409 	ld	r7, #%3f81
0958 E806          1410 	jr	L_0a86
                   1411 L_0a7a:
095A 0B07  7FFF    1412 	cp	r7, #%7fff
095E EE03          1413 	jr	nz, L_0a86
0960 2107  407F    1414 	ld	r7, #%407f
0964 A58F          1415 	set	r8, #15
                   1416 L_0a86:
0966 0307  3F80    1417 	sub	r7, #%3f80
096A A78F          1418 	bit	r8, #15
096C EE01          1419 	jr	nz, L_0a90
096E AB70          1420 	dec	r7
                   1421 L_0a90:
0970 B388          1422 	rlc	r8
0972 B368          1423 	rlc	r6
0974 B2FC          1424 	rrcb	rl7
0976 B38C          1425 	rrc	r8
0978 A186          1426 	ld	r6, r8
097A 8597          1427 	or	r7, r9
097C ACF7          1428 	exb	rh7, rl7
097E AC7E          1429 	exb	rl6, rh7
0980 ACE6          1430 	exb	rh6, rl6
0982 35C2  007C    1431 	ldl	rr2, rr12(#%007c)
0986 1D26          1432 	ldl	@rr2, rr6
0988 9E08          1433 	ret
                   1434 L_0aaa:
098A 8577          1435 	or	r7, r7
098C EE03          1436 	jr	nz, L_0ab4
098E 2107  3C01    1437 	ld	r7, #%3c01
0992 E806          1438 	jr	L_0ac0
                   1439 L_0ab4:
0994 0B07  7FFF    1440 	cp	r7, #%7fff
0998 EE03          1441 	jr	nz, L_0ac0
099A 2107  43FF    1442 	ld	r7, #%43ff
099E A58F          1443 	set	r8, #15
                   1444 L_0ac0:
09A0 0307  3C00    1445 	sub	r7, #%3c00
09A4 A78F          1446 	bit	r8, #15
09A6 EE01          1447 	jr	nz, L_0aca
09A8 AB70          1448 	dec	r7
                   1449 L_0aca:
09AA B388          1450 	rlc	r8
09AC B37C          1451 	rrc	r7
09AE B38C          1452 	rrc	r8
09B0 BD05          1453 	ldk	r0, #5
                   1454 L_0ad2:
09B2 B3B8          1455 	rlc	r11
09B4 B3A8          1456 	rlc	r10
09B6 B398          1457 	rlc	r9
09B8 B388          1458 	rlc	r8
09BA B378          1459 	rlc	r7
09BC AB00          1460 	dec	r0
09BE EEF9          1461 	jr	nz, L_0ad2
09C0 B378          1462 	rlc	r7
09C2 B368          1463 	rlc	r6
09C4 B37C          1464 	rrc	r7
09C6 35C2  007C    1465 	ldl	rr2, rr12(#%007c)
09CA 1C29  0703    1466 	ldm	@rr2, r7, #4
09CE 9E08          1467 	ret
09D0               1468 end delivery
                   1469 
01DC 8000' 0BDC'   1470 toptab array [* long] := [ Fclr, Fcpz, Fcpzx, Fnoop,
01E0 8000' 02C6' 
01E4 8000' 02C6' 
01E8 8000' 06EA' 
01EC 8000' 06EA' 
01F0 8000' 06EA' 
01F4 8000' 06EA' 
01F8 8000' 06EA' 
01FC 8000' 06EA' 
0200 8000' 06EA' 
0204 8000' 06EA' 
0208 8000' 06EA' 
020C 8000' 06EA' 
0210 8000' 06EA' 
0214 8000' 06EA' 
0218 8000' 06EA' 
021C 8000' 06EA' 
0220 8000' 02B4' 
0224 8000' 02B4' 
0228 8000' 06EA' 
022C 8000' 06EA' 
0230 8000' 06EA' 
0234 8000' 06EA' 
0238 8000' 06EA' 
023C 8000' 000C' 
0240 8000' 0000' 
0244 8000' 01C0' 
0248 8000' 00EA' 
024C 8000' 04D2' 
0250 8000' 06EA' 
0254 8000' 06EA' 
0258 8000' 06EA' 
025C 8000' 0BB2' 
0260 8000' 0C60' 
0264 8000' 0DBC' 
0268 8000' 0BF6' 
026C 8000' 0E86' 
0270 8000' 06EA' 
0274 8000' 06EA' 
0278 8000' 06EA' 
027C 8000' 0BD2' 
0280 8000' 0BC6' 
0284 8000' 06EA' 
0288 8000' 06EA' 
028C 8000' 0370' 
0290 8000' 0C10' 
0294 8000' 06EA' 
0298 8000' 06EA' 
029C 8000' 0F20' 
02A0 8000' 0EA2' 
02A4 8000' 0FF8' 
02A8 8000' 0FF8' 
02AC 8000' 0FDE' 
02B0 8000' 06EA' 
02B4 8000' 06EA' 
02B8 8000' 06EA' 
02BC 8000' 06EA' 
02C0 8000' 06EA' 
02C4 8000' 06EA' 
02C8 8000' 06EA' 
02CC 8000' 06EA' 
02D0 8000' 06EA' 
02D4 8000' 06EA' 
02D8 8000' 06EC' 
                   1471 			   Fnoop, Fnoop, Fnoop, Fnoop,
                   1472 			   Fnoop, Fnoop, Fnoop, Fnoop,
                   1473 			   Fnoop, Fnoop, Fnoop, Fnoop,
                   1474 			   Fnoop, Fcp, Fcpx, Fnoop,
                   1475 			   Fnoop, Fnoop, Fnoop, Fnoop,
                   1476 			   Fadd, Fsub, Fdiv, Fmul,
                   1477 			   Fremstep, Fnoop, Fnoop, Fnoop,
                   1478 			   Fld, Fldbcd, Fldil, Fldm,
                   1479 			   Ftil, Fnoop, Fnoop, Fnoop,
                   1480 			   Fabs, Fneg, Fnoop, Fnoop,
                   1481 			   Fsqr, Fint, Fnoop, Fnoop,
                   1482 			   Fldctl, Fldctlb, Fsetflg, Fresflg,
                   1483 			   Fsetmode, Fnoop, Fnoop, Fnoop,
                   1484 			   Fnoop, Fnoop, Fnoop, Fnoop,
                   1485 			   Fnoop, Fnoop, Fnoop, Fstp ]
                   1486 global
                   1487 
09D0               1488 _fpepu procedure			!Aufruf von trap.c!
                   1489   entry
                   1490 fpepu:
                   1491 !	dec	sp, #12!
                   1492 !	ldm	@rr14, r8, #6!
09D0 9468          1493 	ldl	rr8, rr6		!state (Stackpointer)!
09D2 944C          1494 	ldl	rr12, rr4		!&u.u_fpstate!
09D4 37C8  0084    1495 	ldl	rr12(#%0084), rr8
09D8 318A  0020    1496 	ld	r10, rr8(#staevnt)
09DC DF8C          1497 	calr	L_0c1c
09DE A13B          1498 	ld	r11, r3
09E0 2102  3000    1499 	ld	r2, #%3000
09E4 87B2          1500 	and	r2, r11
09E6 BC2A          1501 	rrdb	rl2, rh2
09E8 A7A8          1502 	bit	r10, #8
09EA EE03          1503 	jr	nz, L_0b1e
09EC DFB3          1504 	calr	L_0bcc
09EE DFB9          1505 	calr	L_0bc2
09F0 E814          1506 	jr	L_0b46
                   1507 L_0b1e:
09F2 A7A2          1508 	bit	r10, #2
09F4 EE0A          1509 	jr	nz, L_0b36
09F6 A7A3          1510 	bit	r10, #3
09F8 EE04          1511 	jr	nz, L_0b2e
09FA DFB8          1512 	calr	L_0bd0
09FC DFA6          1513 	calr	L_0bf6
09FE DFC0          1514 	calr	L_0bc4
0A00 E80C          1515 	jr	L_0b46
                   1516 L_0b2e:
0A02 DFC3          1517 	calr	L_0bc2
0A04 DFAA          1518 	calr	L_0bf6
0A06 DFBD          1519 	calr	L_0bd2
0A08 E808          1520 	jr	L_0b46
                   1521 L_0b36:
0A0A A7A3          1522 	bit	r10, #3
0A0C EE03          1523 	jr	nz, L_0b40
0A0E DFCB          1524 	calr	L_0bbe
0A10 DF99          1525 	calr	L_0c34
0A12 E803          1526 	jr	L_0b46
                   1527 L_0b40:
0A14 DFC7          1528 	calr	L_0bcc
0A16 DF50          1529 	calr	L_0ce0
0A18 E800          1530 	jr	L_0b46
                   1531 L_0b46:
0A1A 37CA  0078    1532 	ldl	rr12(#%0078), rr10
0A1E A128          1533 	ld	r8, r2
0A20 2101  C0F0    1534 	ld	r1, #%c0f0
0A24 87B1          1535 	and	r1, r11
0A26 B212          1536 	rlb	rh1, #2
0A28 B316          1537 	rr	r1, #2
0A2A 541A  8100'   1538 	ldl	rr10, toptab(r1)
0A2E 01DC' 
                   1539 !	callr	freecpu!
0A30 A184          1540 	ld	r4, r8
0A32 8355          1541 	sub	r5, r5
0A34 1FA0          1542 	call	@rr10
0A36 9448          1543 	ldl	rr8, rr4
                   1544 !	callr	needcpu!
                   1545 !	ldl	rr4, rr8!
0A38 31C0  0078    1546 	ld	r0, rr12(#%0078)
0A3C 0700  010C    1547 	and	r0, #%010c
0A40 EE05          1548 	jr	nz, L_0b8a
0A42 35C2  0084    1549 	ldl	rr2, rr12(#%0084)
0A46 0103  0023    1550 	add	r3, #stafcw+1
0A4A 2E2D          1551 	ldb	@rr2, rl5
                   1552 L_0b8a:
0A4C 30C8  005B    1553 	ldb	rl0, rr12(#%005b)
0A50 8458          1554 	orb	rl0, rh5
0A52 32C8  005B    1555 	ldb	rr12(#%005b), rl0
0A56 32C5  005A    1556 	ldb	rr12(#%005a), rh5
0A5A 30C0  005E    1557 	ldb	rh0, rr12(#%005e)
0A5E 8650          1558 	andb	rh0, rh5
0A60 32C0  0088    1559 	ldb	rr12(#%0088), rh0
0A64 A646          1560 	bitb	rh4, #6
0A66 E602          1561 	jr	z, L_0baa
0A68 DF6C          1562 	calr	L_0cfa
0A6A E802          1563 	jr	L_0bae
                   1564 L_0baa:
0A6C A6C6          1565 	bitb	rl4, #6
0A6E E602          1566 	jr	z, L_0bb2
                   1567 L_0bae:
0A70 010F  0014    1568 	add	sp, #%0014
                   1569 L_0bb2:
0A74 31C2  0088    1570 	ld	r2, rr12(#%0088)
                   1571 !	ldm	r8, @rr14, #6!
                   1572 !	inc	sp, #12!
0A78 9E08          1573 	ret
                   1574 L_0bbe:
0A7A DFF3          1575 	calr	L_0bda
0A7C E801          1576 	jr	L_0bc4
                   1577 L_0bc2:
0A7E DFF2          1578 	calr	L_0be0
                   1579 L_0bc4:
0A80 84B2          1580 	orb	rh2, rl3
0A82 37C6  007C    1581 	ldl	rr12(#%007c), rr6
0A86 9E08          1582 	ret
                   1583 L_0bcc:
0A88 DFFA          1584 	calr	L_0bda
0A8A E801          1585 	jr	L_0bd2
                   1586 L_0bd0:
0A8C DFF9          1587 	calr	L_0be0
                   1588 L_0bd2:
0A8E 84BA          1589 	orb	rl2, rl3
0A90 37C6  0080    1590 	ldl	rr12(#%0080), rr6
0A94 9E08          1591 	ret
                   1592 L_0bda:
0A96 A1B7          1593 	ld	r7, r11
0A98 BCF7          1594 	rrdb	rh7, rl7
0A9A E801          1595 	jr	L_0be2
                   1596 L_0be0:
0A9C A1A7          1597 	ld	r7, r10
                   1598 L_0be2:
0A9E 0707  00F0    1599 	and	r7, #%00f0
0AA2 B374          1600 	rr	r7
0AA4 A176          1601 	ld	r6, r7
0AA6 B376          1602 	rr	r7, #2
0AA8 8167          1603 	add	r7, r6
0AAA 81D7          1604 	add	r7, r13
0AAC A1C6          1605 	ld	r6, r12
0AAE CB84          1606 	ldb	rl3, #%84
0AB0 9E08          1607 	ret
                   1608 L_0bf6:
0AB2 3486  0000    1609 	lda	rr6, rr8(#stareg)
0AB6 2103  0F0F    1610 	ld	r3, #%0f0f
0ABA 87B3          1611 	and	r3, r11
0ABC A038          1612 	ldb	rl0, rh3
0ABE 8200          1613 	subb	rh0, rh0
0AC0 8100          1614 	add	r0, r0
0AC2 8107          1615 	add	r7, r0
0AC4 9E08          1616 	ret
                   1617 L_0c1c:
0AC6 3484  0024    1618 	lda	rr4, rr8(#stapcsg)
0ACA 1446          1619 	ldl	rr6, @rr4
0ACC A951          1620 	inc	r5, #2
0ACE 2941          1621 	inc	@rr4, #2
0AD0 5F00  0000    1622 	callr	gettext
0AD4 0000* 
                   1623 L_0c10:
0AD6 84AA          1624 	orb	rl2, rl2
0AD8 9E06          1625 	ret	z
0ADA 32CA  0089    1626 	ldb	rr12(#%0089), rl2
0ADE 9E08          1627 	ret
                   1628 L_0c34:
0AE0 DFED          1629 	calr	L_0c5e
0AE2 37C6  008C    1630 	ldl	rr12(#%008c), rr6
0AE6 84BA          1631 	orb	rl2, rl3
0AE8 A4A6          1632 	setb	rl2, #6
0AEA A930          1633 	inc	r3
                   1634 !	add	r3, r3		getmem arbeitet jetzt wordweise!
0AEC 95E0          1635 	popl	rr0, @rr14
0AEE 030F  0014    1636 	sub	sp, #%0014
0AF2 37CE  0080    1637 	ldl	rr12(#%0080), rr14
0AF6 94E4          1638 	ldl	rr4, rr14
0AF8 91E0          1639 	pushl	@rr14, rr0
0AFA 93E2          1640 	push	@rr14, r2
0AFC 5F00  0000    1641 	callr	getmem
0B00 0000* 
0B02 D017          1642 	calr	L_0c10
0B04 97E2          1643 	pop	r2, @rr14
0B06 9E08          1644 	ret
                   1645 L_0c5e:
0B08 A7AE          1646 	bit	r10, #14
0B0A E620          1647 	jr	z, L_0caa
0B0C 91E2          1648 	pushl	@rr14, rr2
0B0E D025          1649 	calr	L_0c1c
0B10 A137          1650 	ld	r7, r3
0B12 95E2          1651 	popl	rr2, @rr14
0B14 3180  0022    1652 	ld	r0, rr8(#stafcw)
0B18 A70F          1653 	bit	r0, #15
0B1A E60C          1654 	jr	z, L_0c90
0B1C A77F          1655 	bit	r7, #15
0B1E EE04          1656 	jr	nz, L_0c84
0B20 A076          1657 	ldb	rh6, rh7
0B22 82EE          1658 	subb	rl6, rl6
0B24 A0E7          1659 	ldb	rh7, rl6
0B26 E806          1660 	jr	L_0c90
                   1661 L_0c84:
0B28 93E2          1662 	push	@rr14, r2
0B2A 93E7          1663 	push	@rr14, r7
0B2C D034          1664 	calr	L_0c1c
0B2E A137          1665 	ld	r7, r3
0B30 97E6          1666 	pop	r6, @rr14
0B32 97E2          1667 	pop	r2, @rr14
                   1668 L_0c90:
0B34 2101  00F0    1669 	ld	r1, #%00f0
0B38 87A1          1670 	and	r1, r10
0B3A E61B          1671 	jr	z, L_0cda
0B3C B316          1672 	rr	r1, #2
0B3E B314          1673 	rr	r1
0B40 0101  0000    1674 	add	r1, #stareg
0B44 7180  0100    1675 	ld	r0, rr8(r1)
0B48 8107          1676 	add	r7, r0
0B4A E813          1677 	jr	L_0cda
                   1678 L_0caa:
0B4C 3180  0022    1679 	ld	r0, rr8(#stafcw)
0B50 2101  00F0    1680 	ld	r1, #%00f0
0B54 87A1          1681 	and	r1, r10
0B56 B316          1682 	rr	r1, #2
0B58 B314          1683 	rr	r1
0B5A A70F          1684 	bit	r0, #15
0B5C E606          1685 	jr	z, L_0cd0
0B5E A311          1686 	res	r1, #1
0B60 0101  0000    1687 	add	r1, #stareg
0B64 7586  0100    1688 	ldl	rr6, rr8(r1)
0B68 E804          1689 	jr	L_0cda
                   1690 L_0cd0:
0B6A 0101  0000    1691 	add	r1, #stareg
0B6E 7187  0100    1692 	ld	r7, rr8(r1)
                   1693 L_0cda:
0B72 BD3F          1694 	ldk	r3, #15
0B74 87B3          1695 	and	r3, r11
0B76 9E08          1696 	ret
                   1697 L_0ce0:
0B78 D039          1698 	calr	L_0c5e
0B7A 37C6  008C    1699 	ldl	rr12(#%008c), rr6
0B7E 95E4          1700 	popl	rr4, @rr14
0B80 030F  0014    1701 	sub	sp, #%0014
0B84 37CE  007C    1702 	ldl	rr12(#%007c), rr14
0B88 C90F          1703 	ldb	rl1, #%0f
0B8A 87B1          1704 	and	r1, r11
0B8C A496          1705 	setb	rl1, #6
0B8E 8492          1706 	orb	rh2, rl1
0B90 1E48          1707 	jp	@rr4
                   1708 L_0cfa:
0B92 35C8  0084    1709 	ldl	rr8, rr12(#%0084)
0B96 35CA  0078    1710 	ldl	rr10, rr12(#%0078)
0B9A 35C4  008C    1711 	ldl	rr4, rr12(#%008c)
0B9E 35C6  007C    1712 	ldl	rr6, rr12(#%007c)
0BA2 2103  000F    1713 	ld	r3, #%000f
0BA6 87B3          1714 	and	r3, r11
0BA8 A930          1715 	inc	r3
                   1716 !	add	r3, r3		putmem arbeitet jetzt wordweise!
0BAA 5F00  0000    1717 	callr	putmem
0BAE 0000* 
0BB0 E892          1718 	jpr	L_0c10
0BB2               1719 end _fpepu
                   1720 
02DC 8000' 0BEC'   1721 actld array [* long] := [ ldno, donone, donone, ldnan,
02E0 8000' 06EE' 
02E4 8000' 06EE' 
02E8 8000' 0BE6' 
02EC 8000' 06EE' 
02F0 8000' 06EE' 
02F4 8000' 06EE' 
02F8 8000' 06EE' 
02FC 8000' 06EE' 
0300 8000' 06EE' 
0304 8000' 06EE' 
0308 8000' 06EE' 
030C 8000' 06EE' 
0310 8000' 06EE' 
0314 8000' 06EE' 
0318 8000' 06EE' 
031C 8000' 06F0' 
                   1722 			  donone, donone, donone, donone,
                   1723 			  donone, donone, donone, donone,
                   1724 			  donone, donone, donone, donone,
                   1725 			  dotrap ]
                   1726 internal
                   1727 
0BB2               1728 Fld procedure
                   1729   entry
0BB2 0504  2010    1730 	or	r4, #%2010
0BB6 D2ED          1731 	callr	setup
                   1732 L_0d28:
0BB8 5412  8100'   1733 	ldl	rr2, actld(r1)
0BBC 02DC' 
0BBE 1F20          1734 	call	@rr2
                   1735 L_0d30:
0BC0 5E08  8000'   1736 	jpr	delivery
0BC4 092A' 
                   1737 Fneg:
0BC6 0504  2010    1738 	or	r4, #%2010
0BCA D2F7          1739 	callr	setup
0BCC 0806  8080    1740 	xorb	rh6, #%80
0BD0 E8F3          1741 	jr	L_0d28
                   1742 Fabs:
0BD2 0504  2010    1743 	or	r4, #%2010
0BD6 D2FD          1744 	callr	setup
0BD8 A267          1745 	resb	rh6, #7
0BDA E8EE          1746 	jr	L_0d28
                   1747 Fclr:
0BDC 0504  2000    1748 	or	r4, #%2000
0BE0 D302          1749 	callr	setup
0BE2 D270          1750 	callr	reszero
0BE4 E8ED          1751 	jr	L_0d30
0BE6               1752 end Fld
                   1753 
0BE6               1754 ldnan procedure
                   1755   entry
0BE6 5E08  8000'   1756 	jpr	resnsrc
0BEA 0734' 
0BEC               1757 end ldnan
                   1758 
0BEC               1759 ldno procedure
                   1760   entry
0BEC D220          1761 	callr	under
0BEE D200          1762 	callr	round
0BF0 5E08  8000'   1763 	jpr	over
0BF4 08AA' 
0BF6               1764 end ldno
                   1765 
0BF6               1766 Fldm procedure
                   1767   entry
0BF6 31C1  007A    1768 	ld	r1, rr12(#%007a)
0BFA 0701  000F    1769 	and	r1, #%000f
0BFE A910          1770 	inc	r1
0C00 35C2  007C    1771 	ldl	rr2, rr12(#%007c)
0C04 35C6  0080    1772 	ldl	rr6, rr12(#%0080)
0C08 BB61  0120    1773 	ldir	@rr2, @rr6, r1
0C0C 8355          1774 	sub	r5, r5
0C0E 9E08          1775 	ret
0C10               1776 end Fldm
                   1777 
0320 8000' 0C2C'   1778 actint array [* long] := [ intno, donone, donone, resnsrc,
0324 8000' 06EE' 
0328 8000' 06EE' 
032C 8000' 0734' 
0330 8000' 06EE' 
0334 8000' 06EE' 
0338 8000' 06EE' 
033C 8000' 06EE' 
0340 8000' 06EE' 
0344 8000' 06EE' 
0348 8000' 06EE' 
034C 8000' 06EE' 
0350 8000' 06EE' 
0354 8000' 06EE' 
0358 8000' 06EE' 
035C 8000' 06EE' 
0360 8000' 06F0' 
                   1779 			   donone, donone, donone, donone,
                   1780 			   donone, donone, donone, donone,
                   1781 			   donone, donone, donone, donone,
                   1782 			   dotrap ]
                   1783 
0C10               1784 Fint procedure
                   1785   entry
0C10 0504  2010    1786 	or	r4, #%2010
0C14 D31C          1787 	callr	setup
0C16 5412  8100'   1788 	ldl	rr2, actint(r1)
0C1A 0320' 
0C1C 1F20          1789 	call	@rr2
0C1E 5E08  8000'   1790 	jpr	delivery
0C22 092A' 
0C24               1791 end Fint
                   1792 
0C24               1793 intu0 procedure
                   1794   entry
0C24 0706  8000    1795 	and	r6, #%8000
0C28 8377          1796 	sub	r7, r7
0C2A 9E08          1797 	ret
0C2C               1798 end intu0
                   1799 
0C2C               1800 intno procedure
                   1801   entry
0C2C D257          1802 	callr	normordigs
0C2E 2101  403E    1803 	ld	r1, #%403e
0C32 A640          1804 	bitb	rh4, #0
0C34 E607          1805 	jr	z, L_0ddc
0C36 A641          1806 	bitb	rh4, #1
0C38 E603          1807 	jr	z, L_0dd8
0C3A 2101  4033    1808 	ld	r1, #%4033
0C3E E802          1809 	jr	L_0ddc
                   1810 L_0dd8:
0C40 2101  4016    1811 	ld	r1, #%4016
                   1812 L_0ddc:
0C44 A110          1813 	ld	r0, r1
0C46 8370          1814 	sub	r0, r7
0C48 E203          1815 	jr	le, L_0dec
0C4A D27C          1816 	callr	shiftdigs
0C4C A117          1817 	ld	r7, r1
0C4E 82EE          1818 	subb	rl6, rl6
                   1819 L_0dec:
0C50 D231          1820 	callr	round
0C52 A0D9          1821 	ldb	rl1, rl5
0C54 82DD          1822 	subb	rl5, rl5
0C56 D26C          1823 	callr	normordigs
0C58 A09D          1824 	ldb	rl5, rl1
0C5A 5E08  8000'   1825 	jpr	over
0C5E 08AA' 
0C60               1826 end intno
                   1827 
0364 8000' 0D0E'   1828 actldd array [* long] := [ lddno, ldd0, lddjnk, lddjnk,
0368 8000' 0D08' 
036C 8000' 0DA2' 
0370 8000' 0DA2' 
0374 8000' 06EE' 
0378 8000' 06EE' 
037C 8000' 06EE' 
0380 8000' 06EE' 
0384 8000' 06EE' 
0388 8000' 06EE' 
038C 8000' 06EE' 
0390 8000' 06EE' 
0394 8000' 06EE' 
0398 8000' 06EE' 
039C 8000' 06EE' 
03A0 8000' 06EE' 
03A4 8000' 06EE' 
                   1829 			   donone, donone, donone, donone,
                   1830 			   donone, donone, donone, donone,
                   1831 			   donone, donone, donone, donone,
                   1832 			   donone ]
                   1833 
0C60               1834 Fldbcd procedure
                   1835   entry
0C60 A647          1836 	bitb	rh4, #7
0C62 E64B          1837 	jr	z, L_0e9a
0C64 0504  2000    1838 	or	r4, #%2000
0C68 D346          1839 	calr	setup
0C6A 9288          1840 	subl	rr8, rr8
0C6C 948A          1841 	ldl	rr10, rr8
0C6E 35C2  0080    1842 	ldl	rr2, rr12(#%0080)
0C72 9721          1843 	pop	r1, @rr2
0C74 93E1          1844 	push	@rr14, r1
0C76 0701  0FFF    1845 	and	r1, #%0fff
0C7A 91EC          1846 	pushl	@rr14, rr12
0C7C 91E4          1847 	pushl	@rr14, rr4
0C7E 8300          1848 	sub	r0, r0
0C80 DFE5          1849 	calr	L_0e58
0C82 9721          1850 	pop	r1, @rr2
0C84 DFE7          1851 	calr	L_0e58
0C86 9721          1852 	pop	r1, @rr2
0C88 DFE9          1853 	calr	L_0e58
0C8A 9721          1854 	pop	r1, @rr2
0C8C DFEB          1855 	calr	L_0e58
0C8E 9721          1856 	pop	r1, @rr2
0C90 DFED          1857 	calr	L_0e58
0C92 95E4          1858 	popl	rr4, @rr14
0C94 95EC          1859 	popl	rr12, @rr14
0C96 97E6          1860 	pop	r6, @rr14
0C98 0706  8000    1861 	and	r6, #%8000
0C9C 2107  403E    1862 	ld	r7, #%403e
0CA0 A657          1863 	bitb	rh5, #7
0CA2 E605          1864 	jr	z, L_0e50
0CA4 D2C7          1865 	calr	resinv
0CA6 A250          1866 	resb	rh5, #0
0CA8 5E08  8000'   1867 	jpr	delivery
0CAC 092A' 
                   1868 L_0e50:
0CAE D298          1869 	calr	normordigs
0CB0 D261          1870 	calr	round
0CB2 5E08  8000'   1871 	jpr	delivery
0CB6 092A' 
                   1872 L_0e58:
0CB8 BDC4          1873 	ldk	r12, #4
                   1874 L_0e5a:
0CBA 96AA          1875 	addl	rr10, rr10
0CBC B599          1876 	adc	r9, r9
0CBE B588          1877 	adc	r8, r8
0CC0 9484          1878 	ldl	rr4, rr8
0CC2 94A6          1879 	ldl	rr6, rr10
0CC4 96AA          1880 	addl	rr10, rr10
0CC6 B599          1881 	adc	r9, r9
0CC8 B588          1882 	adc	r8, r8
0CCA 96AA          1883 	addl	rr10, rr10
0CCC B599          1884 	adc	r9, r9
0CCE B588          1885 	adc	r8, r8
0CD0 966A          1886 	addl	rr10, rr6
0CD2 B559          1887 	adc	r9, r5
0CD4 B548          1888 	adc	r8, r4
0CD6 BE18          1889 	rldb	rl0, rh1
0CD8 BE91          1890 	rldb	rh1, rl1
0CDA 0B00  0009    1891 	cp	r0, #%0009
0CDE EB07          1892 	jr	ugt, L_0e8e
0CE0 8344          1893 	sub	r4, r4
0CE2 810B          1894 	add	r11, r0
0CE4 B54A          1895 	adc	r10, r4
0CE6 B549          1896 	adc	r9, r4
0CE8 B548          1897 	adc	r8, r4
0CEA FC99          1898 	djnz	r12, L_0e5a
0CEC 9E08          1899 	ret
                   1900 L_0e8e:
0CEE 31E5  0006    1901 	ld	r5, rr14(#%0006)
0CF2 A457          1902 	setb	rh5, #7
0CF4 33E5  0006    1903 	ld	rr14(#%0006), r5
0CF8 9E08          1904 	ret
                   1905 L_0e9a:
0CFA 0504  0010    1906 	or	r4, #%0010
0CFE D391          1907 	calr	setup
0D00 5412  8100'   1908 	ldl	rr2, actldd(r1)
0D04 0364' 
0D06 1E28          1909 	jp	@rr2
0D08               1910 end Fldbcd
                   1911 
0D08               1912 ldd0 procedure
                   1913   entry
0D08 8377          1914 	sub	r7, r7
0D0A A0FE          1915 	ldb	rl6, rl7
0D0C E852          1916 	jr	L_0f54
0D0E               1917 end ldd0
                   1918 
0D0E               1919 lddno procedure
                   1920   entry
0D0E DF56          1921 	calr	intadjust
0D10 A657          1922 	bitb	rh5, #7
0D12 EE47          1923 	jr	nz, lddjnk
0D14 1400  8AC7    1924 	ldl	rr0, #%8ac72304
0D18 2304  
0D1A 9008          1925 	cpl	rr8, rr0
0D1C EB42          1926 	jr	ugt, lddjnk
0D1E E705          1927 	jr	c, L_0ecc
0D20 1400  89E8    1928 	ldl	rr0, #%89e80000
0D24 0000  
0D26 900A          1929 	cpl	rr10, rr0
0D28 EF3C          1930 	jr	nc, lddjnk
                   1931 L_0ecc:
0D2A 91EC          1932 	pushl	@rr14, rr12
0D2C 91E4          1933 	pushl	@rr14, rr4
0D2E 93E6          1934 	push	@rr14, r6
0D30 9484          1935 	ldl	rr4, rr8
0D32 94A6          1936 	ldl	rr6, rr10
0D34 1402  DE0B    1937 	ldl	rr2, #%de0b6b3a
0D38 6B3A  
0D3A 140C  7640    1938 	ldl	rr12, #%76400000
0D3E 0000  
0D40 2100  0041    1939 	ld	r0, #%0041
0D44 D57F          1940 	calr	nonrestore
0D46 9200          1941 	subl	rr0, rr0
0D48 010B  0001    1942 	add	r11, #%0001
0D4C B50A          1943 	adc	r10, r0
0D4E B509          1944 	adc	r9, r0
0D50 B508          1945 	adc	r8, r0
0D52 9484          1946 	ldl	rr4, rr8
0D54 9402          1947 	ldl	rr2, rr0
0D56 97E7          1948 	pop	r7, @rr14
0D58 0707  8000    1949 	and	r7, #%8000
0D5C 2106  0013    1950 	ld	r6, #%0013
                   1951 L_0f02:
0D60 BEF7          1952 	rldb	rh7, rl7
0D62 BE0F          1953 	rldb	rl7, rh0
0D64 BE80          1954 	rldb	rh0, rl0
0D66 BE18          1955 	rldb	rl0, rh1
0D68 BE91          1956 	rldb	rh1, rl1
0D6A BE29          1957 	rldb	rl1, rh2
0D6C BEA2          1958 	rldb	rh2, rl2
0D6E BE3A          1959 	rldb	rl2, rh3
0D70 BEB3          1960 	rldb	rh3, rl3
0D72 BE4B          1961 	rldb	rl3, rh4
0D74 BC46          1962 	rrdb	rh6, rh4
0D76 AAE0          1963 	decb	rl6
0D78 E60F          1964 	jr	z, L_0f3a
0D7A 96AA          1965 	addl	rr10, rr10
0D7C B555          1966 	adc	r5, r5
0D7E B544          1967 	adc	r4, r4
0D80 94AC          1968 	ldl	rr12, rr10
0D82 9448          1969 	ldl	rr8, rr4
0D84 96AA          1970 	addl	rr10, rr10
0D86 B555          1971 	adc	r5, r5
0D88 B544          1972 	adc	r4, r4
0D8A 96AA          1973 	addl	rr10, rr10
0D8C B555          1974 	adc	r5, r5
0D8E B544          1975 	adc	r4, r4
0D90 96CA          1976 	addl	rr10, rr12
0D92 B595          1977 	adc	r5, r9
0D94 B584          1978 	adc	r4, r8
0D96 E8E4          1979 	jr	L_0f02
                   1980 L_0f3a:
0D98 942A          1981 	ldl	rr10, rr2
0D9A 9408          1982 	ldl	rr8, rr0
0D9C 95E4          1983 	popl	rr4, @rr14
0D9E 95EC          1984 	popl	rr12, @rr14
0DA0 E808          1985 	jr	L_0f54
0DA2               1986 end lddno
                   1987 
0DA2               1988 lddjnk procedure
                   1989   entry
0DA2 A457          1990 	setb	rh5, #7
0DA4 140A  FFFF    1991 	ldl	rr10, #%ffffffff
0DA8 FFFF  
0DAA 94A8          1992 	ldl	rr8, rr10
0DAC A187          1993 	ld	r7, r8
0DAE 0506  0FFF    1994 	or	r6, #%0fff
                   1995 L_0f54:
0DB2 35C2  007C    1996 	ldl	rr2, rr12(#%007c)
0DB6 1C29  0704    1997 	ldm	@rr2, r7, #5
0DBA 9E08          1998 	ret
0DBC               1999 end lddjnk
                   2000 
03A8 8000' 0E2A'   2001 actldi array [* long] := [ ldino, ldi0, ldijnk, ldijnk,
03AC 8000' 0E24' 
03B0 8000' 0E22' 
03B4 8000' 0E22' 
03B8 8000' 06EE' 
03BC 8000' 06EE' 
03C0 8000' 06EE' 
03C4 8000' 06EE' 
03C8 8000' 06EE' 
03CC 8000' 06EE' 
03D0 8000' 06EE' 
03D4 8000' 06EE' 
03D8 8000' 06EE' 
03DC 8000' 06EE' 
03E0 8000' 06EE' 
03E4 8000' 06EE' 
03E8 8000' 06EE' 
03EC 8000' 06EE' 
03F0 8000' 06EE' 
03F4 8000' 06EE' 
03F8 8000' 06EE' 
                   2002 			   donone, donone, donone, donone,
                   2003 			   donone, donone, donone, donone,
                   2004 			   donone, donone, donone, donone,
                   2005 			   donone, donone, donone, donone,
                   2006 			   donone ]
                   2007 
0DBC               2008 Fldil procedure
                   2009   entry
0DBC A642          2010 	bitb	rh4, #2
0DBE E621          2011 	jr	z, L_0fb2
0DC0 0504  2000    2012 	or	r4, #%2000
0DC4 D3F4          2013 	callr	setup
0DC6 35C6  0080    2014 	ldl	rr6, rr12(#%0080)
0DCA A6C1          2015 	bitb	rl4, #1
0DCC EE03          2016 	jr	nz, L_0f7a
0DCE 146A          2017 	ldl	rr10, @rr6
0DD0 B187          2018 	extsl	rq8
0DD2 E802          2019 	jr	L_0f7e
                   2020 L_0f7a:
0DD4 1C61  0803    2021 	ldm	r8, @rr6, #4
                   2022 L_0f7e:
0DD8 34C2  006C    2023 	lda	rr2, rr12(#%006c)
0DDC 1C29  0803    2024 	ldm	@rr2, r8, #4
0DE0 1406  8000    2025 	ldl	rr6, #%8000403e
0DE4 403E  
0DE6 8786          2026 	and	r6, r8
0DE8 E607          2027 	jr	z, L_0f9e
0DEA 9200          2028 	subl	rr0, rr0
0DEC 9402          2029 	ldl	rr2, rr0
0DEE 92A2          2030 	subl	rr2, rr10
0DF0 B791          2031 	sbc	r1, r9
0DF2 B780          2032 	sbc	r0, r8
0DF4 942A          2033 	ldl	rr10, rr2
0DF6 9408          2034 	ldl	rr8, rr0
                   2035 L_0f9e:
0DF8 D33D          2036 	callr	normordigs
0DFA D306          2037 	callr	round
0DFC 5E08  8000'   2038 	jpr	delivery
0E00 092A' 
                   2039 L_0fb2:
0E02 0504  0010    2040 	or	r4, #%0010
0E06 D415          2041 	callr	setup
0E08 5412  8100'   2042 	ldl	rr2, actldi(r1)
0E0C 03A8' 
0E0E 1F20          2043 	call	@rr2
0E10 35C2  007C    2044 	ldl	rr2, rr12(#%007c)
0E14 A641          2045 	bitb	rh4, #1
0E16 EE02          2046 	jr	nz, L_0fd0
0E18 1D2A          2047 	ldl	@rr2, rr10
0E1A 9E08          2048 	ret
                   2049 L_0fd0:
0E1C 1C29  0803    2050 	ldm	@rr2, r8, #4
0E20 9E08          2051 	ret
0E22               2052 end Fldil
                   2053 
0E22               2054 ldijnk procedure
                   2055   entry
0E22 A457          2056 	setb	rh5, #7
                   2057 ldi0:
0E24 9288          2058 	subl	rr8, rr8
0E26 948A          2059 	ldl	rr10, rr8
0E28 9E08          2060 	ret
0E2A               2061 end ldijnk
                   2062 
0E2A               2063 ldino procedure
                   2064   entry
0E2A DFE4          2065 	callr	intadjust
0E2C 9200          2066 	subl	rr0, rr0
0E2E A50F          2067 	set	r0, #15
0E30 A641          2068 	bitb	rh4, #1
0E32 EE07          2069 	jr	nz, L_0ffa
0E34 9C88          2070 	testl	rr8
0E36 EE0B          2071 	jr	nz, L_1006
0E38 A7AF          2072 	bit	r10, #15
0E3A E60A          2073 	jr	z, L_1008
0E3C 900A          2074 	cpl	rr10, rr0
0E3E EE07          2075 	jr	nz, L_1006
0E40 E807          2076 	jr	L_1008
                   2077 L_0ffa:
0E42 A78F          2078 	bit	r8, #15
0E44 E605          2079 	jr	z, L_1008
0E46 9008          2080 	cpl	rr8, rr0
0E48 EE02          2081 	jr	nz, L_1006
0E4A 9CA8          2082 	testl	rr10
0E4C E601          2083 	jr	z, L_1008
                   2084 L_1006:
0E4E A457          2085 	setb	rh5, #7
                   2086 L_1008:
0E50 A667          2087 	bitb	rh6, #7
0E52 9E06          2088 	ret	z
                   2089 L_100c:
0E54 A30F          2090 	res	r0, #15
0E56 9402          2091 	ldl	rr2, rr0
0E58 92A2          2092 	subl	rr2, rr10
0E5A B791          2093 	sbc	r1, r9
0E5C B780          2094 	sbc	r0, r8
0E5E 942A          2095 	ldl	rr10, rr2
0E60 9408          2096 	ldl	rr8, rr0
0E62 9E08          2097 	ret
0E64               2098 end ldino
                   2099 
0E64               2100 intadjust procedure
                   2101   entry
0E64 D373          2102 	callr	normordigs
0E66 0307  403E    2103 	sub	r7, #%403e
0E6A E201          2104 	jr	le, L_102a
0E6C A457          2105 	setb	rh5, #7
                   2106 L_102a:
0E6E A170          2107 	ld	r0, r7
0E70 8D02          2108 	neg	r0
0E72 8D83          2109 	resflg	c
0E74 D391          2110 	callr	shiftdigs
0E76 C006          2111 	ldb	rh0, #%06
0E78 30C8  005D    2112 	ldb	rl0, rr12(#%005d)
0E7C 8680          2113 	andb	rh0, rl0
0E7E C804          2114 	ldb	rl0, #%04
0E80 5E08  8000'   2115 	jpr	foolsround
0E84 07F8' 
0E86               2116 end intadjust
                   2117 
0E86               2118 Ftil procedure
                   2119   entry
0E86 30C0  005D    2120 	ldb	rh0, rr12(#%005d)
0E8A 93E0          2121 	push	@rr14, r0
0E8C 0600  F9F9    2122 	andb	rh0, #%f9
0E90 0400  0202    2123 	orb	rh0, #%02
0E94 32C0  005D    2124 	ldb	rr12(#%005d), rh0
0E98 D06F          2125 	callr	Fldil
0E9A 97E0          2126 	pop	r0, @rr14
0E9C 32C0  005D    2127 	ldb	rr12(#%005d), rh0
0EA0 9E08          2128 	ret
0EA2               2129 end Ftil
                   2130 
0EA2               2131 Fldctlb procedure
                   2132   entry
0EA2 8355          2133 	sub	r5, r5
0EA4 30C1  0059    2134 	ldb	rh1, rr12(#%0059)
0EA8 30C9  005B    2135 	ldb	rl1, rr12(#%005b)
0EAC 31C0  0078    2136 	ld	r0, rr12(#%0078)
0EB0 0700  00F0    2137 	and	r0, #%00f0
0EB4 EE0C          2138 	jr	nz, L_1094
0EB6 A693          2139 	bitb	rl1, #3
0EB8 E602          2140 	jr	z, L_1084
0EBA A4D7          2141 	setb	rl5, #7
0EBC A4D5          2142 	setb	rl5, #5
                   2143 L_1084:
0EBE A691          2144 	bitb	rl1, #1
0EC0 E602          2145 	jr	z, L_108c
0EC2 A4D7          2146 	setb	rl5, #7
0EC4 A4D4          2147 	setb	rl5, #4
                   2148 L_108c:
0EC6 A692          2149 	bitb	rl1, #2
0EC8 E601          2150 	jr	z, L_1092
0ECA A4D6          2151 	setb	rl5, #6
                   2152 L_1092:
0ECC E827          2153 	jr	L_10e2
                   2154 L_1094:
0ECE A704          2155 	bit	r0, #4
0ED0 EE13          2156 	jr	nz, L_10be
0ED2 A706          2157 	bit	r0, #6
0ED4 EE21          2158 	jr	nz, L_10de
0ED6 A693          2159 	bitb	rl1, #3
0ED8 E602          2160 	jr	z, L_10a4
0EDA A4D5          2161 	setb	rl5, #5
0EDC A4D6          2162 	setb	rl5, #6
                   2163 L_10a4:
0EDE A697          2164 	bitb	rl1, #7
0EE0 E602          2165 	jr	z, L_10ac
0EE2 A4D4          2166 	setb	rl5, #4
0EE4 A4D6          2167 	setb	rl5, #6
                   2168 L_10ac:
0EE6 A694          2169 	bitb	rl1, #4
0EE8 E601          2170 	jr	z, L_10b2
0EEA A4D7          2171 	setb	rl5, #7
                   2172 L_10b2:
0EEC A690          2173 	bitb	rl1, #0
0EEE EE02          2174 	jr	nz, L_10ba
0EF0 A696          2175 	bitb	rl1, #6
0EF2 E601          2176 	jr	z, L_10bc
                   2177 L_10ba:
0EF4 A4D6          2178 	setb	rl5, #6
                   2179 L_10bc:
0EF6 E812          2180 	jr	L_10e2
                   2181 L_10be:
0EF8 A705          2182 	bit	r0, #5
0EFA EE0D          2183 	jr	nz, L_10dc
0EFC A690          2184 	bitb	rl1, #0
0EFE E601          2185 	jr	z, L_10c8
0F00 A4D7          2186 	setb	rl5, #7
                   2187 L_10c8:
0F02 A696          2188 	bitb	rl1, #6
0F04 E601          2189 	jr	z, L_10ce
0F06 A4D5          2190 	setb	rl5, #5
                   2191 L_10ce:
0F08 A693          2192 	bitb	rl1, #3
0F0A E601          2193 	jr	z, L_10d4
0F0C A4D4          2194 	setb	rl5, #4
                   2195 L_10d4:
0F0E A694          2196 	bitb	rl1, #4
0F10 E601          2197 	jr	z, L_10da
0F12 A4D6          2198 	setb	rl5, #6
                   2199 L_10da:
0F14 E803          2200 	jr	L_10e2
                   2201 L_10dc:
0F16 E802          2202 	jr	L_10e2
                   2203 L_10de:
0F18 A01D          2204 	ldb	rl5, rh1
0F1A E800          2205 	jr	L_10e2
                   2206 L_10e2:
0F1C 8255          2207 	subb	rh5, rh5
0F1E 9E08          2208 	ret
0F20               2209 end Fldctlb
                   2210 
0F20               2211 Fldctl procedure
                   2212   entry
0F20 35C0  0078    2213 	ldl	rr0, rr12(#%0078)
0F24 A702          2214 	bit	r0, #2
0F26 EE02          2215 	jr	nz, L_10f2
0F28 BE80          2216 	rldb	rh0, rl0
0F2A A101          2217 	ld	r1, r0
                   2218 L_10f2:
0F2C 0701  0F00    2219 	and	r1, #%0f00
0F30 AC19          2220 	exb	rl1, rh1
0F32 A642          2221 	bitb	rh4, #2
0F34 EE29          2222 	jr	nz, L_114e
0F36 35C2  007C    2223 	ldl	rr2, rr12(#%007c)
0F3A 8511          2224 	or	r1, r1
0F3C EE03          2225 	jr	nz, L_110a
0F3E 35C6  0050    2226 	ldl	rr6, rr12(#%0050)
0F42 E820          2227 	jr	L_114a
                   2228 L_110a:
0F44 AB10          2229 	dec	r1
0F46 EE01          2230 	jr	nz, L_1110
0F48 E81D          2231 	jr	L_114a
                   2232 L_1110:
0F4A AB10          2233 	dec	r1
0F4C EE01          2234 	jr	nz, L_1116
0F4E E81A          2235 	jr	L_114a
                   2236 L_1116:
0F50 AB10          2237 	dec	r1
0F52 EE03          2238 	jr	nz, L_1120
0F54 35C6  0054    2239 	ldl	rr6, rr12(#%0054)
0F58 E815          2240 	jr	L_114a
                   2241 L_1120:
0F5A AB10          2242 	dec	r1
0F5C EE03          2243 	jr	nz, L_112a
0F5E 35C6  0058    2244 	ldl	rr6, rr12(#%0058)
0F62 E810          2245 	jr	L_114a
                   2246 L_112a:
0F64 AB10          2247 	dec	r1
0F66 EE03          2248 	jr	nz, L_1134
0F68 35C6  005C    2249 	ldl	rr6, rr12(#%005c)
0F6C E80B          2250 	jr	L_114a
                   2251 L_1134:
0F6E AB10          2252 	dec	r1
0F70 EE03          2253 	jr	nz, L_113e
0F72 34C6  006C    2254 	lda	rr6, rr12(#%006c)
0F76 E802          2255 	jr	L_1142
                   2256 L_113e:
0F78 34C6  0060    2257 	lda	rr6, rr12(#%0060)
                   2258 L_1142:
0F7C BD06          2259 	ldk	r0, #6
0F7E BB61  0020    2260 	ldir	@rr2, @rr6, r0
0F82 E82B          2261 	jr	L_11a0
                   2262 L_114a:
0F84 1D26          2263 	ldl	@rr2, rr6
0F86 E829          2264 	jr	L_11a0
                   2265 L_114e:
0F88 35C2  0080    2266 	ldl	rr2, rr12(#%0080)
0F8C 1426          2267 	ldl	rr6, @rr2
0F8E 8511          2268 	or	r1, r1
0F90 EE03          2269 	jr	nz, L_115e
0F92 37C6  0050    2270 	ldl	rr12(#%0050), rr6
0F96 E821          2271 	jr	L_11a0
                   2272 L_115e:
0F98 AB10          2273 	dec	r1
0F9A EE01          2274 	jr	nz, L_1164
0F9C E81E          2275 	jr	L_11a0
                   2276 L_1164:
0F9E AB10          2277 	dec	r1
0FA0 EE01          2278 	jr	nz, L_116a
0FA2 E81B          2279 	jr	L_11a0
                   2280 L_116a:
0FA4 AB10          2281 	dec	r1
0FA6 EE03          2282 	jr	nz, L_1174
0FA8 37C6  0054    2283 	ldl	rr12(#%0054), rr6
0FAC E816          2284 	jr	L_11a0
                   2285 L_1174:
0FAE AB10          2286 	dec	r1
0FB0 EE03          2287 	jr	nz, L_117e
0FB2 37C6  0058    2288 	ldl	rr12(#%0058), rr6
0FB6 E811          2289 	jr	L_11a0
                   2290 L_117e:
0FB8 AB10          2291 	dec	r1
0FBA EE03          2292 	jr	nz, L_1188
0FBC 37C6  005C    2293 	ldl	rr12(#%005c), rr6
0FC0 E80C          2294 	jr	L_11a0
                   2295 L_1188:
0FC2 A933          2296 	inc	r3, #4
0FC4 1C21  0803    2297 	ldm	r8, @rr2, #4
0FC8 AB10          2298 	dec	r1
0FCA EE03          2299 	jr	nz, L_1198
0FCC 34C2  006C    2300 	lda	rr2, rr12(#%006c)
0FD0 E802          2301 	jr	L_119c
                   2302 L_1198:
0FD2 34C2  0060    2303 	lda	rr2, rr12(#%0060)
                   2304 L_119c:
0FD6 1C29  0605    2305 	ldm	@rr2, r6, #6
                   2306 L_11a0:
0FDA 8355          2307 	sub	r5, r5
0FDC 9E08          2308 	ret
0FDE               2309 end Fldctl
                   2310 
0FDE               2311 Fsetmode procedure
                   2312   entry
0FDE 31C0  007A    2313 	ld	r0, rr12(#%007a)
0FE2 0700  0707    2314 	and	r0, #%0707
0FE6 30C1  005D    2315 	ldb	rh1, rr12(#%005d)
0FEA 8C00          2316 	comb	rh0
0FEC 8601          2317 	andb	rh1, rh0
0FEE 8481          2318 	orb	rh1, rl0
0FF0 32C1  005D    2319 	ldb	rr12(#%005d), rh1
0FF4 8355          2320 	sub	r5, r5
0FF6 9E08          2321 	ret
0FF8               2322 end Fsetmode
                   2323 
0FF8               2324 Fsetflg procedure
                   2325   entry
                   2326 Fresflg:
0FF8 35C0  0078    2327 	ldl	rr0, rr12(#%0078)
0FFC 0700  00F0    2328 	and	r0, #%00f0
1000 A090          2329 	ldb	rh0, rl1
1002 A019          2330 	ldb	rl1, rh1
1004 B211  FFFC    2331 	srlb	rh1, #4
1008 0701  0F0F    2332 	and	r1, #%0f0f
100C B216          2333 	rrb	rh1, #2
100E B216          2334 	rrb	rh1, #2
1010 8419          2335 	orb	rl1, rh1
1012 8488          2336 	orb	rl0, rl0
1014 EE03          2337 	jr	nz, L_11e2
1016 34C2  005B    2338 	lda	rr2, rr12(#%005b)
101A E807          2339 	jr	L_11f0
                   2340 L_11e2:
101C A684          2341 	bitb	rl0, #4
101E E603          2342 	jr	z, L_11ec
1020 34C2  0059    2343 	lda	rr2, rr12(#%0059)
1024 E802          2344 	jr	L_11f0
                   2345 L_11ec:
1026 34C2  005E    2346 	lda	rr2, rr12(#%005e)
                   2347 L_11f0:
102A 2028          2348 	ldb	rl0, @rr2
102C A604          2349 	bitb	rh0, #4
102E E602          2350 	jr	z, L_11fa
1030 8498          2351 	orb	rl0, rl1
1032 E802          2352 	jr	L_11fe
                   2353 L_11fa:
1034 8C90          2354 	comb	rl1
1036 8698          2355 	andb	rl0, rl1
                   2356 L_11fe:
1038 2E28          2357 	ldb	@rr2, rl0
103A 8355          2358 	sub	r5, r5
103C 9E08          2359 	ret
103E               2360 end Fsetflg
                   2361 
                   2362 end fpe

   0 errors
Assembly complete
