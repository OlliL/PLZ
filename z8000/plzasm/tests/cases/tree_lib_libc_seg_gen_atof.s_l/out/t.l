

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] atof.s	2.1  09/12/83 11:19:34 - 87wega3.2 !
                      2 
                      3 atof module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     __pow10	procedure
                      9 
                     10   internal
                     11     str1:
0000 8000' 008A'     12 	LONG := T8c
0004 8000' 0050'     13 	LONG := T54
0008 8000' 0086'     14 	LONG := T88
000C 8000' 008E'     15 	LONG := T94
0010 8000' 0092'     16 	LONG := T98
0014 8000' 0094'     17 	LONG := T9a
0018 8000' 0098'     18 	LONG := T9e
001C 8000' 00A6'     19 	LONG := Tac
0020 8000' 00B0'     20 	LONG := Tb6
0024 8000' 00B4'     21 	LONG := Tba
0028 8000' 00B8'     22 	LONG := Tbe
002C 8000' 00BE'     23 	LONG := Tc4
0030 8000' 00C8'     24 	LONG := Tce
0034 8000' 00CA'     25 	LONG := Td0
0038 8000' 00CE'     26 	LONG := Td4
003C 8000' 010E'     27 	LONG := T114
0040 004E            28 	WORD := %004e
0042 4965            29 	WORD := %4965
0044 452E            30 	WORD := %452e
0046 2B2D            31 	WORD := %2b2d
0048 3938            32 	WORD := %3938
004A 3736            33 	WORD := %3736
004C 3534            34 	WORD := %3534
004E 3332            35 	WORD := %3332
0050 31              36 	BYTE := %31
                     37     str2:
0051 30              38 	BYTE := %30
0052 0004            39 	WORD := %0004
0054 0800            40 	WORD := %0800
0056 000C            41 	WORD := %000c
0058 1410            42 	WORD := %1410
005A 1C1C            43 	WORD := %1c1c
005C 1C1C            44 	WORD := %1c1c
005E 1C1C            45 	WORD := %1c1c
0060 1C1C            46 	WORD := %1c1c
0062 1C18            47 	WORD := %1c18
0064 0004            48 	WORD := %0004
0066 0800            49 	WORD := %0800
0068 000C            50 	WORD := %000c
006A 0000            51 	WORD := %0000
006C 1C1C            52 	WORD := %1c1c
006E 1C1C            53 	WORD := %1c1c
0070 1C1C            54 	WORD := %1c1c
0072 1C1C            55 	WORD := %1c1c
0074 1C18            56 	WORD := %1c18
0076 3C3C            57 	WORD := %3c3c
0078 3C24            58 	WORD := %3c24
007A 2420            59 	WORD := %2420
007C 3C3C            60 	WORD := %3c3c
007E 1C1C            61 	WORD := %1c1c
0080 1C1C            62 	WORD := %1c1c
0082 1C1C            63 	WORD := %1c1c
0084 1C1C            64 	WORD := %1c1c
0086 1C1C            65 	WORD := %1c1c
0088 3C3C            66 	WORD := %3c3c
008A 3C3C            67 	WORD := %3c3c
008C 3C3C            68 	WORD := %3c3c
008E 3C3C            69 	WORD := %3c3c
0090 2C2C            70 	WORD := %2c2c
0092 2C2C            71 	WORD := %2c2c
0094 2C2C            72 	WORD := %2c2c
0096 2C2C            73 	WORD := %2c2c
0098 2C28            74 	WORD := %2c28
009A 3C3C            75 	WORD := %3c3c
009C 3C24            76 	WORD := %3c24
009E 243C            77 	WORD := %243c
00A0 3C3C            78 	WORD := %3c3c
00A2 2C2C            79 	WORD := %2c2c
00A4 2C2C            80 	WORD := %2c2c
00A6 2C2C            81 	WORD := %2c2c
00A8 2C2C            82 	WORD := %2c2c
00AA 2C2C            83 	WORD := %2c2c
00AC 3C3C            84 	WORD := %3c3c
00AE 3C3C            85 	WORD := %3c3c
00B0 3C3C            86 	WORD := %3c3c
00B2 3430            87 	WORD := %3430
00B4 3838            88 	WORD := %3838
00B6 3838            89 	WORD := %3838
00B8 3838            90 	WORD := %3838
00BA 3838            91 	WORD := %3838
00BC 3838            92 	WORD := %3838
00BE 3C3C            93 	WORD := %3c3c
00C0 3C3C            94 	WORD := %3c3c
00C2 3C3C            95 	WORD := %3c3c
00C4 3C3C            96 	WORD := %3c3c
00C6 3838            97 	WORD := %3838
00C8 3838            98 	WORD := %3838
00CA 3838            99 	WORD := %3838
00CC 3838           100 	WORD := %3838
00CE 3838           101 	WORD := %3838
                    102     str3:
00D0 414E           103 	WORD := %414e
00D2 2800           104 	WORD := %2800
                    105   global
                    106     _atof LABEL
                    107     
0000                108     _atofs procedure
                    109       entry
0000 DFFD           110 	calr	__atof
                    111 	flds	r6,f0
             **** ERROR   91
0002 9E08           112 	ret
0004                113     end _atofs
                    114 
0004                115     _atofd procedure
                    116       entry
                    117 _atof:
0004 DFFF           118 	calr	__atof
                    119 	fldd	r4,f0
             **** ERROR   91
0006 9E08           120 	ret
0008                121     end _atofd
                    122 
0008                123     __atof procedure
                    124       entry
0008 ABFB           125 	dec	r15,#12
000A 1CE9  0805     126 	ldm	@rr14,r8,#6
000E 946C           127 	ldl	rr12,rr6
0010 9200           128 	subl	rr0,rr0
0012 9402           129 	ldl	rr2,rr0
0014 9424           130 	ldl	rr4,rr2
0016 9446           131 	ldl	rr6,rr4
0018 9468           132 	ldl	rr8,rr6
001A C213           133 	ldb	rh2,#%13
001C ABD0           134 	dec	r13,#1
                    135 L1:
001E A9D0           136 	inc	r13,#1
0020 20C8           137 	ldb	rl0,@rr12
0022 0A08  2020     138 	cpb	rl0,#%20
0026 E6FB           139 	jr	z,L1
0028 0A08  0909     140 	cpb	rl0,#%09
002C E6F8           141 	jr	z,L1
002E 2101  0013     142 	ld	r1,#%0013
                    143 L6:
0032 20C8           144 	ldb	rl0,@rr12
0034 A9D0           145 	inc	r13,#1
0036 760A  8100'    146 	lda	rr10,str2
003A 0051' 
003C 2108  0012     147 	ld	r8,#%0012
0040 BAAC  0886     148 	cpdrb	rl0,@rr10,r8,z
0044 70A9  0100     149 	ldb	rl1,rr10(r1)
0048 541A  8100'    150 	ldl	rr10,str1(r1)
004C 0000' 
004E 1EA8           151 	jp	@rr10
                    152 T54:
0050 BD83           153 	ldk	r8,#3
0052 760A  8100'    154 	lda	rr10,str3
0056 00D0' 
0058 BAA6  08CE     155 	cpsirb	@rr12,@rr10,r8,nz
005C E611           156 	jr	z,L3
                    157 L4:
005E 20C8           158 	ldb	rl0,@rr12
0060 A9D0           159 	inc	r13,#1
0062 8488           160 	orb	rl0,rl0
0064 E60D           161 	jr	z,L3
0066 0A08  2929     162 	cpb	rl0,#%29
006A E60A           163 	jr	z,L3
006C BEE6           164 	rldb	rh6,rl6
006E BE7E           165 	rldb	rl6,rh7
0070 BEF7           166 	rldb	rh7,rl7
0072 A686           167 	bitb	rl0,#6
0074 E601           168 	jr	z,L2
0076 A888           169 	incb	rl0,#9
                    170 L2:
0078 0608  0F0F     171 	andb	rl0,#%0f
007C 848F           172 	orb	rl7,rl0
007E E8EF           173 	jr	L4
                    174 L3:
0080 9C68           175 	testl	rr6
0082 EE01           176 	jr	nz,L5
0084 A566           177 	set	r6,#6
                    178 L5:
                    179 T88:
0086 0506  7F80     180 	or	r6,#%7f80
                    181 T8c:
008A 8536           182 	or	r6,r3
                    183 	flds	f0,r6
             **** ERROR   91
008C E863           184 	jr	L10
                    185 T94:
008E C949           186 	ldb	rl1,#%49
0090 E8D0           187 	jr	L6
                    188 T98:
0092 A437           189 	setb	rh3,#7
                    190 T9a:
0094 C925           191 	ldb	rl1,#%25
0096 E8CD           192 	jr	L6
                    193 T9e:
0098 C925           194 	ldb	rl1,#%25
                    195 L7:
009A 20C8           196 	ldb	rl0,@rr12
009C 0A08  3030     197 	cpb	rl0,#%30
00A0 EEC8           198 	jr	nz,L6
00A2 A9D0           199 	inc	r13,#1
00A4 E8FA           200 	jr	L7
                    201 Tac:
00A6 C937           202 	ldb	rl1,#%37
00A8 AA20           203 	decb	rh2,#1
00AA E918           204 	jr	ge,L8
00AC A8A0           205 	incb	rl2,#1
00AE E8C1           206 	jr	L6
                    207 Tb6:
00B0 C95B           208 	ldb	rl1,#%5b
00B2 E8BF           209 	jr	L6
                    210 Tba:
00B4 C96D           211 	ldb	rl1,#%6d
00B6 E8BD           212 	jr	L6
                    213 Tbe:
00B8 AAA0           214 	decb	rl2,#1
00BA C949           215 	ldb	rl1,#%49
00BC E8BA           216 	jr	L6
                    217 Tc4:
00BE C95B           218 	ldb	rl1,#%5b
00C0 AA20           219 	decb	rh2,#1
00C2 E1B7           220 	jr	lt,L6
00C4 AAA0           221 	decb	rl2,#1
00C6 E80A           222 	jr	L8
                    223 Tce:
00C8 A436           224 	setb	rh3,#6
                    225 Td0:
00CA C97F           226 	ldb	rl1,#%7f
00CC E8B2           227 	jr	L6
                    228 Td4:
00CE 1908  000A     229 	mult	rr8,#%000a
00D2 0700  000F     230 	and	r0,#%000f
00D6 8109           231 	add	r9,r0
00D8 C97F           232 	ldb	rl1,#%7f
00DA E8AB           233 	jr	L6
                    234 L8:
00DC DFFC           235 	calr	L9
00DE 0608  0F0F     236 	andb	rl0,#%0f
00E2 848F           237 	orb	rl7,rl0
00E4 E8A6           238 	jr	L6
                    239 L9:
00E6 BEB3           240 	rldb	rh3,rl3
00E8 BE4B           241 	rldb	rl3,rh4
00EA BEC4           242 	rldb	rh4,rl4
00EC BE5C           243 	rldb	rl4,rh5
00EE BED5           244 	rldb	rh5,rl5
00F0 BE6D           245 	rldb	rl5,rh6
00F2 BEE6           246 	rldb	rh6,rl6
00F4 BE7E           247 	rldb	rl6,rh7
00F6 BEF7           248 	rldb	rh7,rl7
00F8 9E08           249 	ret
                    250 L14:
00FA BCF7           251 	rrdb	rh7,rl7
00FC BC7E           252 	rrdb	rl6,rh7
00FE BCE6           253 	rrdb	rh6,rl6
0100 BC6D           254 	rrdb	rl5,rh6
0102 BCD5           255 	rrdb	rh5,rl5
0104 BC5C           256 	rrdb	rl4,rh5
0106 BCC4           257 	rrdb	rh4,rl4
0108 BC4B           258 	rrdb	rl3,rh4
010A BCB3           259 	rrdb	rh3,rl3
010C 9E08           260 	ret
                    261 T114:
010E A636           262 	bitb	rh3,#6
0110 A236           263 	resb	rh3,#6
0112 E601           264 	jr	z,L11
0114 8D92           265 	neg	r9
                    266 L11:
0116 B120           267 	extsb	r2
0118 8129           268 	add	r9,r2
011A E60E           269 	jr	z,L12
011C E507           270 	jr	mi,L13
                    271 L17:
011E C80F           272 	ldb	rl0,#%0f
0120 8638           273 	andb	rl0,rh3
0122 EE0A           274 	jr	nz,L12
0124 D020           275 	calr	L9
0126 AB90           276 	dec	r9,#1
0128 EEFA           277 	jr	nz,L17
012A E806           278 	jr	L12
                    279 L13:
012C C80F           280 	ldb	rl0,#%0f
012E 86F8           281 	andb	rl0,rl7
0130 EE03           282 	jr	nz,L12
0132 D01D           283 	calr	L14
0134 A990           284 	inc	r9,#1
0136 EEFA           285 	jr	nz,L13
                    286 L12:
0138 ABF9           287 	dec	r15,#10
013A 1CE9  0304     288 	ldm	@rr14,r3,#5
013E A197           289 	ld	r7,r9
0140 A77F           290 	bit	r7,#15
0142 E601           291 	jr	z,L15
0144 8D72           292 	neg	r7
                    293 L15:
0146 5F00  0000     294 	call	__pow10
014A 0000* 
                    295 	fldbcd	f1,@rr14
             **** ERROR   91
014C A9F9           296 	inc	r15,#10
014E A79F           297 	bit	r9,#15
0150 E601           298 	jr	z,L16
                    299 	fdiv	f1,f0
             **** ERROR   91
                    300 	fld	f0,f1
             **** ERROR   91
0152 E800           301 	jr	L10
                    302 L16:
                    303 	fmul	f0,f1
             **** ERROR   91
                    304 L10:
0154 1CE1  0805     305 	ldm	r8,@rr14,#6
0158 A9FB           306 	inc	r15,#12
015A 9E08           307 	ret
015C                308     end __atof
                    309 end atof

   7 errors
Assembly complete
