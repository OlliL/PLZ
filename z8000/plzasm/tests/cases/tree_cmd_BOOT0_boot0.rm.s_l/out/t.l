

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Module boot0.rm.s (primary bootstrapper)
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:33
                     11 	Version:	1.1
                     12  
                     13 *******************************************************************************
                     14  
                     15 	boot0 remote fuer einen Systemstart von einem Local System
                     16 	unter dem Betriebssystem UDOS
                     17 	(primary bootstrapper)
                     18  
                     19 	bei autonatischem boot bzw Eingabe von CR bei manuellem
                     20 	boot nach der Meldung mit > wird das Programm boot
                     21 	(secundary bootstrapper) von der Diskette des Local Systems
                     22 	uber den Terminal-Kanal in den Speicher des U8000 Systems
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
                     33 boot0_rm_s module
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
                     46  
                     47 	FLAG0 := %3F0		!relative Adresse zu Beginn Monitor RAM!
                     48  
                     49  
                     50 	SOH := %01
                     51 	ESC := %1B
                     52 	ETX := %03
                     53 	ACK := %06
                     54 	CAN := %18
                     55 	STX := %02
                     56 	EOT := %04
                     57 	NAK := %15
                     58  
                     59 	typ := %01		!binary file!
                     60  
                     61  
                     62   global
                     63  
                     64 !*---------------------------------------------------------------------------*!
                     65 !*
                     66  * eigentliches Programm von 8000 auf F800 moven
                     67  *!
                     68 !*---------------------------------------------------------------------------*!
                     69  
                     70  
0000                 71     START procedure
                     72       entry
0000 2102  5800      73 	ld	r2, #%5800	!nonsegmented Systemmode!
0004 7D2A            74 	ldctl	FCW, r2		!fcw setzen!
0006 C2F8            75 	ldb	rh2, #(MOVE_ADR shr 8)
0008 3401  000C      76 	ldar	r1, MAIN	!Quelladr!
000C A12F            77 	ld	r15, r2
000E 210E  0200      78 	ld	r14, #%200
0012 BA11  0E20      79 	ldirb	@r2, @r1, r14
0016 1EF8            80 	jp	@r15
0018                 81     end START
                     82  
                     83 !Dieses Programm ist voll relativ!
                     84 !Es wird auf MOVE_ADR gemoved!
                     85  
                     86  
                     87 !*---------------------------------------------------------------------------*!
                     88 !*
                     89  * Main Procedure
                     90  * Eingabe filename bei manuellem boot
                     91  * (bzw Standardname fuer secundary boot bei automatischem boot)
                     92  * Uebertragung filename an Local System, warten auf Bestaetigung
                     93  * dass file vorhanden, Start der blockweisen Fileuebertragung
                     94  * Laden ab Adr 8000 hex, Segment 0
                     95  * Starten des Programms
                     96  *!
                     97 !*---------------------------------------------------------------------------*!
                     98  
0018                 99     MAIN procedure
                    100       entry
0018 91F6           101 	pushl	@r15, rr6	!Monitor Parameter retten!
001A 91F4           102 	pushl	@r15, rr4
001C 8D44           103 	test	r4		!0=automatischer Boot!
001E EE02           104 	jr	nz, MAIN_LOOP	!manueller Boot r14 ist 0!
                    105  
0020 340E  01B3     106 	ldar	r14, MSG_BOOT	!autom.:boot Kommando laden!
                    107 MAIN_LOOP:
0024 3408  01AC     108 	ldar	r8, MSG_PROMPT
0028 DFC3           109 	calr	PRINT_MSG
002A 340A  01D6     110 	ldar	r10, CON_BUFFER
002E A1AB           111 	ld	r11, r10	!r11 Anf adr Puffer!
0030 A9BD           112 	inc	r11, #%0E	!Ende Puffer!
                    113 MAIN3:
0032 A1AC           114 	ld	r12, r10	!r12 aktueller Puffer Pointer!
                    115 MAIN4:
0034 DFC1           116 	calr	GETA
0036 0A08  0A0A     117 	cpb	rl0, #%0A	!lf = Ende der Eingabe!
003A E608           118 	jr	z, MAIN5
003C 0A08  2F2F     119 	cpb	rl0, #'/'	!Eingabe loeschen!
0040 E6F8           120 	jr	z, MAIN3	!Eingabe wiederholen!
                    121  
0042 2EC8           122 	ldb	@r12, rl0	!Zeichen in Puffer!
0044 A9C0           123 	inc	r12, #%01	!Pointer inc!
0046 8BBC           124 	cp	r12, r11
0048 E9F4           125 	jr	ge, MAIN3	!Eingabe zu lang neu anfangen!
004A E8F4           126 	jr	MAIN4		!naechstes Zeichen!
                    127  
                    128 MAIN5:				!Ende der Eingabe!
004C 0CC8           129 	clrb	@r12		!letztes Byte im Puffer = 0!
                    130  
                    131 !boot file open!
                    132  
004E A1A2           133 	ld	r2, r10
0050 DFB4           134 	calr	rmopen
0052 8D14           135 	test	r1
0054 EE24           136 	jr	nz, MAIN9
                    137  
                    138 !boot file lesen!
                    139  
0056 7602  8000     140 	lda	r2, LOAD_ADR
005A A129           141 	ld	r9, r2
005C DF83           142 	calr	rmread		!1. Block der file lesen!
005E 8D14           143 	test	r1
0060 EE1E           144 	jr	nz, MAIN9	!Fehler!
                    145  
0062 0D91  E707     146 	cp	@r9, #%E707	!Magic Nr!
                    147 				!=nonsegmented, executable!
0066 EE15           148 	jr	nz, MAIN7	!Fehler falsche Magic!
0068 619B  0010     149 	ld	r11, %10(r9)	!Entry Point des Programms!
006C 2100  0018     150 	ld	r0, #%18	!size header!
0070 4190  000A     151 	add	r0, %0A(r9)	!size segment table!
0074 A19A           152 	ld	r10, r9		!LOAD_ADR!
0076 8109           153 	add	r9, r0		!Anfangsadr Programmcode!
0078 8D02           154 	neg	r0
007A 8160           155 	add	r0, r6		!%200-header-segmtable!
007C BA91  00A0     156 	ldirb	@r10, @r9, r0	!Move Code auf LOAD_ADR!
                    157  
0080 A1A2           158 	ld	r2, r10
0082 DF96           159 	calr	rmread		!alle weiteren Bloecke lesen!
0084 8D14           160 	test	r1
0086 EE0B           161 	jr	nz, MAIN9	!Fehler!
                    162  
                    163 				!Ok!
0088 210F  F7F8     164 	ld	r15, #MOVE_ADR - 8	!Stackpointer fuer Parameter neu setzen!
008C 95F4           165 	popl	rr4, @r15	!Rueckladen der Monitor Parameter!
008E 95F6           166 	popl	rr6, @r15
0090 1EB8           167 	jp	@r11		!Sprung zum geladenen Programm!
                    168  
                    169 MAIN7:
0092 DFA8           170 	calr	rmerror
0094 3408  0144     171 	ldar	r8, MSG_ERROR	!Fehler, neue Kommandoeingabe!
                    172 MAIN8:
0098 DFFB           173 	calr	PRINT_MSG
009A BDE0           174 	ldk	r14, #0		!nanuel boot setzen!
009C E8C3           175 	jr	MAIN_LOOP
                    176  
                    177 MAIN9:
009E 3408  0148     178 	ldar	r8, MSG_NO_LOAD
00A2 E8FA           179 	jr	MAIN8		!Fehler!
00A4                180     end MAIN
                    181 
                    182   internal
                    183  
                    184 !*---------------------------------------------------------------------------*!
                    185 !*
                    186  * Ein- Ausgaben an Local System im Terminalmode
                    187  * Fileuebertragung von Local System in Transfer Mode
                    188  *!
                    189 !*---------------------------------------------------------------------------*!
                    190  
00A4                191     PRINT_MSG procedure
                    192       entry
00A4 2088           193 	ldb	rl0, @r8
00A6 8C84           194 	testb	rl0
00A8 9E06           195 	ret	z		!Ausgabe message bis 00!
00AA DFEE           196 	calr	PRINT_CHAR
00AC A980           197 	inc	r8, #%01
00AE E8FA           198 	jr	PRINT_MSG
00B0                199     end PRINT_MSG
                    200 
00B0                201     SET_BOOT procedure
                    202 	entry
00B0 340E  0123     203 	ldar	r14, MSG_BOOT
00B4                204     end SET_BOOT		!laeuft in GETA weiter!
                    205 
00B4                206     GETA procedure
                    207       entry
00B4 8DE4           208 	test	r14
00B6 E603           209 	jr	z, GETA1
00B8 20E8           210 	ldb	rl0, @r14	!Zeichen nicht ueber CON!
                    211 				!sondern aus Message holen!
00BA A9E0           212 	inc	r14, #%01
00BC E804           213 	jr	GETA2
                    214  
                    215 !Zeichen von CON holen!
                    216  
                    217 GETA1:
00BE 93F3           218 	push	@r15, r3
00C0 7F04           219 	sc	#TTIN
00C2 A130           220 	ld	r0, r3
00C4 97F3           221 	pop	r3, @r15
                    222 GETA2:
00C6 A287           223 	resb	rl0, #%07	!reset bit 7!
00C8 0A08  0D0D     224 	cpb	rl0, #%0D
00CC EE01           225 	jr	nz, PRINT_CHAR	!Zeichen ausgeben!
00CE BD0A           226 	ldk	r0, #%0A	!cr in lf!
00D0                227     end GETA			!laueft in PRINT_CHAR weiter!
                    228 
00D0                229     PRINT_CHAR procedure
                    230       entry
00D0 0A08  0A0A     231 	cpb	rl0, #%0A	!Zeichen = LF ?!
00D4 EE06           232 	jr	nz, PUTA	!nein normal Ausgeben!
00D6 8BAC           233 	cp	r12, r10	!r12=r10=kein Zeichen eingegeben!
00D8 E6EB           234 	jr	z, SET_BOOT	!Boot Kommando laden!
00DA BDE0           235 	ldk	r14, #%00	!Kommando ueber CON eingeben setzen!
00DC BD0D           236 	ldk	r0, #%0D	!cr lf ausgeben!
00DE DFFF           237 	calr	PUTA
00E0 BD0A           238 	ldk	r0, #%0A
00E2                239     end PRINT_CHAR
                    240 
00E2                241     PUTA procedure
                    242       entry
00E2 93F3           243 	push	@r15, r3
00E4 7F06           244 	sc	#TTWR
00E6 97F3           245 	pop	r3, @r15
00E8 9E08           246 	ret	
00EA                247     end PUTA
                    248  
                    249 !*---------------------------------------------------------------------------*!
                    250 !*
                    251  * Fileuebertragung mit Local System
                    252  *!
                    253 !*---------------------------------------------------------------------------*!
                    254  
                    255 !input r2 Pointer zu filename string!
                    256  
00EA                257     rmopen procedure
                    258       entry
