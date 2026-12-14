

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 
                      2 !******************************************************************************
                      3 *******************************************************************************
                      4 
                      5   P8000/compact-Firmware	       (C) ZFT/KEAW Abt. Basissoftware - 1989
                      6   Hardware-Test fuer
                      7   WDOS-Erweiterungs-Modul
                      8 
                      9   Modul:	twem
                     10   Bearbeiter:	M. Klatte, V. Gustavs
                     11   Datum:	1/89, 5/89, 6/89
                     12   Version:	1.1
                     13 
                     14 *******************************************************************************
                     15 ******************************************************************************!
                     16 
                     17 
                     18 twem	module
                     19 
                     20 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     21 Externe Prozeduren und Datenfelder
                     22 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     23 
                     24 	EXTERNAL
                     25 WR_2BS		procedure
                     26 WR_2SP		procedure
                     27 WR_TESTNR	procedure
                     28 MSG_ERROR	procedure
                     29 
                     30 
                     31 	EXTERNAL
                     32 ERRPAR_ID	word
                     33 ERR_CNT		word
                     34 
                     35 
                     36 
                     37 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     38 Konstantendeklaration
                     39 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     40 
                     41 ! System Calls !
                     42 
                     43 	CONSTANT
                     44 SC_SEGV		:= 1
                     45 SC_NSEGV	:= 2
                     46 
                     47 S_BNK		:= %FFC1	! Speicherbankumschaltung !
                     48 
                     49 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     50 Startadressen fuer U80601-Code im Erweiterungs-RAM
                     51 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     52 
                     53 RAMZIEL3	:= %FF00FFF0	! Startadresse fuer U80601-Code Test3 !
                     54 RAMZIEL4	:= %FF00FFD0	! Startadresse fuer U80601-Code Test4 !
                     55 RAMZIEL5	:= %FF00FFAC	! Startadresse fuer U80601-Code Test5 !
                     56 RAMZIEL6	:= %FF00FFA8	! Startadresse fuer U80601-Code Test6 !
                     57 RETCODE		:= %FF00FFFC	! U80601 returncode-Bereich !
                     58 INTTAB		:= %F0000000	! U80601-INT-Tabelle im U8000-SEG-Nr.70 !
                     59 INT1		:= %FF01	! INT-Vektor 1 !
                     60 
                     61 ! U80601-Port Definitionen !
                     62 
                     63 CPU2PORT	:= %FF1F	! U80601 Portadresse !
                     64 RESET		:= %FEFF	! U80601 RESET !
                     65 RUN		:= %FFFF	! U80601 Starten !
                     66 
                     67 ! Konstanten fuer Testmuster !
                     68 
                     69 MUSTERLEN	:= 17
                     70 MUPROSEG	:= %FFFF / MUSTERLEN
                     71 
                     72 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     73 Teststatuscodes und Fehlercodes
                     74 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     75 
                     76 TESTNR1		:= %A0		! EXRAM-Test durch U8000 !
                     77 TESTNR2		:= %B0		! Paritaetstest durch U8000 !
                     78 TESTNR3		:= %C0		! U80601 Anlauftest !
                     79 TESTNR4		:= %D0		! INT-Test U80601 <-> U8000 !
                     80 TESTNR5		:= %E0		! EXRAM-Test vom U80601 !
                     81 TESTNR6		:= %F0		! Test des DPRC 8207 !
                     82 
                     83 errx1		:= 1		! Datenuebertragungsfehler beim U80601-Programm!
                     84 errx2		:= 2		! U80601 laeuft nicht an !
                     85 errx3		:= 3		! Falsche SEG-Nr. beim Speichertest !
                     86 errx4		:= 4		! Falsches Datenbyte beim Speichertest !
                     87 
                     88 err11		:= TESTNR1+errx1	! nicht benutzt !
                     89 err12		:= TESTNR1+errx2	! nicht benutzt !
                     90 err13		:= TESTNR1+errx3	! Falsche SEG-Nr. beim Speichertest !
                     91 err14		:= TESTNR1+errx4	! Falsches Datenbyte beim Speichertest !
                     92 
                     93 err21		:= TESTNR2+errx1	! Uebertragungsfehler in DRAM !
                     94 err22		:= TESTNR2+errx2	! nicht benutzt !
                     95 err23		:= TESTNR2+errx3	! nicht benutzt !
                     96 err24		:= TESTNR2+errx4	! Falsches Datenbyte beim Speichertest !
                     97 
                     98 err31		:= TESTNR3+errx1	! moveerror im Test 3 !
                     99 err32		:= TESTNR3+errx2	! U80601 laeuft nicht an !
                    100 
                    101 err41		:= TESTNR4+errx1	! moveerror im Test 4 !
                    102 err42		:= TESTNR4+errx2	! U80601 laeuft nicht an !
                    103 err43		:= TESTNR4+errx3	! nicht benutzt !
                    104 err44		:= TESTNR4+errx4	! nicht benutzt !
                    105 err45		:= TESTNR4 + 5		! U80601 springt falsche ISR an !
                    106 err46		:= TESTNR4 + 6		! U80601 springt ISR nicht an !
                    107 err47		:= TESTNR4 + 7		! U8000 hat keinen NVI empfangen !
                    108 
                    109 err51		:= TESTNR5+errx1	! moveerror im Test 5 !
                    110 err52		:= TESTNR5+errx2	! U80601 laeuft nicht an !
                    111 err53		:= TESTNR5+errx3	! Falsche SEG-Nr. beim Speichertest !
                    112 err54		:= TESTNR5+errx4	! Falsches Datenbyte beim Speichertest !
                    113 
                    114 err61		:= TESTNR6+errx1	! moveerror im Test 6 !
                    115 err62		:= TESTNR6+errx2	! U80601 laeuft nicht an !
                    116 err63		:= TESTNR6+errx3	! Falsche SEG-Nr. beim Speichertest !
                    117 err64		:= TESTNR6+errx4	! Falsches Datenbyte beim Speichertest !
                    118 
                    119 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    120 Pointer fuer U80601-ISR-Tabelle
                    121 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    122 
                    123 INTERNAL
                    124 
0000 E4             125 ISRP6	byte := %E4		! Startadresse ISR PC-Lowteil !
0001 FF             126 	byte := %FF		!      "        "  PC-Highteil!
0002 00             127 	byte := %00		! Code-Segment Lowteil !
0003 F0             128 	byte := %F0		!   "      "   Highteil !
                    129 
                    130 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    131 Pointer fuer U80601-INT-SERVICE-ERROR-ROUTINE
                    132 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    133 
0004 F2             134 ISRERRP	byte := %F2		! Startadresse ISRERR PC-Lowteil !
0005 FF             135 	byte := %FF		!      "          "   PC-Highteil!
0006 00             136 	byte := %00		! Code-Segment Lowteil !
0007 F0             137 	byte := %F0		!   "      "   Highteil !
                    138 
                    139 
                    140 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    141 Testmuster zum Testen des RAM-Bereiches
                    142 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    143 INTERNAL
                    144 
