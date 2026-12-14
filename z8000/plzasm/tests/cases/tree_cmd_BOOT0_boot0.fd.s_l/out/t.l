

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Module boot0.fd.s (primary bootstrapper)
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:20
                     11 	Version:	1.1
                     12  
                     13 *******************************************************************************
                     14  
                     15 	fuer einen Systemstart von der Floppydisk (WEGA-Format)
                     16  
                     17 *******************************************************************************
                     18 ******************************************************************************!
                     19  
                     20 
                     21  
                     22 boot0_fd_s module
                     23 
                     24  
                     25 $SECTION boot0
                     26  
                     27  
                     28   constant
                     29  
                     30 	DISK_BUFFER := %FA00	!array [%200 byte]!
                     31 	BLOCK_POINTER := %FC00	!array [%228 byte]!
                     32 	PATH_NAME := %FE28	!n * 14 byte fuer pathname!
                     33  
                     34 	MOVE_ADR := %F800
                     35 	LOAD_ADR := %8000
                     36  
                     37 	TTIN := %04
                     38 	TTWR := %06
                     39 	FDISK := %24
                     40  
                     41   global
                     42  
                     43 !*---------------------------------------------------------------------------*!
                     44 !*
                     45  * eigentliches Programm von 8000 auf F800 moven
                     46  *!
                     47 !*---------------------------------------------------------------------------*!
                     48  
0000                 49     START procedure
                     50       entry
0000 2102  5800      51 	ld	r2, #%5800	!nonsegmented Systemmode!
0004 7D2A            52 	ldctl	FCW, r2		!fcw setzen!
0006 C2F8            53 	ldb	rh2, #(MOVE_ADR shr 8)
0008 3401  000C      54 	ldar	r1, MAIN	!Quelladr!
000C A12F            55 	ld	r15, r2
000E 210E  0200      56 	ld	r14, #(DISK_BUFFER - MOVE_ADR)
0012 BA11  0E20      57 	ldirb	@r2, @r1, r14
0016 1EF8            58 	jp	@r15
0018                 59     end START
                     60  
                     61 !Dieses Programm ist voll relativ!
                     62 !Es wird auf MOVE_ADR gemoved!
                     63  
                     64  
                     65 !*---------------------------------------------------------------------------*!
                     66 !*
                     67  * Main Procedure
                     68  * Eingabe filename (pathname) bei manuellem boot
                     69  * bzw Standardname fuer secundary boot bei automatischem boot
                     70  * Suchen des files in der directory (bzw den derectories)
                     71  * Laden ab 8000 hex, Segment 0
                     72  * Starten des Programms
                     73  *!
                     74 !*---------------------------------------------------------------------------*!
                     75  
0018                 76     MAIN procedure
                     77       entry
0018 91F6            78 	pushl	@r15, rr6	!Monitor Parameter retten!
001A 91F4            79 	pushl	@r15, rr4
001C 8D44            80 	test	r4		!0=automatischer Boot!
001E EE02            81 	jr	nz, MAIN_LOOP	!manueller Boot r14 ist 0!
                     82  
0020 340E  0199      83 	ldar	r14, MSG_BOOT	!autom.:boot Kommando laden!
                     84 MAIN_LOOP:
0024 3408  0192      85 	ldar	r8, MSG_PROMPT
0028 DF6C            86 	calr	PRINT_MSG	!Meldung zur Eingabeanforderung!
002A 210A  FE28      87 	ld	r10, #PATH_NAME
002E A1AB            88 	ld	r11, r10	!r11 Anf adr Puffer!
                     89 MAIN3:
0030 A1BC            90 	ld	r12, r11	!r12 aktueller Puffer Pointer!
                     91 MAIN4:
0032 DF69            92 	calr	GETA
0034 0A08  0A0A      93 	cpb	rl0, #%0A	!lf = Ende der Eingabe!
0038 E60A            94 	jr	z, MAIN6
003A 0A08  2F2F      95 	cpb	rl0, #'/'	!Name fuer directory file!
003E E603            96 	jr	z, MAIN5
                     97  
