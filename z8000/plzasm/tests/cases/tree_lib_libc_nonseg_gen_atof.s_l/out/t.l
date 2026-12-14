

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
0000 0084'           10 	WORD := T8c
0002 004C'           11 	WORD := T54
0004 0080'           12 	WORD := T88
0006 0088'           13 	WORD := T94
0008 008C'           14 	WORD := T98
000A 008E'           15 	WORD := T9a
000C 0092'           16 	WORD := T9e
000E 00A0'           17 	WORD := Tac
0010 00AA'           18 	WORD := Tb6
0012 00AE'           19 	WORD := Tba
0014 00B2'           20 	WORD := Tbe
0016 00B8'           21 	WORD := Tc4
0018 00C2'           22 	WORD := Tce
001A 00C4'           23 	WORD := Td0
001C 00C8'           24 	WORD := Td4
001E 0108'           25 	WORD := T114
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
0000 DFFD           108 	calr	__atof
                    109 	flds	r6,f0
             **** ERROR   91
0002 9E08           110 	ret
0004                111     end _atofs
                    112 
0004                113     _atofd procedure
                    114       entry
                    115 _atof:
0004 DFFF           116 	calr	__atof
                    117 	fldd	r4,f0
             **** ERROR   91
0006 9E08           118 	ret
0008                119     end _atofd
                    120 
0008                121     __atof procedure
                    122       entry
0008 ABFB           123 	dec	r15,#12
000A 1CF9  0805     124 	ldm	@r15,r8,#6
000E 946C           125 	ldl	rr12,rr6
0010 9200           126 	subl	rr0,rr0
0012 9402           127 	ldl	rr2,rr0
0014 9424           128 	ldl	rr4,rr2
0016 9446           129 	ldl	rr6,rr4
0018 9468           130 	ldl	rr8,rr6
001A C213           131 	ldb	rh2,#%13
001C ABD0           132 	dec	r13
                    133 L1:
001E A9D0           134 	inc	r13
0020 20D8           135 	ldb	rl0,@r13
0022 0A08  2020     136 	cpb	rl0,#%20
0026 E6FB           137 	jr	z,L1
0028 0A08  0909     138 	cpb	rl0,#%09
002C E6F8           139 	jr	z,L1
002E 2101  0013     140 	ld	r1,#%0013
                    141 L6:
0032 20D8           142 	ldb	rl0,@r13
0034 A9D0           143 	inc	r13
0036 760B  0031'    144 	lda	r11,str2			!%026d!
003A 2108  0012     145 	ld	r8,#%0012
003E BABC  0886     146 	cpdrb	rl0,@r11,r8,z
0042 70B9  0100     147 	ldb	rl1,r11(r1)
0046 611B  0000'    148 	ld	r11,str1(r1)			!%023c!
004A 1EB8           149 	jp	@r11
                    150 T54:
004C BD83           151 	ldk	r8,#3
004E 760B  00B0'    152 	lda	r11,str3			!%02ec!
0052 BAB6  08DE     153 	cpsirb	@r13,@r11,r8,nz
0056 E611           154 	jr	z,L3
                    155 L4:
0058 20D8           156 	ldb	rl0,@r13
005A A9D0           157 	inc	r13
005C 8488           158 	orb	rl0,rl0
005E E60D           159 	jr	z,L3
0060 0A08  2929     160 	cpb	rl0,#%29
0064 E60A           161 	jr	z,L3
0066 BEE6           162 	rldb	rh6,rl6
0068 BE7E           163 	rldb	rl6,rh7
006A BEF7           164 	rldb	rh7,rl7
006C A686           165 	bitb	rl0,#6
006E E601           166 	jr	z,L2
0070 A888           167 	incb	rl0,#9
                    168 L2:
0072 0608  0F0F     169 	andb	rl0,#%0f
0076 848F           170 	orb	rl7,rl0
0078 E8EF           171 	jr	L4
                    172 L3:
007A 9C68           173 	testl	rr6
007C EE01           174 	jr	nz,L5
007E A566           175 	set	r6,#6
                    176 L5:
                    177 T88:
0080 0506  7F80     178 	or	r6,#%7f80
                    179 T8c:
0084 8536           180 	or	r6,r3
                    181 	flds	f0,r6
             **** ERROR   91
0086 E862           182 	jr	L10
                    183 T94:
0088 C949           184 	ldb	rl1,#%49
008A E8D3           185 	jr	L6
                    186 T98:
008C A437           187 	setb	rh3,#7
                    188 T9a:
008E C925           189 	ldb	rl1,#%25
0090 E8D0           190 	jr	L6
                    191 T9e:
0092 C925           192 	ldb	rl1,#%25
                    193 L7:
0094 20D8           194 	ldb	rl0,@r13
0096 0A08  3030     195 	cpb	rl0,#%30
009A EECB           196 	jr	nz,L6
009C A9D0           197 	inc	r13
009E E8FA           198 	jr	L7
                    199 Tac:
00A0 C937           200 	ldb	rl1,#%37
00A2 AA20           201 	decb	rh2
00A4 E918           202 	jr	ge,L8
00A6 A8A0           203 	incb	rl2
00A8 E8C4           204 	jr	L6
                    205 Tb6:
00AA C95B           206 	ldb	rl1,#%5b
00AC E8C2           207 	jr	L6
                    208 Tba:
00AE C96D           209 	ldb	rl1,#%6d
00B0 E8C0           210 	jr	L6
                    211 Tbe:
00B2 AAA0           212 	decb	rl2
00B4 C949           213 	ldb	rl1,#%49
00B6 E8BD           214 	jr	L6
                    215 Tc4:
00B8 C95B           216 	ldb	rl1,#%5b
00BA AA20           217 	decb	rh2
00BC E1BA           218 	jr	lt,L6
00BE AAA0           219 	decb	rl2
00C0 E80A           220 	jr	L8
                    221 Tce:
00C2 A436           222 	setb	rh3,#6
                    223 Td0:
00C4 C97F           224 	ldb	rl1,#%7f
00C6 E8B5           225 	jr	L6
                    226 Td4:
00C8 1908  000A     227 	mult	rr8,#%000a
00CC 0700  000F     228 	and	r0,#%000f
00D0 8109           229 	add	r9,r0
00D2 C97F           230 	ldb	rl1,#%7f
00D4 E8AE           231 	jr	L6
                    232 L8:
00D6 DFFC           233 	calr	L9
00D8 0608  0F0F     234 	andb	rl0,#%0f
00DC 848F           235 	orb	rl7,rl0
00DE E8A9           236 	jr	L6
                    237 L9:
00E0 BEB3           238 	rldb	rh3,rl3
00E2 BE4B           239 	rldb	rl3,rh4
00E4 BEC4           240 	rldb	rh4,rl4
00E6 BE5C           241 	rldb	rl4,rh5
00E8 BED5           242 	rldb	rh5,rl5
00EA BE6D           243 	rldb	rl5,rh6
00EC BEE6           244 	rldb	rh6,rl6
00EE BE7E           245 	rldb	rl6,rh7
00F0 BEF7           246 	rldb	rh7,rl7
00F2 9E08           247 	ret
                    248 L14:
00F4 BCF7           249 	rrdb	rh7,rl7
00F6 BC7E           250 	rrdb	rl6,rh7
00F8 BCE6           251 	rrdb	rh6,rl6
00FA BC6D           252 	rrdb	rl5,rh6
00FC BCD5           253 	rrdb	rh5,rl5
00FE BC5C           254 	rrdb	rl4,rh5
0100 BCC4           255 	rrdb	rh4,rl4
0102 BC4B           256 	rrdb	rl3,rh4
0104 BCB3           257 	rrdb	rh3,rl3
0106 9E08           258 	ret
                    259 T114:
0108 A636           260 	bitb	rh3,#6
010A A236           261 	resb	rh3,#6
010C E601           262 	jr	z,L11
010E 8D92           263 	neg	r9
                    264 L11:
0110 B120           265 	extsb	r2
0112 8129           266 	add	r9,r2
0114 E60E           267 	jr	z,L12
0116 E507           268 	jr	mi,L13
                    269 L17:
0118 C80F           270 	ldb	rl0,#%0f
011A 8638           271 	andb	rl0,rh3
011C EE0A           272 	jr	nz,L12
011E D020           273 	calr	L9
0120 AB90           274 	dec	r9
0122 EEFA           275 	jr	nz,L17
0124 E806           276 	jr	L12
                    277 L13:
0126 C80F           278 	ldb	rl0,#%0f
0128 86F8           279 	andb	rl0,rl7
012A EE03           280 	jr	nz,L12
012C D01D           281 	calr	L14
012E A990           282 	inc	r9
0130 EEFA           283 	jr	nz,L13
                    284 L12:
0132 ABF9           285 	dec	r15,#10
0134 1CF9  0304     286 	ldm	@r15,r3,#5
0138 A197           287 	ld	r7,r9
013A A77F           288 	bit	r7,#15
013C E601           289 	jr	z,L15
013E 8D72           290 	neg	r7
                    291 L15:
0140 5F00  0000*    292 	call	__pow10
                    293 	fldbcd	f1,@r15
             **** ERROR   91
0144 A9F9           294 	inc	r15,#10
0146 A79F           295 	bit	r9,#15
0148 E601           296 	jr	z,L16
                    297 	fdiv	f1,f0
             **** ERROR   91
                    298 	fld	f0,f1
             **** ERROR   91
014A E800           299 	jr	L10
                    300 L16:
                    301 	fmul	f0,f1
             **** ERROR   91
                    302 L10:
014C 1CF1  0805     303 	ldm	r8,@r15,#6
0150 A9FB           304 	inc	r15,#12
0152 9E08           305 	ret
0154                306     end __atof
                    307 end atof

   7 errors
Assembly complete