0008 01  02  03     145 MUSTER  ARRAY	[MUSTERLEN BYTE] := [%1 %2 %3 %4 %5 %6 %7 %8 %9
000B 04  05  06  
000E 07  08  09  
0011 10  11  12  
0014 13  14  15  
0017 16  17  
                    146 				%10 %11 %12 %13 %14 %15 %16 %17]
                    147 
                    148 
001A                149 REM_PARNMI	word	! Merker: Paritaets-NMI !
001C                150 REM_NVI		word	! Merker: NVI vom U80601 !
                    151 
                    152 
                    153 
                    154 
                    155 !*******************************************************************************
                    156 Prozeduren
                    157 *******************************************************************************!
                    158 
                    159 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    160 PROCEDURE test600
                    161 Diese Prozedur fuehrt fuenf Tests durch:
                    162 1. RAM-Test vom U8000 aus
                    163 2. Paritaetstest
                    164 3. Anlauftest des U80601
                    165 4. Test der Interrupts zwischen U8000 und U80601
                    166 5. RAM-Test vom U80601 aus
                    167 6. Test des Dualport-RAM-controllers
                    168 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    169 
                    170 	GLOBAL
0000                171 _WEM_	PROCEDURE
                    172 	entry
                    173 
0000 7F02           174 	sc	#SC_NSEGV		! Nichtsegmentierte Vers. einstellen !
                    175 
0002 ABFD           176 	dec	r15,#14			! Retten der Saferegister r8-r14 !
0004 1CF9  0806     177 	ldm	@r15,r8,#7
0008 8888           178 	xorb	rl0, rl0
000A 3A86  FFC1     179 	outb	S_BNK, rl0		! MONITOR PROM & RAM einschalten !
000E 5F00  0000*    180 	call	WR_2SP
0012 4D05  0000*    181 	ld	ERR_CNT, #0
0016 0000  
                    182 
0018 5F00  0056'    183 	call	test1			! U80601-RAM-Test vom U8000	!
001C EE10           184 	jr	nz, error		! wenn Fehler, jp		!
                    185 
001E 5F00  00B0'    186 	call	test2			! Paritaetstest 		!
0022 EE0D           187 	jr	nz, error		! wenn Fehler, jp		!
                    188 
0024 5F00  0138'    189 	call	test3			! U80601 Anlauf-Test		!
0028 EE0A           190 	jr	nz, error		! wenn Fehler, jp		!
                    191 
002A 5F00  0188'    192 	call	test4			! INT-TEST U8000 <-> U80601	!
002E EE07           193 	jr	nz, error		! wenn Fehler, jp		!
                    194 
0030 5F00  02A4'    195 	call	test5			! RAM-Zugriff vom U80601	!
0034 EE04           196 	jr	nz, error		! wenn Fehler, jp		!
                    197 
0036 5F00  031A'    198 	call	test6			! Test des DPRC 8207		!
003A EE01           199 	jr	nz, error		! wenn Fehler, jp		!
                    200 
003C E802           201 	jr	teste
                    202 
003E 5F00  0000*    203 error:	call	MSG_ERROR		! Felerausgabe !
                    204 
                    205 teste:
0042 5F00  0000*    206 	call	WR_2BS
0046 5F00  0000*    207 	call	WR_2SP
004A 5F00  0000*    208 	call	WR_2BS
                    209 
004E 1CF1  0806     210 	ldm	r8,@r15,#7		! Saveregister r8-r14 regenerieren !
0052 A9FD           211 	inc	r15,#14
0054 9E08           212 	ret
                    213 
0056                214 end _WEM_
                    215 
                    216 
                    217 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    218 PROCEDURE test1
                    219 Schreiben und Lesen des U80601-RAM-Bereiches, Vergleich mit vorgegebenem
                    220 Datenmuster in Feld MUSTER;
                    221 Ausgabe der Adresse sowie Soll- und Istdaten des fehlerhaften RAM-bytes
                    222 
                    223 Benutzte Register: r4 ... r13
                    224 r4	Fehler-Istwert
                    225 r5	Sollwert bei Fehler
                    226 rr6	Zieladresse
                    227 r8	Testnummer
                    228 r9	Anzahl der Segmente
                    229 rr10	Quelladresse
                    230 r12	Blocklaenge
                    231 r13	Anzahl der Bloecke pro Segment
                    232 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    233 
                    234 	GLOBAL
0056                235 test1	procedure
                    236 	entry
                    237 
0056 5F00  0452'    238 	call	reset80601		! RESET an U80601 !
005A 2108  00A0     239 	ld	r8, #TESTNR1		! Test-Nr. laden !
005E 8811           240 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
0060 5F00  0000*    241 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    242 
                    243 !Paritaetskontrolle ausschalten!
                    244 
0064 3AD4  FFC1     245 	inb	rl5, S_BNK
0068 A2D3           246 	resb	rl5, #3
006A 3AD6  FFC1     247 	outb	S_BNK, rl5
                    248 
                    249 !U80601-RAM mit Muster fuellen!
                    250 
006E 210A  8000     251 	ld	r10, #%8000		!Quellsegment des Datenmusters!
0072 2106  F000     252 	ld	r6, #%F000		!Zielsegment= %70!
0076 2109  0010     253 	ld	r9, #16			!16 Segmente a 64K = 1MByte !
                    254 
007A 210D  0F0F     255 test11:	ld	r13, #MUPROSEG		!Anzahl der zu schreibenden Bloecke!
007E 2107  0000     256 	ld	r7, #0			! Zieloffset !
0082 7F01           257 	sc	#SC_SEGV
                    258 
0084 210B  0008'    259 test12:	ld	r11, #MUSTER		!Offset Quelle!
0088 210C  0011     260 	ld	r12, #MUSTERLEN		!Blocklaenge!
008C BAA1  0C60     261 	ldirb	@r6, @r10, r12		!Speicher schreiben!
0090 FD87           262 	djnz	r13, test12		!Wiederholung!
                    263 
0092 2E66           264 	ldb	@r6, rh6		!Segmentnummer eintragen!
0094 7F02           265 	sc	#SC_NSEGV
0096 A860           266 	incb	rh6			!naechstes Segment!
0098 F990           267 	djnz	r9, test11
                    268 
                    269 !Speicher testen!
                    270 
009A 210A  8000     271 	ld	r10,#%8000		!SEG des Soll-Musters!
009E 2106  F000     272 	ld	r6, #%F000		!Segment 70 testen!
00A2 2109  0010     273 	ld	r9, #16			!16 Segmente testen!
00A6 DE52           274 	calr	sp_test			!Daten im U80601-RAM mit Sollwert vergl.!
                    275 
                    276 	! Setzen des Z-Flag in Abhaenigkeit des Testergebnisses !
                    277 