0040 2EC8            98 	ldb	@r12, rl0	!Zeichen in Puffer!
0042 A9C0            99 	inc	r12, #%01	!Pointer inc!
0044 E8F6           100 	jr	MAIN4		!naechstes Zeichen!
                    101  
                    102 MAIN5:
0046 8BBC           103 	cp	r12, r11	!1. eingegebenes Zeichen ?!
0048 E6F4           104 	jr	z, MAIN4	!name eingeben!
004A DF83           105 	calr	CLEAR		!Namensfeld bis Ende mit 00 beschreiben!
004C E8F1           106 	jr	MAIN3		!naechsten Namen eingeben!
                    107  
                    108 MAIN6:				!Ende der Eingabe!
004E DF85           109 	calr	CLEAR		!Rest vom Namensfeld mit 00 fuellen!
0050 0CB8           110 	clrb	@r11		!erstes Zeichen vom naechsten Namensfeld = 0!
                    111  
                    112  
                    113 !directories nach file durchsuchen!
                    114  
0052 BDB2           115 	ldk	r11, #%02	!inumber der root directory!
                    116 MAIN7:
0054 DFC1           117 	calr	READ_INODE	!inode lesen!
0056 EE3B           118 	jr	nz, MAIN16	!Floppydisk Error!
0058 0CA4           119 	testb	@r10		!<> 0 directory einlesen!
                    120 				!0 = gewuenschten file einlesen!
005A E613           121 	jr	z, MAIN11	!Sprung Procedure file einlesen!
                    122 MAIN8:
                    123 				!directory lesen!
005C 8DD4           124 	test	r13		!directory ende ?!
005E E632           125 	jr	z, MAIN14	!Ja, file nicht gefunden!
0060 DF96           126 	calr	READ_BLOCK	!naechsten Block der directory einlesen!
0062 EE35           127 	jr	nz, MAIN16	!Floppydisk Error!
                    128 MAIN9:
0064 979B           129 	pop	r11, @r9	!inumber in directory!
0066 8DB4           130 	test	r11		!0=keine Datei auf diesem Platz eingetragen!
0068 E607           131 	jr	z, MAIN10	!naechster Platz in directory!
                    132 				!Abstand 10 Hex Bytes 2 byte inumber 14 byte Name!
006A BD0E           133 	ldk	r0, #14		!Laenge filename!
006C A191           134 	ld	r1, r9
006E A1A2           135 	ld	r2, r10		!filename in directory Block suchen!
0070 BA16  00AE     136 	cpsirb	@r10, @r1, r0, nz
0074 EEEF           137 	jr	nz, MAIN7	!Name gefunden!
                    138 				!in r11 ist inumber fuer gesuchte file!
                    139  
0076 A12A           140 	ld	r10, r2
                    141 MAIN10:
0078 A99D           142 	inc	r9, #14
007A 0B09  FC00     143 	cp	r9, #DISK_BUFFER+%200 !Ende Floppydisk Puffer!
007E E9EE           144 	jr	ge, MAIN8	!Name nicht gefunden, naechsten Block lesen!
0080 E8F1           145 	jr	MAIN9		!nicht gefunden, weiter im gleichen Block suchen!
                    146  
                    147 !Procedure file einlesen!
                    148  
                    149 MAIN11:
0082 8DD4           150 	test	r13		!file leer ?!
0084 E61F           151 	jr	z, MAIN14
0086 DFA9           152 	calr	READ_BLOCK	!1. Block der file lesen!
0088 EE22           153 	jr	nz, MAIN16	!Floppydisk Error!
008A 0D91  E707     154 	cp	@r9, #%E707	!Magic Nr!
                    155 				!=nonsegmented, executable!
