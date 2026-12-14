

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
                     11 	Version:	1.1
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
0014 0000* 0000*     86 	SYSADR array [11 word] := [
0018 0000* 0000* 
001C 0000* 0000* 
0020 0000* 0244' 
0024 022A' 0000* 
0028 0000* 
                     87 		_exit _read _write _open _close _lseek
                     88 		_loadit _getchar _putchar _getc _getw]
                     89  
                     90  
                     91 !*------------------------------------------ Proceduren ---------------------*!
                     92  
                     93  
                     94 !Programm Boot wird in Segment 0 geladen und dann nach Segment 63 umgeladen!
                     95 !Segment 0 ab Adresse %8000, Monitor liegt ab %0000!
                     96  
                     97   global
                     98  
0000                 99     start procedure
                    100       entry
0000 E841           101 	jr	start1
0002                102     end start
                    103  
                    104 !*---------------------------------------------------------------------------*!
                    105 !*
                    106  * System Entry Point
                    107  * Fuer unter boot laufende Anwenderprogramme koennen
                    108  * ueber einen call <SEGMENT_63>%8002 die Funktionen aus dem
                    109  * Modul sys.c benutzt werden.
                    110  * Anwenderprogramme muessen dann aber im nichtsegmentierten
                    111  * Mode laufen
                    112  * Input: in r1 Funktionsnummer, ab r7 abwaerts die Parameter
                    113  *!
                    114 !*---------------------------------------------------------------------------*!
                    115  
                    116 !$segmented!
                    117  
0002                118     sysentry procedure
                    119       entry
0002 2100  5800     120 	ld	r0,#%5800
0006 7D0A           121 	ldctl	FCW, r0
                    122  
                    123 !$nonsegmented!
                    124  
0008 93F1           125 	push	@r15, r1
000A 0A09  0101     126 	cpb	rl1, #1		!read ?!
000E EE04           127 	jr	nz, sys0
0010 93F6           128 	push	@r15, r6
0012 7606  0000*    129 	lda	r6, _buffer
0016 E81F           130 	jr	sys4
                    131  
0018 0A09  0202     132 sys0:	cpb	rl1, #2		!write ?!
001C EE04           133 	jr	nz, sys1
001E A164           134 	ld	r4, r6		!quell adr!
0020 7606  0000*    135 	lda	r6, _buffer
0024 E806           136 	jr	sys2
                    137  
0026 0A09  0303     138 sys1:	cpb	rl1, #3		!open ?!
002A EE14           139 	jr	nz, sys3
002C A174           140 	ld	r4, r7
002E 7607  0000*    141 	lda	r7, _buffer
                    142  
0032 91F6           143 sys2:	pushl	@r15, rr6
0034 93F5           144 	push	@r15, r5
0036 93F3           145 	push	@r15, r3
0038 93F1           146 	push	@r15, r1
003A 6107  0006'    147 	ld	r7, _myseg	!Zielsegm!
003E 6105  000A'    148 	ld	r5, _hisseg	!Quellsegm!
0042 7606  0000*    149 	lda	r6, _buffer	!Quell offset!
0046 2103  0200     150 	ld	r3, #%200	!laenge!
004A DF2B           151 	calr	_scopy
004C 97F1           152 	pop	r1, @r15
004E 97F3           153 	pop	r3, @r15
0050 97F5           154 	pop	r5, @r15
0052 95F6           155 	popl	rr6, @r15
                    156  
0054 93F6           157 sys3:	push	@r15, r6
0056 8099           158 sys4:	addb	rl1, rl1
0058 C100           159 	ldb	rh1, #0
005A 6111  0014'    160 	ld	r1, SYSADR(r1)
005E 1F10           161 	call	@r1		!call sys programm!
                    162  
0060 97F6           163 	pop	r6, @r15
0062 97F1           164 	pop	r1, @r15
0064 0A09  0101     165 	cpb	rl1, #1		!read ?!
0068 EE09           166 	jr	nz, sys5
                    167  
006A 6107  000A'    168 	ld	r7, _hisseg	!user segment nr!
006E 6105  0006'    169 	ld	r5, _myseg
0072 7604  0000*    170 	lda	r4, _buffer
0076 2103  0200     171 	ld	r3, #%200	!laenge!
007A DF43           172 	calr	_scopy		!move ins user segment!
                    173  