00A8 A183           278 	ld	r3, r8
00AA 0703  000F     279 	and	r3, #%F			!wenn Fehler, dann ZF=0!
00AE 9E08           280 	ret
                    281 
00B0                282 end	test1
                    283 
                    284 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    285 PROCEDURE test2
                    286 Test 2 : Paritaetstest
                    287 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    288 
                    289 	GLOBAL
00B0                290 test2	PROCEDURE
                    291 	entry
                    292 
00B0 5F00  0452'    293 	call	reset80601		! RESET an U80601 !
00B4 2108  00B0     294 	ld	r8, #TESTNR2		!Testnr. laden!
00B8 8811           295 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
00BA 5F00  0000*    296 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    297 
                    298 
                    299 !Speicher mit Testdatenmuster fuellen!
                    300 
00BE 2102  0010     301 	ld	r2, #16			!Anzahl der Segmente!
00C2 140A  F000     302 	ldl	rr10, #%F0000000	!Zieladresse Segment %70! 
00C6 0000  
00C8 2103  0008     303 test21:	ld	r3, #8			! 8 * %2000 = 64k = 1 SEG!
00CC 2104  2000     304 test22:	ld	r4, #%2000		!Datenlaenge!
00D0 1406  8000     305 	ldl	rr6, #%80000000		!Quelladresse  (Monitorprogramm)!
00D4 0000  
00D6 DE9B           306 	calr	MOVE6
00D8 A780           307 	bit	r8,#0			! move error ? !
00DA EE2A           308 	jr	nz,test2end		! wenn Fehler, JP !
00DC F389           309 	djnz	r3, test22
                    310 
00DE 010A  0100     311 	add	r10, #%100		!naechstes Segment!
00E2 F28E           312 	djnz	r2, test21
                    313 
00E4 3AD4  FFC1     314 	inb	rl5, S_BNK
00E8 A4D3           315 	setb	rl5, #3			!Paritaetskontrolle einschalten!
00EA 3AD6  FFC1     316 	outb	S_BNK, rl5
                    317 
00EE 140A  F000     318 	ldl	rr10, #%F0000000	!erste zu testende RAM-Adresse Seg 70!
00F2 0000  
                    319 
00F4 4D05  001A'    320 test24:	ld	REM_PARNMI, #0		!Merkzelle Paritaets-NMI loeschen!
00F8 0000  
00FA 7F01           321 	sc	#SC_SEGV
00FC 21A4           322 	ld	r4, @r10		!Wort ruecklesen!
00FE 7F02           323 	sc	#SC_NSEGV
0100 4D04  001A'    324 	test	REM_PARNMI		!Paritaetsfehler?!
0104 E60A           325 	jr	z, test25		!nein!
0106 4D05  0000*    326 	ld	ERRPAR_ID, #%EA		! r6=SEG, r7=off, r5=Soll, r4=Ist !
010A 00EA  
010C 0108  0004     327 	add	r8, #errx4		! Fehlercode fuer falsche Daten !
0110 94A6           328 	ldl	rr6,rr10		! Fehler-Adresse umladen !
0112 070B  1FFF     329 	and	r11, #%1FFF		! Sollwert-Adresse bilden !
0116 21B5           330 	ld	r5, @r11		! Sollwert aus SEG 0 laden !
0118 E80B           331 	jr	test2end
                    332 
011A A9B1           333 test25:	inc	r11, #2			!naechstes Wort!
011C 8DB4           334 	test	r11			!ganzes Segment geprueft?!
011E EEEA           335 	jr	nz, test24		!nein!
                    336 
0120 010A  0100     337 	add	r10, #%100		!naechstes Segment!
0124 EEE7           338 	jr	nz, test24
                    339 
0126 3AD4  FFC1     340 	inb	rl5, S_BNK
012A A2D3           341 	resb	rl5, #3			!Paritaetskontrolle ausschalten!
012C 3AD6  FFC1     342 	outb	S_BNK, rl5
                    343 
                    344 	!Setzen des Z-Flags in Abhaengigkeit des Testergebnisses!
                    345 
                    346 test2end:
0130 A183           347 	ld	r3, r8
0132 0703  000F     348 	and	r3, #%F			!wenn Fehler, dann ZF=0!
0136 9E08           349 	ret
                    350 
0138                351 end	test2
                    352 
                    353 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    354 PROCEDURE test3
                    355 Test 3 : Anlauf U80601
                    356 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    357 
                    358 	GLOBAL
0138                359 test3	PROCEDURE
                    360 	entry
                    361 
0138 5F00  0452'    362 	call	reset80601		! RESET an U80601 !
013C 2108  00C0     363 	ld	r8, #TESTNR3		! Testnr. laden !
0140 8811           364 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
0142 5F00  0000*    365 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    366 
                    367 
0146 2106  8000     368 	ld	r6, #%8000		! SEG-Nr. Quelle !
014A 2107  001E'    369 	ld	r7, #t3c86		! OFFSET Quelle laden !
014E 6104  002E'    370 	ld	r4, lt3c86		! Laenge in Byte !
0152 140A  FF00     371 	ldl	rr10, #RAMZIEL3
0156 FFF0  
0158 DEDC           372 	calr	MOVE6			! Testprogramm f. U80601 in letztes SEG laden !
015A A780           373 	bit	r8,#0			! move error ? !
015C EE0F           374 	jr	nz,test3end		! wenn Fehler, JP !
                    375 
015E 5F00  0460'    376 	call	run80601		! Start des Testprogramms !
                    377 
0162 5F00  046E'    378 	call	time			! 1ms warten !
                    379 
0166 5F00  047A'    380 	call	getrc			! r6 := U80601 returncode !
016A 8B86           381 	cp	r6, r8			!Codewort testen (returncode=Test-Nr.?)!
016C E607           382 	jr	z,test3end		! wenn ja, Codewort o.k., JP !
                    383 
016E A167           384 	ld	r7, r6			! Istwert holen !
0170 A186           385 	ld	r6, r8			! Sollwert laden !
0172 2108  00C2     386 	ld	r8, #err32		! Fehlercode laden !
0176 4D05  0000*    387 	ld	ERRPAR_ID, #%A0		! Fehlerparameter: r6=Soll, r7=Ist !
017A 00A0  
                    388 	
                    389 test3end:
017C 5F00  0452'    390 	call	reset80601
                    391 
                    392 	! Setzen des Z-Flag in Abhaenigkeit des Testergebnisses !
                    393 
0180 A183           394 	ld	r3, r8
0182 0703  000F     395 	and	r3, #%F			! wenn Fehler, dann ZF=0 !
0186 9E08           396 	ret
                    397 
0188                398 end	test3
                    399 
                    400 
                    401 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    402 PROCEDURE test4
                    403 Test 4 : INT-Verkehr U8000 <-> U80601
                    404 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    405 
                    406 	GLOBAL
0188                407 test4	PROCEDURE
                    408 	entry
                    409 
