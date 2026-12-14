

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! ecvt.s  reconstructed from the shipped ecvt.o with host/tools/s2as.py !
                      2 
                      3 ecvt module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     __pow10	procedure
                      9 
                     10   internal
                     11     D0000:
0000 0000            12 	WORD := %0000
0002 0000            13 	WORD := %0000
0004 0000            14 	WORD := %0000
0006 0000            15 	WORD := %0000
0008 0000            16 	WORD := %0000
000A 0000            17 	WORD := %0000
000C 0000            18 	WORD := %0000
000E 0000            19 	WORD := %0000
0010 0000            20 	WORD := %0000
0012 0000            21 	WORD := %0000
0014 0000            22 	WORD := %0000
0016 0000            23 	WORD := %0000
0018 0000            24 	WORD := %0000
001A 0000            25 	WORD := %0000
001C 0000            26 	WORD := %0000
001E 0000            27 	WORD := %0000
                     28     D0020:
0020 494E            29 	WORD := %494e
0022 4600            30 	WORD := %4600
                     31     D0024:
0024 4E41            32 	WORD := %4e41
0026 4E28            33 	WORD := %4e28
0028 3030            34 	WORD := %3030
002A 3030            35 	WORD := %3030
002C 3000            36 	WORD := %3000
                     37 
                     38   global
0000                 39     _ecvt procedure
                     40       entry
0000 5F00  8000'     41 	call	__cvt
0004 0012' 
0006 9E08            42 	ret
0008                 43     end _ecvt
                     44 
0008                 45     _fcvt procedure
                     46       entry
0008 8D72            47 	neg	r7
000A 5F00  8000'     48 	call	__cvt
000E 0012' 
0010 9E08            49 	ret
0012                 50     end _fcvt
                     51 
0012                 52     __cvt procedure
                     53       entry
0012 ABFB            54 	dec	r15,#12
0014 1CE9  0805      55 	ldm	@rr14,r8,#6
0018 0D28            56 	clr	@rr2
001A 0D48            57 	clr	@rr4
                     58 	fld	r8,f3
             **** ERROR   91
001C A78F            59 	bit	r8,#15
001E E601            60 	jr	z,L1
0020 2520            61 	set	@rr2,#0
                     62 	fabs	f3,f3
             **** ERROR   91
                     63 L1:
0022 A38F            64 	res	r8,#15
0024 0B08  7FFF      65 	cp	r8,#%7FFF
0028 EE31            66 	jr	nz,L6
002A 85A9            67 	or	r9,r10
002C 85B9            68 	or	r9,r11
002E 85C9            69 	or	r9,r12
0030 EE0C            70 	jr	nz,L2
0032 7602  8100'     71 	lda	rr2,D0000
0036 0000' 
0038 7604  8100'     72 	lda	rr4,D0020
003C 0020' 
003E BD14            73 	ldk	r1,#4
0040 BA41  0120      74 	ldirb	@rr2,@rr4,r1
0044 5E08  8000'     75 	jp	L24
0048 0170' 
                     76 L2:
004A 7602  8100'     77 	lda	rr2,D0000
004E 0000' 
0050 7604  8100'     78 	lda	rr4,D0024
0054 0024' 
0056 BD14            79 	ldk	r1,#4
0058 BA41  0120      80 	ldirb	@rr2,@rr4,r1
                     81 	flds	r4,f3
             **** ERROR   91
005C A347            82 	res	r4,#7
005E BD16            83 	ldk	r1,#6
                     84 L3:
0060 8244            85 	subb	rh4,rh4
0062 BEC4            86 	rldb	rh4,rl4
0064 BE5C            87 	rldb	rl4,rh5
0066 BED5            88 	rldb	rh5,rl5
0068 0A04  0909      89 	cpb	rh4,#%09
006C EA03            90 	jr	gt,L4
006E 0404  3030      91 	orb	rh4,#%30
0072 E802            92 	jr	L5
                     93 L4:
0074 0004  3636      94 	addb	rh4,#%36
                     95 L5:
0078 2E24            96 	ldb	@rr2,rh4
007A A930            97 	inc	r3,#1
007C F18F            98 	djnz	r1,L3
007E 0C25  2929      99 	ldb	@rr2,#%29
0082 A930           100 	inc	r3,#1
0084 0C28           101 	clrb	@rr2
0086 5E08  8000'    102 	jp	L24
008A 0170' 
                    103 L6:
                    104 	fcpz	f3
             **** ERROR   91
008C EE08           105 	jr	nz,L8
                    106 L7:
008E 2102  3000     107 	ld	r2,#%3000
0092 6F02  8100'    108 	ld	D0000,r2
0096 0000' 
0098 5E08  8000'    109 	jp	L24
009C 0170' 
                    110 L8:
009E 0B07  0013     111 	cp	r7,#%0013
00A2 5E02  8000'    112 	jp	le,LS1
00A6 00AC' 
00A8 2107  0013     113 	ld	r7,#%0013
                    114 LS1:
00AC 91E4           115 	pushl	@rr14,rr4
00AE ABF9           116 	dec	r15,#10
                    117 	fld	@rr14,f5
             **** ERROR   91
00B0 ABF9           118 	dec	r15,#10
                    119 	fld	@rr14,f4
             **** ERROR   91
                    120 	fld	f4,f3
             **** ERROR   91
00B2 8366           121 	sub	r6,r6
00B4 0B07  0000     122 	cp	r7,#%0000
00B8 E20B           123 	jr	le,L10
                    124 	fld	r0,f3
             **** ERROR   91