007C 2100  C000     174 sys5:	ld	r0, #%C000
0080 7D0A           175 	ldctl	FCW, r0
                    176  
                    177 !$segmented!
                    178  
0082 9E08           179 	ret
0084                180     end sysentry
                    181  
                    182 !*---------------------------------------------------------------------------*!
                    183 !*
                    184  * Start des Boot Programms, Initialisierung MMU's und Break Register
                    185  * Boot Programm von Segment 0 nach Segment 63 umladen
                    186  * Aufruf von main im Modul boot, Absprung zu einem geladenen
                    187  * Anwenderprogramm
                    188  *!
                    189 !*---------------------------------------------------------------------------*!
                    190  
                    191 !$nonsegmented!
                    192  
                    193   internal
                    194  
0084                195     start1 procedure
                    196       entry
0084 2100  4000     197 	ld	r0, #%4000	!Nichtsegm. & System Mode!
0088 7D0A           198 	ldctl	FCW, r0		!setzen!
008A 210F  F800     199 	ld	r15, #STACK	!Stack offset setzen!
                    200  
                    201 !init ports und MMU!
                    202 !Befehl 15: Set all cpu Inhibit Flags = alle Segmente fuer CPU gesperrt!
                    203 !fuer alle 3 MMU's!
008E 3A87  15FC     204 	soutb	%1500+CODE_MMU, rl0
0092 3A87  15FA     205 	soutb	%1500+DATA_MMU, rl0
0096 3A87  15F6     206 	soutb	%1500+STACK_MMU, rl0
                    207  
                    208 !Descriptor Counter Register = 0!
                    209 != Zugriff auf hoeherwertiges Byte des Basisadr Feldes!
009A BD00           210 	ldk	r0, #%0
009C 3A87  20FC     211 	soutb	%2000+CODE_MMU, rl0
00A0 3A87  20FA     212 	soutb	%2000+DATA_MMU, rl0
00A4 3A87  20F6     213 	soutb	%2000+STACK_MMU, rl0
                    214  
00A8 C800           215 	ldb	rl0, #BREAK
00AA 3A86  FFC9     216 	outb	SBR, rl0
00AE 3A86  FFD1     217 	outb	NBR, rl0
                    218  
00B2 91F6           219 	pushl	@r15, rr6	!ZBOOT Parameter retten!
00B4 91F4           220 	pushl	@r15, rr4
                    221  
                    222 !Aufbau von MMU init Daten im Stack!
00B6 0DF9  FF00     223 	push	@r15, #%FF00	!FF+1 *256 = Laenge des Segmentes (64k)!
                    224 				!00 = Attribute (Reset CPU Inhibit)!
00BA 0DF9  0000     225 	push	@r15, #%0000	!Basisadr = 000000!
00BE BD60           226 	ldk	r6, #SEGMENT_00	!fuer Segment 0!
00C0 A1F5           227 	ld	r5, r15		!Adr Daten im Stack!
00C2 DF7D           228 	calr	init_mmus	!Ausgabe an alle 3 MMU'S!
                    229  
00C4 0DF5  0300     230 	ld	@r15, #MEMBOOT	!Basisadr 030000, Laenge,Attribute wie vor!
                    231 				!Beginn der echten MEM Adr fuer boot!
00C8 2106  003F     232 	ld	r6, #SEGMENT_63
00CC A1F5           233 	ld	r5, r15
00CE DF83           234 	calr	init_mmus
                    235  
00D0 A9F3           236 	inc	r15, #%04
                    237  
                    238 !Monitor und Boot programm von segment 0 nach 03!
00D2 2107  0003     239 	ld	r7, #SEGMENT_03
00D6 BD60           240 	ldk	r6, #%0
00D8 A165           241 	ld	r5, r6
00DA A164           242 	ld	r4, r6
00DC 7603  0000*    243 	lda	r3, _edata	!Beginn bss!
00E0 DF76           244 	calr	_scopy		!Transfer Boot!
                    245  
00E2 95F4           246 	popl	rr4, @r15	!Rueckladen ZBOOT Parameter!
00E4 95F6           247 	popl	rr6, @r15
                    248  
                    249 !MMU's scharf machen!
                    250  
