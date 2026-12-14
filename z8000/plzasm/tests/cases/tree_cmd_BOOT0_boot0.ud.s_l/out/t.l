

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Module boot0.ud.s (primary bootstrapper)
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:40
                     11 	Version:	1.1
                     12  
                     13 *******************************************************************************
                     14  
                     15 	boot0 udos fuer einen Systemstart von den P8000-UDOS
                     16 	Minidisketten
                     17 	(primary bootstrapper)
                     18  
                     19 	bei automatischem boot bzw Eingabe von CR bei manuellem
                     20 	boot nach der Meldung mit > wird das Programm boot
                     21 	(secundary bootstrapper) von der Diskette des UDOS Systems
                     22 	uber den Koppel-Kanal in den Speicher des U8000 Systems
                     23 	(Segment 0, ab Adresse %8000) geladen.
                     24 	Bei manuellem boot kann nach der Meldung mit > auch
                     25 	ein anderer filename eingegeben werden.
                     26 	boot0 benutzt den U8000 Monitor.
                     27  
                     28 *******************************************************************************
                     29 ******************************************************************************!
                     30  
                     31 
                     32  
                     33 boot0_ud_s module
                     34  
                     35  
                     36 $SECTION boot0
                     37 
                     38  
                     39   constant
                     40  
                     41 	MOVE_ADR := %F800
                     42 	LOAD_ADR := %8000
                     43  
                     44 	TTIN := %04
                     45 	TTWR := %06
                     46 	UDIN := %20
                     47 	UDWR := %22
                     48  
                     49 	ESC := %1B
                     50 	ETX := %03
                     51 	ACK := %06
                     52 	CAN := %18
                     53 	STX := %02
                     54 	EOT := %04
                     55 	NAK := %15
                     56  
                     57 	typ := %01		!binary file!
                     58  
                     59  
                     60   global
                     61  
                     62 !*---------------------------------------------------------------------------*!
                     63 !*
                     64  * eigentliches Programm von 8000 auf F800 moven
                     65  *!
                     66 !*---------------------------------------------------------------------------*!
                     67  
                     68  
0000                 69     START procedure
                     70       entry
0000 2102  5800      71 	ld	r2, #%5800	!nonsegmented Systemmode!
0004 7D2A            72 	ldctl	FCW, r2		!fcw setzen!
0006 C2F8            73 	ldb	rh2, #(MOVE_ADR shr 8)
0008 3401  000C      74 	ldar	r1, MAIN	!Quelladr!
000C A12F            75 	ld	r15, r2
000E 210E  0200      76 	ld	r14, #%200
0012 BA11  0E20      77 	ldirb	@r2, @r1, r14
0016 1EF8            78 	jp	@r15
0018                 79     end START
                     80  
                     81 !Dieses Programm ist voll relativ!
                     82 !Es wird auf MOVE_ADR gemoved!
                     83  
                     84  
                     85 !*---------------------------------------------------------------------------*!
                     86 !*
                     87  * Main Procedure
                     88  * Eingabe filename bei manuellem boot
                     89  * (bzw Standardname fuer secundary boot bei automatischem boot)
                     90  * Uebertragung filename an UDOS System, warten auf Bestaetigung
                     91  * dass file vorhanden, Start der blockweisen Fileuebertragung
                     92  * Laden ab Adr 8000 hex, Segment 0
                     93  * Starten des Programms
                     94  *!
                     95 !*---------------------------------------------------------------------------*!
                     96  
0018                 97     MAIN procedure
                     98       entry
0018 91F6            99 	pushl	@r15, rr6	!Monitor Parameter retten!
001A 91F4           100 	pushl	@r15, rr4
001C 8D44           101 	test	r4		!0=automatischer Boot!
001E EE02           102 	jr	nz, MAIN_LOOP	!manueller Boot r14 ist 0!
                    103  
0020 340E  019B     104 	ldar	r14, MSG_BOOT	!autom.:boot Kommando laden!
                    105 MAIN_LOOP:
0024 3408  0194     106 	ldar	r8, MSG_PROMPT
0028 DFC3           107 	calr	PRINT_MSG
002A 340A  01BE     108 	ldar	r10, CON_BUFFER
002E A1AB           109 	ld	r11, r10	!r11 Anf adr Puffer!
0030 A9BD           110 	inc	r11, #%0E	!Ende Puffer!
                    111 MAIN3:
0032 A1AC           112 	ld	r12, r10	!r12 aktueller Puffer Pointer!
                    113 MAIN4:
0034 DFC1           114 	calr	GETA
0036 0A08  0A0A     115 	cpb	rl0, #%0A	!lf = Ende der Eingabe!
003A E608           116 	jr	z, MAIN5
003C 0A08  2F2F     117 	cpb	rl0, #'/'	!Eingabe loeschen!
0040 E6F8           118 	jr	z, MAIN3	!Eingabe wiederholen!
                    119  