0188 93F0           410 	push	@r15, r0
018A 93F1           411 	push	@r15, r1
                    412 
018C 5F00  0452'    413 	call	reset80601		! RESET an U80601 !
0190 2108  00D0     414 	ld	r8, #TESTNR4		! Testnr. laden !
0194 8811           415 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
0196 5F00  0000*    416 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    417 
                    418 
                    419 ! Systeme fuer INT-Pruefung U80601 initialisieren !
                    420 
                    421 	! INT-Vector-Tabelle fuer U80601 erzeugen !
                    422 
019A 2106  8000     423 	ld	r6, #%8000		! SEG-NR. des Quellbereichs !
019E 2107  0004'    424 	ld	r7, #ISRERRP		! OFFSET ISRERR-Pointer !
01A2 2104  0004     425 	ld	r4, #4			! Laenge in Byte !
01A6 140A  F000     426 	ldl	rr10, #INTTAB		! Zieladr. der INT-Tabelle !
01AA 0000  
01AC DF06           427 	calr	MOVE6			! move des ersten INT-Pointers !
01AE A780           428 	bit	r8, #0			! Fehler beim copieren ?   !
01B0 EE71           429 	jr	nz, test4end		! Wenn ja, JP !
                    430 
                    431 	! Vervielfachung dieses Pointers auf alle 256 INT-Adressen !
                    432 
01B2 2109  0004     433 	ld	r9, #4			! Startwert fuer Byte-Zaehler !
01B6 2102  0008     434 	ld	r2, #8			! Startwert Wiederholungszaehler !
                    435 
01BA 1406  F000     436 test41:	ldl	rr6, #INTTAB		! Quelladresse laden !
01BE 0000  
                    437 					! Zieladr. steht noch in rr10 !
01C0 A194           438 	ld	r4,r9			! Aktuelle Byteanzahl laden !
01C2 DF11           439 	calr	MOVE6			! Copieren der ersten Pointer !
01C4 A780           440 	bit	r8, #0			! Fehler beim copieren ?   !
01C6 EE66           441 	jr	nz, test4end		! Wenn ja, JP !
                    442 
01C8 B391  0001     443 	sll	r9, #1			! Neuer Startwert = 2 * Alt  !
01CC F28A           444 	djnz	r2, test41		! Wiederholen bis alle Pointer geladen !
                    445 
                    446 	! Code fuer U80601 laden !
                    447 
01CE 2106  8000     448 	ld	r6, #%8000		! SEG-Nr. Quelle !
01D2 2107  0030'    449 	ld	r7, #t4c86		! OFFSET Quelle !
01D6 6104  0060'    450 	ld	r4, lt4c86		! Laenge in Byte !
01DA 140A  FF00     451 	ldl	rr10, #RAMZIEL4		! Zieladresse laden !
01DE FFD0  
01E0 DF20           452 	calr	MOVE6			! U80601-Code in Zielbereich bringen !
01E2 A780           453 	bit	r8, #0
01E4 EE57           454 	jr	nz,test4end		! wenn Fehler, JP !
                    455 
                    456 	! U8000 fuer NVI Vorbereiten (Programm-Status fuer NVI laden) !
                    457 
01E6 7D95           458 	ldctl	r9, PSAPOFF		! PSAP-OFFSET holen !
01E8 4D95  0032     459 	ld	%32(r9), #%4000		! FCW laden !
01EC 4000  
01EE 4D95  0034     460 	ld	%34(r9), #%8000		! PC-SEG laden !
01F2 8000  
01F4 4D95  0036     461 	ld	%36(r9), #NVISR6	! PC-OFFSET laden !
01F8 0490' 
                    462 
                    463 	! U80601 fuer INT initialisieren und ueberpruefen !
                    464 
01FA DECE           465 	calr	run80601		! U80601 fuer INT initialisieren !
01FC DEC8           466 	calr	time
01FE DEC3           467 	calr	getrc			! r6 := U80601 returncode !
0200 8B86           468 	cp	r6,r8
0202 E606           469 	jr	z,test42		! wenn o.k., JP !
                    470 
0204 2108  00D2     471 	ld	r8, #err42		! U80601 laeuft nicht an !
0208 4D05  0000*    472 	ld	ERRPAR_ID, #%80		! als Fehlerparameter nur r6 !
020C 0080  
020E E842           473 	jr	test4end
                    474 
                    475 ! 256 INT-Vektoren an den U80601 geben und die Ausfuehrung kontr. !
                    476 
0210 4D05  0000*    477 test42: ld	ERRPAR_ID, #%A0		! Parameter : r6 r7 !
0214 00A0  
0216 A180           478 	ld	r0, r8			! r0 := Test-Nr. !
0218 2101  FF01     479 	ld	r1, #INT1		! erster INT-Vektor !
021C 2102  0100     480 	ld	r2, #256		! INT-Zaehler laden !
0220 140C  F000     481 	ldl	rr12, #INTTAB+4		! Zeiger auf INT-Pointer 1 !
0224 0004  
                    482 
                    483 test43:	
                    484 	! ISR-Pointer an aktuelle Position in die INT-Tabelle eintragen !
                    485 
0226 2106  8000     486 	ld	r6, #%8000		! SEG-NR. des Quellbereichs !
022A 2107  0000'    487 	ld	r7, #ISRP6		! OFFSET ISR-Pointer !
022E 2104  0004     488 	ld	r4, #4			! Laenge in Byte !
0232 94CA           489 	ldl	rr10, rr12		! Zieladr. in der INT-Tabelle !
0234 DF4A           490 	calr	MOVE6
0236 A780           491 	bit	r8, #0			! Fehler beim copieren ?   !
0238 EE2D           492 	jr	nz, test4end		! Wenn ja, JP !
                    493 
023A 4D08  001C'    494 	clr	REM_NVI			! Merker fuer NVI loeschen !
023E 7C06           495 	ei	nvi			! NVI erlauben  !
0240 3B16  FF1F     496 	out	CPU2PORT, r1		! VINT an U80601 !
0244 DEEC           497 	calr	time			! auf NVI vom U80601 warten !
                    498 
                    499 	! Ueberpruefung ob U80601 seine ISR angesprungen hat !
                    500 
0246 DEE7           501 	calr	getrc			! r6 := Returncode (rh6=INTV / rl6=Test-Nr.) !
0248 A090           502 	ldb	rh0, rl1		! rh0 := Soll-INT-Vektor !
024A 4D05  0000*    503 	ld	ERRPAR_ID, #0		! keine Parameterausgabe !
024E 0000  
0250 0A0E  D3D3     504 	cpb	rl6, #err43		!falsche ISR angesprungen?!
0254 E61F           505 	jr	eq, test4end		!ja!
0256 8B06           506 	cp	r6, r0			! Istwert = Sollwert ? !
0258 E608           507 	jr	eq, test44		! wenn o.k., jp !
025A 4D05  0000*    508 	ld	ERRPAR_ID, #%A0		! r6=Soll, r7=Ist !
025E 00A0  
0260 2108  00D4     509 	ld	r8, #err44		! Fehlercode laden !
0264 A167           510 	ld	r7,r6			! Istwert laden !
0266 A106           511 	ld	r6,r0			! Sollwert laden !
0268 E815           512 	jr	test4end
                    513 
                    514 	! Test ob U8000 NVI registriert hat !
                    515 
