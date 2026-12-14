

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Modul mch.s
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:11
                     11 	Version:	1.2
                     12  
                     13 *******************************************************************************
                     14  
                     15 	Boot Proceduren die nicht in C geschrieben werden
                     16 	koennen.
                     17  
                     18 *******************************************************************************
                     19 ******************************************************************************!
                     20  
                     21 
                     22  
                     23 mch_s module
                     24 
                     25 $nonsegmented
                     26 
                     27   external
                     28  
                     29 	_bsbase long
                     30 	_currclk word
                     31 	_isseg word
                     32 	_manboot word
                     33 	_serial long
                     34 	_numterm word
                     35 	_buffer array [%200 byte]
                     36  
                     37  
                     38   constant
                     39  
                     40 	SCR := %FFC1
                     41 	SBR := %FFC9
                     42 	NBR := %FFD1
                     43 	LOFF := %FFB9
                     44 	LON :=  %FFD9
                     45 
                     46   constant
                     47  
                     48 	STACK_MMU := %00F6
                     49 	DATA_MMU := %00FA
                     50 	CODE_MMU := %00FC
                     51 
                     52   constant
                     53  
                     54 	SEGMENT_00 := %0000
                     55 	SEGMENT_03 := %0003
                     56 	SEGMENT_62 := %003E
                     57 	SEGMENT_63 := %003F
                     58  
                     59 	BREAK := %00
                     60 	STACK := %F800
                     61 	MEMBOOT:= %0300		!030000 Beginn boot im RAM!
                     62  
                     63   constant	!System Calls!
                     64  
                     65 	TTIN  := %04
                     66 	TTWR  := %06
                     67 	DISK  := %1E
                     68 	FDISK := %24
                     69  
                     70  
                     71  
                     72   global
                     73  
0000 00FC            74 	_codemmu word := CODE_MMU
0002 00FA            75 	_datammu word := DATA_MMU
0004 00F6            76 	_stakmmu word := STACK_MMU
0006 003F            77 	_myseg word   := SEGMENT_63	!Segm Nr boot Progr!
0008 003E            78 	_srcseg word  := SEGMENT_62
000A 0000            79 	_hisseg word  := SEGMENT_00	!Segm Nr fuer nichtseg Progr!
                     80  
000C 0000  0000      81 	_ups	long := 0	!User Programm Status 4 word!
0010 0000  0000      82 	_entry	long := 0
                     83  
                     84   internal
                     85  
0014                 86 	SYSADR array [11 word]
                     87  
                     88  
                     89 !*------------------------------------------ Proceduren ---------------------*!
                     90  
                     91  
                     92 !Programm Boot wird in Segment 0 geladen und dann nach Segment 63 umgeladen!
                     93 !Segment 0 ab Adresse %8000, Monitor liegt ab %0000!
                     94  
                     95   global
                     96  
0000                 97     start procedure
                     98       entry
0000 E841            99 	jr	start1
0002                100     end start
                    101  
                    102 !*---------------------------------------------------------------------------*!
                    103 !*
                    104  * System Entry Point
                    105  * Fuer unter boot laufende Anwenderprogramme koennen
                    106  * ueber einen call <SEGMENT_63>%8002 die Funktionen aus dem
                    107  * Modul sys.c benutzt werden.
                    108  * Anwenderprogramme muessen dann aber im nichtsegmentierten
                    109  * Mode laufen
                    110  * Input: in r1 Funktionsnummer, ab r7 abwaerts die Parameter
                    111  *!
                    112 !*---------------------------------------------------------------------------*!
                    113  
                    114 !$segmented!
                    115  
0002                116     sysentry procedure
                    117       entry
0002 2100  5800     118 	ld	r0,#%5800
0006 7D0A           119 	ldctl	FCW, r0
                    120  
                    121 !$nonsegmented!
                    122  
