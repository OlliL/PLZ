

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
001C 8F30  8804      58 	fld	r8,f3
0020 A78F            59 	bit	r8,#15
0022 E603            60 	jr	z,L1
0024 2520            61 	set	@rr2,#0
0026 8E34  8380      62 	fabs	f3,f3
                     63 L1:
002A A38F            64 	res	r8,#15
002C 0B08  7FFF      65 	cp	r8,#%7FFF
0030 EE33            66 	jr	nz,L6
0032 85A9            67 	or	r9,r10
0034 85B9            68 	or	r9,r11
0036 85C9            69 	or	r9,r12
0038 EE0C            70 	jr	nz,L2
003A 7602  8100'     71 	lda	rr2,D0000
003E 0000' 
0040 7604  8100'     72 	lda	rr4,D0020
0044 0020' 
0046 BD14            73 	ldk	r1,#4
0048 BA41  0120      74 	ldirb	@rr2,@rr4,r1
004C 5E08  8000'     75 	jp	L24
0050 01C0' 
                     76 L2:
0052 7602  8100'     77 	lda	rr2,D0000
0056 0000' 
0058 7604  8100'     78 	lda	rr4,D0024
005C 0024' 
005E BD14            79 	ldk	r1,#4
0060 BA41  0120      80 	ldirb	@rr2,@rr4,r1
0064 8F30  8401      81 	flds	r4,f3
0068 A347            82 	res	r4,#7
006A BD16            83 	ldk	r1,#6
                     84 L3:
006C 8244            85 	subb	rh4,rh4
006E BEC4            86 	rldb	rh4,rl4
0070 BE5C            87 	rldb	rl4,rh5
0072 BED5            88 	rldb	rh5,rl5
0074 0A04  0909      89 	cpb	rh4,#%09
0078 EA03            90 	jr	gt,L4
007A 0404  3030      91 	orb	rh4,#%30
007E E802            92 	jr	L5
                     93 L4:
0080 0004  3636      94 	addb	rh4,#%36
                     95 L5:
0084 2E24            96 	ldb	@rr2,rh4
0086 A930            97 	inc	r3,#1
0088 F18F            98 	djnz	r1,L3
008A 0C25  2929      99 	ldb	@rr2,#%29
008E A930           100 	inc	r3,#1
0090 0C28           101 	clrb	@rr2
0092 5E08  8000'    102 	jp	L24
0096 01C0' 
                    103 L6:
0098 8E30  0010     104 	fcpz	f3
009C EE08           105 	jr	nz,L8
                    106 L7:
009E 2102  3000     107 	ld	r2,#%3000
00A2 6F02  8100'    108 	ld	D0000,r2
00A6 0000' 
00A8 5E08  8000'    109 	jp	L24
00AC 01C0' 
                    110 L8:
00AE 0B07  0013     111 	cp	r7,#%0013
00B2 5E02  8000'    112 	jp	le,LS1
00B6 00BC' 
00B8 2107  0013     113 	ld	r7,#%0013
                    114 LS1:
00BC 91E4           115 	pushl	@rr14,rr4
00BE ABF9           116 	dec	r15,#10
00C0 0FEC  8504     117 	fld	@rr14,f5
00C4 ABF9           118 	dec	r15,#10
00C6 0FEC  8404     119 	fld	@rr14,f4
00CA 8E44  8300     120 	fld	f4,f3
00CE 8366           121 	sub	r6,r6
00D0 0B07  0000     122 	cp	r7,#%0000
00D4 E20D           123 	jr	le,L10
00D6 8F30  8004     124 	fld	r0,f3
00DA 0300  3FFF     125 	sub	r0,#%3FFF
00DE A71F           126 	bit	r1,#15
00E0 EE01           127 	jr	nz,L9
00E2 8311           128 	sub	r1,r1
                    129 L9:
00E4 8111           130 	add	r1,r1
00E6 1402  4D10     131 	ldl	rr2,#%4D104D42
00EA 4D42  
00EC 9800           132 	multl	rq0,rr0
00EE A106           133 	ld	r6,r0
                    134 L10:
00F0 A175           135 	ld	r5,r7
00F2 0B05  0000     136 	cp	r5,#%0000
00F6 EA03           137 	jr	gt,L11
00F8 8D52           138 	neg	r5
00FA A154           139 	ld	r4,r5
00FC E805           140 	jr	L13
                    141 L11:
00FE 8365           142 	sub	r5,r6
0100 AB50           143 	dec	r5,#1
0102 A154           144 	ld	r4,r5
0104 ED01           145 	jr	pl,L13
0106 8D42           146 	neg	r4
                    147 L13:
0108 91E6           148 	pushl	@rr14,rr6
010A 93E5           149 	push	@rr14,r5
010C A147           150 	ld	r7,r4
010E 5F00  0000     151 	call	__pow10
0112 0000* 
0114 8E14  8400     152 	fld	f1,f4
0118 97E5           153 	pop	r5,@rr14
011A A75F           154 	bit	r5,#15
011C EE03           155 	jr	nz,L14
011E 8E14  40B0     156 	fmul	f1,f0
0122 E802           157 	jr	L15
                    158 L14:
0124 8E14  40A0     159 	fdiv	f1,f0
                    160 L15:
0128 8E14  81D0     161 	fint	f1,f1
012C 8E54  8100     162 	fld	f5,f1
0130 95E6           163 	popl	rr6,@rr14
0132 0B07  0000     164 	cp	r7,#%0000
0136 E211           165 	jr	le,L17
0138 91E6           166 	pushl	@rr14,rr6
013A 5F00  0000     167 	call	__pow10
013E 0000* 
0140 95E6           168 	popl	rr6,@rr14
0142 8E50  4010     169 	fcpf	f5,f0
0146 E709           170 	jr	c,L17
0148 E602           171 	jr	z,L16
014A A960           172 	inc	r6,#1
014C E8D1           173 	jr	L10
                    174 L16:
014E A960           175 	inc	r6,#1
0150 1400  4120     176 	ldl	rr0,#%41200000
0154 0000  
0156 8F58  40A1     177 	fdivs	f5,r0
                    178 L17:
015A 8E04  8500     179 	fld	f0,f5
015E 0FE4  8404     180 	fld	f4,@rr14
0162 A9F9           181 	inc	r15,#10
0164 0FE4  8504     182 	fld	f5,@rr14
0168 A9F9           183 	inc	r15,#10
016A 8F00  8014     184 	fldbcd	r0,f0
016E 0600  0F0F     185 	andb	rh0,#%0F
0172 760A  8100'    186 	lda	rr10,D0000
0176 0000' 
0178 95E8           187 	popl	rr8,@rr14
017A A960           188 	inc	r6,#1
017C 2F86           189 	ld	@rr8,r6
017E 0B07  0000     190 	cp	r7,#%0000
0182 EA11           191 	jr	gt,L20
0184 8E00  0010     192 	fcpz	f0
0188 E68A           193 	jr	z,L7
018A 8366           194 	sub	r6,r6
                    195 L18:
018C 8400           196 	orb	rh0,rh0
018E EE03           197 	jr	nz,L19
0190 DFE2           198 	calr	L25
0192 A960           199 	inc	r6,#1
0194 E8FB           200 	jr	L18
                    201 L19:
0196 0306  0013     202 	sub	r6,#%0013
019A 8367           203 	sub	r7,r6
019C 2F87           204 	ld	@rr8,r7
019E A167           205 	ld	r7,r6
01A0 8D72           206 	neg	r7
01A2 8366           207 	sub	r6,r6
01A4 E803           208 	jr	L21
                    209 L20:
01A6 A176           210 	ld	r6,r7
01A8 0306  0013     211 	sub	r6,#%0013
                    212 L21:
01AC 0400  3030     213 	orb	rh0,#%30
                    214 L22:
01B0 A960           215 	inc	r6,#1
01B2 E202           216 	jr	le,L23
01B4 2EA0           217 	ldb	@rr10,rh0
01B6 A9B0           218 	inc	r11,#1
                    219 L23:
01B8 DFF6           220 	calr	L25
01BA 8B76           221 	cp	r6,r7
01BC E1F9           222 	jr	lt,L22
01BE 0CA8           223 	clrb	@rr10
                    224 L24:
01C0 7602  8100'    225 	lda	rr2,D0000
01C4 0000' 
01C6 1CE1  0805     226 	ldm	r8,@rr14,#6
01CA A9FB           227 	inc	r15,#12
01CC 9E08           228 	ret
                    229 L25:
01CE BE80           230 	rldb	rh0,rl0
01D0 BE18           231 	rldb	rl0,rh1
01D2 BE91           232 	rldb	rh1,rl1
01D4 BE29           233 	rldb	rl1,rh2
01D6 BEA2           234 	rldb	rh2,rl2
01D8 BE3A           235 	rldb	rl2,rh3
01DA BEB3           236 	rldb	rh3,rl3
01DC BE4B           237 	rldb	rl3,rh4
01DE BEC4           238 	rldb	rh4,rl4
01E0 9E08           239 	ret
01E2                240     end __cvt
                    241 
                    242 end ecvt

   0 errors
Assembly complete