008E EE1A           156 	jr	nz, MAIN14	!Fehler falsche Magic!
0090 619B  0010     157 	ld	r11, %10(r9)	!Entry Point des Programms!
0094 2100  0018     158 	ld	r0, #%18	!size header!
0098 4190  000A     159 	add	r0, %0A(r9)	!size segment table!
009C 8109           160 	add	r9, r0		!Anfangsadr Programmcode!
009E 210A  8000     161 	ld	r10, #LOAD_ADR	!Ladeadr im Segment 0!
00A2 8D02           162 	neg	r0
00A4 0100  0200     163 	add	r0, #%200	!%200-header-segtable!
                    164 MAIN12:
00A8 BA91  00A0     165 	ldirb	@r10, @r9, r0	!Move Puffer auf echte Adr!
00AC 8DD4           166 	test	r13		!noch Datenbloecke einzulesen ?!
00AE E605           167 	jr	z, MAIN13	!file eingelesen!
00B0 DFBE           168 	calr	READ_BLOCK	!alle weiteren Bloecke lesen!
00B2 EE0D           169 	jr	nz, MAIN16	!Floppydisk Error!
00B4 2100  0200     170 	ld	r0, #%0200	!RL!
00B8 E8F7           171 	jr	MAIN12
                    172  
                    173 !Programm starten!
                    174  
                    175 MAIN13:
00BA 210F  F7F8     176 	ld	r15, #MOVE_ADR - 8	!Stackpointer fuer Parameter neu setzen!
00BE 95F4           177 	popl	rr4, @r15	!Rueckladen der Monitor Parameter!
00C0 95F6           178 	popl	rr6, @r15
00C2 1EB8           179 	jp	@r11		!Sprung zum geladenen Programm!
                    180  
                    181  
                    182  
                    183 !Fehlerbehandlung!
                    184  
                    185 MAIN14:
00C4 3408  00FA     186 	ldar	r8, MSG_ERROR
                    187 MAIN15:
00C8 DFBC           188 	calr	PRINT_MSG
00CA BDE0           189 	ldk	r14, #0		!manuel boot setzen!
00CC E8AB           190 	jr	MAIN_LOOP
                    191  
00CE 3408  00F3     192 MAIN16:	ldar	r8, MSG_DERROR
00D2 E8FA           193 	jr	MAIN15
00D4                194     end MAIN
                    195 
                    196   internal
                    197  
                    198 !*---------------------------------------------------------------------------*!
                    199 !*
                    200  * Inode Block fuer vorgegebene inumber lesen
                    201  * richtige inode ermitteln
                    202  *!
                    203 !*---------------------------------------------------------------------------*!
                    204  
00D4                205     READ_INODE procedure
                    206       entry
00D4 A9BE           207 	inc	r11, #%0F	!aus inumber inode Block berechnen!
00D6 A1B5           208 	ld	r5, r11
00D8 B351  FFFD     209 	srl	r5, #%03	!/8 ;8 inodes je Block!
00DC 8944           210 	xor	r4, r4
00DE DFA8           211 	calr	READ_DISK	!inode Block in DISK_BUFFER lesen!
00E0 9E0E           212 	ret	nz		!Floppydisk Error!
00E2 070B  0007     213 	and	r11, #%07
00E6 B3B1  0006     214 	sll	r11, #%06
00EA 010B  FA08     215 	add	r11, #DISK_BUFFER+8
00EE 95BC           216 	popl	rr12, @r11	!Laenge file aus inode!
00F0 160C  0000     217 	addl	rr12, #%01FF
00F4 01FF  
00F6 B3C5  FFF7     218 	srll	rr12, #9	!in r13 nun Anzahl Bloecke der file!
00FA 210C  FC00     219 	ld	r12, #BLOCK_POINTER
00FE A1C9           220 	ld	r9, r12		!array der Blockpointer!
0100 BD1A           221 	ldk	r1, #10		!10 direkte Pointer!
                    222 READ_INODE1:
0102 0C98           223 	clrb	@r9		!direkte Pointer einlesen!
0104 A990           224 	inc	r9, #%01
0106 BD03           225 	ldk	r0, #%03
0108 BAB1  0090     226 	ldirb	@r9, @r11, r0	!move in Pointer array!
010C AB10           227 	dec	r1, #%01
010E EEF9           228 	jr	nz, READ_INODE1
                    229  
0110 0B0D  000A     230 	cp	r13, #%0A	!file < 10 Bloecke ?!
0114 E20E           231 	jr	le, READ_INODE2	!ja=fertig!
                    232  
0116 8844           233 	xorb	rh4, rh4	!Pointer zu einfach indirekt laden!
0118 20BC           234 	ldb	rl4, @r11
011A A9B0           235 	inc	r11, #%01
011C 20B5           236 	ldb	rh5, @r11
011E A9B0           237 	inc	r11, #%01
0120 20BD           238 	ldb	rl5, @r11
0122 DFCA           239 	calr	READ_DISK	!einfach indirekt Pointer Block lesen!
0124 9E0E           240 	ret	nz		!Floppydisk Error!
0126 2101  FA00     241 	ld	r1, #DISK_BUFFER
012A 2100  0200     242 	ld	r0, #%0200	!RL!
012E BA11  0090     243 	ldirb	@r9, @r1, r0	!in Pointerarray an die 10 direkten Pointer moven!
                    244 READ_INODE2:
0132 8D41           245 	setflg	z
0134 9E08           246 	ret	
0136                247     end READ_INODE
                    248 
                    249 !*---------------------------------------------------------------------------*!
                    250 !*
                    251  * 1 Block von Floppydisk einlesen
                    252  *!
                    253 !*---------------------------------------------------------------------------*!
                    254  
0136                255     READ_BLOCK procedure
                    256       entry
0136 95C4           257 	popl	rr4, @r12	!naechste Blocknummer!
0138 DFD5           258 	calr	READ_DISK
013A 9E0E           259 	ret	nz		!Floppydisk Error!
013C 2109  FA00     260 	ld	r9, #DISK_BUFFER
0140 ABD0           261 	dec	r13, #%01	!Anzahl Bloecke dec!
0142 8D41           262 	setflg	z
0144 9E08           263 	ret	
0146                264     end READ_BLOCK
                    265 
                    266 !*---------------------------------------------------------------------------*!
                    267 !*
                    268  * Programme zur Ein- Ausgabe an Console und zur
                    269  * Aufbereitung der Eingaben
                    270  *!
                    271 !*---------------------------------------------------------------------------*!
                    272  
0146                273     CLEAR procedure
                    274       entry
0146 A9BD           275 	inc	r11, #%0E	!Pointer auf nachstes Namensfeld im PATH_NAME Puffer!
                    276 CLEAR1:
0148 8BBC           277 	cp	r12, r11
014A 9E09           278 	ret	ge
014C 0CC8           279 	clrb	@r12	!Rest vom alten Namensfeld mit 00 beschreiben!
014E A9C0           280 	inc	r12, #%01
0150 E8FB           281 	jr	CLEAR1
0152                282     end CLEAR
                    283 
0152                284     PRINT_MSG procedure
                    285       entry
0152 2088           286 	ldb	rl0, @r8
0154 8C84           287 	testb	rl0		!Ausgabe bis 00!
0156 9E06           288 	ret	z
0158 DFF0           289 	calr	PRINT_CHAR
015A A980           290 	inc	r8, #%01
015C E8FA           291 	jr	PRINT_MSG
015E                292     end PRINT_MSG
                    293 
015E                294     SET_BOOT procedure
                    295 	entry
015E 340E  005B     296 	ldar	r14, MSG_BOOT
0162                297     end SET_BOOT		!laeuft in GETA weiter!
                    298 
0162                299     GETA procedure
                    300       entry
0162 8DE4           301 	test	r14
0164 E603           302 	jr	z, GETA1
0166 20E8           303 	ldb	rl0, @r14	!Zeichen nicht ueber CON!
                    304 				!sondern aus Message holen!