0008 93F1           123 	push	@r15, r1
000A 0A09  0101     124 	cpb	rl1, #1		!read ?!
000E EE04           125 	jr	nz, sys0
0010 93F6           126 	push	@r15, r6
0012 7606  0000*    127 	lda	r6, _buffer
0016 E81F           128 	jr	sys4
                    129  
0018 0A09  0202     130 sys0:	cpb	rl1, #2		!write ?!
001C EE04           131 	jr	nz, sys1
001E A164           132 	ld	r4, r6		!quell adr!
0020 7606  0000*    133 	lda	r6, _buffer
0024 E806           134 	jr	sys2
                    135  
0026 0A09  0303     136 sys1:	cpb	rl1, #3		!open ?!
002A EE14           137 	jr	nz, sys3
002C A174           138 	ld	r4, r7
002E 7607  0000*    139 	lda	r7, _buffer
                    140  
0032 91F6           141 sys2:	pushl	@r15, rr6
0034 93F5           142 	push	@r15, r5
0036 93F3           143 	push	@r15, r3
0038 93F1           144 	push	@r15, r1
003A 6107  0006'    145 	ld	r7, _myseg	!Zielsegm!
003E 6105  000A'    146 	ld	r5, _hisseg	!Quellsegm!
0042 7606  0000*    147 	lda	r6, _buffer	!Quell offset!
0046 2103  0200     148 	ld	r3, #%200	!laenge!
004A DF2B           149 	calr	_scopy
004C 97F1           150 	pop	r1, @r15
004E 97F3           151 	pop	r3, @r15
0050 97F5           152 	pop	r5, @r15
0052 95F6           153 	popl	rr6, @r15
                    154  
0054 93F6           155 sys3:	push	@r15, r6
0056 8099           156 sys4:	addb	rl1, rl1
0058 C100           157 	ldb	rh1, #0
005A 6111  0014'    158 	ld	r1, SYSADR(r1)
005E 1F10           159 	call	@r1		!call sys programm!
                    160  
0060 97F6           161 	pop	r6, @r15
0062 97F1           162 	pop	r1, @r15
0064 0A09  0101     163 	cpb	rl1, #1		!read ?!
0068 EE09           164 	jr	nz, sys5
                    165  
006A 6107  000A'    166 	ld	r7, _hisseg	!user segment nr!
006E 6105  0006'    167 	ld	r5, _myseg
0072 7604  0000*    168 	lda	r4, _buffer
0076 2103  0200     169 	ld	r3, #%200	!laenge!
007A DF43           170 	calr	_scopy		!move ins user segment!
                    171  
007C 2100  C000     172 sys5:	ld	r0, #%C000
0080 7D0A           173 	ldctl	FCW, r0
                    174  
                    175 !$segmented!
                    176  
0082 9E08           177 	ret
0084                178     end sysentry
                    179  
                    180 !*---------------------------------------------------------------------------*!
                    181 !*
                    182  * Start des Boot Programms, Initialisierung MMU's und Break Register
                    183  * Boot Programm von Segment 0 nach Segment 63 umladen
                    184  * Aufruf von main im Modul boot, Absprung zu einem geladenen
                    185  * Anwenderprogramm
                    186  *!
                    187 !*---------------------------------------------------------------------------*!
                    188  
                    189 !$nonsegmented!
                    190  
                    191   internal
                    192  
0084                193     start1 procedure
                    194       entry
0084 2100  4000     195 	ld	r0, #%4000	!Nichtsegm. & System Mode!
0088 7D0A           196 	ldctl	FCW, r0		!setzen!
008A 210F  F800     197 	ld	r15, #STACK	!Stack offset setzen!
                    198  
                    199 !init ports und MMU!
                    200 !Befehl 15: Set all cpu Inhibit Flags = alle Segmente fuer CPU gesperrt!
                    201 !fuer alle 3 MMU's!
008E 3A87  15FC     202 	soutb	%1500+CODE_MMU, rl0
0092 3A87  15FA     203 	soutb	%1500+DATA_MMU, rl0
0096 3A87  15F6     204 	soutb	%1500+STACK_MMU, rl0
                    205  
                    206 !Descriptor Counter Register = 0!
                    207 != Zugriff auf hoeherwertiges Byte des Basisadr Feldes!
