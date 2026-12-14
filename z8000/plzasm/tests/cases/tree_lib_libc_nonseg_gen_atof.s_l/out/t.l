

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] atof.s	2.1  09/12/83 11:19:34 - 87wega3.2 !
                      2 
                      3 atof module
                      4 
                      5   external
                      6     __pow10	procedure
                      7 
                      8   internal
                      9     str1:
0000 008C'           10 	WORD := T8c
0002 0054'           11 	WORD := T54
0004 0088'           12 	WORD := T88
0006 0094'           13 	WORD := T94
0008 0098'           14 	WORD := T98
000A 009A'           15 	WORD := T9a
000C 009E'           16 	WORD := T9e
000E 00AC'           17 	WORD := Tac
0010 00B6'           18 	WORD := Tb6
0012 00BA'           19 	WORD := Tba
0014 00BE'           20 	WORD := Tbe
0016 00C4'           21 	WORD := Tc4
0018 00CE'           22 	WORD := Tce
001A 00D0'           23 	WORD := Td0
001C 00D4'           24 	WORD := Td4
001E 0114'           25 	WORD := T114
0020 004E            26 	WORD := %004e
0022 4965            27 	WORD := %4965
0024 452E            28 	WORD := %452e
0026 2B2D            29 	WORD := %2b2d
0028 3938            30 	WORD := %3938
002A 3736            31 	WORD := %3736
002C 3534            32 	WORD := %3534
002E 3332            33 	WORD := %3332
0030 31              34 	BYTE := %31
                     35     str2:
0031 30              36 	BYTE := %30
0032 0002            37 	WORD := %0002
0034 0400            38 	WORD := %0400
0036 0006            39 	WORD := %0006
0038 0A08            40 	WORD := %0a08
003A 0E0E            41 	WORD := %0e0e
003C 0E0E            42 	WORD := %0e0e
003E 0E0E            43 	WORD := %0e0e
0040 0E0E            44 	WORD := %0e0e
0042 0E0C            45 	WORD := %0e0c
0044 0002            46 	WORD := %0002
0046 0400            47 	WORD := %0400
0048 0006            48 	WORD := %0006
004A 0000            49 	WORD := %0000
004C 0E0E            50 	WORD := %0e0e
004E 0E0E            51 	WORD := %0e0e
0050 0E0E            52 	WORD := %0e0e
0052 0E0E            53 	WORD := %0e0e
0054 0E0C            54 	WORD := %0e0c
0056 1E1E            55 	WORD := %1e1e
0058 1E12            56 	WORD := %1e12
005A 1210            57 	WORD := %1210
005C 1E1E            58 	WORD := %1e1e
005E 0E0E            59 	WORD := %0e0e
0060 0E0E            60 	WORD := %0e0e
0062 0E0E            61 	WORD := %0e0e
0064 0E0E            62 	WORD := %0e0e
0066 0E0E            63 	WORD := %0e0e
0068 1E1E            64 	WORD := %1e1e
006A 1E1E            65 	WORD := %1e1e
006C 1E1E            66 	WORD := %1e1e
006E 1E1E            67 	WORD := %1e1e
0070 1616            68 	WORD := %1616
0072 1616            69 	WORD := %1616
0074 1616            70 	WORD := %1616
0076 1616            71 	WORD := %1616
0078 1614            72 	WORD := %1614
007A 1E1E            73 	WORD := %1e1e
007C 1E12            74 	WORD := %1e12
007E 121E            75 	WORD := %121e
0080 1E1E            76 	WORD := %1e1e
0082 1616            77 	WORD := %1616
0084 1616            78 	WORD := %1616
0086 1616            79 	WORD := %1616
0088 1616            80 	WORD := %1616
008A 1616            81 	WORD := %1616
008C 1E1E            82 	WORD := %1e1e
008E 1E1E            83 	WORD := %1e1e
0090 1E1E            84 	WORD := %1e1e
0092 1A18            85 	WORD := %1a18
0094 1C1C            86 	WORD := %1c1c
0096 1C1C            87 	WORD := %1c1c
0098 1C1C            88 	WORD := %1c1c
009A 1C1C            89 	WORD := %1c1c
009C 1C1C            90 	WORD := %1c1c
009E 1E1E            91 	WORD := %1e1e
00A0 1E1E            92 	WORD := %1e1e
00A2 1E1E            93 	WORD := %1e1e
00A4 1E1E            94 	WORD := %1e1e
00A6 1C1C            95 	WORD := %1c1c
00A8 1C1C            96 	WORD := %1c1c
00AA 1C1C            97 	WORD := %1c1c
00AC 1C1C            98 	WORD := %1c1c
00AE 1C1C            99 	WORD := %1c1c
                    100     str3:
00B0 414E           101 	WORD := %414e
00B2 2800           102 	WORD := %2800
                    103   global
                    104     _atof LABEL
                    105     
0000                106     _atofs procedure
                    107       entry
0000 DFF9           108 	calr	__atof
0002 8F00  8601     109 	flds	r6,f0
0006 9E08           110 	ret
0008                111     end _atofs
                    112 
0008                113     _atofd procedure
                    114       entry
                    115 _atof:
0008 DFFD           116 	calr	__atof
000A 8F00  8403     117 	fldd	r4,f0
000E 9E08           118 	ret
0010                119     end _atofd
                    120 
0010                121     __atof procedure
                    122       entry
0010 ABFB           123 	dec	r15,#12
0012 1CF9  0805     124 	ldm	@r15,r8,#6
0016 946C           125 	ldl	rr12,rr6
0018 9200           126 	subl	rr0,rr0
001A 9402           127 	ldl	rr2,rr0
001C 9424           128 	ldl	rr4,rr2
001E 9446           129 	ldl	rr6,rr4
0020 9468           130 	ldl	rr8,rr6
0022 C213           131 	ldb	rh2,#%13
0024 ABD0           132 	dec	r13
                    133 L1:
0026 A9D0           134 	inc	r13
0028 20D8           135 	ldb	rl0,@r13
002A 0A08  2020     136 	cpb	rl0,#%20
002E E6FB           137 	jr	z,L1
0030 0A08  0909     138 	cpb	rl0,#%09
0034 E6F8           139 	jr	z,L1
0036 2101  0013     140 	ld	r1,#%0013
                    141 L6:
003A 20D8           142 	ldb	rl0,@r13
003C A9D0           143 	inc	r13
003E 760B  0031'    144 	lda	r11,str2			!%026d!
0042 2108  0012     145 	ld	r8,#%0012
0046 BABC  0886     146 	cpdrb	rl0,@r11,r8,z
004A 70B9  0100     147 	ldb	rl1,r11(r1)
004E 611B  0000'    148 	ld	r11,str1(r1)			!%023c!
0052 1EB8           149 	jp	@r11
                    150 T54:
0054 BD83           151 	ldk	r8,#3
0056 760B  00B0'    152 	lda	r11,str3			!%02ec!
005A BAB6  08DE     153 	cpsirb	@r13,@r11,r8,nz
005E E611           154 	jr	z,L3
                    155 L4:
0060 20D8           156 	ldb	rl0,@r13
0062 A9D0           157 	inc	r13
0064 8488           158 	orb	rl0,rl0
0066 E60D           159 	jr	z,L3
0068 0A08  2929     160 	cpb	rl0,#%29
006C E60A           161 	jr	z,L3
006E BEE6           162 	rldb	rh6,rl6
0070 BE7E           163 	rldb	rl6,rh7
0072 BEF7           164 	rldb	rh7,rl7
0074 A686           165 	bitb	rl0,#6
0076 E601           166 	jr	z,L2
0078 A888           167 	incb	rl0,#9
                    168 L2:
007A 0608  0F0F     169 	andb	rl0,#%0f
007E 848F           170 	orb	rl7,rl0
0080 E8EF           171 	jr	L4
                    172 L3:
0082 9C68           173 	testl	rr6
0084 EE01           174 	jr	nz,L5
0086 A566           175 	set	r6,#6
                    176 L5:
                    177 T88:
0088 0506  7F80     178 	or	r6,#%7f80
                    179 T8c:
008C 8536           180 	or	r6,r3
008E 8F08  8601     181 	flds	f0,r6
0092 E86A           182 	jr	L10
                    183 T94:
0094 C949           184 	ldb	rl1,#%49
0096 E8D1           185 	jr	L6
                    186 T98:
0098 A437           187 	setb	rh3,#7
                    188 T9a:
009A C925           189 	ldb	rl1,#%25
009C E8CE           190 	jr	L6
                    191 T9e:
009E C925           192 	ldb	rl1,#%25
                    193 L7:
00A0 20D8           194 	ldb	rl0,@r13
00A2 0A08  3030     195 	cpb	rl0,#%30
00A6 EEC9           196 	jr	nz,L6
00A8 A9D0           197 	inc	r13
00AA E8FA           198 	jr	L7
                    199 Tac:
00AC C937           200 	ldb	rl1,#%37
00AE AA20           201 	decb	rh2
00B0 E918           202 	jr	ge,L8
00B2 A8A0           203 	incb	rl2
00B4 E8C2           204 	jr	L6
                    205 Tb6:
00B6 C95B           206 	ldb	rl1,#%5b
00B8 E8C0           207 	jr	L6
                    208 Tba:
00BA C96D           209 	ldb	rl1,#%6d
00BC E8BE           210 	jr	L6
                    211 Tbe:
00BE AAA0           212 	decb	rl2
00C0 C949           213 	ldb	rl1,#%49
00C2 E8BB           214 	jr	L6
                    215 Tc4:
00C4 C95B           216 	ldb	rl1,#%5b
00C6 AA20           217 	decb	rh2
00C8 E1B8           218 	jr	lt,L6
00CA AAA0           219 	decb	rl2
00CC E80A           220 	jr	L8
                    221 Tce:
00CE A436           222 	setb	rh3,#6
                    223 Td0:
00D0 C97F           224 	ldb	rl1,#%7f
00D2 E8B3           225 	jr	L6
                    226 Td4:
00D4 1908  000A     227 	mult	rr8,#%000a
00D8 0700  000F     228 	and	r0,#%000f
00DC 8109           229 	add	r9,r0
00DE C97F           230 	ldb	rl1,#%7f
00E0 E8AC           231 	jr	L6
                    232 L8:
00E2 DFFC           233 	calr	L9
00E4 0608  0F0F     234 	andb	rl0,#%0f
00E8 848F           235 	orb	rl7,rl0
00EA E8A7           236 	jr	L6
                    237 L9:
00EC BEB3           238 	rldb	rh3,rl3
00EE BE4B           239 	rldb	rl3,rh4
00F0 BEC4           240 	rldb	rh4,rl4
00F2 BE5C           241 	rldb	rl4,rh5
00F4 BED5           242 	rldb	rh5,rl5
00F6 BE6D           243 	rldb	rl5,rh6
00F8 BEE6           244 	rldb	rh6,rl6
00FA BE7E           245 	rldb	rl6,rh7
00FC BEF7           246 	rldb	rh7,rl7
00FE 9E08           247 	ret
                    248 L14:
0100 BCF7           249 	rrdb	rh7,rl7
0102 BC7E           250 	rrdb	rl6,rh7
0104 BCE6           251 	rrdb	rh6,rl6
0106 BC6D           252 	rrdb	rl5,rh6
0108 BCD5           253 	rrdb	rh5,rl5
010A BC5C           254 	rrdb	rl4,rh5
010C BCC4           255 	rrdb	rh4,rl4
010E BC4B           256 	rrdb	rl3,rh4
0110 BCB3           257 	rrdb	rh3,rl3
0112 9E08           258 	ret
                    259 T114:
0114 A636           260 	bitb	rh3,#6
0116 A236           261 	resb	rh3,#6
0118 E601           262 	jr	z,L11
011A 8D92           263 	neg	r9
                    264 L11:
011C B120           265 	extsb	r2
011E 8129           266 	add	r9,r2
0120 E60E           267 	jr	z,L12
0122 E507           268 	jr	mi,L13
                    269 L17:
0124 C80F           270 	ldb	rl0,#%0f
0126 8638           271 	andb	rl0,rh3
0128 EE0A           272 	jr	nz,L12
012A D020           273 	calr	L9
012C AB90           274 	dec	r9
012E EEFA           275 	jr	nz,L17
0130 E806           276 	jr	L12
                    277 L13:
0132 C80F           278 	ldb	rl0,#%0f
0134 86F8           279 	andb	rl0,rl7
0136 EE03           280 	jr	nz,L12
0138 D01D           281 	calr	L14
013A A990           282 	inc	r9
013C EEFA           283 	jr	nz,L13
                    284 L12:
013E ABF9           285 	dec	r15,#10
0140 1CF9  0304     286 	ldm	@r15,r3,#5
0144 A197           287 	ld	r7,r9
0146 A77F           288 	bit	r7,#15
0148 E601           289 	jr	z,L15
014A 8D72           290 	neg	r7
                    291 L15:
014C 5F00  0000*    292 	call	__pow10
0150 0FF4  8114     293 	fldbcd	f1,@r15
0154 A9F9           294 	inc	r15,#10
0156 A79F           295 	bit	r9,#15
0158 E605           296 	jr	z,L16
015A 8E14  40A0     297 	fdiv	f1,f0
015E 8E04  8100     298 	fld	f0,f1
0162 E802           299 	jr	L10
                    300 L16:
0164 8E04  41B0     301 	fmul	f0,f1
                    302 L10:
0168 1CF1  0805     303 	ldm	r8,@r15,#6
016C A9FB           304 	inc	r15,#12
016E 9E08           305 	ret
0170                306     end __atof
                    307 end atof

   0 errors
Assembly complete