00E6 C8D1           251 	ldb	rl0, #%D1	!Mode Register!
                    252 				!Identification fuer Segmentrap AD8+1!
                    253 				!untere 64 Segment Nummern!
                    254 				!MMU Translate (Adressbildung) ein!
                    255 				!MMU aktiv!
                    256 				!MMU nur im System Mode (MST=1, NMS=0)!
                    257 				!aktiv, N/S pin wird aber fuer Chipselekt!
                    258 				!benutzt!
00E8 3A87  00FC     259 	soutb	CODE_MMU, rl0
00EC A900           260 	inc	r0, #%01
00EE 3A87  00FA     261 	soutb	DATA_MMU, rl0	!daten D2!
                    262 				!Identifier AD8+2 sonst wie vor!
00F2 A900           263 	inc	r0, #%01
00F4 3A87  00F6     264 	soutb	STACK_MMU, rl0	!daten D3!
                    265 				!Identifier AD8+3 sonst wie vor!
                    266  
00F8 C803           267 	ldb	rl0, #%03
00FA 3A86  FFC1     268 	outb	SCR, rl0
                    269  
                    270 !Sprung ins Segment 63, (ehemals Segment 3)!
                    271  
00FE 2102  003F     272 	ld	r2, #SEGMENT_63	!segment nr 63!
0102 ACA2           273 	exb	rh2, rl2
0104 7603  0114'    274 	lda	r3, start2
0108 2100  C000     275 	ld	r0, #%C000
010C 7D0A           276 	ldctl	FCW, r0		!segmented & system mode!
                    277 !$segmented!
010E A12E           278 	ld	r14, r2		!system r14 Stackpointer segmentnr auf 63!
0110 7D2C           279 	ldctl	PSAPSEG, r2	!segm nr PSA Pointer auf 63!
0112 1E28           280 	jp	@r2		!Sprung zu start2 Segment 63!
                    281 !	jp	@rr2		segmentiert!
                    282  
                    283 !$nonsegmented!
                    284  
                    285 
                    286 !Programm wird ab hier in Segment 63 abgearbeitet!
                    287  
                    288 !in PSA Segmentnummern von 0 auf 63 aendern!
                    289  
                    290 start2:
0114 2100  4000     291 	ld	r0, #%4000
0118 7D0A           292 	ldctl	FCW, r0
                    293  
011A 7D15           294 	ldctl	r1, PSAP
011C 2100  003F     295 	ld	r0, #SEGMENT_63
0120 AC08           296 	exb	rl0, rh0
0122 CA06           297 	ldb	rl2, #6
0124 A91B           298 	inc	r1, #12
                    299 start3:
0126 2F10           300 	ld	@r1, r0
0128 A917           301 	inc	r1, #8
012A FA03           302 	dbjnz	rl2, start3
                    303  
012C CA80           304 	ldb	rl2, #128
                    305 start4:
012E 2F10           306 	ld	@r1, r0
0130 A913           307 	inc	r1, #4
0132 FA03           308 	dbjnz	rl2, start4
                    309  
0134 2100  5800     310 	ld	r0, #%5800
0138 7D0A           311 	ldctl	FCW, r0		!Nichtsegm & System mode !
                    312 				!interrupts ei!
                    313  
                    314 !init bss RAM mit %0!
013A 7601  0000*    315 	lda	r1, _edata
013E 7612  0002     316 	lda	r2, %02(r1)
0142 7600  0000*    317 	lda	r0, _end
0146 8310           318 	sub	r0, r1
0148 8D83           319 	resflg	c
014A B30C           320 	rrc	r0, #%01
014C 0D18           321 	clr	@r1
014E AB00           322 	dec	r0, #%01
0150 BB11  0020     323 	ldir	@r2, @r1, r0
                    324  
0154 5D06  0000*    325 	ldl	_serial, rr6	!Monitor Parameter speichern!
0158 6F05  0000*    326 	ld	_numterm, r5
015C 6F04  0000*    327 	ld	_manboot, r4	!0=autom. boot!
0160 BD00           328 	ldk	r0, #%0
0162 2101  0300     329 	ld	r1, #MEMBOOT
0166 B305  0008     330 	slll	rr0, #%08	!*256 030000 = Beginn boot!
016A 5D00  0000*    331 	ldl	_bsbase, rr0
016E                332     end start1	!Programm lauft nach __ret weiter!
                    333  
                    334 !*---------------------------------------------------------------------------*!
                    335 !*
                    336  * Rueckkehr aus User Programm (ueber exit in sys.c)
                    337  *!
                    338 !*---------------------------------------------------------------------------*!
                    339  
                    340   global
                    341  