00EA BD50           259 	ldk	r5, #0
00EC 3305  0112     260 	ldr	rmflag, r5	!init rmflag!
00F0 7D55           261 	ldctl	r5, PSAP
00F2 0305  0010     262 	sub	r5, #(%400-FLAG0)
00F6 2450           263 	setb	@r5, #0		!FLAG0 im Monitor RAM setzen!
00F8 BD01           264 	ldk	r0, #SOH	!Kommando Send file an local!
00FA 7F06           265 	sc	#TTWR
00FC C81B           266 	ldb	rl0, #ESC
00FE 7F06           267 	sc	#TTWR
0100 C853           268 	ldb	rl0, #'S'
0102 7F06           269 	sc	#TTWR
0104 7F04           270 	sc	#TTIN		!acknowledge von local!
                    271  
0106 C801           272 	ldb	rl0, #typ	!file typ an local!
0108 7F06           273 	sc	#TTWR
010A 7F04           274 	sc	#TTIN		!acknowledge von local!
                    275  
                    276 				!Ausgabe filename an local!
010C C70A           277 	ldb	rh7, #10	!retries!
010E A125           278 	ld	r5, r2
0110 CF00           279 rmo0:	ldb	rl7, #0		!Checksumme init!
0112 A152           280 	ld	r2, r5
0114 C802           281 	ldb	rl0, #STX	!Start of Text!
0116 7F06           282 	sc	#TTWR
                    283  
0118 2028           284 rmo1:	ldb	rl0 ,@r2	!Zeichen von filename!
011A A920           285 	inc	r2, #1
011C 0A08  0000     286 	cpb	rl0, #0		!ende filename ?!
0120 E603           287 	jr	z, rmo2
0122 888F           288 	xorb	rl7, rl0	!Checksumme berechnen!
0124 7F06           289 	sc	#TTWR
0126 E8F8           290 	jr	rmo1
                    291  
0128 C803           292 rmo2:	ldb	rl0, #ETX	!end of text!
012A 7F06           293 	sc	#TTWR
012C ACF8           294 	exb	rl0, rl7
012E 7F06           295 	sc	#TTWR		!Checksumme ausgeben!
0130 7F04           296 	sc	#TTIN		!Warten auf Quittung!
0132 A2B7           297 	resb	rl3, #7
0134 0A0B  0606     298 	cpb	rl3, #ACK
0138 BD10           299 	ldk	r1, #0		!kein Fehler!
013A 9E06           300 	ret	z		!filename richtig uebertragen, file vorhanden!
013C 0A0B  1818     301 	cpb	rl3, #CAN	!Abbrechen ?!
0140 E601           302 	jr	z, rmerror
0142 F71A           303 	dbjnz	rh7, rmo0	!naechster Versuch!
0144                304     end rmopen
                    305  
0144                306     rmerror procedure
                    307       entry
0144 C818           308 	ldb	rl0, #CAN	!Abbruch zurueck senden!
0146 7F06           309 	sc	#TTWR
0148 2101  FFFF     310 	ld	r1, #-1		!Error setzen!
014C                311     end rmerror
                    312  
014C                313     rmclose procedure
                    314       entry
014C 7F04           315 	sc	#TTIN
014E 7D35           316 	ldctl	r3, PSAP
0150 0303  0010     317 	sub	r3, #(%400-FLAG0)
0154 2230           318 	resb	@r3, #0		!FLAG0 im Monitor RAM ruecksetzen!
0156 9E08           319 	ret
0158                320     end rmclose
                    321  
0158                322     rmread procedure
                    323       entry
0158 C70A           324 	ldb	rh7, #10	!retries!
015A BD10           325 	ldk	r1, #0		!kein Fehler!
015C 3100  00A2     326 	ldr	r0, rmflag
0160 8D04           327 	test	r0
0162 E602           328 	jr	z, rmr0		!Sprung 1.Aufruf!
0164 C806           329 	ldb	rl0, #ACK	!Ack fuer letzen Aufruf!
0166 7F06           330 	sc	#TTWR
                    331  
