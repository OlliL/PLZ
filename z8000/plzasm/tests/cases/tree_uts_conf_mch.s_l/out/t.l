

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4        W E G A - Quelle      (C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 
                      6        KERN 3.2  Modul:	mch.s
                      7 
                      8        Bearbeiter:	J. Zabel, P. Hoge
                      9        Datum:		10.11.88
                     10        Version:		1.4
                     11 
                     12 *******************************************************************************
                     13 ******************************************************************************!
                     14 
                     15 mch module
                     16 	
                     17 $segmented
                     18 
                     19 !
                     20 Von mch werden benutzt:
                     21 
                     22 Segment %3B:	Zugriff zum User-Bereich (DATA-/STACK-MMU)
                     23 Segment %3C:	physischer Zugriff
                     24 Segment %3D:	physischer Zugriff
                     25 Segment %3F:	nichtsegmentierte User-Programme
                     26 !
                     27 
                     28   global
                     29 
0000 0000  0000      30 _serial		long := %0	!Seriennummer!
0004 0000            31 _numterm	word := %0	!Anzahl der Terminals!
0006 0000            32 _udos		word := %0	!00-kein 8-Bit-Teil!
                     33 				!01-BFOS verfuegbar!
                     34 				!02-UDOS verfuegbar!
0008 0000            35 _manboot	word := %0	!Merker:manuelles Boot (0-nein)!
000A 0000            36 _kclicks	word := %0	!Merker: Groesse des Kerns (in Clicks)!
000C 0000  0000      37 _nofault	long := %0	!Rueckkehradresse!
                     38 
0010 FF              39 _seg3b		byte := -1
                     40 
0012 00FC            41 _mmut		word := CODE_MMU
0014 00FA            42 _mmud		word := DATA_MMU
0016 00F6            43 _mmus		word := STACK_MMU
                     44 
                     45   internal
                     46 
0018 00  00  00      47 MMUINIT		array [4 BYTE] := [%00 %00 %00 %00]
001B 00  
001C 0000  1800      48 PSTAT		array [4 word] := [%0000 %1800 %3F00 %0000]
0020 3F00  0000  
                     49 
                     50 !* Hardwareadressen *!
                     51 
                     52   constant
                     53 
                     54 STACK_MMU	:= %00F6
                     55 DATA_MMU	:= %00FA
                     56 CODE_MMU	:= %00FC
                     57 
                     58 NBREAK		:= %FFD1	!Normal Break Register!
                     59 TRAP_LOW	:= %FFF1
                     60 TRAP_PC_LOW	:= %FFF9
                     61 LON		:= %FFD9	!LED lbolt on!
                     62 LOFF		:= %FFB9	!LED lbolt off!
                     63 
                     64 !* Sonstiges *!
                     65 
                     66   constant
                     67 
                     68 sp := r15
                     69 
                     70 
                     71   global
                     72 
                     73 !------------------------------------------------------------------------------
                     74 	start ()
                     75 Entry Point des WEGA-Kerns (Init MMU, Stackpointer, PSAP)
                     76 Input:	rr6 - Seriennummer
                     77 	r5  - Anzahl der Terminals
                     78 	r4  - Merker: manuelles Boot (0-nein)
                     79 	r3  - Groesse Code-, Data- und BSS-Bereich des Kerns (in Clicks)
                     80 	r2  - Merker: Floating Point Prozessor im System (0-nein)
                     81 ------------------------------------------------------------------------------!
0000                 82 start procedure
                     83     entry
0000 5D06  8100'     84 	ldl	_serial, rr6	!Monitorparameter uebernehmen!
0004 0000' 
0006 6E0D  8100'     85 	ldb	_numterm+1, rl5
000A 0005' 
000C 6E05  8100'     86 	ldb	_udos+1, rh5
0010 0007' 
0012 6F04  8100'     87 	ld	_manboot, r4
0016 0008' 
0018 C13E            88 	ldb	rh1, #%3e	!Segmentnummer des Stacks!
001A 3A17  01FC      89 	soutb	CODE_MMU+%0100, rh1 !Write SAR mit Segmentnr. %3E!
                     90 
001E 0103  000A      91 	add	r3, #%000a	!Groesse der User-Struktur in Clicks (USIZE)
                     92 				 addieren!
0022 6F03  8100'     93 	ld	_kclicks, r3	!Gesamtgroesse des Kerns in Clicks!
0026 000A' 
0028 A130            94 	ld	r0, r3
002A 0300  0100      95 	sub	r0, #%0100	!Wert fuer Basisadressen-Feld des SDR %3E!
002E C1F5            96 	ldb	rh1, #%f5	!Wert fuer Limit-Feld des SDR %3E
                     97 				 (%F5 Bloecke a 256 Byte)!
0030 C922            98 	ldb	rl1, #%22	!Wert fuer Attribut-Feld des SDR %3E
                     99 				 (DIRW - Segment wird in fallender Adress-
                    100 				 richtung beschrieben; SYS - Zugriff auf das
                    101 				 Segment nur im Systemmode)!
0032 7604  8100'    102 	lda	rr4, MMUINIT	!Adr. des Feldes f. MMU-Initialisierungswerte!
0036 0018' 
0038 1D40           103 	ldl	@rr4, rr0	!MMU-Initialisierungswerte abspeichern!
003A 2101  0BFC     104 	ld	r1, #CODE_MMU+%0B00 !Write SDR!
003E BD04           105 	ldk	r0, #4		!4 Byte ausgeben!
0040 3A43  0010     106 	sotirb	@r1, @rr4, r0	!Write SDR Segment %3E (CODE_MMU)!
                    107 
0044 140E  3E00     108 	ldl	rr14, #%3e00fffe	!Stackpointer laden!
0048 FFFE  
                    109 
004A C8D3           110 	ldb	rl0, #%d3	!Wert fuer Mode-Register!
004C 3A87  00F6     111 	soutb	STACK_MMU, rl0	!Write Mode-Register (STACK_MMU)
                    112 				 (ID=3; MST; TRNS; MSEN)!
                    113 
0050 7602  0000     114 	lda	rr2, _u		!User-Struktur + Stackbereich loeschen
0054 0000* 
                    115 				 	 <%3E> %F600 ... <%3E> %FFFF!
                    116 L_0438:
0056 0D28           117 	clr	@rr2
0058 A931           118 	inc	r3, #2
005A EEFD           119 	jr	nz, L_0438
                    120 
005C 7600  0000     121 	lda	rr0, _psa	!PSAP laden (<0> %0000)!
0060 0000* 
0062 7D0C           122 	ldctl	psapseg, r0
0064 7D1D           123 	ldctl	psapoff, r1
0066 5F00  0000     124 	call	_main		
006A 0000* 
                    125 
006C 7602  8100'    126 	lda	rr2, PSTAT
0070 001C' 
0072 3920           127 	ldps	@rr2		!Programm-Status laden!
                    128 				!Programmfortsetzung bei angeg. PC-Stand
                    129 				 <%3F>%0000 (nichtsegmentiert)!
0074                130 end start
                    131 
                    132 !------------------------------------------------------------------------------
                    133 	loadsd ((char)addr, (char)segnr, (long)pointer)
                    134 Ein SDR einer MMU laden
                    135 Input:	rl7 - MMU-Adresse
                    136 	rl6 - Segment-Nummer
                    137 	rr4 - Zeiger auf Datenfeld (4 Byte), das die SDR-Werte fuer das Segment
                    138 	      <rl6> enthaelt
                    139 ------------------------------------------------------------------------------!
0074                140 _loadsd procedure
                    141     entry
0074 7D12           142 	ldctl	r1, fcw
0076 CAFF           143 	ldb	rl2, #-1	!Segment 3b nicht aktuell setzen!
0078 6E0A  8100'    144 	ldb	_seg3b, rl2
007C 0010' 
007E 060E  3F3F     145 	andb	rl6, #%3f
0082 C701           146 	ldb	rh7, #%01	!Write SAR!
0084 7602  8100'    147 	lda	rr2, MMUINIT
0088 0018' 
008A 7C00           148 	di	vi,nvi
008C 2E2E           149 	ldb	@rr2, rl6
008E 3A23  0078     150 	soutib	@r7, @rr2, r0	!Write SAR mit Segmentnr. <rl6>!
0092 C70B           151 	ldb	rh7, #%0B	!Write SDR!
0094 BD04           152 	ldk	r0, #4		!4 Byte ausgeben!
0096 3A43  0070     153 	sotirb	@r7, @rr4, r0	!Write SDR des Segments <rl6>!
009A 7D1A           154 	ldctl	fcw, r1
009C 9E08           155 	ret	
009E                156 end _loadsd
                    157 
                    158 !------------------------------------------------------------------------------
                    159 	getsd ((char)addr, (char)segnr, (long)pointer)
                    160 Ein SDR einer MMU lesen
                    161 Input:	rl7 - MMU-Adresse
                    162 	rl6 - Segment-Nummer
                    163 	rr4 - Zeiger auf ein Feld (4 Byte), in dem die SDR-Werte des Segments
                    164 	      <rl6> abgespeichert werden sollen
                    165 ------------------------------------------------------------------------------!
009E                166 _getsd procedure
                    167     entry
009E 7D12           168 	ldctl	r1, fcw
00A0 060E  3F3F     169 	andb	rl6, #%3f
00A4 C701           170 	ldb	rh7, #%01	!Write SAR!
00A6 7602  8100'    171 	lda	rr2, MMUINIT
00AA 0018' 
00AC 7C00           172 	di	vi,nvi
00AE 2E2E           173 	ldb	@rr2, rl6
00B0 3A23  0078     174 	soutib	@r7, @rr2, r0	!Write SAR mit Segmentnummer <rl6>!
00B4 C70B           175 	ldb	rh7, #%0B	!Read SDR!
00B6 BD04           176 	ldk	r0, #4		!4 Byte einlesen!
00B8 3A71  0040     177 	sinirb	@rr4, @r7, r0	!Read SDR des Segments <rl6>!
00BC 7D1A           178 	ldctl	fcw, r1
00BE 9E08           179 	ret	
00C0                180 end _getsd
                    181 
                    182 !------------------------------------------------------------------------------
                    183 	invsdrs ()
                    184 Setzen aller CPU-Inhibit-Flags der DATA- und STACK-MMU 
                    185 (im Attribut-Feld der SDR's)
                    186 ------------------------------------------------------------------------------!
00C0                187 _invsdrs procedure
                    188     entry
00C0 7D12           189 	ldctl	r1, fcw
00C2 7C00           190 	di	vi,nvi
00C4 3A07  15FA     191 	soutb	DATA_MMU+%1500, rh0
00C8 3A07  15F6     192 	soutb	STACK_MMU+%1500, rh0
00CC 7D1A           193 	ldctl	fcw, r1
00CE 9E08           194 	ret	
00D0                195 end _invsdrs
                    196 
                    197 !------------------------------------------------------------------------------
                    198 addupc 
                    199 ------------------------------------------------------------------------------!
00D0                200 _addupc procedure
                    201     entry
00D0 91E8           202 	pushl	@rr14, rr8
00D2 91EA           203 	pushl	@rr14, rr10
00D4 93EC           204 	push	@rr14, r12
                    205 
00D6 9448           206 	ldl	rr8, rr4
00D8 A13C           207 	ld	r12, r3
00DA 3180  0006     208 	ld	r0, rr8(#%0006)
00DE 8307           209 	sub	r7, r0
00E0 8D83           210 	resflg	c
00E2 B37C           211 	rrc	r7
00E4 3181  0008     212 	ld	r1, rr8(#%0008)
00E8 8D83           213 	resflg	c
00EA B31C           214 	rrc	r1
00EC 9970           215 	mult	rr0, r7
00EE B30D  FFF2     216 	sral	rr0, #14
00F2 A910           217 	inc	r1
00F4 A310           218 	res	r1, #0
00F6 3182  0004     219 	ld	r2, rr8(#%0004)
00FA 8B21           220 	cp	r1, r2
00FC EF13           221 	jr	nc, L_051e
00FE 3187  0002     222 	ld	r7, rr8(#%0002)
0102 8117           223 	add	r7, r1
0104 2146           224 	ld	r6, @rr4
0106 946A           225 	ldl	rr10, rr6
0108 94E4           226 	ldl	rr4, rr14
010A ABF1           227 	dec	sp, #2
010C DF4C           228 	calr	_fuword
010E 97E5           229 	pop	r5, @rr14
0110 8D24           230 	test	r2
0112 EE05           231 	jr	nz, L_0518
                    232 
0114 81C5           233 	add	r5, r12
0116 94A6           234 	ldl	rr6, rr10
0118 DF28           235 	calr	_suword
011A 8D24           236 	test	r2
011C E603           237 	jr	z, L_051e
                    238 
                    239 L_0518:
011E 8300           240 	sub	r0, r0
0120 3380  0008     241 	ld	rr8(#%0008), r0
                    242 
                    243 L_051e:
0124 97EC           244 	pop	r12, @rr14
0126 95EA           245 	popl	rr10, @rr14
0128 95E8           246 	popl	rr8, @rr14
012A 9E08           247 	ret	
012C                248 end _addupc
                    249 
                    250 !------------------------------------------------------------------------------
                    251 int	nsseg (???)
                    252 ???
                    253 Input:	r7 - ???
                    254 Output: r2 - %3F00, wenn ???
                    255 	     %7F00, wenn ???
                    256 ------------------------------------------------------------------------------!
012C                257 _nsseg procedure
                    258     entry
012C 3AA4  FFD1     259 	inb	rl2, NBREAK
0130 8AA7           260 	cpb	rh7, rl2
0132 EB03           261 	jr	ugt, L_0534
0134 2102  3F00     262 	ld	r2, #%3f00
0138 9E08           263 	ret	
                    264 
                    265 L_0534:
013A 2102  7F00     266 	ld	r2, #%7f00
013E 9E08           267 	ret	
0140                268 end _nsseg
                    269 
                    270 !------------------------------------------------------------------------------
                    271 	mapustk ()
                    272 Vorbereitung des Zugriffs auf den User-Stack (STACK-MMU, Segment %3F) im
                    273 Systemmode (ueber CODE-MMU, Segment %3B)
                    274 ------------------------------------------------------------------------------!
0140                275 _mapustk procedure
                    276     entry
0140 C67F           277 	ldb	rh6, #%7f
0142 DED8           278 	calr	mmu3b
0144 7D1A           279 	ldctl	fcw, r1
0146 9E08           280 	ret	
0148                281 end _mapustk
                    282 
                    283 !------------------------------------------------------------------------------
                    284 long	physaddr ((long)logaddr)
                    285 Umwandlung 23-Bit logische Adresse in 24-Bit physische Adresse
                    286 Input:	rr6 - logische Adresse
                    287 Output:	rr2 - physische Adresse
                    288 ------------------------------------------------------------------------------!
0148                289 _physaddr procedure
                    290     entry
0148 7D12           291 	ldctl	r1, fcw
014A 0606  3F3F     292 	andb	rh6, #%3f
014E 8322           293 	sub	r2, r2
0150 A123           294 	ld	r3, r2
0152 7C00           295 	di	vi,nvi
0154 3A67  01FC     296 	soutb	CODE_MMU+%0100, rh6	!Write SAR mit Segmentnummer <rh6>!
0158 3AA5  08FC     297 	sinb	rl2, CODE_MMU+%0800	!Read Basisadressen-Feld!
015C 3A35  08FC     298 	sinb	rh3, CODE_MMU+%0800
0160 8366           299 	sub	r6, r6
0162 9662           300 	addl	rr2, rr6		!Offsetadr. zu r3 add. --> phys. Adr.!
0164 7D1A           301 	ldctl	fcw, r1
0166 9E08           302 	ret	
0168                303 end _physaddr
                    304 
                    305 !------------------------------------------------------------------------------
                    306 void	resmmu ()
                    307 Reset Trap der MMU's (Reset Violation-Type-Register)
                    308 ------------------------------------------------------------------------------!
0168                309 _resmmu procedure
                    310     entry
0168 3A87  11FC     311 	soutb	CODE_MMU+%1100, rl0
016C 3A87  11FA     312 	soutb	DATA_MMU+%1100, rl0
0170 3A87  11F6     313 	soutb	STACK_MMU+%1100, rl0
0174 9E08           314 	ret
0176                315 end _resmmu
                    316 
                    317 !------------------------------------------------------------------------------
                    318 long	Cbupc ()
                    319 Ermittlung des PC-Standes (Seg/Offset) beim Trap der CODE-MMU
                    320 Output:	rr2 - PC-Stand, bei dem Trap der CODE-MMU auftrat
                    321 ------------------------------------------------------------------------------!
0176                322 _Cbupc procedure
                    323     entry
0176 3A35  07FC     324 	sinb	rh3, CODE_MMU+%0700	!PC-Offset High-Byte!
017A 3AB4  FFF9     325 	inb	rl3, TRAP_PC_LOW	!PC-Offset Low-Byte!
017E 3A25  06FC     326 	sinb	rh2, CODE_MMU+%0600	!PC-Seg!
0182 0702  3F00     327 	and	r2, #%3f00		!Segment 0-63!
0186 9E08           328 	ret	
0188                329 end _Cbupc
                    330 
                    331 !------------------------------------------------------------------------------
                    332 long	Cvaddr ()
                    333 Ermittlung Violation-Addr (Seg/Offset) beim Trap der CODE-MMU
                    334 Output:	rr2 - addr
                    335 ------------------------------------------------------------------------------!
0188                336 _Cvaddr procedure
                    337     entry
0188 3A35  04FC     338 	sinb	rh3, CODE_MMU+%0400	!Violation-Addr High-Byte!
018C 3AB4  FFF1     339 	inb	rl3, TRAP_LOW		!Violation-Addr Low-Byte!
0190 3A25  03FC     340 	sinb	rh2, CODE_MMU+%0300	!Violation-Seg!
0194 0702  3F00     341 	and	r2, #%3f00		!Segment 0-63!
0198 9E08           342 	ret	
019A                343 end _Cvaddr
                    344 
                    345 !------------------------------------------------------------------------------
                    346 long	Dbupc ()
                    347 Ermittlung des PC-Standes (Seg/Offset) beim Trap der DATA-MMU
                    348 Output:	rr2 - PC-Stand, bei dem Trap der DATA-MMU auftrat
                    349 ------------------------------------------------------------------------------!
019A                350 _Dbupc procedure
                    351     entry
019A 3A35  07FA     352 	sinb	rh3, DATA_MMU+%0700	!PC-Offset High-Byte!
019E 3AB4  FFF9     353 	inb	rl3, TRAP_PC_LOW	!PC-Offset Low-Byte!
01A2 3A25  06FA     354 	sinb	rh2, DATA_MMU+%0600	!PC-Seg!
01A6 0702  3F00     355 	and	r2, #%3f00		!Segment 0-63!
01AA 9E08           356 	ret	
01AC                357 end _Dbupc
                    358 
                    359 !------------------------------------------------------------------------------
                    360 long	Dvaddr ()
                    361 Ermittlung Violation-Addr (Seg/Offset) beim Trap der DATA-MMU
                    362 Output:	rr2 - addr
                    363 ------------------------------------------------------------------------------!
01AC                364 _Dvaddr procedure
                    365     entry
01AC 3A35  04FA     366 	sinb	rh3, DATA_MMU+%0400	!Violation-Addr High-Byte!
01B0 3AB4  FFF1     367 	inb	rl3, TRAP_LOW		!Violation-Addr Low-Byte!
01B4 3A25  03FA     368 	sinb	rh2, DATA_MMU+%0300	!Violation-Seg!
01B8 0702  3F00     369 	and	r2, #%3f00		!Segment 0-63!
01BC 9E08           370 	ret	
01BE                371 end _Dvaddr
                    372 
                    373 !------------------------------------------------------------------------------
                    374 long	Sbupc ()
                    375 Ermittlung des PC-Standes (Seg/Offset) beim Trap der STACK-MMU
                    376 Output:	rr2 - PC-Stand, bei dem Trap der STACK-MMU auftrat
                    377 ------------------------------------------------------------------------------!
01BE                378 _Sbupc procedure
                    379     entry
01BE 3A35  07F6     380 	sinb	rh3, STACK_MMU+%0700	!PC-Offset High-Byte!
01C2 3AB4  FFF9     381 	inb	rl3, TRAP_PC_LOW	!PC-Offset Low-Byte!
01C6 3A25  06F6     382 	sinb	rh2, STACK_MMU+%0600	!PC-Seg!
01CA 0402  4040     383 	orb	rh2, #%40
01CE 0702  7F00     384 	and	r2, #%7f00		!Segment 64-127!
01D2 9E08           385 	ret	
01D4                386 end _Sbupc
                    387 
                    388 !------------------------------------------------------------------------------
                    389 long	Svaddr ()
                    390 Ermittlung Violation-Addr (Seg/Offset) beim Trap der Stack-MMU
                    391 Output:	rr2 - addr
                    392 ------------------------------------------------------------------------------!
01D4                393 _Svaddr procedure
                    394     entry
01D4 3A35  04F6     395 	sinb	rh3, STACK_MMU+%0400	!Violation-Addr High-Byte!
01D8 3AB4  FFF1     396 	inb	rl3, TRAP_LOW		!Violation-Addr Low-Byte!
01DC 3A25  03F6     397 	sinb	rh2, STACK_MMU+%0300	!Violation-Seg!
01E0 0402  4040     398 	orb	rh2, #%40
01E4 0702  7F00     399 	and	r2, #%7f00		!Segment 64-127!
01E8 9E08           400 	ret	
01EA                401 end _Svaddr
                    402 
                    403 !------------------------------------------------------------------------------
                    404 int	pwwarn1 ()
                    405 Test, ob Stack-Ende-Vorwarnungs-Trap der CODE-MMU vorliegt 
                    406 (d.h. es wurde in den letzten 256 Byte Block geschrieben)
                    407 Output:	r2 - Kennzeichnung, ob Vorwarnung (0-nein/1-ja)
                    408 ------------------------------------------------------------------------------!
01EA                409 _pwwarn1 procedure
                    410     entry
01EA 3A85  02FC     411 	sinb	rl0, CODE_MMU+%0200	!Violation Type Register lesen!
01EE E802           412 	jr	L_0600
01F0                413 end _pwwarn1
                    414 
                    415 !------------------------------------------------------------------------------
                    416 int	pwwarn3 () 
                    417 Test, ob Stack-Ende-Vorwarnungs-Trap der STACK-MMU vorliegt 
                    418 (d.h. es wurde in den letzten 256 Byte Block geschrieben)
                    419 Output:	r2 - Kennzeichnung, ob Vorwarnung (0-nein/1-ja)
                    420 ------------------------------------------------------------------------------!
01F0                421 _pwwarn3 procedure
                    422     entry
01F0 3A85  02F6     423 	sinb	rl0, STACK_MMU+%0200	!Violation Type Register lesen!
                    424 L_0600:
01F4 BD20           425 	ldk	r2, #0		!Kennzeichnung: keine Vorwarnung!
01F6 A685           426 	bitb	rl0, #5		!Bit 5=1?, d.h. Stackende-Vorwarnung!
01F8 9E06           427 	ret	z		!nein!
                    428 L_0606:
01FA 0608  DFDF     429 	andb	rl0, #%df
01FE AF26           430 	tcc	z, r2		!Bit0(r2):=1, wenn Bit5(rl0)=1 war!
0200 9E08           431 	ret	
0202                432 end _pwwarn3
                    433 
                    434 !------------------------------------------------------------------------------
                    435 char	getcbcs ()
                    436 Lesen Violation- und Bus-Cycle-Status-Register der CODE-MMU
                    437 Output: rl2 - Inhalt BCS-Register
                    438 	rh2 - Inhalt Violation-Register
                    439 ------------------------------------------------------------------------------!
0202                440 _getcbcs procedure
                    441     entry
0202 3A25  02FC     442 	sinb	rh2, CODE_MMU+%0200
0206 3AA5  05FC     443 	sinb	rl2, CODE_MMU+%0500
020A 9E08           444 	ret	
020C                445 end _getcbcs
                    446 
                    447 !------------------------------------------------------------------------------
                    448 char	getdbcs ()
                    449 Lesen Violation- und Bus-Cycle-Status-Register der DATA-MMU
                    450 Output: rl2 - Inhalt BCS-Register
                    451 	rh2 - Inhalt Violation-Register
                    452 ------------------------------------------------------------------------------!
020C                453 _getdbcs procedure
                    454     entry
020C 3A25  02FA     455 	sinb	rh2, DATA_MMU+%0200
0210 3AA5  05FA     456 	sinb	rl2, DATA_MMU+%0500
0214 9E08           457 	ret	
0216                458 end _getdbcs
                    459 
                    460 !------------------------------------------------------------------------------
                    461 char	getsbcs ()
                    462 Lesen Violation- und Bus-Cycle-Status-Register der STACK-MMU
                    463 Output: rl2 - Inhalt BCS-Register
                    464 	rh2 - Inhalt Violation-Register
                    465 ------------------------------------------------------------------------------!
0216                466 _getsbcs procedure
                    467     entry
0216 3A25  02F6     468 	sinb	rh2, STACK_MMU+%0200
021A 3AA5  05F6     469 	sinb	rl2, STACK_MMU+%0500
021E 9E08           470 	ret	
0220                471 end _getsbcs
                    472 
                    473 !------------------------------------------------------------------------------
                    474 int	fpbyte ((long)physaddr, (long)dstaddr)
                    475 Byte lesen von physischer Speicheradresse
                    476 Input:	rr6 - physische Speicheradresse (24 Bit)
                    477 	rr4 - Speicheradresse, wo gelesenes Byte abgespeichert werden soll
                    478 Output: r2  - 0, wenn kein Fehler
                    479               -1, wenn Fehler
                    480 ------------------------------------------------------------------------------!
0220                481 _fpbyte procedure
                    482     entry
0220 7D12           483 	ldctl	r1, fcw
0222 7C00           484 	di	vi,nvi
0224 C63C           485 	ldb	rh6, #%3c
0226 3A67  01FC     486 	soutb	CODE_MMU+%0100, rh6	!Write SAR mit Segmentnr. %3C!
022A 3AE7  08FC     487 	soutb	CODE_MMU+%0800, rl6	!Write Basisadressen-Feld!
022E 82EE           488 	subb	rl6, rl6
0230 3AE7  08FC     489 	soutb	CODE_MMU+%0800, rl6
0234 E812           490 	jr	FBYTE			!Byte lesen!
0236                491 end _fpbyte
                    492 
                    493 !------------------------------------------------------------------------------
                    494 int	fkbyte ((long)addr, (long)dstaddr)
                    495 Read Byte von Kernel-Data/Stack-Bereich
                    496 Input:	rr6 - Speicheradresse des zu lesenden Bytes
                    497 	rr4 - Speicheradresse, wo gelesenes Byte abgespeichert werden soll
                    498 Output: r2  - 0, wenn kein Fehler
                    499               -1, wenn Fehler
                    500 ------------------------------------------------------------------------------!
0236                501 _fkbyte procedure
                    502     entry
0236 7D12           503 	ldctl	r1, fcw
0238 7C00           504 	di	vi,nvi
023A E80F           505 	jr	FBYTE
023C                506 end _fkbyte
                    507 
                    508 !------------------------------------------------------------------------------
                    509 int	spbyte ((long)physaddr, (char)val)
                    510 Byte schreiben auf physische Speicheradresse
                    511 Input:	rr6 - physische Speicheradresse (24 Bit)
                    512 	rl5 - zu schreibendes Byte
                    513 Output:	r2 - 0, wenn kein Fehler
                    514              -1, wenn Fehler
                    515 ------------------------------------------------------------------------------!
023C                516 _spbyte procedure
                    517     entry
023C 7D12           518 	ldctl	r1, fcw
023E 7C00           519 	di	vi,nvi
0240 C63C           520 	ldb	rh6, #%3c
0242 3A67  01FC     521 	soutb	CODE_MMU+%0100, rh6	!Write SAR mit Segmentnr. %3C!
0246 3AE7  08FC     522 	soutb	CODE_MMU+%0800, rl6	!Write Basisadressen-Feld!
024A 82EE           523 	subb	rl6, rl6
024C 3AE7  08FC     524 	soutb	CODE_MMU+%0800, rl6
0250 E82E           525 	jr	SBYTE			!Byte schreiben!
0252                526 end _spbyte
                    527 
                    528 !------------------------------------------------------------------------------
                    529 int	skbyte ((long)addr, (char)val)
                    530 Write Byte zu Kernel-Data/Stack-Bereich
                    531 Input:	rr6 - Speicheradresse des zu schreibenden Bytes
                    532 	rl5 - zu schreibendes Byte
                    533 Output:	r2 - 0, wenn kein Fehler
                    534              -1, wenn Fehler
                    535 ------------------------------------------------------------------------------!
0252                536 _skbyte procedure
                    537     entry
0252 7D12           538 	ldctl	r1, fcw
0254 7C00           539 	di	vi,nvi
0256 E82B           540 	jr	SBYTE
0258                541 end _skbyte
                    542 
                    543 !------------------------------------------------------------------------------
                    544 int	fubyte ((long)addr, (long)dstaddr)
                    545 Read Byte von User-Data/Stack-Bereich
                    546 Input:	rr6 - Speicheradresse des zu lesenden Bytes
                    547 	rr4 - Speicheradresse, wo gelesenes Byte abgespeichert werden soll
                    548 Output: r2  - 0, wenn kein Fehler
                    549               -1, wenn Fehler
                    550 ------------------------------------------------------------------------------!
0258                551 _fubyte procedure
                    552     entry
0258 DF63           553 	calr	mmu3b
                    554 FBYTE:
025A 7602  8000'    555 	lda	rr2, ERROR	!Fehleradresse!
025E 0294' 
0260 5D02  8100'    556 	ldl	_nofault, rr2
0264 000C' 
0266 BA61  0048     557 	ldib	@rr4, @rr6, r0	!Byte von @rr6 lesen und in @rr4 abspeichern!
026A E80E           558 	jr	NOERROR1
026C                559 end _fubyte
                    560 
                    561 !------------------------------------------------------------------------------
                    562 int	fuibyte (addr, (long)dstaddr)
                    563 Read Byte von User-Instruction-Bereich (nichtsegmentierte User-Programme;
                    564 CODE-MMU, Segment %3F)
                    565 Input:	r7  - Speicheradresse (Offsetadresse) des zu lesenden Bytes
                    566 	rr4 - Speicheradresse, wo gelesenes Byte abgespeichert werden soll
                    567 Output: r2  - 0, wenn kein Fehler
                    568               -1, wenn Fehler
                    569 ------------------------------------------------------------------------------!
026C                570 _fuibyte procedure
                    571     entry
026C 7D12           572 	ldctl	r1, fcw
026E 2106  3F00     573 	ld	r6, #%3f00	!Segmentnummer!
0272 7C00           574 	di	vi,nvi
0274 E8F2           575 	jr	FBYTE		!Byte lesen!
0276                576 end _fuibyte
                    577 
                    578 !------------------------------------------------------------------------------
                    579 int	fuword ((long)addr, (long)dstaddr)
                    580 Read Word von User-Data/Stack-Bereich
                    581 Input:	rr6 - Speicheradresse des zu lesenden Words
                    582 	rr4 - Speicheradresse, wo gelesenes Word abgespeichert werden soll
                    583 Output: r2  - 0, wenn kein Fehler
                    584               -1, wenn Fehler
                    585 ------------------------------------------------------------------------------!
0276                586 _fuword procedure
                    587     entry
0276 DF72           588 	calr	mmu3b
                    589 FWORD:
0278 7602  8000'    590 	lda	rr2, ERROR	!Fehleradresse!
027C 0294' 
027E 5D02  8100'    591 	ldl	_nofault, rr2
0282 000C' 
0284 BB61  0048     592 	ldi	@rr4, @rr6, r0	!Word von @rr6 lesen und in @rr4 abspeichern!
                    593 NOERROR1:
0288 9222           594 	subl	rr2, rr2
028A 5D02  8100'    595 	ldl	_nofault, rr2
028E 000C' 
0290 7D1A           596 	ldctl	fcw, r1
0292 9E08           597 	ret	
                    598 ERROR:
0294 9222           599 	subl	rr2, rr2
0296 5D02  8100'    600 	ldl	_nofault, rr2
029A 000C' 
029C AB20           601 	dec	r2		!r2 = -1!
029E 7D1A           602 	ldctl	fcw, r1
02A0 9E08           603 	ret	
02A2                604 end _fuword
                    605 
                    606 !------------------------------------------------------------------------------
                    607 int	fuiword (addr, (long)dstaddr)
                    608 Read Word von User-Instruction-Bereich (nichtsegmentierte User-Programme;
                    609 CODE-MMU, Segment %3F)
                    610 Input:	r7  - Speicheradresse (Offsetadresse) des zu lesenden Words
                    611 	rr4 - Speicheradresse, wo gelesenes Byte abgespeichert werden soll
                    612 Output: r2  - 0, wenn kein Fehler
                    613               -1, wenn Fehler
                    614 ------------------------------------------------------------------------------!
02A2                615 _fuiword procedure
                    616     entry
02A2 7D12           617 	ldctl	r1, fcw
02A4 2106  3F00     618 	ld	r6, #%3f00	!Segmentnummer!
02A8 7C00           619 	di	vi,nvi
02AA E8E6           620 	jr	FWORD		!Word lesen!
02AC                621 end _fuiword
                    622 
                    623 !------------------------------------------------------------------------------
                    624 int	subyte ((long)addr, (char)val)
                    625 Write Byte zu User-Data/Stack-Bereich
                    626 Input:	rr6 - Speicheradresse des zu schreibenden Bytes
                    627 	rl5 - zu schreibendes Byte
                    628 Output: r2  - 0, wenn kein Fehler
                    629               -1, wenn Fehler
                    630 ------------------------------------------------------------------------------!
02AC                631 _subyte procedure
                    632     entry
02AC DF8D           633 	calr	mmu3b
                    634 SBYTE:
02AE 7602  8000'    635 	lda	rr2, ERROR	!Fehleradresse!
02B2 0294' 
02B4 5D02  8100'    636 	ldl	_nofault, rr2
02B8 000C' 
02BA 2E6D           637 	ldb	@rr6, rl5	!Byte aus rl5 in @rr6 abspeichern!
02BC E8E5           638 	jr	NOERROR1
02BE                639 end _subyte
                    640 
                    641 !------------------------------------------------------------------------------
                    642 int	suibyte (addr, (char)val)
                    643 Write Byte zu User-Instruction-Bereich (nichtsegmentierte User-Programme;
                    644 CODE-MMU, Segment %3F)
                    645 Input:	r7  - Speicheradresse (Offsetadresse) des zu schreibenden Bytes
                    646 	rl6 - zu schreibendes Byte
                    647 Output: r2  - 0, wenn kein Fehler
                    648               -1, wenn Fehler
                    649 ------------------------------------------------------------------------------!
02BE                650 _suibyte procedure
                    651     entry
02BE 7D12           652 	ldctl	r1, fcw
02C0 A0ED           653 	ldb	rl5, rl6	!rl5:=zu schreibendes Byte!
02C2 2106  3F00     654 	ld	r6, #%3f00	!Segmentnummer!
02C6 7C00           655 	di	vi,nvi
02C8 E8F2           656 	jr	SBYTE		!Byte schreiben!
02CA                657 end _suibyte
                    658 
                    659 !------------------------------------------------------------------------------
                    660 int	suword ((long)addr, val)
                    661 Write Word zu User-Data/Stack-Bereich
                    662 Input:	rr6 - Speicheradresse des zu schreibenden Words
                    663 	r5  - zu schreibendes Word
                    664 Output: r2  - 0, wenn kein Fehler
                    665               -1, wenn Fehler
                    666 ------------------------------------------------------------------------------!
02CA                667 _suword procedure
                    668     entry
02CA DF9C           669 	calr	mmu3b
                    670 SWORD:
02CC 7602  8000'    671 	lda	rr2, ERROR	!Fehleradresse!
02D0 0294' 
02D2 5D02  8100'    672 	ldl	_nofault, rr2
02D6 000C' 
02D8 2F65           673 	ld	@rr6, r5	!Word aus r5 in @rr6 abspeichern!
02DA E8D6           674 	jr	NOERROR1
02DC                675 end _suword
                    676 
                    677 !------------------------------------------------------------------------------
                    678 int	suiword (addr, val)
                    679 Write Word zu User-Instruction-Bereich (nichtsegmentierte User-Programme;
                    680 CODE-MMU, Segment %3F)
                    681 Input:	r7 - Speicheradresse (Offsetadresse) des zu schreibenden Words
                    682 	r6 - zu schreibendes Word
                    683 Output: r2 - 0, wenn kein Fehler
                    684              -1, wenn Fehler
                    685 ------------------------------------------------------------------------------!
02DC                686 _suiword procedure
                    687     entry
02DC 7D12           688 	ldctl	r1, fcw
02DE A165           689 	ld	r5, r6		!r5:=zu schreibendes Word!
02E0 2106  3F00     690 	ld	r6, #%3f00	!Segmentnummer!
02E4 7C00           691 	di	vi,nvi
02E6 E8F2           692 	jr	SWORD		!Word schreiben!
02E8                693 end _suiword
                    694 
                    695 !------------------------------------------------------------------------------
                    696 Folgende Routinen sind aus fpe.s uebernommen und geaendert
                    697 ------------------------------------------------------------------------------!
                    698 
02E8                699 gettext procedure
                    700   entry
02E8 3181  0022     701 	ld	r1, rr8(#%0022)	!stafcw!
02EC A71F           702 	bit	r1, #15
02EE EE05           703 	jr	nz, gett1
                    704 
02F0 2106  3F00     705 	ld	r6, #%3f00	!non segmented user!
02F4 2163           706 	ld	r3, @rr6
02F6 82AA           707 	subb	rl2, rl2
02F8 9E08           708 	ret
                    709 
02FA DFB4           710 gett1:	calr	mmu3b		!segmented user!
02FC 7602  8000'    711 	lda	rr2, ERROR
0300 0294' 
0302 5D02  8100'    712 	ldl	_nofault, rr2
0306 000C' 
0308 2164           713 	ld	r4, @rr6
                    714 
030A 9222           715 	subl	rr2, rr2
030C 5D02  8100'    716 	ldl	_nofault, rr2
0310 000C' 
0312 A143           717 	ld	r3, r4
0314 7D1A           718 	ldctl	fcw, r1
0316 9E08           719 	ret
0318                720 end gettext
                    721 
0318                722 getmem procedure
                    723   entry
0318 3181  0022     724 	ld	r1, rr8(#%0022)	!stafcw!
031C A71F           725 	bit	r1, #15
031E EE07           726 	jpr	nz, getm1	!segmented user!
0320 3AA4  FFD1     727 	inb	rl2, NBREAK
0324 8AA7           728 	cpb	rh7, rl2
0326 2106  7F00     729 	ld	r6, #%7f00
032A EB01           730 	jr	ugt, getm1	!nonsegmented, Stack-MMU!
032C C63F           731 	ldb	rh6, #%3f	!nonsegmented, Data-MMU!
                    732 
032E 93E3           733 getm1:	push	@rr14, r3
0330 DFCF           734 	calr	mmu3b
0332 97E3           735 	pop	r3, @rr14
                    736 
0334 A112           737 	ld	r2, r1
0336 7600  8000'    738 	lda	rr0, ERROR	!Fehleradresse!
033A 0294' 
033C 5D00  8100'    739 	ldl	_nofault, rr0
0340 000C' 
0342 A121           740 	ld	r1, r2
                    741 
0344 BB61  0340     742 	ldir	@rr4, @rr6, r3	!Speicherbereich kopieren (wordweise)!
                    743 
0348 9222           744 	subl	rr2, rr2
034A 5D02  8100'    745 	ldl	_nofault, rr2
034E 000C' 
0350 7D1A           746 	ldctl	fcw, r1
0352 9E08           747 	ret	
0354                748 end getmem
                    749 
0354                750 putmem procedure
                    751   entry
0354 3181  0022     752 	ld	r1, rr8(#%0022)	!stafcw!
0358 A71F           753 	bit	r1, #15
035A EE07           754 	jpr	nz, putm1	!segmented user!
035C 3AA4  FFD1     755 	inb	rl2, NBREAK
0360 8AA5           756 	cpb	rh5, rl2
0362 2104  7F00     757 	ld	r4, #%7f00
0366 EB01           758 	jr	ugt, putm1	!nonsegmented, Stack-MMU!
0368 C43F           759 	ldb	rh4, #%3f 	!nonsegmented, Data-MMU!
                    760 
036A 93E3           761 putm1:	push	@rr14, r3
036C AD64           762 	ex	r4, r6
036E AD75           763 	ex	r5, r7
0370 DFEF           764 	calr	mmu3b
0372 97E3           765 	pop	r3, @rr14
0374 A112           766 	ld	r2, r1
0376 7600  8000'    767 	lda	rr0, ERROR	!Fehleradresse!
037A 0294' 
037C 5D00  8100'    768 	ldl	_nofault, rr0
0380 000C' 
0382 A121           769 	ld	r1, r2
0384 BB41  0360     770 	ldir	@rr6, @rr4, r3	!Speicherbereich kopieren (wordweise)!
0388 9222           771 	subl	rr2, rr2
038A 5D02  8100'    772 	ldl	_nofault, rr2
038E 000C' 
0390 7D1A           773 	ldctl	fcw, r1
0392 9E08           774 	ret	
0394                775 end putmem
                    776 
                    777   internal
                    778 
0394                779 mmu3b procedure
                    780     entry
0394 7D12           781 	ldctl	r1, fcw
0396 0606  7F7F     782 	andb	rh6, #%7f
039A 7C00           783 	di	vi,nvi
039C 4A06  8100'    784 	cpb	rh6, _seg3b
03A0 0010' 
03A2 EE03           785 	jr	nz, mmu0
03A4 2106  3B00     786 	ld	r6, #%3b00
03A8 9E08           787 	ret
                    788 
03AA 6E06  8100'    789 mmu0:	ldb	_seg3b, rh6
03AE 0010' 
03B0 93E4           790 	push	@rr14, r4
03B2 2104  01FA     791 	ld	r4, #DATA_MMU+%0100	!DATA-MMU fuer Segmentnr. 0-63!
03B6 0A06  4040     792 	cpb	rh6, #%40
03BA E104           793 	jr	lt, mmu1
03BC 2104  01F6     794 	ld	r4, #STACK_MMU+%0100	!STACK-MMU fuer Segmentnr. 64-127!
03C0 0606  3F3F     795 	andb	rh6, #%3f
                    796 
03C4 7602  8100'    797 mmu1:	lda	rr2, MMUINIT
03C8 0018' 
03CA 2E26           798 	ldb	@rr2, rh6
03CC 3A23  0048     799 	soutib	@r4, @rr2, r0	!Write SAR mit Segmentnummer <rh6>!
03D0 C40B           800 	ldb	rh4, #%0B	!Read SDR!
03D2 BD04           801 	ldk	r0, #4		!4 Byte einlesen!
03D4 3A41  0020     802 	sinirb	@rr2, @r4, r0	!Read SDR des Segments!
03D8 AB30           803 	dec	r3
03DA 2028           804 	ldb	rl0, @rr2	!rl0:=Attribut-Feld!
03DC 0608  2424     805 	andb	rl0, #%24	!alle Flags (ausser CPUI und DIRW) loeschen!
03E0 2E28           806 	ldb	@rr2, rl0	!geaendertes Attribut-Feld zurueckspeichern!
03E2 AB32           807 	dec	r3, #3		!rr2 zeigt auf MMUINIT!
                    808 
03E4 2106  3B00     809 	ld	r6, #%3b00
03E8 3A67  01FC     810 	soutb	CODE_MMU+%0100, rh6	!Write SAR Segnr. %3B!
                    811 
03EC 2104  0BFC     812 	ld	r4, #CODE_MMU+%0B00	!Write SDR!
03F0 BD04           813 	ldk	r0, #4
03F2 3A23  0040     814 	sotirb	@r4, @rr2, r0		!Write SDR des Segments %3B!
03F6 97E4           815 	pop	r4, @rr14
03F8 9E08           816 	ret
03FA                817 end mmu3b
                    818 
                    819   global
                    820 
                    821 !------------------------------------------------------------------------------
                    822 int	copyin ((long)srcaddr, (long)dstaddr, count)
                    823 Speicherbereich kopieren von User-Data/Stack-Bereich nach Kernel-Data/Stack-
                    824 Bereich
                    825 Input:	rr6 - Quelladresse
                    826     	rr4 - Zieladresse
                    827  	r3  - Byteanzahl
                    828 Output:	r2  - 0, wenn kein Fehler
                    829               -1, wenn Fehler
                    830 ------------------------------------------------------------------------------!
03FA                831 _copyin procedure
                    832     entry
03FA 93E3           833 	push	@rr14, r3
03FC D035           834 	calr	mmu3b
03FE 97E3           835 	pop	r3, @rr14
0400 E812           836 	jr	COPY
0402                837 end _copyin
                    838 
                    839 !------------------------------------------------------------------------------
                    840 int	copyiin (srcaddr, (long)dstaddr, count)
                    841 Speicherbereich kopieren von User-Instruction-Bereich (nichtsegmentierte User-
                    842 Programme; CODE-MMU, Segment %3F) nach Kernel-Data/Stack-Bereich
                    843 Input:	r7 -  Quelladresse (Offsetadresse)
                    844     	rr4 - Zieladresse
                    845  	r3  - Byteanzahl
                    846 Output:	r2  - 0, wenn kein Fehler
                    847               -1, wenn Fehler
                    848 ------------------------------------------------------------------------------!
0402                849 _copyiin procedure
                    850     entry
0402 7D12           851 	ldctl	r1, fcw
0404 2106  3F00     852 	ld	r6, #%3f00	!Segmentnummer!
0408 7C00           853 	di	vi,nvi
040A E80D           854 	jr	COPY		!Bytes kopieren!
040C                855 end _copyiin
                    856 
                    857 !------------------------------------------------------------------------------
                    858 int	copyout ((long)srcaddr, (long)dstaddr, count)
                    859 Speicherbereich kopieren von Kernel-Data/Stack-Bereich nach User-Data/Stack-
                    860 Bereich
                    861 Input:	rr6 - Quelladresse
                    862     	rr4 - Zieladresse
                    863  	r3  - Byteanzahl
                    864 Output:	r2  - 0, wenn kein Fehler
                    865               -1, wenn Fehler
                    866 ------------------------------------------------------------------------------!
040C                867 _copyout procedure
                    868     entry
040C 93E3           869 	push	@rr14, r3
040E AD64           870 	ex	r4, r6
0410 AD75           871 	ex	r5, r7
0412 D040           872 	calr	mmu3b
0414 AD64           873 	ex	r4, r6
0416 AD75           874 	ex	r5, r7
0418 97E3           875 	pop	r3, @rr14
041A E805           876 	jr	COPY
041C                877 end _copyout
                    878 
                    879 !------------------------------------------------------------------------------
                    880 int	copyiout ((long)srcaddr, dstaddr, count)
                    881 Speicherbereich kopieren von Kernel-Data/Stack-Bereich nach User-Instruction-
                    882 Bereich (nichtsegmentierte User-Programme; CODE-MMU, Segment %3F)
                    883 Input:	rr6 - Quelladresse
                    884     	r5  - Zieladresse (Offsetadresse)
                    885  	r4  - Byteanzahl
                    886 Output:	r2  - 0, wenn kein Fehler
                    887               -1, wenn Fehler
                    888 ------------------------------------------------------------------------------!
041C                889 _copyiout procedure
                    890     entry
041C 7D12           891 	ldctl	r1, fcw
041E A143           892 	ld	r3, r4		!r3:=Byteanzahl!
0420 2104  3F00     893 	ld	r4, #%3f00	!Segmentnummer!
0424 7C00           894 	di	vi,nvi
                    895 COPY:
0426 A112           896 	ld	r2, r1
0428 7600  8000'    897 	lda	rr0, ERROR	!Fehleradresse!
042C 0294' 
042E 5D00  8100'    898 	ldl	_nofault, rr0
0432 000C' 
0434 A121           899 	ld	r1, r2
                    900 
0436 0B03  000A     901 	cp	r3, #10		!r3:=Byteanzahl!
043A E710           902 	jr	c, co2
                    903 
043C A172           904 	ld	r2, r7
043E 8952           905 	xor	r2, r5
0440 A720           906 	bit	r2, #0
0442 EE0C           907 	jr	nz, co2		!Quelladr. oder Zieladr ungerade!
0444 A770           908 	bit	r7, #0
0446 E602           909 	jr	z, co1		!Quelladr. und Zieladr. gerade!
                    910 
0448 BA61  0348     911 	ldib	@rr4, @rr6, r3	!1 Byte kopieren, damit Quelladr. und
                    912 				 Zieladresse gerade wird!
044C 8D83           913 co1:	resflg	c
044E B33C           914 	rrc	r3		!Wordanzahl:=Byteanzahl/2!
0450 BB61  0340     915 	ldir	@rr4, @rr6, r3	!Speicherbereich kopieren (wordweise)!
0454 EF05           916 	jr	nc, co3
0456 BA61  0348     917 	ldib	@rr4, @rr6, r3	!1 Byte kopieren!
045A E802           918 	jr	co3
                    919 
045C BA61  0340     920 co2:	ldirb	@rr4, @rr6, r3	!Speicherbereich kopieren (byteweise)!
                    921 
0460 9222           922 co3:	subl	rr2, rr2
0462 5D02  8100'    923 	ldl	_nofault, rr2
0466 000C' 
0468 7D1A           924 	ldctl	fcw, r1
046A 9E08           925 	ret	
046C                926 end _copyiout
                    927 
                    928 !------------------------------------------------------------------------------
                    929 int	bcopy ((long)srcaddr, (long)dstaddr, count)
                    930 Speicherbereich kopieren von Kernel-Data/Stack-Bereich nach Kernel-Data/Stack-
                    931 Bereich 
                    932 Input:	rr6 - Quelladresse
                    933     	rr4 - Zieladresse
                    934  	r3  - Byteanzahl
                    935 Output:	r2 := 0, d.h. kein Fehler
                    936               -1, wenn Fehler
                    937 ------------------------------------------------------------------------------!
046C                938 _bcopy procedure
                    939     entry
046C 0B03  000A     940 	cp	r3, #10		!r3:=Byteanzahl!
0470 E711           941 	jr	c, bc2
                    942 
0472 A172           943 	ld	r2, r7
0474 8952           944 	xor	r2, r5
0476 A720           945 	bit	r2, #0
0478 EE0D           946 	jr	nz, bc2		!Quelladr. oder Zieladr ungerade!
047A A770           947 	bit	r7, #0
047C E602           948 	jr	z, bc1		!Quelladr. und Zieladr. gerade!
                    949 
047E BA61  0348     950 	ldib	@rr4, @rr6, r3	!1 Byte kopieren, damit Quelladr. und
                    951 				 Zieladresse gerade wird!
0482 8922           952 bc1:	xor	r2, r2
0484 8D83           953 	resflg	c
0486 B33C           954 	rrc	r3		!Wordanzahl:=Byteanzahl/2!
0488 BB61  0340     955 	ldir	@rr4, @rr6, r3	!Speicherbereich kopieren (wordweise)!
048C 9E0F           956 	ret	nc
048E BA61  0348     957 	ldib	@rr4, @rr6, r3	!1 Byte kopieren!
0492 9E08           958 	ret
                    959 
0494 BA61  0340     960 bc2:	ldirb	@rr4, @rr6, r3	!Speicherbereich kopieren (byteweise)!
0498 8922           961 	xor	r2, r2
049A 9E08           962 	ret	
049C                963 end _bcopy
                    964 
                    965 !------------------------------------------------------------------------------
                    966 	bzero ((long)addr, count)
                    967 Speicherbereich loeschen (Kernel-Data/Stack-Bereich)
                    968 Input:	rr6 - Speicheranfangsadresse
                    969 	r5  - Byteanzahl
                    970 ------------------------------------------------------------------------------!
049C                971 _bzero procedure
                    972     entry
049C 9462           973 	ldl	rr2, rr6
049E A770           974 	bit	r7, #0
04A0 EE0B           975 	jr	nz, bz1
04A2 A750           976 	bit	r5, #0
04A4 EE09           977 	jr	nz, bz1
                    978 
04A6 0D68           979 	clr	@rr6		!Word-weise!
04A8 AB51           980 	dec	r5, #2
04AA 9E06           981 	ret	z
                    982 
04AC A971           983 	inc	r7, #2
04AE 8D83           984 	resflg	c
04B0 B35C           985 	rrc	r5		!Wordanzahl:=Byteanzahl/2!
04B2 BB21  0560     986 	ldir	@rr6, @rr2, r5
04B6 9E08           987 	ret	
                    988 
04B8 0C68           989 bz1:	clrb	@rr6		!Byte-weise!
04BA AB50           990 	dec	r5
04BC 9E06           991 	ret	z
                    992 
04BE 9462           993 	ldl	rr2, rr6
04C0 A970           994 	inc	r7
04C2 BA21  0560     995 	ldirb	@rr6, @rr2, r5
04C6 9E08           996 	ret	
04C8                997 end _bzero
                    998 
                    999 !------------------------------------------------------------------------------
                   1000 	ramtest (seg)
                   1001 Speichertest ueber 64KByte im Segment seg
                   1002 Input:	r7 - Segment
                   1003 	r6 - flag, 1 = RAM-Test, 0 = nur RAM mit 0 fuellen
                   1004 Output:	r2 := 0, d.h. kein Fehler
                   1005               -1, wenn Fehler
                   1006 ------------------------------------------------------------------------------!
04C8               1007 _ramtest procedure
                   1008     entry
04C8 A165          1009 	ld	r5, r6
04CA A176          1010 	ld	r6, r7
04CC BD70          1011 	ldk	r7, #0
04CE 8555          1012 	or	r5, r5
04D0 E607          1013 	jr	z,rt0
04D2 2104  5555    1014 	ld	r4, #%5555
04D6 DFEF          1015 	calr	rt
04D8 EE0D          1016 	jr	nz, rterr
04DA 8D40          1017 	com	r4
04DC DFF2          1018 	calr	rt
04DE EE0A          1019 	jr	nz, rterr
04E0 BD40          1020 rt0:	ldk	r4, #0
04E2 2105  7FFF    1021 rt1:	ld	r5, #%7fff
04E6 2F64          1022 	ld	@rr6, r4
04E8 9462          1023 	ldl	rr2, rr6
04EA A971          1024 	inc	r7, #2
04EC BB21  0560    1025 	ldir	@rr6, @rr2, r5
04F0 BD20          1026 	ldk	r2, #0
04F2 9E08          1027 	ret
04F4 2102  FFFF    1028 rterr:	ld	r2, #-1
04F8 9E08          1029 	ret
                   1030 
04FA D00D          1031 rt:	calr	rt1
04FC 2105  8000    1032 	ld	r5, #%8000
0500 0B64          1033 rtloop:	cp	r4, @rr6
0502 9E0E          1034 	ret	nz
0504 A971          1035 	inc	r7, #2
0506 F584          1036 	djnz	r5, rtloop
0508 9E08          1037 	ret
050A               1038 end _ramtest
                   1039 
                   1040 !------------------------------------------------------------------------------
                   1041 	idle ()
                   1042 HALT, warten auf Interrupt
                   1043 ------------------------------------------------------------------------------!
050A               1044 _idle procedure
                   1045     entry
050A 3A86  FFB9    1046 	outb	LOFF, rl0	!LED lbolt aus!
050E 7D12          1047 	ldctl	r1, fcw
0510 7C04          1048 	ei	vi,nvi
0512 7A00          1049 	halt	
0514               1050 end _idle			!Weiterlauf bei _waitloc!
                   1051 
                   1052 !------------------------------------------------------------------------------
                   1053 	waitloc ()
                   1054 Programmfortsetzung nach Interrupt (_idle)
                   1055 ------------------------------------------------------------------------------!
0514               1056 _waitloc procedure
                   1057     entry
0514 3A86  FFD9    1058 	outb	LON, rl0	!LED lbolt ein!
0518 7D1A          1059 	ldctl	fcw, r1
051A 9E08          1060 	ret	
051C               1061 end _waitloc
                   1062 
                   1063 !------------------------------------------------------------------------------
                   1064 int	save ((long)pregbuf)
                   1065 Save Prozess
                   1066 Retten Register r8-r15 eines Prozesses sowie Rueckkehradresse
                   1067 Input:	rr6 - Anfangsadresse des Speicherbereiches fuer die geretteten
                   1068 	      Werte (9 Word)
                   1069 Output:	r2 := 0
                   1070 ------------------------------------------------------------------------------!
051C               1071 _save procedure
                   1072     entry
051C 95E4          1073 	popl	rr4, @rr14
051E 1C69  0807    1074 	ldm	@rr6, r8, #8
0522 3764  0010    1075 	ldl	rr6(#%0010), rr4
0526 8922          1076 	xor	r2, r2
0528 1E48          1077 	jp	@rr4
052A               1078 end _save
                   1079 
                   1080 !------------------------------------------------------------------------------
                   1081 int	resume (???, (long)pregbuf)
                   1082 Zurueckspeichern Register r8-r15 eines Prozesses und Sprung zur Rueckkehr-
                   1083 adresse (siehe save)
                   1084 Input:	r7  - ???
                   1085 	rr4 - Anfangsadresse des Speicherbereiches mit den geretteten
                   1086 	      Werten (9 Word)
                   1087 Output: r2 := 1
                   1088 ------------------------------------------------------------------------------!
052A               1089 _resume procedure
                   1090     entry
052A 7D62          1091 	ldctl	r6, fcw
052C 0107  FF0A    1092 	add	r7, #-%00F6
0530 7C00          1093 	di	vi,nvi
0532 C03E          1094 	ldb	rh0, #%3e
0534 3A07  01FC    1095 	soutb	CODE_MMU+%0100, rh0	!Write SAR mit Segment-Nr. %3E!
0538 3A77  08FC    1096 	soutb	CODE_MMU+%0800, rh7	!rite Basisadressenfeld!
053C 3AF7  08FC    1097 	soutb	CODE_MMU+%0800, rl7
0540 1C41  0807    1098 	ldm	r8, @rr4, #8		!zurueckspeichern Register r8-r15!
0544 7D6A          1099 	ldctl	fcw, r6
0546 3546  0010    1100 	ldl	rr6, rr4(#%0010)	!rr6 := Rueckkehradresse!
054A BD21          1101 	ldk	r2, #1
054C 1E68          1102 	jp	@rr6
054E               1103 end _resume
                   1104 
                   1105 !------------------------------------------------------------------------------
                   1106 int	evi ()
                   1107 Interupt zulassen
                   1108 Output:	r2 - Stand FCW vor (ei vi)
                   1109 ------------------------------------------------------------------------------!
054E               1110 _evi procedure
                   1111     entry
054E 7D22          1112 	ldctl	r2, fcw
0550 7C04          1113 	ei	vi, nvi
0552 9E08          1114 	ret	
0554               1115 end _evi
                   1116 
                   1117 !------------------------------------------------------------------------------
                   1118 int	dvi ()
                   1119 Interrupt sperren
                   1120 Output:	r2 - Stand FCW vor (di vi)
                   1121 ------------------------------------------------------------------------------!
0554               1122 _dvi procedure
                   1123     entry
0554 7D22          1124 	ldctl	r2, fcw
0556 7C00          1125 	di	vi, nvi
0558 9E08          1126 	ret	
055A               1127 end _dvi
                   1128 
                   1129 !------------------------------------------------------------------------------
                   1130 	rvi (FCW)
                   1131 FCW laden
                   1132 Input:	r7 - Wert fuer FCW
                   1133 ------------------------------------------------------------------------------!
055A               1134 _rvi procedure
                   1135     entry
055A 7D7A          1136 	ldctl	fcw, r7
055C 9E08          1137 	ret	
055E               1138 end _rvi
                   1139 
                   1140 !------------------------------------------------------------------------------
                   1141 	copyseg (srcaddr, dstaddr)
                   1142 Kopieren von 256 Byte (1 Click) zwischen zwei physischen Adressbereichen
                   1143 Input:	r7 - Quelladresse
                   1144 	r6 - Zieladresse
                   1145 ------------------------------------------------------------------------------!
055E               1146 _copyseg procedure
                   1147     entry
055E 7D02          1148 	ldctl	r0, fcw
0560 2102  3C00    1149 	ld	r2, #%3c00
0564 8333          1150 	sub	r3, r3
0566 2104  3D00    1151 	ld	r4, #%3d00
056A A135          1152 	ld	r5, r3
056C 2101  0080    1153 	ld	r1, #%0080
0570 7C00          1154 	di	vi,nvi
0572 3A27  01FC    1155 	soutb	CODE_MMU+%0100, rh2	!Write SAR mit Segmentnr. %3C!
0576 3A77  08FC    1156 	soutb	CODE_MMU+%0800, rh7	!Write Basisadressen-Feld!
057A 3AF7  08FC    1157 	soutb	CODE_MMU+%0800, rl7
057E 3A47  01FC    1158 	soutb	CODE_MMU+%0100, rh4	!Write SAR mit Segmentnr. %3D!
0582 3A67  08FC    1159 	soutb	CODE_MMU+%0800, rh6	!Write Basisadressen-Feld!
0586 3AE7  08FC    1160 	soutb	CODE_MMU+%0800, rl6
058A BB21  0140    1161 	ldir	@rr4, @rr2, r1		!%80 Words (%100 Bytes) kopieren!
058E 7D0A          1162 	ldctl	fcw, r0
0590 9E08          1163 	ret	
0592               1164 end _copyseg
                   1165 
                   1166 !------------------------------------------------------------------------------
                   1167 	clearseg (addr)
                   1168 Loeschen von 256 Byte (1 Click) eines physischen Adressbereiches
                   1169 Input:	r7 - Anfangsadresse des Speicherbereiches
                   1170 ------------------------------------------------------------------------------!
0592               1171 _clearseg procedure
                   1172     entry
0592 7D02          1173 	ldctl	r0, fcw
0594 2102  3C00    1174 	ld	r2, #%3c00
0598 8333          1175 	sub	r3, r3
059A A124          1176 	ld	r4, r2
059C BD52          1177 	ldk	r5, #2
059E 2101  007F    1178 	ld	r1, #%007f
05A2 7C00          1179 	di	vi,nvi
05A4 3A27  01FC    1180 	soutb	CODE_MMU+%0100, rh2	!Write SAR mit Segmentnr. %3C!
05A8 3A77  08FC    1181 	soutb	CODE_MMU+%0800, rh7	!Write Basisadressenfeld!
05AC 3AF7  08FC    1182 	soutb	CODE_MMU+%0800, rl7
05B0 0D28          1183 	clr	@rr2
05B2 BB21  0140    1184 	ldir	@rr4, @rr2, r1		!%80 Words loeschen!
05B6 7D0A          1185 	ldctl	fcw, r0
05B8 9E08          1186 	ret	
05BA               1187 end _clearseg
                   1188 
                   1189 !------------------------------------------------------------------------------
                   1190 	otirb (ioaddr, (long)memaddr, size)
                   1191 OTIRB-Befehl als Funktion in C
                   1192 Input:	r7  - Portadresse
                   1193 	rr4 - Speicheranfangsadresse
                   1194 	r3  - Anzahl der auszugebenden Bytes
                   1195 ------------------------------------------------------------------------------!
05BA               1196 _otirb procedure
                   1197    entry
05BA 3A42  0370    1198 	otirb	@r7, @rr4, r3
05BE 9E08          1199 	ret	
05C0               1200 end _otirb
                   1201 
                   1202 !------------------------------------------------------------------------------
                   1203 	outb (ioaddr, (char)val)
                   1204 OUTB-Befehl als Funktion in C
                   1205 Input:	r7  - Portadresse
                   1206 	rl6 - auszugebendes Datenbyte
                   1207 ------------------------------------------------------------------------------!
05C0               1208 _outb procedure
                   1209     entry
05C0 3E7E          1210 	outb	@r7, rl6
05C2 9E08          1211 	ret	
05C4               1212 end _outb
                   1213 
                   1214 !------------------------------------------------------------------------------
                   1215 int	inb (ioaddr)
                   1216 INB-Befehl als Funktion in C
                   1217 Input:	r7  - Portadresse
                   1218 Output:	rl2 - eingelesenes Byte
                   1219 	rh2 := 0
                   1220 ------------------------------------------------------------------------------!
05C4               1221 _inb procedure
                   1222     entry
05C4 3C7A          1223 	inb	rl2, @r7
05C6 8822          1224 	xorb	rh2, rh2
05C8 9E08          1225 	ret	
05CA               1226 end _inb
                   1227 
                   1228 !------------------------------------------------------------------------------
                   1229 	out (ioaddr, (int)val)
                   1230 OUT-Befehl als Funktion in C
                   1231 Input:	r7  - Portadresse
                   1232 	r6 - auszugebendes Datenwort
                   1233 ------------------------------------------------------------------------------!
05CA               1234 _out procedure
                   1235     entry
05CA 3F76          1236 	out	@r7, r6
05CC 9E08          1237 	ret	
05CE               1238 end _out
                   1239 
                   1240 !------------------------------------------------------------------------------
                   1241 int	in (ioaddr)
                   1242 IN-Befehl als Funktion in C
                   1243 Input:	r7 - Portadresse
                   1244 Output:	r2 - eingelesenes Datenwort
                   1245 ------------------------------------------------------------------------------!
05CE               1246 _in procedure
                   1247     entry
05CE 3D72          1248 	in	r2, @r7
05D0 9E08          1249 	ret	
05D2               1250 end _in
                   1251 
                   1252 !------------------------------------------------------------------------------
                   1253 	ltol3 ((long)dstaddr, (long)srcaddr, count)
                   1254 Konvertiert eine Liste von 4-Byte-Zahlen (srcaddr zeigt darauf) 
                   1255 in eine Liste von 3-Byte-Zahlen (dstaddr zeigt darauf)
                   1256 Input:	rr6 - Zieladresse
                   1257 	rr4 - Quelladresse
                   1258 	r3  - Datenanzahl (Anzahl der 4-Byte-Zahlen)
                   1259 ------------------------------------------------------------------------------!
05D2               1260 _ltol3 procedure
                   1261      entry
05D2 A950          1262 	inc	r5
05D4 BD23          1263 	ldk	r2, #3
05D6 BA41  0260    1264 	ldirb	@rr6, @rr4, r2
05DA F385          1265 	djnz	r3, _ltol3
05DC 9E08          1266 	ret	
05DE               1267 end _ltol3
                   1268 
                   1269 !------------------------------------------------------------------------------
                   1270 	l3tol ((long)dstaddr, (long)srcaddr, count)
                   1271 Konvertiert eine Liste von 3-Byte-Zahlen (srcaddr zeigt darauf)
                   1272 in eine Liste von 4-Byte-Zahlen (dstaddr zeigt darauf)
                   1273 Input:	rr6 - Zieladresse
                   1274 	rr4 - Quelladresse
                   1275 	r3  - Datenanzahl (Anzahl der 3-Byte-Zahlen)
                   1276 ------------------------------------------------------------------------------!
05DE               1277 _l3tol procedure
                   1278     entry
05DE 0C68          1279 	clrb	@rr6
05E0 A970          1280 	inc	r7
05E2 BD23          1281 	ldk	r2, #3
05E4 BA41  0260    1282 	ldirb	@rr6, @rr4, r2
05E8 F386          1283 	djnz	r3, _l3tol
05EA 9E08          1284 	ret	
05EC               1285 end _l3tol
                   1286 
                   1287 !------------------------------------------------------------------------------
                   1288 	printf (parm1 parm2 ...)
                   1289 Entry fuer printf (in prf.c)
                   1290 Parameter in Stack bringen
                   1291 ------------------------------------------------------------------------------!
05EC               1292 _printf procedure
                   1293     entry
05EC 6DF2  0000    1294 	ex	r2, _stkseg+%2(sp)
05F0 0002* 
05F2 2DE3          1295 	ex	r3, @rr14
05F4 AD32          1296 	ex	r2, r3
05F6 93E4          1297 	push	@rr14, r4
05F8 93E5          1298 	push	@rr14, r5
05FA 94E4          1299 	ldl	rr4, rr14
05FC 91E2          1300 	pushl	@rr14, rr2
05FE 5F00  0000    1301 	call	_printfv
0602 0000* 
0604 14E2          1302 	ldl	rr2, @rr14
0606 A9FB          1303 	inc	sp, #12		!Korrektur Stackpointer!
0608 1E28          1304 	jp	@rr2		!Return!
060A               1305 end _printf
                   1306 
                   1307 !------------------------------------------------------------------------------
                   1308 ???	prsp (???)
                   1309 ------------------------------------------------------------------------------!
060A               1310 _prsp procedure
                   1311     entry
060A 94E6          1312 	ldl	rr6, rr14
060C 2105  0010    1313 	ld	r5, #%0010
0610 5F00  0000    1314 	call	_printn
0614 0000* 
0616 9E08          1315 	ret	
0618               1316 end _prsp
                   1317 
                   1318 !------------------------------------------------------------------------------
                   1319 ???	handler (???)
                   1320 ------------------------------------------------------------------------------!
0618               1321 _handler procedure
                   1322     entry
0618 9482          1323 	ldl	rr2, rr8
061A 9E08          1324 	ret	
061C               1325 end _handler
                   1326 
                   1327 !------------------------------------------------------------------------------
                   1328 	sc ()
                   1329 System-Call "exit"
                   1330 ------------------------------------------------------------------------------!
061C               1331 _sc procedure
                   1332     entry
061C 7F01          1333 	sc	#1	!exit!
061E 9E08          1334 	ret	
0620               1335 end _sc
                   1336 
                   1337 !------------------------------------------------------------------------------
                   1338 (keine Operation bei System ohne Floating Point Prozessor)
                   1339 ------------------------------------------------------------------------------!
0620               1340 _fsetregs procedure
                   1341     entry
0620 9E08          1342 	ret
0622               1343 end _fsetregs
                   1344 end mch

   0 errors
Assembly complete