026A 4D04  001C'    516 test44:	test	REM_NVI			! NVI gespeichert ? !
026E EE03           517 	jr	nz, test45		! wenn ja, jp !
0270 2108  00D5     518 	ld	r8, #err45		! Fehlercode laden !
0274 E80F           519 	jr	test4end
                    520 
                    521 test45:
                    522 	! INT-Pointer in INT-Tabelle auf ISRERR zurueckstellen !
                    523 
0276 2106  8000     524 	ld	r6, #%8000		! SEG-NR. des Quellbereichs !
027A 2107  0004'    525 	ld	r7, #ISRERRP		! OFFSET ISRERR-Pointer !
027E 2104  0004     526 	ld	r4, #4			! Laenge in Byte !
0282 94CA           527 	ldl	rr10, rr12		! aktuelle Zieladr. in der INT-Tabelle !
0284 DF72           528 	calr	MOVE6
0286 A780           529 	bit	r8, #0			! Fehler beim copieren ?   !
0288 EE05           530 	jr	nz, test4end		! Wenn ja, JP !
                    531 
028A A9D3           532 	inc	r13, #4			! OFFSET des aktuellen ISR-Pointers erhoehen !
028C 070D  03FF     533 	and	r13, #%3FF		! auf MODULO %400 bringen !
0290 A890           534 	incb	rl1			! naechster INT-Vektor !
                    535 
0292 F2B7           536 	djnz	r2, test43
                    537 
                    538 test4end:
0294 7C02           539 	di	nvi			! U8000 NVI sperren !
0296 DF23           540 	calr	reset80601
                    541 
                    542 	! Setzen des Z-Flag in Abhaenigkeit des Testergebnisses !
                    543 
0298 A183           544 	ld	r3, r8
029A 0703  000F     545 	and	r3, #%F			! wenn Fehler, dann ZF=0 !
                    546 
029E 97F1           547 	pop	r1, @r15
02A0 97F0           548 	pop	r0, @r15
02A2 9E08           549 	ret
                    550 
02A4                551 end	test4
                    552 
                    553 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    554 PROCEDURE test5
                    555 Test 5 : U80601 traegt Muster in RAM, U8000 testet
                    556 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    557 
                    558 	GLOBAL
02A4                559 test5	PROCEDURE
                    560 	entry
                    561 
02A4 5F00  0452'    562 	call	reset80601		! RESET an U80601 !
02A8 2108  00E0     563 	ld	r8, #TESTNR5		! Testnr. laden !
02AC 8811           564 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
02AE 5F00  0000*    565 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    566 
                    567 	
                    568 	!Speicherbereich fuer U80601 loeschen!
                    569 
02B2 DF6E           570 	calr	clrmem
                    571 
                    572 	! Code fuer U80601 laden !
                    573 
02B4 2106  8000     574 	ld	r6, #%8000		! SEG-Nr. Quelle !
02B8 2107  0062'    575 	ld	r7, #t5c86		! OFFSET Quelle !
02BC 6104  00B6'    576 	ld	r4, lt5c86		! Laenge in Byte !
02C0 140A  FF00     577 	ldl	rr10, #RAMZIEL5		! Zieladresse laden !
02C4 FFAC  
02C6 DF93           578 	calr	MOVE6			! U80601-Code in Zielbereich bringen !
02C8 A780           579 	bit	r8, #0
02CA EE23           580 	jr	nz, test5end		! wenn Fehler, JP !
                    581 
                    582 	!Datenfeld fuer U80601 laden!
                    583 
02CC 2106  8000     584 	ld	r6, #%8000		!Seg-Nr. Quelle!
02D0 2107  0008'    585 	ld	r7, #MUSTER		!Offset Quelle!
02D4 2104  0011     586 	ld	r4, #MUSTERLEN		!Blocklaenge!
02D8 140A  FF00     587 	ldl	rr10, #%FF000000	!Zieladresse Seg. 7F!
02DC 0000  
02DE DF9F           588 	calr	MOVE6			!Datenfeld in Zielbereich bringen!
02E0 A780           589 	bit	r8, #0			!MOVE6-ERROR ?!
02E2 EE17           590 	jr	nz, test5end		!ja!
                    591 
02E4 DF43           592 	calr	run80601		!U80601 starten!
                    593 
02E6 210C  0B00     594 	ld	r12, #%B00
02EA 5F00  046E'    595 test51:	call	time			!1s warten!
02EE FC83           596 	djnz	r12, test51
                    597 
02F0 DF3C           598 	calr	getrc			! r6 := U80601 returncode !
02F2 8B68           599 	cp	r8,r6			! Soll=Ist ?  !
02F4 E606           600 	jr	eq,test52		! wenn o.k., JP !
                    601 
02F6 2108  00E2     602 	ld	r8, #err52		! U80601 laeuft nicht an !
02FA 4D05  0000*    603 	ld	ERRPAR_ID, #%80		! als Fehlerparameter nur r6 !
02FE 0080  
0300 E808           604 	jr	test5end
                    605 
0302 DF59           606 test52:	calr	reset80601
                    607 
                    608 !Speicher testen!
                    609 
0304 210A  8000     610 	ld	r10,#%8000		!Segmentnummer Quelle (Sollwerte)!
0308 2106  F000     611 	ld	r6, #%F000		!Segmentnummer Ziel (Istwerte)!
030C 2109  000F     612 	ld	r9, #15			!Anzahl der zu testenden Segmente!
                    613 					!Segment 7F wird nicht getestet!
0310 DF87           614 	calr	sp_test
                    615 
                    616 test5end:
                    617 
                    618 	! Setzen des Z-Flag in Abhaenigkeit des Testergebnisses !
                    619 
0312 A183           620 	ld	r3, r8
0314 0703  000F     621 	and	r3, #%F			! wenn Fehler, dann ZF=0 !
0318 9E08           622 	ret
                    623 
031A                624 end	test5
                    625 
                    626 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    627 PROCEDURE test6
                    628 Test 6 : Test DPRC 8207 (gemeinsamer Speicherzugriff)
                    629 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    630 
                    631 	GLOBAL
031A                632 test6	PROCEDURE
                    633 	entry
                    634 
031A DF65           635 	calr	reset80601		! RESET an U80601 !
031C 2108  00F0     636 	ld	r8, #TESTNR6		! Testnr. laden !
0320 8811           637 	xorb	rh1, rh1		! Flagbyte rh1 loeschen !
0322 5F00  0000*    638 	call	WR_TESTNR		! Ausgabe der Testschrittnummer !
                    639 
