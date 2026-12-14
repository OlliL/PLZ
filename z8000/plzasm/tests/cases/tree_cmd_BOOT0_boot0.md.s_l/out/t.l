

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Module boot0.md.s (primary bootstrapper)
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:26
                     11 	Version:	1.1
                     12  
                     13 *******************************************************************************
                     14  
                     15 	boot0 disk fuer einen Systemstart von der Harddisk
                     16 	(primary bootstrapper)
                     17  
                     18 	bei autonatischem boot bzw Eingabe von CR bei manuellem
                     19 	boot nach der Meldung mit > wird das Programm boot
                     20 	(secundary bootstrapper) von der Harddisk
                     21 	(vom ersten Filesystem)
                     22 	in den Speicher des U8000 Systems
                     23 	(Segment 0, ab Adresse %8000) geladen.
                     24 	Bei manuellem boot kann nach der Meldung mit > auch
                     25 	ein anderer filename (pathname) eingegeben werden.
                     26 	Es wird das Filesystem md(0,0) - nicht das root File-
                     27 	system benutzt.
                     28 	boot0 benutzt den U8000 Monitor.
                     29  
                     30 *******************************************************************************
                     31 ******************************************************************************!
                     32  
                     33 
                     34  
                     35 boot0_md_s module
                     36 
                     37  
                     38 $SECTION boot0
                     39  
                     40  
                     41   constant
                     42  
                     43 	DISK_BUFFER := %FA00	!array [%200 byte]!
                     44 	BLOCK_POINTER := %FC00	!array [%228 byte]!
                     45 	PATH_NAME := %FE28	!n * 14 byte fuer pathname!
                     46  
                     47 	MOVE_ADR := %F800
                     48 	LOAD_ADR := %8000
                     49  
                     50 	TTIN := %04
                     51 	TTWR := %06
                     52 	DISK := %1E
                     53  
                     54   global
                     55  
                     56 !*---------------------------------------------------------------------------*!
                     57 !*
                     58  * eigentliches Programm von 8000 auf F800 moven
                     59  *!
                     60 !*---------------------------------------------------------------------------*!
                     61  
0000                 62     START procedure
                     63       entry
0000 2102  5800      64 	ld	r2, #%5800	!nonsegmented Systemmode!
0004 7D2A            65 	ldctl	FCW, r2		!fcw setzen!
0006 C2F8            66 	ldb	rh2, #(MOVE_ADR shr 8)
0008 3401  000C      67 	ldar	r1, MAIN	!Quelladr!
000C A12F            68 	ld	r15, r2
000E 210E  0200      69 	ld	r14, #(DISK_BUFFER - MOVE_ADR)
0012 BA11  0E20      70 	ldirb	@r2, @r1, r14
0016 1EF8            71 	jp	@r15
0018                 72     end START
                     73  
                     74 !Dieses Programm ist voll relativ!
                     75 !Es wird auf MOVE_ADR gemoved!
                     76  
                     77  
                     78 !*---------------------------------------------------------------------------*!
                     79 !*
                     80  * Main Procedure
                     81  * Eingabe filename (pathname) bei manuellem boot
                     82  * bzw Standardname fuer secundary boot bei automatischem boot
                     83  * Suchen des files in der directory (bzw den derectories)
                     84  * Laden ab 8000 hex, Segment 0
                     85  * Starten des Programms
                     86  *!
                     87 !*---------------------------------------------------------------------------*!
                     88  
0018                 89     MAIN procedure
                     90       entry
0018 91F6            91 	pushl	@r15, rr6	!Monitor Parameter retten!
001A 91F4            92 	pushl	@r15, rr4
001C 8D44            93 	test	r4		!0=automatischer Boot!
001E EE02            94 	jr	nz, MAIN_LOOP	!manueller Boot r14 ist 0!
                     95  
0020 340E  0197      96 	ldar	r14, MSG_BOOT	!autom.:boot Kommando laden!
                     97 MAIN_LOOP:
0024 3408  0190      98 	ldar	r8, MSG_PROMPT
0028 DF6C            99 	calr	PRINT_MSG	!Meldung zur Eingabeanforderung!
002A 210A  FE28     100 	ld	r10, #PATH_NAME
002E A1AB           101 	ld	r11, r10	!r11 Anf adr Puffer!
                    102 MAIN3:
0030 A1BC           103 	ld	r12, r11	!r12 aktueller Puffer Pointer!
                    104 MAIN4:
0032 DF69           105 	calr	GETA
0034 0A08  0A0A     106 	cpb	rl0, #%0A	!lf = Ende der Eingabe!
0038 E60A           107 	jr	z, MAIN6
003A 0A08  2F2F     108 	cpb	rl0, #'/'	!Name fuer directory file!
003E E603           109 	jr	z, MAIN5
                    110  
0040 2EC8           111 	ldb	@r12, rl0	!Zeichen in Puffer!
0042 A9C0           112 	inc	r12, #%01	!Pointer inc!
0044 E8F6           113 	jr	MAIN4		!naechstes Zeichen!
                    114  
                    115 MAIN5:
0046 8BBC           116 	cp	r12, r11	!1. eingegebenes Zeichen ?!
0048 E6F4           117 	jr	z, MAIN4	!name eingeben!
004A DF83           118 	calr	CLEAR		!Namensfeld bis Ende mit 00 beschreiben!
004C E8F1           119 	jr	MAIN3		!naechsten Namen eingeben!
                    120  
                    121 MAIN6:				!Ende der Eingabe!
004E DF85           122 	calr	CLEAR		!Rest vom Namensfeld mit 00 fuellen!
0050 0CB8           123 	clrb	@r11		!erstes Zeichen vom naechsten Namensfeld = 0!
                    124  
                    125  
                    126 !directories nach file durchsuchen!
                    127  
0052 BDB2           128 	ldk	r11, #%02	!inumber der root directory!
                    129 MAIN7:
0054 DFC1           130 	calr	READ_INODE	!inode lesen!
0056 EE3B           131 	jr	nz, MAIN16	!Disk Error!
0058 0CA4           132 	testb	@r10		!<> 0 directory einlesen!
                    133 				!0 = gewuenschten file einlesen!
005A E613           134 	jr	z, MAIN11	!Sprung Procedure file einlesen!
                    135 MAIN8:
                    136 				!directory lesen!
005C 8DD4           137 	test	r13		!directory ende ?!
005E E632           138 	jr	z, MAIN14	!Ja, file nicht gefunden!
0060 DF96           139 	calr	READ_BLOCK	!naechsten Block der directory einlesen!
0062 EE35           140 	jr	nz, MAIN16	!Disk Error!
                    141 MAIN9:
0064 979B           142 	pop	r11, @r9	!inumber in directory!
0066 8DB4           143 	test	r11		!0=keine Datei auf diesem Platz eingetragen!
0068 E607           144 	jr	z, MAIN10	!naechster Platz in directory!
                    145 				!Abstand 10 Hex Bytes 2 byte inumber 14 byte Name!
006A BD0E           146 	ldk	r0, #14		!Laenge filename!
006C A191           147 	ld	r1, r9
006E A1A2           148 	ld	r2, r10		!filename in directory Block suchen!
0070 BA16  00AE     149 	cpsirb	@r10, @r1, r0, nz
0074 EEEF           150 	jr	nz, MAIN7	!Name gefunden!
                    151 				!in r11 ist inumber fuer gesuchte file!
                    152  
0076 A12A           153 	ld	r10, r2
                    154 MAIN10:
0078 A99D           155 	inc	r9, #14
007A 0B09  FC00     156 	cp	r9, #DISK_BUFFER+%200 !Ende Disk Puffer!
007E E9EE           157 	jr	ge, MAIN8	!Name nicht gefunden, naechsten Block lesen!
0080 E8F1           158 	jr	MAIN9		!nicht gefunden, weiter im gleichen Block suchen!
                    159  
                    160 !Procedure file einlesen!
                    161  
                    162 MAIN11:
0082 8DD4           163 	test	r13		!file leer ?!
0084 E61F           164 	jr	z, MAIN14
0086 DFA9           165 	calr	READ_BLOCK	!1. Block der file lesen!
0088 EE22           166 	jr	nz, MAIN16	!Disk Error!
008A 0D91  E707     167 	cp	@r9, #%E707	!Magic Nr!
                    168 				!=nonsegmented, executable!
008E EE1A           169 	jr	nz, MAIN14	!Fehler falsche Magic!
0090 619B  0010     170 	ld	r11, %10(r9)	!Entry Point des Programms!
0094 2100  0018     171 	ld	r0, #%18	!size header!
0098 4190  000A     172 	add	r0, %0A(r9)	!size segment table!
009C 8109           173 	add	r9, r0		!Anfangsadr Programmcode!
009E 210A  8000     174 	ld	r10, #LOAD_ADR	!Ladeadr im Segment 0!
00A2 8D02           175 	neg	r0
00A4 0100  0200     176 	add	r0, #%200	!%200-header-segtable!
                    177 MAIN12:
00A8 BA91  00A0     178 	ldirb	@r10, @r9, r0	!Move Puffer auf echte Adr!
00AC 8DD4           179 	test	r13		!noch Datenbloecke einzulesen ?!
00AE E605           180 	jr	z, MAIN13	!file eingelesen!
00B0 DFBE           181 	calr	READ_BLOCK	!alle weiteren Bloecke lesen!
00B2 EE0D           182 	jr	nz, MAIN16	!Disk Error!
00B4 2100  0200     183 	ld	r0, #%0200	!RL!
00B8 E8F7           184 	jr	MAIN12
                    185  
                    186 !Programm starten!
                    187  
                    188 MAIN13:
00BA 210F  F7F8     189 	ld	r15, #MOVE_ADR - 8	!Stackpointer fuer Parameter neu setzen!
00BE 95F4           190 	popl	rr4, @r15	!Rueckladen der Monitor Parameter!
00C0 95F6           191 	popl	rr6, @r15
00C2 1EB8           192 	jp	@r11		!Sprung zum geladenen Programm!
                    193  
                    194  
                    195  
                    196 !Fehlerbehandlung!
                    197  
                    198 MAIN14:
00C4 3408  00F8     199 	ldar	r8, MSG_ERROR
                    200 MAIN15:
00C8 DFBC           201 	calr	PRINT_MSG
00CA BDE0           202 	ldk	r14, #0		!manuel boot setzen!
00CC E8AB           203 	jr	MAIN_LOOP
                    204  
00CE 3408  00F1     205 MAIN16:	ldar	r8, MSG_DERROR
00D2 E8FA           206 	jr	MAIN15
00D4                207     end MAIN
                    208 
                    209   internal
                    210  
                    211 !*---------------------------------------------------------------------------*!
                    212 !*
                    213  * Inode Block fuer vorgegebene inumber lesen
                    214  * richtige inode ermitteln
                    215  *!
                    216 !*---------------------------------------------------------------------------*!
                    217  
00D4                218     READ_INODE procedure
                    219       entry
00D4 A9BE           220 	inc	r11, #%0F	!aus inumber inode Block berechnen!
00D6 A1B5           221 	ld	r5, r11
00D8 B351  FFFD     222 	srl	r5, #%03	!/8 ;8 inodes je Block!
00DC 8944           223 	xor	r4, r4
00DE DFA8           224 	calr	READ_DISK	!inode Block in DISK_BUFFER lesen!
00E0 9E0E           225 	ret	nz		!Disk Error!
00E2 070B  0007     226 	and	r11, #%07
00E6 B3B1  0006     227 	sll	r11, #%06
00EA 010B  FA08     228 	add	r11, #DISK_BUFFER+8
00EE 95BC           229 	popl	rr12, @r11	!Laenge file aus inode!
00F0 160C  0000     230 	addl	rr12, #%01FF
00F4 01FF  
00F6 B3C5  FFF7     231 	srll	rr12, #9	!in r13 nun Anzahl Bloecke der file!
00FA 210C  FC00     232 	ld	r12, #BLOCK_POINTER
00FE A1C9           233 	ld	r9, r12		!array der Blockpointer!
0100 BD1A           234 	ldk	r1, #10		!10 direkte Pointer!
                    235 READ_INODE1:
0102 0C98           236 	clrb	@r9		!direkte Pointer einlesen!
0104 A990           237 	inc	r9, #%01
0106 BD03           238 	ldk	r0, #%03
0108 BAB1  0090     239 	ldirb	@r9, @r11, r0	!move in Pointer array!
010C AB10           240 	dec	r1, #%01
010E EEF9           241 	jr	nz, READ_INODE1
                    242  
0110 0B0D  000A     243 	cp	r13, #%0A	!file < 10 Bloecke ?!
0114 E20E           244 	jr	le, READ_INODE2	!ja=fertig!
                    245  
0116 8844           246 	xorb	rh4, rh4	!Pointer zu einfach indirekt laden!
0118 20BC           247 	ldb	rl4, @r11
011A A9B0           248 	inc	r11, #%01
011C 20B5           249 	ldb	rh5, @r11
011E A9B0           250 	inc	r11, #%01
0120 20BD           251 	ldb	rl5, @r11
0122 DFCA           252 	calr	READ_DISK	!einfach indirekt Pointer Block lesen!
0124 9E0E           253 	ret	nz		!Disk Error!
0126 2101  FA00     254 	ld	r1, #DISK_BUFFER
012A 2100  0200     255 	ld	r0, #%0200	!RL!
012E BA11  0090     256 	ldirb	@r9, @r1, r0	!in Pointerarray an die 10 direkten Pointer moven!
                    257 READ_INODE2:
0132 8D41           258 	setflg	z
0134 9E08           259 	ret	
0136                260     end READ_INODE
                    261 
                    262 !*---------------------------------------------------------------------------*!
                    263 !*
                    264  * 1 Block von Disk einlesen
                    265  *!
                    266 !*---------------------------------------------------------------------------*!
                    267  
0136                268     READ_BLOCK procedure
                    269       entry
0136 95C4           270 	popl	rr4, @r12	!naechste Blocknummer!
0138 DFD5           271 	calr	READ_DISK
013A 9E0E           272 	ret	nz		!Disk Error!
013C 2109  FA00     273 	ld	r9, #DISK_BUFFER
0140 ABD0           274 	dec	r13, #%01	!Anzahl Bloecke dec!
0142 8D41           275 	setflg	z
0144 9E08           276 	ret	
0146                277     end READ_BLOCK
                    278 
                    279 !*---------------------------------------------------------------------------*!
                    280 !*
                    281  * Programme zur Ein- Ausgabe an Console und zur
                    282  * Aufbereitung der Eingaben
                    283  *!
                    284 !*---------------------------------------------------------------------------*!
                    285  
0146                286     CLEAR procedure
                    287       entry
0146 A9BD           288 	inc	r11, #%0E	!Pointer auf nachstes Namensfeld im PATH_NAME Puffer!
                    289 CLEAR1:
0148 8BBC           290 	cp	r12, r11
014A 9E09           291 	ret	ge
014C 0CC8           292 	clrb	@r12	!Rest vom alten Namensfeld mit 00 beschreiben!
014E A9C0           293 	inc	r12, #%01
0150 E8FB           294 	jr	CLEAR1
0152                295     end CLEAR
                    296 
0152                297     PRINT_MSG procedure
                    298       entry
0152 2088           299 	ldb	rl0, @r8
0154 8C84           300 	testb	rl0		!Ausgabe bis 00!
0156 9E06           301 	ret	z
0158 DFF0           302 	calr	PRINT_CHAR
015A A980           303 	inc	r8, #%01
015C E8FA           304 	jr	PRINT_MSG
015E                305     end PRINT_MSG
                    306 
015E                307     SET_BOOT procedure
                    308 	entry
015E 340E  0059     309 	ldar	r14, MSG_BOOT
0162                310     end SET_BOOT		!laeuft in GETA weiter!
                    311 
0162                312     GETA procedure
                    313       entry