009A BD00           208 	ldk	r0, #%0
009C 3A87  20FC     209 	soutb	%2000+CODE_MMU, rl0
00A0 3A87  20FA     210 	soutb	%2000+DATA_MMU, rl0
00A4 3A87  20F6     211 	soutb	%2000+STACK_MMU, rl0
                    212  
00A8 C800           213 	ldb	rl0, #BREAK
00AA 3A86  FFC9     214 	outb	SBR, rl0
00AE 3A86  FFD1     215 	outb	NBR, rl0
                    216  
00B2 91F6           217 	pushl	@r15, rr6	!ZBOOT Parameter retten!
00B4 91F4           218 	pushl	@r15, rr4
                    219  
                    220 !Aufbau von MMU init Daten im Stack!
00B6 0DF9  FF00     221 	push	@r15, #%FF00	!FF+1 *256 = Laenge des Segmentes (64k)!
                    222 				!00 = Attribute (Reset CPU Inhibit)!
00BA 0DF9  0000     223 	push	@r15, #%0000	!Basisadr = 000000!
00BE BD60           224 	ldk	r6, #SEGMENT_00	!fuer Segment 0!
00C0 A1F5           225 	ld	r5, r15		!Adr Daten im Stack!
00C2 DF7D           226 	calr	init_mmus	!Ausgabe an alle 3 MMU'S!
                    227  
00C4 0DF5  0300     228 	ld	@r15, #MEMBOOT	!Basisadr 030000, Laenge,Attribute wie vor!
                    229 				!Beginn der echten MEM Adr fuer boot!
00C8 2106  003F     230 	ld	r6, #SEGMENT_63
00CC A1F5           231 	ld	r5, r15
00CE DF83           232 	calr	init_mmus
                    233  
00D0 A9F3           234 	inc	r15, #%04
                    235  
                    236 !Monitor und Boot programm von segment 0 nach 03!
00D2 2107  0003     237 	ld	r7, #SEGMENT_03
00D6 BD60           238 	ldk	r6, #%0
00D8 A165           239 	ld	r5, r6
00DA A164           240 	ld	r4, r6
00DC 7603  0000*    241 	lda	r3, _edata	!Beginn bss!
00E0 DF76           242 	calr	_scopy		!Transfer Boot!
                    243  
00E2 95F4           244 	popl	rr4, @r15	!Rueckladen ZBOOT Parameter!
00E4 95F6           245 	popl	rr6, @r15
                    246  
                    247 !MMU's scharf machen!
                    248  
00E6 C8D1           249 	ldb	rl0, #%D1	!Mode Register!
                    250 				!Identification fuer Segmentrap AD8+1!
                    251 				!untere 64 Segment Nummern!
                    252 				!MMU Translate (Adressbildung) ein!
                    253 				!MMU aktiv!
                    254 				!MMU nur im System Mode (MST=1, NMS=0)!
                    255 				!aktiv, N/S pin wird aber fuer Chipselekt!
                    256 				!benutzt!
00E8 3A87  00FC     257 	soutb	CODE_MMU, rl0
00EC A900           258 	inc	r0, #%01
00EE 3A87  00FA     259 	soutb	DATA_MMU, rl0	!daten D2!
                    260 				!Identifier AD8+2 sonst wie vor!
00F2 A900           261 	inc	r0, #%01
00F4 3A87  00F6     262 	soutb	STACK_MMU, rl0	!daten D3!
                    263 				!Identifier AD8+3 sonst wie vor!
                    264  
00F8 C803           265 	ldb	rl0, #%03
00FA 3A86  FFC1     266 	outb	SCR, rl0
                    267  
                    268 !Sprung ins Segment 63, (ehemals Segment 3)!
                    269  