0326 DFA8           640 	calr	clrmem			!Speicherbereich fuer U80601 loeschen!
                    641 
                    642 	! Code fuer U80601 laden !
                    643 
0328 2106  8000     644 	ld	r6, #%8000		! SEG-Nr. Quelle !
032C 2107  00B8'    645 	ld	r7, #t6c86		! OFFSET Quelle !
0330 6104  0110'    646 	ld	r4, lt6c86		! Laenge in Byte !
0334 140A  FF00     647 	ldl	rr10, #RAMZIEL6		! Zieladresse laden !
0338 FFA8  
033A DFCD           648 	calr	MOVE6			! U80601-Code in Zielbereich bringen !
033C A780           649 	bit	r8, #0
033E EE2D           650 	jr	nz, test6end		! wenn Fehler, JP !
                    651 
                    652 	!Daten fuer U80601 laden!
                    653 
0340 2106  8000     654 	ld	r6, #%8000		!Seg-Nr. Quelle!
0344 2107  0008'    655 	ld	r7, #MUSTER		!Offset Quelle!
0348 2104  0011     656 	ld	r4, #MUSTERLEN		!Blocklaenge!
034C 140A  FF00     657 	ldl	rr10, #%FF000000	!Zieladresse Seg. 7F!
0350 0000  
0352 DFD9           658 	calr	MOVE6			!Datenfeld in Zielbereich bringen!
0354 A780           659 	bit	r8, #0
0356 EE21           660 	jr	nz, test6end
                    661 
0358 DF7D           662 	calr	run80601		!U80601 starten!
                    663 	
                    664 	!  Speicher schreiben 
                    665 beginnend mit SEG %70 OFFSET 0000 und endend mit SEG %7E werden 17 Bytes mit
                    666 Muster gefuellt und die naechsten 17 Bytes werden frei gelassen (werden vom
                    667 U80601 gefuellt) !
                    668 
035A 2106  8000     669 	ld	r6, #%8000		!Segmentnummer Quelle!
035E 210A  F000     670 	ld	r10, #%F000		!Segmentnummer Ziel!
0362 2109  000F     671 	ld	r9, #15			!Anzahl der zu testenden Segmente!
0366 7F01           672 	sc	#SC_SEGV
                    673 
0368 210D  0787     674 test61: ld	r13, #MUPROSEG / 2	!Anzahl der zu schreibenden Bloecke pro
                    675 								halb-SEG !
036C 210B  0000     676 	ld	r11, #%0000		!Offset Ziel!
                    677 
0370 2107  0008'    678 test62: ld	r7, #MUSTER		!Offset Quelle!
0374 210C  0011     679 	ld	r12, #MUSTERLEN		!Blocklaenge!
0378 BA61  0CA0     680 	ldirb	@r10, @r6, r12		!Speicher schreiben!
037C 010B  0011     681 	add	r11, #MUSTERLEN		!17 Byte freilassen fuer U80601!
0380 FD89           682 	djnz	r13, test62		!Wiederholung!
                    683 
0382 010A  0100     684 	add	r10, #%100		!naechstes Segment!
0386 F990           685 	djnz	r9, test61
                    686 	
0388 7F02           687 	sc	#SC_NSEGV
038A DF9D           688 	calr	reset80601
                    689 
                    690 !Speicher testen!
                    691 
038C 210A  8000     692 	ld	r10,#%8000		!Segmentnummer Quelle!
0390 2106  F000     693 	ld	r6, #%F000		!Ziel-SEG = %70!
0394 2109  000F     694 	ld	r9, #15			!Anzahl der zu testenden Segmente!
                    695 					!Segment %7F wird nicht getestet!
0398 DFCB           696 	calr	sp_test
                    697 
                    698 test6end:
                    699 
                    700 	! Setzen des Z-Flag in Abhaenigkeit des Testergebnisses !
                    701 
039A A183           702 	ld	r3, r8
039C 0703  000F     703 	and	r3, #%F			! wenn Fehler, dann ZF=0 !
03A0 9E08           704 	ret
                    705 
03A2                706 end	test6
                    707 
                    708 !*******************************************************************************
                    709 
                    710 	H i l f s p r o g r a m m e
                    711 
                    712 *******************************************************************************!
                    713 
                    714 	
                    715 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    716 PROCEDURE MOVE6
                    717 transportiert Daten von Quelladresse zur Zieladresse
                    718 inputs:		rr6 = Quelladresse
                    719 		rr10 = Zieladresse
                    720 		 r4 = Datenlaenge in Bytes
                    721 
                    722 outputs:	r4 = Datenwort EXRAM (Istwert)
                    723 		r5 = Datenwort SEG 0 (Sollwert)
                    724 	       rr6 = Adresse Istwert
                    725 	        r8 = Testnummer / Fehlernummer
                    726 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    727 
                    728 	GLOBAL
03A2                729 MOVE6	PROCEDURE
                    730 	
                    731 	entry
                    732 
03A2 7F01           733 	sc	#SC_SEGV		! segmentierte Version !
03A4 0708  FFF0     734 	and	r8, #%FFF0		!Fehlerbit ruecksetzten!
                    735 
03A8 ABFF           736 	dec	r15, #16
03AA 1CE9  0407     737 	ldm	@r14, r4, #8		! Parameter retten !
                    738 
03AE BA61  04A0     739 	ldirb	@r10, @r6, r4		! copy !
                    740 
03B2 1CE1  0407     741 	ldm	r4, @r14, #8
03B6 A9FF           742 	inc	r15, #16		!Parameter rueckladen!
                    743 
03B8 BA66  04AE     744 	cpsirb	@r10, @r6, r4, ne	! Vergleich bis Ungleichheit !
03BC EE0B           745 	jr	nz, MOVE6_END		! JP wenn kein Fehler !
                    746 
03BE ABB0           747 	dec	r11			! Adressen zurueckstellen !
03C0 AB70           748 	dec	r7
03C2 206D           749 	ldb	rl5, @r6		! Sollwert laden !
03C4 20AC           750 	ldb	rl4, @r10		! Fehlerbyte laden !
03C6 7F02           751 	sc	#SC_NSEGV
03C8 0108  0001     752 	add	r8, #errx1		! Transferfehler setzen !
03CC 4D05  0000*    753 	ld	ERRPAR_ID, #%E5		! r6=SEG, r7=off, r5=Soll, r4=Ist !
03D0 00E5  
03D2 94A6           754 	ldl	rr6, rr10		! Fehleradresse umladen !
                    755 
                    756 MOVE6_END:
03D4 7F02           757 	sc	#SC_NSEGV
03D6 9E08           758 	ret
                    759 
03D8                760 end MOVE6
                    761 
                    762 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    763 PROCEDURE clrmem
                    764 	U80601-RAM loeschen ( 16 Segmente)
                    765 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    766 
                    767 GLOBAL