0168 CF00           332 rmr0:	ldb	rl7, #0		!Checksumme init!
016A A125           333 	ld	r5, r2		!Buffer Pointer retten!
016C 7F04           334 	sc	#TTIN
016E A2B7           335 	resb	rl3, #7
0170 0A0B  0404     336 	cpb	rl3, #EOT
0174 E6EB           337 	jr	z, rmclose	!file fertig uebertragen!
                    338  
0176 0A0B  1818     339 	cpb	rl3, #CAN
017A E6E4           340 	jr	z, rmerror	!local gibt Abbruch!
017C 0A0B  1B1B     341 	cpb	rl3, #ESC
0180 E6E1           342 	jr	z, rmerror
                    343  
0182 0A0B  0202     344 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
0186 EE0A           345 	jr	nz, rmr2	!warten auf ETX und Uebertragung wiederholen!
                    346  
0188 7F04           347 	sc	#TTIN
018A A0B4           348 	ldb	rh4, rl3	!high count!
018C 7F04           349 	sc	#TTIN
018E A0BC           350 	ldb	rl4, rl3	!low count!
0190 A146           351 	ld	r6, r4
0192 7F04           352 rmr1:	sc	#TTIN		!Daten lesen!
0194 2E2B           353 	ldb	@r2, rl3	!in Buffer!
0196 A920           354 	inc	r2, #1
0198 88BF           355 	xorb	rl7, rl3	!Checksumme berechnen!
019A F485           356 	djnz	r4, rmr1
                    357  
019C 7F04           358 rmr2:	sc	#TTIN		!warten auf ETX!
019E A2B7           359 	resb	rl3, #7
01A0 0A0B  1B1B     360 	cpb	rl3, #ESC
01A4 E6CF           361 	jr	z, rmerror
01A6 0A0B  1818     362 	cpb	rl3, #CAN
01AA E6CC           363 	jr	z, rmerror
01AC 0A0B  0303     364 	cpb	rl3, #ETX
01B0 EEF5           365 	jr	nz, rmr2
                    366  
01B2 7F04           367 	sc	#TTIN		!Checksumme!
01B4 8AFB           368 	cpb	rl3, rl7	!uebertragene = berechnete ?!
01B6 EE07           369 	jr	nz, rmr3
                    370  
01B8 3100  0046     371 	ldr	r0, rmflag
01BC 8D04           372 	test	r0
01BE 3307  0040     373 	ldr	rmflag, r7	!r7 ist ungleich 0!
01C2 EECA           374 	jr	nz, rmread	!naechsten Block!
01C4 9E08           375 	ret			!nur nach 1. Block!
                    376  
01C6 AA70           377 rmr3:	decb	rh7, #1
01C8 E6BD           378 	jr	z, rmerror	!Abbruch!
                    379  
01CA 6008  0015     380 	ldb	rl0, NAK	!n mal wiederholen!
01CE A152           381 	ld	r2, r5		!Buffer Pointer auf Anfang zurueck!
01D0 7F06           382 	sc	#TTWR
01D2 E8CA           383 	jr	rmr0
01D4                384     end rmread
                    385  
                    386  
                    387  
01D4 3E  20  00     388 	MSG_PROMPT array [* byte] := '> %00'
01D7 62  6F  6F     389 	MSG_BOOT array [* byte] := 'boot%l'
01DA 74  0A  
01DC 69  6E  76     390 	MSG_ERROR array [* byte] := 'invalid file%l%00'
01DF 61  6C  69  
01E2 64  20  66  
01E5 69  6C  65  
01E8 0A  00  
01EA 63  61  6E     391 	MSG_NO_LOAD array [* byte] := 'cannot load boot file%l%00'
01ED 6E  6F  74  
01F0 20  6C  6F  
01F3 61  64  20  
01F6 62  6F  6F  
01F9 74  20  66  
01FC 69  6C  65  
01FF 0A  00  
                    392  
0202                393 	rmflag word
0204                394 	CON_BUFFER array [%0F byte]
                    395  
                    396 end boot0_rm_s

   0 errors
Assembly complete