016E                342     __ret procedure
                    343       entry
016E 210F  F800     344 	ld	r15, #STACK	!Systemstack!
0172 BD00           345 	ldk	r0, #0		!Basis Adr fuer MMU's init!
                    346 				!ab dieser (echten) Adresse wird ein
                    347 				User Programm geladen, currclk wird dann
                    348 				um die Laenge des Programms erhoeht!
0174 6F00  0000*    349 	ld	_currclk, r0
                    350  
0178 5F00  0000*    351 	call	_main		!Kommandoeingabe!
                    352 				!+ Programm laden zB Kern!
017C 8900           353 	xor	r0, r0
017E A101           354 	ld	r1, r0
0180 4D04  0000*    355 	test	_isseg		!0=nonsegmented 1=segmented!
0184 AF1E           356 	tcc	nz, r1
0186 B314           357 	rr	r1, #%01
0188 0501  5800     358 	or	r1, #%5800	!fcw =system mode + entsp segm mode!
018C 2104  003F     359 	ld	r4, #SEGMENT_63	!Segment Nr fuer ldps Befehl!
0190 ACC4           360 	exb	rh4, rl4
0192 7605  000C'    361 	lda	r5, _ups
0196 1D50           362 	ldl	@r5, rr0	!fuer user Programm (geladenes Prog)
                    363 				fcw setzen in _ups!
                    364  
                    365 !fuer Return zu boot den Programmstatus in den Stack!
                    366  
0198 0DF9  016E'    367 	push	@r15, #__ret	!Return Adr!
019C 93F4           368 	push	@r15, r4	!Return Segment Nr!
019E 0DF9  5800     369 	push	@r15, #%5800	!fcw fuer Return!
01A2 0DF9  0000     370 	push	@r15, #0	!unbenutzt im Prog Status!
                    371 
01A6 2103  FFFF     372 	ld	r3, #-1
01AA F381           373 wait:	djnz	r3, wait	!Warten auf letzten Interrupt!
                    374  
01AC 9448           375 	ldl	rr8, rr4
01AE 5406  0000*    376 	ldl	rr6, _serial	!Rueckladen ZBOOT Parameter!
01B2 6105  0000*    377 	ld	r5, _numterm
01B6 6104  0000*    378 	ld	r4, _manboot
01BA 6103  0000*    379 	ld	r3, _currclk	!Laenge des Programms in clicks!
01BE 2102  0000     380 	ld	r2, #0		!kein FPP!
01C2 2100  C000     381 	ld	r0, #%C000
01C6 7D0A           382 	ldctl	FCW, r0		!segment. & system mode!
                    383 !$segmented!
01C8 3980           384 	ldps	@r8
                    385 !	ldps	@rr8		segmented!
                    386 				!Sprung ins geladene Programm
                    387 				durch laden Programm Status Register
                    388 				in r8 boot Segm Nr, in r9 Adr
                    389 				von User Programm Status array!
01CA                390     end __ret
                    391 
                    392 !*---------------------------------------------------------------------------*!
                    393 !*
                    394  * Ausgabe an alle 3 MMU's
                    395  * (fuer Initialisierung)
                    396  *!
                    397 !*---------------------------------------------------------------------------*!
                    398 !$nonsegmented!
                    399  
                    400   internal
                    401  
01CA                402     init_mmus procedure
                    403       entry
01CA A158           404 	ld	r8, r5
01CC CFFC           405 	ldb	rl7, #CODE_MMU
01CE DFF9           406 	calr	_loadsd
01D0 CFFA           407 	ldb	rl7, #DATA_MMU
01D2 A185           408 	ld	r5, r8
01D4 DFFC           409 	calr	_loadsd
01D6 CFF6           410 	ldb	rl7, #STACK_MMU
01D8 A185           411 	ld	r5, r8
01DA DFFF           412 	calr	_loadsd
01DC 9E08           413 	ret	
01DE                414     end init_mmus
                    415 
                    416   global
                    417  
                    418 !*---------------------------------------------------------------------------*!
                    419 !*
                    420  * Programmierung einer MMU
                    421  *!
                    422 !*---------------------------------------------------------------------------*!
                    423  