03D8                768 clrmem	PROCEDURE
                    769 	entry
                    770 
03D8 140A  F000     771 	ldl	rr10, #%F0000002	! 1. Zieladresse !
03DC 0002  
03DE 2105  0010     772 	ld	r5, #16			! Anzahl der SEGMENTE !
03E2 7F01           773 	sc	#SC_SEGV
                    774 clrmem1:
03E4 1406  F000     775 	ldl	rr6, #%F0000000		!Startadresse Segment 70!
03E8 0000  
03EA 210B  0000     776 	ld	r11, #0
03EE 0D65  0000     777 	ld	@r6, #0			! erstes Wort loeschen !
03F2 2102  8000     778 	ld	r2, #%8000		! Zaehler fuer Worte pro SEG !
03F6 BB61  02A0     779 	ldir	@r10,@r6,r2		!Speicher-SEG fuellen!
03FA 010A  0100     780 	add	r10, #%0100		!naechstes Segment!
03FE F58E           781 	djnz	r5, clrmem1	
                    782 
0400 7F02           783 	sc	#SC_NSEGV
0402 9E08           784 	ret
                    785 
0404                786 end	clrmem
                    787 
                    788 
                    789 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    790 PROCEDURE sp_test
                    791 WDOS-Erweiterungs-DRAM testen
                    792 inputs:	r10 = SEG-Nr. Sollwerte
                    793 	r6  = SEG-Nr. Istwerte
                    794 	r9  = Anzahl der zu testenden Segmente
                    795 	rl8 = Testnummer
                    796 
                    797 output: rll8 = Fehlerstatus (0: kein Fehler)
                    798 	rr10 = Adr. Sollbyte
                    799 	rr6  = Adr. Fehlerhaftes Byte
                    800 	rl5  = Sollwert
                    801 	rl4  = Istwert
                    802 
                    803 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    804 
                    805 	GLOBAL
0404                806 sp_test	PROCEDURE
                    807 	entry
                    808 
0404 7F01           809 	sc	#SC_SEGV
0406 210D  0F0F     810 sp_t0:	ld	r13,#MUPROSEG		!Anzahl der zu testenden Bloecke!
040A 2107  0000     811 	ld	r7, #0000		!Offset Ziel!
                    812 
040E 210B  0008'    813 sp_t1:	ld	r11, #MUSTER		!Offset Quelle!
0412 210C  0011     814 	ld	r12, #MUSTERLEN		!Muster-Blocklaenge!
0416 BAA6  0C6E     815 	cpsirb	@r6, @r10, r12, ne	!ein Muster-Block testen!
041A E60C           816 	jr	z, sp_tf1		!Fehler im Block!
041C FD88           817 	djnz	r13, sp_t1		!naechster Block!
                    818 
041E 0A66           819 	cpb	rh6, @r6		! Segmentnummer testen!
0420 E614           820 	jr	eq, sp_t5		!Test beendet, kein Fehler!
0422 206C           821 	ldb	rl4, @r6		! fehlerhafte SEG-Nr. laden !
0424 A06D           822 	ldb	rl5, rh6		! Soll-SEG-Nr. laden !
0426 7F02           823 	sc	#SC_NSEGV
0428 4D05  0000*    824 	ld	ERRPAR_ID, #%E5		!r6=SEG-Nr., r7=off, rl5=Soll, rl4=Ist!
042C 00E5  
042E 0508  0003     825 	or	r8, #errx3		!Fehlercode fuer falsche SEG-Nr. setzen!
0432 E80E           826 	jr	sp_tend
                    827 
0434 ABB0           828 sp_tf1:	dec	r11			! offset adr. Sollbyte !
0436 AB70           829 	dec	r7			! offset Fehleradr. !
0438 20AD           830 	ldb	rl5, @r10		! Sollwert holen !
043A 206C           831 	ldb	rl4, @r6		! Istwert holen !
043C 7F02           832 	sc	#SC_NSEGV		! Fehlerbehandlung bei Musterfehler !
043E 4D05  0000*    833 	ld	ERRPAR_ID, #%E5		!r6=SEG-Nr., r7=off, rl5=Soll, rl4=Ist !
0442 00E5  
0444 0508  0004     834 	or	r8, #errx4		!Fehlercode fuer Fehler im Daten-Muster!
0448 E803           835 	jr	sp_tend	
                    836 
044A A860           837 sp_t5:	incb	rh6			!naechstes Segment!
044C F9A4           838 	djnz	r9, sp_t0
044E 7F02           839 	sc	#SC_NSEGV
                    840 sp_tend:
0450 9E08           841 	ret
                    842 
0452                843 end	sp_test
                    844 
                    845 
                    846 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    847 PROCEDURE reset80601
                    848 U80601 RESET 
                    849 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    850 
                    851 	GLOBAL
0452                852 reset80601	PROCEDURE
                    853 	entry
                    854 
0452 93F3           855 	push	@r15,r3
0454 2103  FEFF     856 	ld	r3, #RESET
0458 3B36  FF1F     857 	out	CPU2PORT,r3
045C 97F3           858 	pop	r3,@r15
045E 9E08           859 	ret
                    860 
0460                861 end	reset80601
                    862 
                    863 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    864 PROCEDURE run80601
                    865 Start U80601 
                    866 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    867 
                    868 	GLOBAL
0460                869 run80601	PROCEDURE
                    870 	entry
                    871 
0460 93F3           872 	push	@r15,r3
0462 2103  FFFF     873 	ld	r3, #RUN
0466 3B36  FF1F     874 	out	CPU2PORT,r3
046A 97F3           875 	pop	r3,@r15
046C 9E08           876 	ret
                    877 
046E                878 end	run80601
                    879 
                    880 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    881 PROCEDURE time
                    882 Zeitschleife fuer U8000 (1 ms)
                    883 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    884 
                    885 	GLOBAL
046E                886 time	procedure
                    887 	entry
                    888 
046E 93F3           889 	push	@r15,r3
0470 2103  016C     890 	ld	r3, #364	! Zeitkonstante fuer 1ms !
0474 F381           891 time1l:	djnz	r3,time1l
0476 97F3           892 	pop	r3,@r15
0478 9E08           893 	ret
                    894 
047A                895 end time
                    896 
                    897 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    898 PROCEDURE getrc
                    899 U80601-returncode abholen und in r6 uebergeben
                    900 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    901 
                    902 	GLOBAL
047A                903 getrc	procedure
                    904 	entry
                    905 
047A 93FA           906 	push	@r15,r10
047C 93FB           907 	push	@r15,r11
                    908 
047E 7F01           909 	sc	#SC_SEGV
0480 140A  FF00     910 	ldl	rr10, #RETCODE		! Returncode-Adresse laden !
0484 FFFC  
0486 21A6           911 	ld	r6,@r10			! Returncode holen	!
0488 7F02           912 	sc	#SC_NSEGV
                    913 