00BA 0300  3FFF     125 	sub	r0,#%3FFF
00BE A71F           126 	bit	r1,#15
00C0 EE01           127 	jr	nz,L9
00C2 8311           128 	sub	r1,r1
                    129 L9:
00C4 8111           130 	add	r1,r1
00C6 1402  4D10     131 	ldl	rr2,#%4D104D42
00CA 4D42  
00CC 9800           132 	multl	rq0,rr0
00CE A106           133 	ld	r6,r0
                    134 L10:
00D0 A175           135 	ld	r5,r7
00D2 0B05  0000     136 	cp	r5,#%0000
00D6 EA03           137 	jr	gt,L11
00D8 8D52           138 	neg	r5
00DA A154           139 	ld	r4,r5
00DC E805           140 	jr	L13
                    141 L11:
00DE 8365           142 	sub	r5,r6
00E0 AB50           143 	dec	r5,#1
00E2 A154           144 	ld	r4,r5
00E4 ED01           145 	jr	pl,L13
00E6 8D42           146 	neg	r4
                    147 L13:
00E8 91E6           148 	pushl	@rr14,rr6
00EA 93E5           149 	push	@rr14,r5
00EC A147           150 	ld	r7,r4
00EE 5F00  0000     151 	call	__pow10
00F2 0000* 
                    152 	fld	f1,f4
             **** ERROR   91
00F4 97E5           153 	pop	r5,@rr14
00F6 A75F           154 	bit	r5,#15
00F8 EE01           155 	jr	nz,L14
                    156 	fmul	f1,f0
             **** ERROR   91
00FA E800           157 	jr	L15
                    158 L14:
                    159 	fdiv	f1,f0
             **** ERROR   91
                    160 L15:
                    161 	fint	f1,f1
             **** ERROR   91
                    162 	fld	f5,f1
             **** ERROR   91
00FC 95E6           163 	popl	rr6,@rr14
00FE 0B07  0000     164 	cp	r7,#%0000
0102 E20D           165 	jr	le,L17
0104 91E6           166 	pushl	@rr14,rr6
0106 5F00  0000     167 	call	__pow10
010A 0000* 
010C 95E6           168 	popl	rr6,@rr14
                    169 	fcpf	f5,f0
             **** ERROR   91
010E E707           170 	jr	c,L17
0110 E602           171 	jr	z,L16
0112 A960           172 	inc	r6,#1
0114 E8DD           173 	jr	L10
                    174 L16:
0116 A960           175 	inc	r6,#1
0118 1400  4120     176 	ldl	rr0,#%41200000
011C 0000  
                    177 	fdivs	f5,r0
             **** ERROR   91
                    178 L17:
                    179 	fld	f0,f5
             **** ERROR   91
                    180 	fld	f4,@rr14
             **** ERROR   91
011E A9F9           181 	inc	r15,#10
                    182 	fld	f5,@rr14
             **** ERROR   91
0120 A9F9           183 	inc	r15,#10
                    184 	fldbcd	r0,f0
             **** ERROR   91
0122 0600  0F0F     185 	andb	rh0,#%0F
0126 760A  8100'    186 	lda	rr10,D0000
012A 0000' 
012C 95E8           187 	popl	rr8,@rr14
012E A960           188 	inc	r6,#1
0130 2F86           189 	ld	@rr8,r6
0132 0B07  0000     190 	cp	r7,#%0000
0136 EA0F           191 	jr	gt,L20
                    192 	fcpz	f0
             **** ERROR   91
0138 E6AA           193 	jr	z,L7
013A 8366           194 	sub	r6,r6
                    195 L18:
013C 8400           196 	orb	rh0,rh0
013E EE03           197 	jr	nz,L19
0140 DFE2           198 	calr	L25
0142 A960           199 	inc	r6,#1
0144 E8FB           200 	jr	L18
                    201 L19:
0146 0306  0013     202 	sub	r6,#%0013
014A 8367           203 	sub	r7,r6
014C 2F87           204 	ld	@rr8,r7
014E A167           205 	ld	r7,r6
0150 8D72           206 	neg	r7
0152 8366           207 	sub	r6,r6
0154 E803           208 	jr	L21
                    209 L20:
0156 A176           210 	ld	r6,r7
0158 0306  0013     211 	sub	r6,#%0013
                    212 L21:
015C 0400  3030     213 	orb	rh0,#%30
                    214 L22:
0160 A960           215 	inc	r6,#1
0162 E202           216 	jr	le,L23
0164 2EA0           217 	ldb	@rr10,rh0
0166 A9B0           218 	inc	r11,#1
                    219 L23:
0168 DFF6           220 	calr	L25
016A 8B76           221 	cp	r6,r7
016C E1F9           222 	jr	lt,L22
016E 0CA8           223 	clrb	@rr10
                    224 L24:
0170 7602  8100'    225 	lda	rr2,D0000
0174 0000' 
0176 1CE1  0805     226 	ldm	r8,@rr14,#6
017A A9FB           227 	inc	r15,#12
017C 9E08           228 	ret
                    229 L25:
017E BE80           230 	rldb	rh0,rl0
0180 BE18           231 	rldb	rl0,rh1
0182 BE91           232 	rldb	rh1,rl1
0184 BE29           233 	rldb	rl1,rh2
0186 BEA2           234 	rldb	rh2,rl2
0188 BE3A           235 	rldb	rl2,rh3
018A BEB3           236 	rldb	rh3,rl3
018C BE4B           237 	rldb	rl3,rh4
018E BEC4           238 	rldb	rh4,rl4
0190 9E08           239 	ret
0192                240     end __cvt
                    241 
                    242 end ecvt

  20 errors
Assembly complete