0042 2EC8           120 	ldb	@r12, rl0	!Zeichen in Puffer!
0044 A9C0           121 	inc	r12, #%01	!Pointer inc!
0046 8BBC           122 	cp	r12, r11
0048 E9F4           123 	jr	ge, MAIN3	!Eingabe zu lang neu anfangen!
004A E8F4           124 	jr	MAIN4		!naechstes Zeichen!
                    125  
                    126 MAIN5:				!Ende der Eingabe!
004C 0CC8           127 	clrb	@r12		!letztes Byte im Puffer = 0!
                    128  
                    129 !boot file open!
                    130  
004E A1A2           131 	ld	r2, r10
0050 DFB4           132 	calr	udopen
0052 8D14           133 	test	r1
0054 EE24           134 	jr	nz, MAIN9
                    135  
                    136 !boot file lesen!
                    137  
0056 7602  8000     138 	lda	r2, LOAD_ADR
005A A129           139 	ld	r9, r2
005C DF8F           140 	calr	udread		!1. Block der file lesen!
005E 8D14           141 	test	r1
0060 EE1E           142 	jr	nz, MAIN9	!Fehler!
                    143  
0062 0D91  E707     144 	cp	@r9, #%E707	!Magic Nr!
                    145 				!=nonsegmented, executable!
0066 EE15           146 	jr	nz, MAIN7	!Fehler falsche Magic!
0068 619B  0010     147 	ld	r11, %10(r9)	!Entry Point des Programms!
006C 2100  0018     148 	ld	r0, #%18	!size header!
0070 4190  000A     149 	add	r0, %0A(r9)	!size segment table!
0074 A19A           150 	ld	r10, r9		!LOAD_ADR!
0076 8109           151 	add	r9, r0		!Anfangsadr Programmcode!
0078 8D02           152 	neg	r0
007A 8160           153 	add	r0, r6		!%200-header-segmtable!
007C BA91  00A0     154 	ldirb	@r10, @r9, r0	!Move Code auf LOAD_ADR!
                    155  
0080 A1A2           156 	ld	r2, r10
0082 DFA2           157 	calr	udread		!alle weiteren Bloecke lesen!
0084 8D14           158 	test	r1
0086 EE0B           159 	jr	nz, MAIN9	!Fehler!
                    160  
                    161 				!Ok!
0088 210F  F7F8     162 	ld	r15, #MOVE_ADR - 8	!Stackpointer fuer Parameter neu setzen!
008C 95F4           163 	popl	rr4, @r15	!Rueckladen der Monitor Parameter!
008E 95F6           164 	popl	rr6, @r15
0090 1EB8           165 	jp	@r11		!Sprung zum geladenen Programm!
                    166  
                    167 MAIN7:
0092 DFB0           168 	calr	uderror
0094 3408  012C     169 	ldar	r8, MSG_ERROR	!Fehler, neue Kommandoeingabe!
                    170 MAIN8:
0098 DFFB           171 	calr	PRINT_MSG
009A BDE0           172 	ldk	r14, #0		!nanuel boot setzen!
009C E8C3           173 	jr	MAIN_LOOP
                    174  
                    175 MAIN9:
009E 3408  0130     176 	ldar	r8, MSG_NO_LOAD
00A2 E8FA           177 	jr	MAIN8		!Fehler!
00A4                178     end MAIN
                    179 
                    180   internal
                    181  
                    182 !*---------------------------------------------------------------------------*!
                    183 !*
                    184  * Ein- Ausgaben an UDOS System
                    185  *!
                    186 !*---------------------------------------------------------------------------*!
                    187  
00A4                188     PRINT_MSG procedure
                    189       entry
00A4 2088           190 	ldb	rl0, @r8
00A6 8C84           191 	testb	rl0
00A8 9E06           192 	ret	z		!Ausgabe message bis 00!
00AA DFEE           193 	calr	PRINT_CHAR
00AC A980           194 	inc	r8, #%01
00AE E8FA           195 	jr	PRINT_MSG
00B0                196     end PRINT_MSG
                    197 
00B0                198     SET_BOOT procedure
                    199 	entry
00B0 340E  010B     200 	ldar	r14, MSG_BOOT
00B4                201     end SET_BOOT		!laeuft in GETA weiter!
                    202 
00B4                203     GETA procedure
                    204       entry
00B4 8DE4           205 	test	r14
00B6 E603           206 	jr	z, GETA1
00B8 20E8           207 	ldb	rl0, @r14	!Zeichen nicht ueber CON!
                    208 				!sondern aus Message holen!