048A 97FB           914 	pop	r11,@r15
048C 97FA           915 	pop	r10,@r15
048E 9E08           916 	ret
                    917 
0490                918 end getrc
                    919 
                    920 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    921 NVI-Service-Routiene 
                    922 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    923 
                    924 	GLOBAL
0490                925 NVISR6	procedure
                    926 	entry
                    927 
0490 4D05  001C'    928 	ld	REM_NVI, #%FF		! NVI-Merker setzen !
0494 00FF  
0496 7F01           929 	sc	#SC_SEGV		! SEG-Version fuer iret !
0498 7B00           930 	iret
                    931 
049A                932 end NVISR6
                    933 
                    934 
                    935 !*******************************************************************************
                    936 U80601-PROZEDUREN
                    937 *******************************************************************************!
                    938 
                    939 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    940 U80601-Code fuer Test 3 (Anlauftest)
                    941 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    942 
                    943 	GLOBAL
                    944 
001E 8CC8  8ED8     945 t3c86	array [2 word] := [%8CC8 %8ED8]
0022 B8  00  C0     946 	array [4 byte] := [%B8 %00 TESTNR3 %A3]
0025 A3  
0026 FCFF  F400     947 	array [4 word] := [%FCFF %F400 %0000 %0000]
002A 0000  0000  
002E 0010           948 lt3c86		 word  := $-t3c86
                    949 
                    950 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    951 U80601-Code fuer Test 4 (INT-Test)
                    952 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    953 
0030 8CC8  8ED8     954 t4c86	array [* word] := [%8CC8 %8ED8 %8ED0 %BCD0 %FFFB %B800]
0034 8ED0  BCD0  
0038 FFFB  B800  
003C D0  A3  FC     955 	array [* byte] := [TESTNR4 %A3 %FC %FF]
003F FF  
0040 F4E9  FCFF     956 	array [* word] := [%F4E9 %FCFF %BCD0 %FFFE %06FC %FF33 %D2EF %FBF4]
0044 BCD0  FFFE  
0048 06FC  FF33  
004C D2EF  FBF4  
0050 EBDE           957 	array [* word] := [%EBDE]
0052 B0  D3         958 	array [* byte] := [%B0 err43]
0054 A2FD  FFEB     959 	array [* word] := [%A2FD %FFEB %EB00 %0000 %0000 %0000]
0058 EB00  0000  
005C 0000  0000  
0060 0030           960 lt4c86		 word  := $-t4c86
                    961 
                    962 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    963 U80601-Code fuer Test 5 (SpeicherTESTNR)
                    964 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    965 
0062 8C  C8  8E     966 t5c86	array [*byte] := [%8C %C8 %8E %D0 %8E %D8] 
0065 D0  8E  D8  
0068 BC  00  FF     967 	array [*byte] := [%BC %00 %FF %B8 %00 %00]
006B B8  00  00  
                    968 
006E 8E  C0  B8     969 	array [*byte] := [%8E %C0 %B8 %0F %0F %FC %BF %00 %00] 
0071 0F  0F  FC  
0074 BF  00  00  
0077 BE  00  00     970 	array [*byte] := [%BE %00 %00 %B9 %11 %00 %F3 %A4] 
007A B9  11  00  
007D F3  A4  
                    971 
007F 48  3D  00     972 	array [*byte] := [%48 %3D %00 %00 %75 %F2 %8C %C0] 
0082 00  75  F2  
0085 8C  C0  
0087 B1  04  D3     973 	array [*byte] := [%B1 %04 %D3 %E8 %05 %00 %F0]
008A E8  05  00  
008D F0  
                    974 
008E 26  88  25     975 	array [*byte] := [%26 %88 %25 %8C %C0 %05 %00 %10 %8E %C0 %3D] 
0091 8C  C0  05  
0094 00  10  8E  
0097 C0  3D  
                    976 
0099 00  F0  75     977 	array [*byte] := [%00 %F0 %75 %D3 %B8 %00 TESTNR5 %A3] 
009C D3  B8  00  
009F E0  A3  
00A1 FC  FF  F4     978 	array [*byte] := [%FC %FF %F4 %EB %FD %EB %BA %00] 
00A4 EB  FD  EB  
00A7 BA  00  
                    979 
00A9 00  00  00     980 	array [*byte] := [%00 %00 %00 %00 %00 %00 %00 %00] 
00AC 00  00  00  
00AF 00  00  
00B1 00  00  00     981 	array [*byte] := [%00 %00 %00 %00 %00]
00B4 00  00  
00B6 0054           982 lt5c86		word  := $-t5c86
                    983 
                    984 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    985 U80601-Code fuer Test 6 (gemeinsamer Speicherzugriff)
                    986 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    987 
00B8 8C  C8  8E     988 t6c86	array [*byte] := [%8C %C8 %8E %D0 %8E] 
00BB D0  8E  
00BD D8  BC  00     989 	array [*byte] := [%D8 %BC %00 %FF %B8 %00 %00 %8E]
00C0 FF  B8  00  
00C3 00  8E  
                    990 
00C5 C0  B8  87     991 	array [*byte] := [%C0 %B8 %87 %07 %FC %BF %11 %00] 
00C8 07  FC  BF  
00CB 11  00  
00CD BE  00  00     992 	array [*byte] := [%BE %00 %00 %B9 %11 %00 %F3 %A4]
00D0 B9  11  00  
00D3 F3  A4  
                    993 
00D5 81  C7  11     994 	array [*byte] := [%81 %C7 %11 %00 %48 %3D %00 %00] 
00D8 00  48  3D  
00DB 00  00  
00DD 75  EE  8C     995 	array [*byte] := [%75 %EE %8C %C0 %B1 %04 %D3 %C8]
00E0 C0  B1  04  
00E3 D3  C8  
00E5 05  00  F0     996 	array [*byte] := [%05 %00 %F0 %26 %88 %25 %8C %C0 %05 %00]
00E8 26  88  25  
00EB 8C  C0  05  
00EE 00  
                    997 
00EF 10  8E  C0     998 	array [*byte] := [%10 %8E %C0 %3D %00 %F0 %75 %CF] 
00F2 3D  00  F0  
00F5 75  CF  
00F7 B8  00  F0     999 	array [*byte] := [%B8 %00 TESTNR6 %A3 %FC %FF %F4 %EB]
00FA A3  FC  FF  
00FD F4  EB  
                   1000 
00FF FD  EB  B6    1001 	array [*byte] := [%FD %EB %B6 %00 %00 %00 %00 %00] 
0102 00  00  00  
0105 00  00  
0107 00  00  00    1002 	array [*byte] := [%00 %00 %00 %00 %00 %00 %00 %00]
010A 00  00  00  
010D 00  00  
                   1003 
010F 00            1004 	array [*byte] := [%00]
0110 0058          1005 lt6c86		word  := $-t6c86
                   1006 
                   1007 end twem
                   1008 

   0 errors
Assembly complete