00FE 2102  003F     270 	ld	r2, #SEGMENT_63	!segment nr 63!
0102 ACA2           271 	exb	rh2, rl2
0104 7603  0114'    272 	lda	r3, start2
0108 2100  C000     273 	ld	r0, #%C000
010C 7D0A           274 	ldctl	FCW, r0		!segmented & system mode!
                    275 !$segmented!
010E A12E           276 	ld	r14, r2		!system r14 Stackpointer segmentnr auf 63!
0110 7D2C           277 	ldctl	PSAPSEG, r2	!segm nr PSA Pointer auf 63!
0112 1E28           278 	jp	@r2		!Sprung zu start2 Segment 63!
                    279 !	jp	@rr2		segmentiert!
                    280  
                    281 !$nonsegmented!
                    282  
                    283 
                    284 !Programm wird ab hier in Segment 63 abgearbeitet!
                    285  
                    286 !in PSA Segmentnummern von 0 auf 63 aendern!
                    287  
                    288 start2:
0114 2100  4000     289 	ld	r0, #%4000
0118 7D0A           290 	ldctl	FCW, r0
                    291  
011A 7D15           292 	ldctl	r1, PSAP
011C 2100  003F     293 	ld	r0, #SEGMENT_63
0120 AC08           294 	exb	rl0, rh0
0122 CA06           295 	ldb	rl2, #6
0124 A91B           296 	inc	r1, #12
                    297 start3:
0126 2F10           298 	ld	@r1, r0
0128 A917           299 	inc	r1, #8
012A FA03           300 	dbjnz	rl2, start3
                    301  
012C CA80           302 	ldb	rl2, #128
                    303 start4:
012E 2F10           304 	ld	@r1, r0
0130 A913           305 	inc	r1, #4
0132 FA03           306 	dbjnz	rl2, start4
                    307  
0134 2100  5800     308 	ld	r0, #%5800
0138 7D0A           309 	ldctl	FCW, r0		!Nichtsegm & System mode !
                    310 				!interrupts ei!
                    311  
                    312 !init bss RAM mit %0!
013A 7601  0000*    313 	lda	r1, _edata
013E 7612  0002     314 	lda	r2, %02(r1)
0142 7600  0000*    315 	lda	r0, _end
0146 8310           316 	sub	r0, r1
0148 8D83           317 	resflg	c
014A B30C           318 	rrc	r0, #%01
014C 0D18           319 	clr	@r1
014E AB00           320 	dec	r0, #%01
0150 BB11  0020     321 	ldir	@r2, @r1, r0
                    322  
0154 5D06  0000*    323 	ldl	_serial, rr6	!Monitor Parameter speichern!
0158 6F05  0000*    324 	ld	_numterm, r5
015C 6F04  0000*    325 	ld	_manboot, r4	!0=autom. boot!
0160 BD00           326 	ldk	r0, #%0
0162 2101  0300     327 	ld	r1, #MEMBOOT
0166 B305  0008     328 	slll	rr0, #%08	!*256 030000 = Beginn boot!
016A 5D00  0000*    329 	ldl	_bsbase, rr0
016E                330     end start1	!Programm lauft nach __ret weiter!
                    331  
                    332 !*---------------------------------------------------------------------------*!
                    333 !*
                    334  * Rueckkehr aus User Programm (ueber exit in sys.c)
                    335  *!
                    336 !*---------------------------------------------------------------------------*!
                    337  
                    338   global
                    339  
016E                340     __ret procedure
                    341       entry
016E 210F  F800     342 	ld	r15, #STACK	!Systemstack!
0172 BD00           343 	ldk	r0, #0		!Basis Adr fuer MMU's init!
                    344 				!ab dieser (echten) Adresse wird ein
                    345 				User Programm geladen, currclk wird dann
                    346 				um die Laenge des Programms erhoeht!
0174 6F00  0000*    347 	ld	_currclk, r0
                    348  
0178 5F00  0000*    349 	call	_main		!Kommandoeingabe!
                    350 				!+ Programm laden zB Kern!