00BA A9E0           209 	inc	r14, #%01
00BC E804           210 	jr	GETA2
                    211  
                    212 !Zeichen von CON holen!
                    213  
                    214 GETA1:
00BE 93F3           215 	push	@r15, r3
00C0 7F04           216 	sc	#TTIN
00C2 A130           217 	ld	r0, r3
00C4 97F3           218 	pop	r3, @r15
                    219 GETA2:
00C6 A287           220 	resb	rl0, #%07	!reset bit 7!
00C8 0A08  0D0D     221 	cpb	rl0, #%0D
00CC EE01           222 	jr	nz, PRINT_CHAR	!Zeichen ausgeben!
00CE BD0A           223 	ldk	r0, #%0A	!cr in lf!
00D0                224     end GETA			!laueft in PRINT_CHAR weiter!
                    225 
00D0                226     PRINT_CHAR procedure
                    227       entry
00D0 0A08  0A0A     228 	cpb	rl0, #%0A	!Zeichen = LF ?!
00D4 EE06           229 	jr	nz, PUTA	!nein noudal Ausgeben!
00D6 8BAC           230 	cp	r12, r10	!r12=r10=kein Zeichen eingegeben!
00D8 E6EB           231 	jr	z, SET_BOOT	!Boot Kommando laden!
00DA BDE0           232 	ldk	r14, #%00	!Kommando ueber CON eingeben setzen!
00DC BD0D           233 	ldk	r0, #%0D	!cr lf ausgeben!
00DE DFFF           234 	calr	PUTA
00E0 BD0A           235 	ldk	r0, #%0A
00E2                236     end PRINT_CHAR
                    237 
00E2                238     PUTA procedure
                    239       entry
00E2 93F3           240 	push	@r15, r3
00E4 7F06           241 	sc	#TTWR
00E6 97F3           242 	pop	r3, @r15
00E8 9E08           243 	ret	
00EA                244     end PUTA
                    245  
                    246 !*---------------------------------------------------------------------------*!
                    247 !*
                    248  * Fileuebertragung mit UDOS System
                    249  *!
                    250 !*---------------------------------------------------------------------------*!
                    251  
                    252 !input r2 Pointer zu filename string!
                    253  
00EA                254     udopen procedure
                    255       entry
00EA BD50           256 	ldk	r5, #0
00EC 3305  00FA     257 	ldr	udflag, r5	!init udflag!
00F0 C853           258 	ldb	rl0, #'S'	!Kommando Send!
00F2 7F22           259 	sc	#UDWR
00F4 7F20           260 	sc	#UDIN		!acknowledge von udos!
                    261  
00F6 C801           262 	ldb	rl0, #typ	!file typ an udos!
00F8 7F22           263 	sc	#UDWR
00FA 7F20           264 	sc	#UDIN		!acknowledge von udos!
                    265  
                    266 				!Ausgabe filename an udos!
00FC C70A           267 	ldb	rh7, #10	!retries!
00FE A125           268 	ld	r5, r2
0100 CF00           269 udo0:	ldb	rl7, #0		!Checksumme init!
0102 A152           270 	ld	r2, r5
0104 C802           271 	ldb	rl0, #STX	!Start of Text!
0106 7F22           272 	sc	#UDWR
                    273  
0108 2028           274 udo1:	ldb	rl0 ,@r2	!Zeichen von filename!
010A A920           275 	inc	r2, #1
010C 0A08  0000     276 	cpb	rl0, #0		!ende filename ?!
0110 E603           277 	jr	z, udo2
0112 888F           278 	xorb	rl7, rl0	!Checksumme berechnen!
0114 7F22           279 	sc	#UDWR
0116 E8F8           280 	jr	udo1
                    281  
0118 C803           282 udo2:	ldb	rl0, #ETX	!end of text!
011A 7F22           283 	sc	#UDWR
011C ACF8           284 	exb	rl0, rl7
011E 7F22           285 	sc	#UDWR		!Checksumme ausgeben!
0120 7F20           286 	sc	#UDIN		!Warten auf Quittung!
0122 A2B7           287 	resb	rl3, #7
0124 0A0B  0606     288 	cpb	rl3, #ACK
0128 BD10           289 	ldk	r1, #0		!kein Fehler!
012A 9E06           290 	ret	z		!filename richtig uebertragen, file vorhanden!
012C 0A0B  1818     291 	cpb	rl3, #CAN	!Abbrechen ?!
0130 E601           292 	jr	z, uderror
0132 F71A           293 	dbjnz	rh7, udo0	!naechster Versuch!
0134                294     end udopen
                    295  
0134                296     uderror procedure
                    297       entry
0134 C818           298 	ldb	rl0, #CAN	!Abbruch zurueck senden!
0136 7F22           299 	sc	#UDWR
0138 2101  FFFF     300 	ld	r1, #-1		!Error setzen!
013C                301     end uderror
                    302  