0168 A9E0           305 	inc	r14, #%01
016A E802           306 	jr	GETA2
                    307  
                    308 !Zeichen von CON holen!
                    309  
                    310 GETA1:
016C 7F04           311 	sc	#TTIN
016E A130           312 	ld	r0, r3
                    313 GETA2:
0170 A287           314 	resb	rl0, #%07	!reset bit 7!
0172 0A08  0D0D     315 	cpb	rl0, #%0D
0176 EE01           316 	jr	nz, PRINT_CHAR	!Zeichen ausgeben!
0178 BD0A           317 	ldk	r0, #%0A	!cr in lf!
017A                318     end GETA			!laueft in PRINT_CHAR weiter!
                    319 
017A                320     PRINT_CHAR procedure
                    321       entry
017A 0A08  0A0A     322 	cpb	rl0, #%0A	!Zeichen = LF ?!
017E EE06           323 	jr	nz, PUTA	!nein normal Ausgeben!
0180 8BAC           324 	cp	r12, r10	!r12=r10=kein Zeichen eingegeben!
0182 E6ED           325 	jr	z, SET_BOOT	!Boot Kommando laden!
0184 BDE0           326 	ldk	r14, #%00	!Kommando ueber CON eingeben setzen!
0186 BD0D           327 	ldk	r0, #%0D	!cr lf ausgeben!
0188 DFFF           328 	calr	PUTA
018A BD0A           329 	ldk	r0, #%0A
018C                330     end PRINT_CHAR
                    331 
018C                332     PUTA procedure
                    333       entry
018C 7F06           334 	sc	#TTWR
018E 9E08           335 	ret	
0190                336     end PUTA
                    337 
                    338 !*---------------------------------------------------------------------------*!
                    339 !*
                    340  * Lesen 1 Block von Floppydisk in Puffer
                    341  * Es wird der Floppydisktreiber im Monitor benutzt
                    342  *!
                    343 !*---------------------------------------------------------------------------*!
                    344  
0190                345     READ_DISK procedure
                    346       entry
0190 BD8A           347 	ldk	r8, #10		!retries!
                    348 LOOP:
0192 ABF5           349 	dec	r15, #6
0194 1CF9  0802     350 	ldm	@r15, r8, #3
                    351  
0198 BD71           352 	ldk	r7, #1		!read!
019A 2106  0060     353 	ld	r6, #%0060	!drive 0 typ 6!
                    354 				!in rr4 Blocknummer!
019E BD80           355 	ldk	r8, #0		!obere 16 bit der pysischen RAM Adr!
01A0 7609  FA00     356 	lda	r9, DISK_BUFFER	!Ladeadr untere 16 bit!
01A4 210A  0200     357 	ld	r10, #%200	!Laenge!
01A8 7F24           358 	sc	#FDISK
01AA 1CF1  0802     359 	ldm	r8, @r15, #3
01AE A9F5           360 	inc	r15, #6
01B0 8D24           361 	test	r2		!<> 0 ist Fehler!
01B2 9E06           362 	ret	z
                    363  
01B4 F892           364 	djnz	r8, LOOP	!10 Versuche!
01B6 8D24           365 	test	r2		!z flag!
01B8 9E08           366 	ret	
01BA                367     end READ_DISK
                    368  
                    369  
                    370  
                    371  
                    372   internal
                    373  
01BA 3E  20  00     374 	MSG_PROMPT array [* byte] := '> %00'
01BD 62  6F  6F     375 	MSG_BOOT array [* byte] := 'boot%l'
01C0 74  0A  
01C2 3F  0A  00     376 	MSG_ERROR array [* byte] := '?%l%00'
01C5 44  49  53     377 	MSG_DERROR array [* byte] := 'DISK ERROR%l%00'
01C8 4B  20  45  
01CB 52  52  4F  
01CE 52  0A  00  
                    378  
                    379 end boot0_fd_s

   0 errors
Assembly complete