017C 8900           351 	xor	r0, r0
017E A101           352 	ld	r1, r0
0180 4D04  0000*    353 	test	_isseg		!0=nonsegmented 1=segmented!
0184 AF1E           354 	tcc	nz, r1
0186 B314           355 	rr	r1, #%01
0188 0501  5800     356 	or	r1, #%5800	!fcw =system mode + entsp segm mode!
018C 2104  003F     357 	ld	r4, #SEGMENT_63	!Segment Nr fuer ldps Befehl!
0190 ACC4           358 	exb	rh4, rl4
0192 7605  000C'    359 	lda	r5, _ups
0196 1D50           360 	ldl	@r5, rr0	!fuer user Programm (geladenes Prog)
                    361 				fcw setzen in _ups!
                    362  
                    363 !fuer Return zu boot den Programmstatus in den Stack!
                    364  
0198 0DF9  016E'    365 	push	@r15, #__ret	!Return Adr!
019C 93F4           366 	push	@r15, r4	!Return Segment Nr!
019E 0DF9  5800     367 	push	@r15, #%5800	!fcw fuer Return!
01A2 0DF9  0000     368 	push	@r15, #0	!unbenutzt im Prog Status!
                    369 
01A6 2103  FFFF     370 	ld	r3, #-1
01AA F381           371 wait:	djnz	r3, wait	!Warten auf letzten Interrupt!
                    372  
01AC 9448           373 	ldl	rr8, rr4
01AE 5406  0000*    374 	ldl	rr6, _serial	!Rueckladen ZBOOT Parameter!
01B2 6105  0000*    375 	ld	r5, _numterm
01B6 6104  0000*    376 	ld	r4, _manboot
01BA 6103  0000*    377 	ld	r3, _currclk	!Laenge des Programms in clicks!
01BE 2102  0000     378 	ld	r2, #0		!kein FPP!
01C2 2100  C000     379 	ld	r0, #%C000
01C6 7D0A           380 	ldctl	FCW, r0		!segment. & system mode!
                    381 !$segmented!
01C8 3980           382 	ldps	@r8
                    383 !	ldps	@rr8		segmented!
                    384 				!Sprung ins geladene Programm
                    385 				durch laden Programm Status Register
                    386 				in r8 boot Segm Nr, in r9 Adr
                    387 				von User Programm Status array!
01CA                388     end __ret
                    389 
                    390 !*---------------------------------------------------------------------------*!
                    391 !*
                    392  * Ausgabe an alle 3 MMU's
                    393  * (fuer Initialisierung)
                    394  *!
                    395 !*---------------------------------------------------------------------------*!
                    396 !$nonsegmented!
                    397  
                    398   internal
                    399  
01CA                400     init_mmus procedure
                    401       entry
01CA A158           402 	ld	r8, r5
01CC CFFC           403 	ldb	rl7, #CODE_MMU
01CE DFF9           404 	calr	_loadsd
01D0 CFFA           405 	ldb	rl7, #DATA_MMU
01D2 A185           406 	ld	r5, r8
01D4 DFFC           407 	calr	_loadsd
01D6 CFF6           408 	ldb	rl7, #STACK_MMU
01D8 A185           409 	ld	r5, r8
01DA DFFF           410 	calr	_loadsd
01DC 9E08           411 	ret	
01DE                412     end init_mmus
                    413 
                    414   global
                    415  
                    416 !*---------------------------------------------------------------------------*!
                    417 !*
                    418  * Programmierung einer MMU
                    419  *!
                    420 !*---------------------------------------------------------------------------*!
                    421  
01DE                422     _loadsd procedure
                    423       entry
01DE C701           424 	ldb	rh7, #%01	!Ausgabe Segmentadr Register!
                    425 	