01DE                424     _loadsd procedure
                    425       entry
01DE C701           426 	ldb	rh7, #%01	!Ausgabe Segmentadr Register!
                    427 	
01E0 ABF1           428 	dec	r15, #2
01E2 A1F1           429 	ld	r1, r15
01E4 2E1E           430 	ldb	@r1, rl6	!Daten in Stack!
01E6 3A13  0078     431 	soutib	@r7, @r1, r0
01EA A9F1           432 	inc	r15, #2
01EC C70B           433 	ldb	rh7, #%0B	!Ausgabe Segmentdescriptor 4 Byte!
01EE BD24           434 	ldk	r2, #%04	!4 Byte ausgeben!
01F0 3A53  0270     435 	sotirb	@r7, @r5, r2
01F4 9E08           436 	ret	
01F6                437     end _loadsd
                    438 
                    439 !*---------------------------------------------------------------------------*!
                    440 !*
                    441  * Copy (LDIR) von einem Segment in ein anderes
                    442  *!
                    443 !*---------------------------------------------------------------------------*!
                    444  
01F6                445     _scopy procedure
                    446       entry
01F6 ACF7           447 	exb	rh7, rl7
01F8 ACD5           448 	exb	rh5, rl5
01FA AD67           449 	ex	r7, r6
01FC AD45           450 	ex	r5, r4
01FE 8D83           451 	resflg	c
0200 B33C           452 	rrc	r3, #%01
0202 7D02           453 	ldctl	r0, FCW		!FCW retten!
0204 2101  C000     454 	ld	r1, #%C000
0208 7D1A           455 	ldctl	FCW, r1		!segment & system mode!
                    456 !$segmented!
020A BB41  0360     457 	ldir	@r6, @r4, r3
                    458 !	ldir	@rr6, @rr4, r3	segmentiert!
020E 7D0A           459 	ldctl	FCW, r0		!nichtsegm & system mode!
                    460 !$nonsegmented!
0210 9E08           461 	ret	
0212                462     end _scopy
                    463 
                    464 !*---------------------------------------------------------------------------*!
                    465 !*
                    466  * Entry fuer printf (in misc.c)
                    467  * Parameter in Stack bringen
                    468  *!
                    469 !*---------------------------------------------------------------------------*!
                    470  
0212                471     _printf procedure
                    472       entry
0212 2DF2           473 	ex	r2, @r15
0214 93F3           474 	push	@r15, r3
0216 93F4           475 	push	@r15, r4
0218 93F5           476 	push	@r15, r5
021A 93F6           477 	push	@r15, r6
021C A1F6           478 	ld	r6, r15
021E 93F2           479 	push	@r15, r2
0220 5F00  0000*    480 	call	_printfv
0224 21F2           481 	ld	r2, @r15
0226 A9FB           482 	inc	r15, #%0C	!Korrektur Stack!
0228 1E28           483 	jp	@r2		!return!
022A                484     end _printf
                    485  
                    486 !*---------------------------------------------------------------------------*!
                    487 !*
                    488  * Ausgabe ein Zeichen (in rl7) an Console
                    489  * ueber Systemcall an Monitor- Programm
                    490  *!
                    491 !*---------------------------------------------------------------------------*!
                    492  
022A                493     _putchar procedure	!Ausgabe rl7 auf Console!
                    494       entry
022A 93F0           495 	push	@r15, r0
022C 93F3           496 	push	@r15, r3
022E A172           497 	ld	r2, r7
0230 0A0F  0A0A     498 	cpb	rl7, #%0A
0234 EE02           499 	jr	nz, PUTCHAR1
0236 BD0D           500 	ldk	r0, #%0D
0238 7F06           501 	sc	#TTWR		!bei LF CRLF ausgeben!
                    502 PUTCHAR1:
023A A120           503 	ld	r0, r2
023C 7F06           504 	sc	#TTWR
023E 97F3           505 	pop	r3, @r15
0240 97F0           506 	pop	r0, @r15
0242 9E08           507 	ret	
0244                508     end _putchar
                    509 
                    510 !*---------------------------------------------------------------------------*!
                    511 !*
                    512  * Eingabe ein Zeichen (nach r2) von Console
                    513  * durch Systemcall an Monitor-Programm
                    514  *!
                    515 !*---------------------------------------------------------------------------*!
                    516  