0162 8DE4           314 	test	r14
0164 E603           315 	jr	z, GETA1
0166 20E8           316 	ldb	rl0, @r14	!Zeichen nicht ueber CON!
                    317 				!sondern aus Message holen!
0168 A9E0           318 	inc	r14, #%01
016A E802           319 	jr	GETA2
                    320  
                    321 !Zeichen von CON holen!
                    322  
                    323 GETA1:
016C 7F04           324 	sc	#TTIN
016E A130           325 	ld	r0, r3
                    326 GETA2:
0170 A287           327 	resb	rl0, #%07	!reset bit 7!
0172 0A08  0D0D     328 	cpb	rl0, #%0D
0176 EE01           329 	jr	nz, PRINT_CHAR	!Zeichen ausgeben!
0178 BD0A           330 	ldk	r0, #%0A	!cr in lf!
017A                331     end GETA			!laueft in PRINT_CHAR weiter!
                    332 
017A                333     PRINT_CHAR procedure
                    334       entry
017A 0A08  0A0A     335 	cpb	rl0, #%0A	!Zeichen = LF ?!
017E EE06           336 	jr	nz, PUTA	!nein normal Ausgeben!
0180 8BAC           337 	cp	r12, r10	!r12=r10=kein Zeichen eingegeben!
0182 E6ED           338 	jr	z, SET_BOOT	!Boot Kommando laden!
0184 BDE0           339 	ldk	r14, #%00	!Kommando ueber CON eingeben setzen!
0186 BD0D           340 	ldk	r0, #%0D	!cr lf ausgeben!
0188 DFFF           341 	calr	PUTA
018A BD0A           342 	ldk	r0, #%0A
018C                343     end PRINT_CHAR
                    344 
018C                345     PUTA procedure
                    346       entry
018C 7F06           347 	sc	#TTWR
018E 9E08           348 	ret	
0190                349     end PUTA
                    350 
                    351 !*---------------------------------------------------------------------------*!
                    352 !*
                    353  * Lesen 1 Block von Disk in Puffer
                    354  * Es wird der Disktreiber im Monitor benutzt
                    355  *!
                    356 !*---------------------------------------------------------------------------*!
                    357  
0190                358     READ_DISK procedure
                    359       entry
0190 BD8A           360 	ldk	r8, #10		!retries!
                    361 LOOP:
0192 ABF5           362 	dec	r15, #6
0194 1CF9  0802     363 	ldm	@r15, r8, #3
                    364  
0198 BD71           365 	ldk	r7, #1		!read!
019A BD60           366 	ldk	r6, #0		!drive 0!
                    367 				!in rr4 Blocknummer!
019C BD80           368 	ldk	r8, #0		!obere 16 bit der pysischen RAM Adr!
019E 7609  FA00     369 	lda	r9, DISK_BUFFER	!Ladeadr untere 16 bit!
01A2 210A  0200     370 	ld	r10, #%200	!Laenge!
01A6 7F1E           371 	sc	#DISK
01A8 1CF1  0802     372 	ldm	r8, @r15, #3
01AC A9F5           373 	inc	r15, #6
01AE 8D24           374 	test	r2		!<> 0 ist Fehler!
01B0 9E06           375 	ret	z
                    376  
01B2 F891           377 	djnz	r8, LOOP	!10 Versuche!
01B4 8D24           378 	test	r2		!z flag!
01B6 9E08           379 	ret	
01B8                380     end READ_DISK
                    381  
                    382  
                    383  
                    384  
                    385   internal
                    386  
01B8 3E  20  00     387 	MSG_PROMPT array [* byte] := '> %00'
01BB 62  6F  6F     388 	MSG_BOOT array [* byte] := 'boot%l'
01BE 74  0A  
01C0 3F  0A  00     389 	MSG_ERROR array [* byte] := '?%l%00'
01C3 44  49  53     390 	MSG_DERROR array [* byte] := 'DISK ERROR%l%00'
01C6 4B  20  45  
01C9 52  52  4F  
01CC 52  0A  00  
                    391  
                    392 end boot0_md_s

   0 errors
Assembly complete