01E0 ABF1           426 	dec	r15, #2
01E2 A1F1           427 	ld	r1, r15
01E4 2E1E           428 	ldb	@r1, rl6	!Daten in Stack!
01E6 3A13  0078     429 	soutib	@r7, @r1, r0
01EA A9F1           430 	inc	r15, #2
01EC C70B           431 	ldb	rh7, #%0B	!Ausgabe Segmentdescriptor 4 Byte!
01EE BD24           432 	ldk	r2, #%04	!4 Byte ausgeben!
01F0 3A53  0270     433 	sotirb	@r7, @r5, r2
01F4 9E08           434 	ret	
01F6                435     end _loadsd
                    436 
                    437 !*---------------------------------------------------------------------------*!
                    438 !*
                    439  * Copy (LDIR) von einem Segment in ein anderes
                    440  *!
                    441 !*---------------------------------------------------------------------------*!
                    442  
01F6                443     _scopy procedure
                    444       entry
01F6 ACF7           445 	exb	rh7, rl7
01F8 ACD5           446 	exb	rh5, rl5
01FA AD67           447 	ex	r7, r6
01FC AD45           448 	ex	r5, r4
01FE 8D83           449 	resflg	c
0200 B33C           450 	rrc	r3, #%01
0202 7D02           451 	ldctl	r0, FCW		!FCW retten!
0204 2101  C000     452 	ld	r1, #%C000
0208 7D1A           453 	ldctl	FCW, r1		!segment & system mode!
                    454 !$segmented!
020A BB41  0360     455 	ldir	@r6, @r4, r3
                    456 !	ldir	@rr6, @rr4, r3	segmentiert!
020E 7D0A           457 	ldctl	FCW, r0		!nichtsegm & system mode!
                    458 !$nonsegmented!
0210 9E08           459 	ret	
0212                460     end _scopy
                    461 
                    462 !*---------------------------------------------------------------------------*!
                    463 !*
                    464  * Entry fuer printf (in misc.c)
                    465  * Parameter in Stack bringen
                    466  *!
                    467 !*---------------------------------------------------------------------------*!
                    468  
0212                469     _printf procedure
                    470       entry
0212 2DF2           471 	ex	r2, @r15
0214 93F3           472 	push	@r15, r3
0216 93F4           473 	push	@r15, r4
0218 93F5           474 	push	@r15, r5
021A 93F6           475 	push	@r15, r6
021C A1F6           476 	ld	r6, r15
021E 93F2           477 	push	@r15, r2
0220 5F00  0000*    478 	call	_printfv
0224 21F2           479 	ld	r2, @r15
0226 A9FB           480 	inc	r15, #%0C	!Korrektur Stack!
0228 1E28           481 	jp	@r2		!return!
022A                482     end _printf
                    483  
                    484 !*---------------------------------------------------------------------------*!
                    485 !*
                    486  * Ausgabe ein Zeichen (in rl7) an Console
                    487  * ueber Systemcall an Monitor- Programm
                    488  *!
                    489 !*---------------------------------------------------------------------------*!
                    490  
022A                491     _putchar procedure	!Ausgabe rl7 auf Console!
                    492       entry
022A 93F0           493 	push	@r15, r0
022C 93F3           494 	push	@r15, r3
022E A172           495 	ld	r2, r7
0230 0A0F  0A0A     496 	cpb	rl7, #%0A
0234 EE02           497 	jr	nz, PUTCHAR1
0236 BD0D           498 	ldk	r0, #%0D
0238 7F06           499 	sc	#TTWR		!bei LF CRLF ausgeben!
                    500 PUTCHAR1:
023A A120           501 	ld	r0, r2
023C 7F06           502 	sc	#TTWR
023E 97F3           503 	pop	r3, @r15
0240 97F0           504 	pop	r0, @r15
0242 9E08           505 	ret	
0244                506     end _putchar
                    507 
                    508 !*---------------------------------------------------------------------------*!
                    509 !*
                    510  * Eingabe ein Zeichen (nach r2) von Console
                    511  * durch Systemcall an Monitor-Programm
                    512  *!
                    513 !*---------------------------------------------------------------------------*!
                    514  
0244                515     _getchar procedure
                    516       entry