0244                517     _getchar procedure
                    518       entry
0244 93F0           519 	push	@r15, r0
0246 93F3           520 	push	@r15, r3
0248 3A86  FFB9     521 	outb	LOFF, rl0	!lbolt off!
024C 7F04           522 	sc	#TTIN
024E 3A86  FFD9     523 	outb	LON, rl0	!lbolt on!
0252 A130           524 	ld	r0, r3
0254 0700  007F     525 	and	r0, #%7F	!Zeichen eingelesen, reset bit 7!
0258 0B00  000D     526 	cp	r0, #%0D
025C EE01           527 	jr	nz, GETCHAR1
025E BD0A           528 	ldk	r0, #%0A
                    529 GETCHAR1:
0260 A102           530 	ld	r2, r0
0262 A127           531 	ld	r7, r2
0264 D01E           532 	calr	_putchar
0266 97F3           533 	pop	r3, @r15
0268 97F0           534 	pop	r0, @r15
026A 9E08           535 	ret	
026C                536     end _getchar
                    537  
                    538 !*---------------------------------------------------------------------------*!
                    539 !*
                    540  * Realisierung von in und out Befehlen fuer C
                    541  *!
                    542 !*---------------------------------------------------------------------------*!
                    543  
026C                544     _otirb !@r7 @r6 r5! procedure
                    545       entry
026C 3A62  0570     546 	otirb	@r7, @r6, r5
0270 9E08           547 	ret	
0272                548     end _otirb
                    549 
0272                550     _outb !@r7 rl6! procedure
                    551       entry
0272 3E7E           552 	outb	@r7, rl6
0274 9E08           553 	ret	
0276                554     end _outb !@r7 rl6!
                    555 
0276                556     _inb !rl2 @r7! procedure
                    557       entry
0276 3C7A           558 	inb	rl2, @r7
0278 8822           559 	xorb	rh2, rh2
027A 9E08           560 	ret	
027C                561     end _inb !rl2 @r7!
                    562 
                    563 !*---------------------------------------------------------------------------*!
                    564 !*
                    565  * Aufruf Disk Treiber im Monitor mit System Call
                    566  * vorher Register umladen
                    567  *!
                    568 !*---------------------------------------------------------------------------*!
                    569  
027C                570     _disk procedure
                    571       entry
027C ABF5           572 	dec	r15, #6
027E 1CF9  0802     573 	ldm	@r15, r8, #3
0282 6102  0006'    574 	ld	r2, _myseg	!Ersetzen physische Adresse durch!
0286 AC2A           575 	exb	rl2, rh2	!Segmentnummer, da kein DMA!
0288 9428           576 	ldl	rr8, rr2
028A 61FA  0008     577 	ld	r10, 8(r15)	!Laenge!
028E 7F1E           578 	sc	#DISK
0290 1CF1  0802     579 	ldm	r8, @r15, #3
0294 A9F5           580 	inc	r15, #6
0296 9E08           581 	ret
0298                582     end _disk
                    583  
                    584 !*---------------------------------------------------------------------------*!
                    585 !*
                    586  * Aufruf Floppydisk Treiber im Monitor mit System Call
                    587  * vorher Register umladen
                    588  *!
                    589 !*---------------------------------------------------------------------------*!
                    590  
0298                591     _fdisk procedure
                    592       entry
0298 ABF5           593 	dec	r15, #6
029A 1CF9  0802     594 	ldm	@r15, r8, #3
029E 6102  0006'    595 	ld	r2, _myseg	!Ersetzen physische Adresse durch!
02A2 AC2A           596 	exb	rl2, rh2	!Segmentnummer, da kein DMA!
02A4 9428           597 	ldl	rr8, rr2
02A6 61FA  0008     598 	ld	r10, 8(r15)	!Laenge!
02AA 040E  6060     599 	orb	rl6, #%60	!Drivenr. + Typ 6!
02AE 7F24           600 	sc	#FDISK
02B0 1CF1  0802     601 	ldm	r8, @r15, #3
02B4 A9F5           602 	inc	r15, #6
02B6 9E08           603 	ret
02B8                604     end _fdisk
                    605  
                    606 end mch_s

   0 errors
Assembly complete