013C                303     udclose procedure
                    304       entry
013C 7F20           305 	sc	#UDIN
013E 9E08           306 	ret
0140                307     end udclose
                    308  
0140                309     udread procedure
                    310       entry
0140 C70A           311 	ldb	rh7, #10	!retries!
0142 BD10           312 	ldk	r1, #0		!kein Fehler!
0144 3100  00A2     313 	ldr	r0, udflag
0148 8D04           314 	test	r0
014A E602           315 	jr	z, udr0		!Sprung 1.Aufruf!
014C C806           316 	ldb	rl0, #ACK	!Ack fuer letzen Aufruf!
014E 7F22           317 	sc	#UDWR
                    318  
0150 CF00           319 udr0:	ldb	rl7, #0		!Checksumme init!
0152 A125           320 	ld	r5, r2		!Buffer Pointer retten!
0154 7F20           321 	sc	#UDIN
0156 A2B7           322 	resb	rl3, #7
0158 0A0B  0404     323 	cpb	rl3, #EOT
015C E6EF           324 	jr	z, udclose	!file fertig uebertragen!
                    325  
015E 0A0B  1818     326 	cpb	rl3, #CAN
0162 E6E8           327 	jr	z, uderror	!udos gibt Abbruch!
0164 0A0B  1B1B     328 	cpb	rl3, #ESC
0168 E6E5           329 	jr	z, uderror
                    330  
016A 0A0B  0202     331 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
016E EE0A           332 	jr	nz, udr2	!warten auf ETX und Uebertragung wiederholen!
                    333  
0170 7F20           334 	sc	#UDIN
0172 A0B4           335 	ldb	rh4, rl3	!high count!
0174 7F20           336 	sc	#UDIN
0176 A0BC           337 	ldb	rl4, rl3	!low count!
0178 A146           338 	ld	r6, r4
017A 7F20           339 udr1:	sc	#UDIN		!Daten lesen!
017C 2E2B           340 	ldb	@r2, rl3	!in Buffer!
017E A920           341 	inc	r2, #1
0180 88BF           342 	xorb	rl7, rl3	!Checksumme berechnen!
0182 F485           343 	djnz	r4, udr1
                    344  
0184 7F20           345 udr2:	sc	#UDIN		!warten auf ETX!
0186 A2B7           346 	resb	rl3, #7
0188 0A0B  1B1B     347 	cpb	rl3, #ESC
018C E6D3           348 	jr	z, uderror
018E 0A0B  1818     349 	cpb	rl3, #CAN
0192 E6D0           350 	jr	z, uderror
0194 0A0B  0303     351 	cpb	rl3, #ETX
0198 EEF5           352 	jr	nz, udr2
                    353  
019A 7F20           354 	sc	#UDIN		!Checksumme!
019C 8AFB           355 	cpb	rl3, rl7	!uebertragene = berechnete ?!
019E EE07           356 	jr	nz, udr3
                    357  
01A0 3100  0046     358 	ldr	r0, udflag
01A4 8D04           359 	test	r0
01A6 3307  0040     360 	ldr	udflag, r7	!r7 ist ungleich 0!
01AA EECA           361 	jr	nz, udread	!naechsten Block!
01AC 9E08           362 	ret			!nur nach 1. Block!
                    363  
01AE AA70           364 udr3:	decb	rh7, #1
01B0 E6C1           365 	jr	z, uderror	!Abbruch!
                    366  
01B2 6008  0015     367 	ldb	rl0, NAK	!n mal wiederholen!
01B6 A152           368 	ld	r2, r5		!Buffer Pointer auf Anfang zurueck!
01B8 7F22           369 	sc	#UDWR
01BA E8CA           370 	jr	udr0
01BC                371     end udread
                    372  
                    373  
                    374  
01BC 3E  20  00     375 	MSG_PROMPT array [* byte] := '> %00'
01BF 62  6F  6F     376 	MSG_BOOT array [* byte] := 'boot%l'
01C2 74  0A  
01C4 69  6E  76     377 	MSG_ERROR array [* byte] := 'invalid file%l%00'
01C7 61  6C  69  
01CA 64  20  66  
01CD 69  6C  65  
01D0 0A  00  
01D2 63  61  6E     378 	MSG_NO_LOAD array [* byte] := 'cannot load boot file%l%00'
01D5 6E  6F  74  
01D8 20  6C  6F  
01DB 61  64  20  
01DE 62  6F  6F  
01E1 74  20  66  
01E4 69  6C  65  
01E7 0A  00  
                    379  
01EA                380 	udflag word
01EC                381 	CON_BUFFER array [%0F byte]
                    382  
                    383 end boot0_ud_s

   0 errors
Assembly complete