0244 93F0           517 	push	@r15, r0
0246 93F3           518 	push	@r15, r3
0248 3A86  FFB9     519 	outb	LOFF, rl0	!lbolt off!
024C 7F04           520 	sc	#TTIN
024E 3A86  FFD9     521 	outb	LON, rl0	!lbolt on!
0252 A130           522 	ld	r0, r3
0254 0700  007F     523 	and	r0, #%7F	!Zeichen eingelesen, reset bit 7!
0258 0B00  000D     524 	cp	r0, #%0D
025C EE01           525 	jr	nz, GETCHAR1
025E BD0A           526 	ldk	r0, #%0A
                    527 GETCHAR1:
0260 A102           528 	ld	r2, r0
0262 A127           529 	ld	r7, r2
0264 D01E           530 	calr	_putchar
0266 97F3           531 	pop	r3, @r15
0268 97F0           532 	pop	r0, @r15
026A 9E08           533 	ret	
026C                534     end _getchar
                    535  
                    536 !*---------------------------------------------------------------------------*!
                    537 !*
                    538  * Realisierung von in und out Befehlen fuer C
                    539  *!
                    540 !*---------------------------------------------------------------------------*!
                    541  
026C                542     _otirb !@r7 @r6 r5! procedure
                    543       entry
026C 3A62  0570     544 	otirb	@r7, @r6, r5
0270 9E08           545 	ret	
0272                546     end _otirb
                    547 
0272                548     _outb !@r7 rl6! procedure
                    549       entry
0272 3E7E           550 	outb	@r7, rl6
0274 9E08           551 	ret	
0276                552     end _outb !@r7 rl6!
                    553 
0276                554     _inb !rl2 @r7! procedure
                    555       entry
0276 3C7A           556 	inb	rl2, @r7
0278 8822           557 	xorb	rh2, rh2
027A 9E08           558 	ret	
027C                559     end _inb !rl2 @r7!
                    560 
                    561 !*---------------------------------------------------------------------------*!
                    562 !*
                    563  * Aufruf Disk Treiber im Monitor mit System Call
                    564  * vorher Register umladen
                    565  *!
                    566 !*---------------------------------------------------------------------------*!
                    567  
027C                568     _disk procedure
                    569       entry
027C ABF5           570 	dec	r15, #6
027E 1CF9  0802     571 	ldm	@r15, r8, #3
0282 6102  0006'    572 	ld	r2, _myseg	!Ersetzen physische Adresse durch!
0286 AC2A           573 	exb	rl2, rh2	!Segmentnummer, da kein DMA!
0288 9428           574 	ldl	rr8, rr2
028A 61FA  0008     575 	ld	r10, 8(r15)	!Laenge!
028E 7F1E           576 	sc	#DISK
0290 1CF1  0802     577 	ldm	r8, @r15, #3
0294 A9F5           578 	inc	r15, #6
0296 9E08           579 	ret
0298                580     end _disk
                    581  
                    582 !*---------------------------------------------------------------------------*!
                    583 !*
                    584  * Aufruf Floppydisk Treiber im Monitor mit System Call
                    585  * vorher Register umladen
                    586  *!
                    587 !*---------------------------------------------------------------------------*!
                    588  
0298                589     _fdisk procedure
                    590       entry
0298 ABF5           591 	dec	r15, #6
029A 1CF9  0802     592 	ldm	@r15, r8, #3
029E 6102  0006'    593 	ld	r2, _myseg	!Ersetzen physische Adresse durch!
02A2 AC2A           594 	exb	rl2, rh2	!Segmentnummer, da kein DMA!
02A4 9428           595 	ldl	rr8, rr2
02A6 61FA  0008     596 	ld	r10, 8(r15)	!Laenge!
02AA 040E  6060     597 	orb	rl6, #%60	!Drivenr. + Typ 6!
02AE 7F24           598 	sc	#FDISK
02B0 1CF1  0802     599 	ldm	r8, @r15, #3
02B4 A9F5           600 	inc	r15, #6
02B6 9E08           601 	ret
02B8                602     end _fdisk
                    603  
                    604 end mch_s

   0 errors
Assembly complete
