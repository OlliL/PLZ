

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
0000 8000' 0092'     12 	LONG := T8c
0004 8000' 0058'     13 	LONG := T54
0008 8000' 008E'     14 	LONG := T88
000C 8000' 009A'     15 	LONG := T94
0010 8000' 009E'     16 	LONG := T98
0014 8000' 00A0'     17 	LONG := T9a
0018 8000' 00A4'     18 	LONG := T9e
001C 8000' 00B2'     19 	LONG := Tac
0020 8000' 00BC'     20 	LONG := Tb6
0024 8000' 00C0'     21 	LONG := Tba
0028 8000' 00C4'     22 	LONG := Tbe
002C 8000' 00CA'     23 	LONG := Tc4
0030 8000' 00D4'     24 	LONG := Tce
0034 8000' 00D6'     25 	LONG := Td0
0038 8000' 00DA'     26 	LONG := Td4
003C 8000' 011A'     27 	LONG := T114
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
0000 DFF9           110 	calr	__atof
0002 8F00  8601     111 	flds	r6,f0
0006 9E08           112 	ret
0008                113     end _atofs
                    114 
0008                115     _atofd procedure
                    116       entry
                    117 _atof:
0008 DFFD           118 	calr	__atof
000A 8F00  8403     119 	fldd	r4,f0
000E 9E08           120 	ret
0010                121     end _atofd
                    122 
0010                123     __atof procedure
                    124       entry
0010 ABFB           125 	dec	r15,#12
0012 1CE9  0805     126 	ldm	@rr14,r8,#6
0016 946C           127 	ldl	rr12,rr6
0018 9200           128 	subl	rr0,rr0
001A 9402           129 	ldl	rr2,rr0
001C 9424           130 	ldl	rr4,rr2
001E 9446           131 	ldl	rr6,rr4
0020 9468           132 	ldl	rr8,rr6
0022 C213           133 	ldb	rh2,#%13
0024 ABD0           134 	dec	r13,#1
                    135 L1:
0026 A9D0           136 	inc	r13,#1
0028 20C8           137 	ldb	rl0,@rr12
002A 0A08  2020     138 	cpb	rl0,#%20
002E E6FB           139 	jr	z,L1
0030 0A08  0909     140 	cpb	rl0,#%09
0034 E6F8           141 	jr	z,L1
0036 2101  0013     142 	ld	r1,#%0013
                    143 L6:
003A 20C8           144 	ldb	rl0,@rr12
003C A9D0           145 	inc	r13,#1
003E 760A  8100'    146 	lda	rr10,str2
0042 0051' 
0044 2108  0012     147 	ld	r8,#%0012
0048 BAAC  0886     148 	cpdrb	rl0,@rr10,r8,z
004C 70A9  0100     149 	ldb	rl1,rr10(r1)
0050 541A  8100'    150 	ldl	rr10,str1(r1)
0054 0000' 
0056 1EA8           151 	jp	@rr10
                    152 T54:
0058 BD83           153 	ldk	r8,#3
005A 760A  8100'    154 	lda	rr10,str3
005E 00D0' 
0060 BAA6  08CE     155 	cpsirb	@rr12,@rr10,r8,nz
0064 E611           156 	jr	z,L3
                    157 L4:
0066 20C8           158 	ldb	rl0,@rr12
0068 A9D0           159 	inc	r13,#1
006A 8488           160 	orb	rl0,rl0
006C E60D           161 	jr	z,L3
006E 0A08  2929     162 	cpb	rl0,#%29
0072 E60A           163 	jr	z,L3
0074 BEE6           164 	rldb	rh6,rl6
0076 BE7E           165 	rldb	rl6,rh7
0078 BEF7           166 	rldb	rh7,rl7
007A A686           167 	bitb	rl0,#6
007C E601           168 	jr	z,L2
007E A888           169 	incb	rl0,#9
                    170 L2:
0080 0608  0F0F     171 	andb	rl0,#%0f
0084 848F           172 	orb	rl7,rl0
0086 E8EF           173 	jr	L4
                    174 L3:
0088 9C68           175 	testl	rr6
008A EE01           176 	jr	nz,L5
008C A566           177 	set	r6,#6
                    178 L5:
                    179 T88:
008E 0506  7F80     180 	or	r6,#%7f80
                    181 T8c:
0092 8536           182 	or	r6,r3
0094 8F08  8601     183 	flds	f0,r6
0098 E86B           184 	jr	L10
                    185 T94:
009A C949           186 	ldb	rl1,#%49
009C E8CE           187 	jr	L6
                    188 T98:
009E A437           189 	setb	rh3,#7
                    190 T9a:
00A0 C925           191 	ldb	rl1,#%25
00A2 E8CB           192 	jr	L6
                    193 T9e:
00A4 C925           194 	ldb	rl1,#%25
                    195 L7:
00A6 20C8           196 	ldb	rl0,@rr12
00A8 0A08  3030     197 	cpb	rl0,#%30
00AC EEC6           198 	jr	nz,L6
00AE A9D0           199 	inc	r13,#1
00B0 E8FA           200 	jr	L7
                    201 Tac:
00B2 C937           202 	ldb	rl1,#%37
00B4 AA20           203 	decb	rh2,#1
00B6 E918           204 	jr	ge,L8
00B8 A8A0           205 	incb	rl2,#1
00BA E8BF           206 	jr	L6
                    207 Tb6:
00BC C95B           208 	ldb	rl1,#%5b
00BE E8BD           209 	jr	L6
                    210 Tba:
00C0 C96D           211 	ldb	rl1,#%6d
00C2 E8BB           212 	jr	L6
                    213 Tbe:
00C4 AAA0           214 	decb	rl2,#1
00C6 C949           215 	ldb	rl1,#%49
00C8 E8B8           216 	jr	L6
                    217 Tc4:
00CA C95B           218 	ldb	rl1,#%5b
00CC AA20           219 	decb	rh2,#1
00CE E1B5           220 	jr	lt,L6
00D0 AAA0           221 	decb	rl2,#1
00D2 E80A           222 	jr	L8
                    223 Tce:
00D4 A436           224 	setb	rh3,#6
                    225 Td0:
00D6 C97F           226 	ldb	rl1,#%7f
00D8 E8B0           227 	jr	L6
                    228 Td4:
00DA 1908  000A     229 	mult	rr8,#%000a
00DE 0700  000F     230 	and	r0,#%000f
00E2 8109           231 	add	r9,r0
00E4 C97F           232 	ldb	rl1,#%7f
00E6 E8A9           233 	jr	L6
                    234 L8:
00E8 DFFC           235 	calr	L9
00EA 0608  0F0F     236 	andb	rl0,#%0f
00EE 848F           237 	orb	rl7,rl0
00F0 E8A4           238 	jr	L6
                    239 L9:
00F2 BEB3           240 	rldb	rh3,rl3
00F4 BE4B           241 	rldb	rl3,rh4
00F6 BEC4           242 	rldb	rh4,rl4
00F8 BE5C           243 	rldb	rl4,rh5
00FA BED5           244 	rldb	rh5,rl5
00FC BE6D           245 	rldb	rl5,rh6
00FE BEE6           246 	rldb	rh6,rl6
0100 BE7E           247 	rldb	rl6,rh7
0102 BEF7           248 	rldb	rh7,rl7
0104 9E08           249 	ret
                    250 L14:
0106 BCF7           251 	rrdb	rh7,rl7
0108 BC7E           252 	rrdb	rl6,rh7
010A BCE6           253 	rrdb	rh6,rl6
010C BC6D           254 	rrdb	rl5,rh6
010E BCD5           255 	rrdb	rh5,rl5
0110 BC5C           256 	rrdb	rl4,rh5
0112 BCC4           257 	rrdb	rh4,rl4
0114 BC4B           258 	rrdb	rl3,rh4
0116 BCB3           259 	rrdb	rh3,rl3
0118 9E08           260 	ret
                    261 T114:
011A A636           262 	bitb	rh3,#6
011C A236           263 	resb	rh3,#6
011E E601           264 	jr	z,L11
0120 8D92           265 	neg	r9
                    266 L11:
0122 B120           267 	extsb	r2
0124 8129           268 	add	r9,r2
0126 E60E           269 	jr	z,L12
0128 E507           270 	jr	mi,L13
                    271 L17:
012A C80F           272 	ldb	rl0,#%0f
012C 8638           273 	andb	rl0,rh3
012E EE0A           274 	jr	nz,L12
0130 D020           275 	calr	L9
0132 AB90           276 	dec	r9,#1
0134 EEFA           277 	jr	nz,L17
0136 E806           278 	jr	L12
                    279 L13:
0138 C80F           280 	ldb	rl0,#%0f
013A 86F8           281 	andb	rl0,rl7
013C EE03           282 	jr	nz,L12
013E D01D           283 	calr	L14
0140 A990           284 	inc	r9,#1
0142 EEFA           285 	jr	nz,L13
                    286 L12:
0144 ABF9           287 	dec	r15,#10
0146 1CE9  0304     288 	ldm	@rr14,r3,#5
014A A197           289 	ld	r7,r9
014C A77F           290 	bit	r7,#15
014E E601           291 	jr	z,L15
0150 8D72           292 	neg	r7
                    293 L15:
0152 5F00  0000     294 	call	__pow10
0156 0000* 
0158 0FE4  8114     295 	fldbcd	f1,@rr14
015C A9F9           296 	inc	r15,#10
015E A79F           297 	bit	r9,#15
0160 E605           298 	jr	z,L16
0162 8E14  40A0     299 	fdiv	f1,f0
0166 8E04  8100     300 	fld	f0,f1
016A E802           301 	jr	L10
                    302 L16:
016C 8E04  41B0     303 	fmul	f0,f1
                    304 L10:
0170 1CE1  0805     305 	ldm	r8,@rr14,#6
0174 A9FB           306 	inc	r15,#12
0176 9E08           307 	ret
0178                308     end __atof
                    309 end atof

   0 errors
Assembly complete
