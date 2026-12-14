

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5  
                      6 	Standalone	Module ud.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		04/01/87 11:20:50
                     10 	Version:	1.2
                     11  
                     12 *******************************************************************************
                     13  
                     14 	Device Treiber zum Laden von Wega Procedure Dateien
                     15 	von Minidisketten unter P8000 UDOS
                     16  
                     17 	Der Modul liegt leider nur als PLZ/ASM Quelle vor.
                     18 	Bei Aenderungen der Struktur iob in saio.h und
                     19 	der inode in inode.h mussen die Referenzen zu dieser
                     20 	Struktur per Hand geaendert werden.
                     21  
                     22 *******************************************************************************
                     23 ******************************************************************************!
                     24  
                     25 
                     26  
                     27 ud_s module
                     28 
                     29  
                     30   constant
                     31  
                     32 	UDIN := %20
                     33 	UDWR := %22
                     34 
                     35  
                     36 	ESC := %1B
                     37 	ETX := %03
                     38 	ACK := %06
                     39 	CAN := %18
                     40 	STX := %02
                     41 	EOT := %04
                     42 	NAK := %15
                     43  
                     44 	typ := %01	!binary file!
                     45  
                     46 !Referenzen auf iob Struktur!
                     47  
                     48   constant
                     49  
                     50 	iob_i_ino_i_number := 6	!in ud Pointer auf Filename!
                     51 	iob_i_unit	:= 80
                     52 	iob_i_ma	:= 98
                     53 	iob_i_cc	:= 100
                     54  
                     55  
                     56   internal
                     57  
0000                 58 	udflag1 word
0002                 59 	udflag2 word
                     60  
0004 75  64  3A      61 	MSG_OERR array [* byte] := 'ud: cannot open file%l%00'
0007 20  63  61  
000A 6E  6E  6F  
000D 74  20  6F  
0010 70  65  6E  
0013 20  66  69  
0016 6C  65  0A  
0019 00  
001A 75  64  3A      62 	MSG_RERR array [* byte] := 'ud: read error%l%00'
001D 20  72  65  
0020 61  64  20  
0023 65  72  72  
0026 6F  72  0A  
0029 00  
002A 75  64  3A      63 	MSG_WERR array [* byte] := 'ud: cannot write%l%00'
002D 20  63  61  
0030 6E  6E  6F  
0033 74  20  77  
0036 72  69  74  
0039 65  0A  00  
                     64  
                     65  
                     66  
                     67 !*------------------------------------------ Proceduren ---------------------*!
                     68  
                     69  
                     70   global
                     71  
                     72  
                     73 !*----------------------------------------------------------------------------*
                     74  *
                     75  *udopen
                     76  * Open Request
                     77  *
                     78  * Nur Open fuer Read moeglich
                     79  * udopen sendet an das UDOS System den Filenamen, das Local
                     80  * System beginnt mit dem Senden des 1. Datenblocks, falls die
                     81  * Datei vorhanden ist.
                     82  * input r7: Pointer auf Struktur iob
                     83  *
                     84  *---------------------------------------------------------------------------*!
                     85  
0000                 86     _udopen procedure
                     87       entry
0000 91F8            88 	pushl @r15, rr8
                     89  
0002 BD80            90 	ldk r8, #0
0004 6F08  0000'     91 	ld udflag1, r8	!init udflag!
0008 6F08  0002'     92 	ld udflag2, r8
                     93  
000C 4D75  0050      94 	ld iob_i_unit(r7), #'r'!udos open drive nr setzen!
0010 0072  
                     95  
0012 2671            96 	bitb @r7, #1	!bit 1 = 1 = open for write!
0014 5E0E  0142'     97 	jp nz, udwerror	!write nicht moeglich!
                     98  
0018 C853            99 	ldb rl0, #'S'	!Kommando Send file an udos!
001A 7F22           100 	sc #UDWR
001C 7F20           101 	sc #UDIN	!acknowledge von udos!
                    102  
001E C801           103 	ldb rl0, #typ	!file typ an udos!
0020 7F22           104 	sc #UDWR
0022 7F20           105 	sc #UDIN	!acknowledge von udos!
                    106  
                    107 			!Ausgabe filename an udos!
0024 6172  0006     108 	ld r2, iob_i_ino_i_number(r7)	!file name Pointer!
0028 C70A           109 	ldb rh7, #10	!retries!
002A A125           110 	ld r5, r2
002C CF00           111 udo0:	ldb rl7, #0	!Checksumme init!
002E A152           112 	ld r2, r5
0030 C802           113 	ldb rl0, #STX	!Start of Text!
0032 7F22           114 	sc #UDWR
                    115  
0034 2028           116 udo1:	ldb rl0 ,@r2	!Zeichen von filename!
0036 A920           117 	inc r2, #1
0038 0A08  0000     118 	cpb rl0, #0	!ende filename ?!
003C E603           119 	jr z, udo2
003E 888F           120 	xorb rl7, rl0	!Checksumme berechnen!
0040 7F22           121 	sc #UDWR
0042 E8F8           122 	jr udo1
                    123  
0044 C803           124 udo2:	ldb rl0, #ETX	!end of text!
0046 7F22           125 	sc #UDWR
0048 ACF8           126 	exb rl0, rl7
004A 7F22           127 	sc #UDWR	!Checksumme ausgeben!
004C 7F20           128 	sc #UDIN	!Warten auf Quittung!
004E A2B7           129 	resb rl3, #7
0050 0A0B  0606     130 	cpb rl3, #ACK
0054 BD20           131 	ldk r2, #0	!kein Fehler!
0056 5E06  0158'    132 	jp z, udclose4
                    133  
005A 0A0B  1818     134 	cpb rl3, #CAN	!Abbrechen ?!
005E E601           135 	jr z,udoerr
0060 F71B           136 	dbjnz rh7, udo0	!naechster Versuch!
                    137  
                    138 udoerr:
0062 7607  0004'    139 	lda r7, MSG_OERR
0066 E869           140 	jr uderror
0068                141     end _udopen
                    142  
                    143 !*----------------------------------------------------------------------------*
                    144  *udclose
                    145  * Close Request
                    146  * 
                    147  * ud beendet die Fileuebertragung mit dem UDOS System
                    148  *
                    149  *---------------------------------------------------------------------------*!
                    150  
0068                151     _udclose procedure
                    152 	entry
0068 91F8           153 	pushl @r15, rr8
006A 4D04  0002'    154 	test udflag2
006E EE74           155 	jr nz, udclose3	!file war schon zu Ende!
0070 C818           156 	ldb rl0, #CAN	!file transfer abbrechen!
0072 7F22           157 	sc #UDWR
0074 E86D           158 	jr udclose1
0076                159     end _udclose
                    160  
                    161 !*----------------------------------------------------------------------------*
                    162  *
                    163  *udstrategy
                    164  * Block Read Request (Write nicht moeglich)
                    165  *
                    166  * Einlesen eines Blocks der eroeffneten Datei vom UDOS System
                    167  * input r7: Pointer auf iob Struktur
                    168  *
                    169  *---------------------------------------------------------------------------*!
                    170  
0076                171     _udstrat procedure
                    172       entry
0076 91F8           173 	pushl @r15, rr8
0078 0B06  0001     174 	cp r6, #1	!Read!
007C EE62           175 	jr nz,udwerror	!write nicht moeglich!
                    176  
007E 4D04  0002'    177 udst1:	test udflag2
0082 E602           178 	jr z,udst2
                    179  
0084 BD20           180 	ldk r2, #0		!file schon close!
0086 E868           181 	jr udclose3
                    182  
0088 6178  0062     183 udst2:	ld r8, iob_i_ma(r7)	!Lade Adr!
008C 6179  0064     184 	ld r9, iob_i_cc(r7)	!Laenge!
0090 8D94           185 	test r9
0092 E605           186 	jr z, udst3	!0 nicht zulaessig!
                    187  
                    188 udstloop:
0094 93F7           189 	push @r15, r7
0096 DFED           190 	calr udread	!64 byte von udos!
0098 97F7           191 	pop r7, @r15
009A 8D24           192 	test r2
009C E603           193 	jr z,udst4
                    194  
009E 7607  001A'    195 udst3:	lda r7, MSG_RERR
00A2 E84B           196 	jr uderror	!Read Error!
                    197  
00A4 6172  0064     198 udst4:	ld r2, iob_i_cc(r7)	!Laenge!
00A8 0A0B  0404     199 	cpb rl3, #EOT
00AC EE04           200 	jr nz,udst5
                    201  
00AE 8369           202 	sub r9, r6	!file uebertragen!
00B0 E74F           203 	jr c, udclose1
00B2 8392           204 	sub r2, r9	!uebertragene Anzahl Byte!
00B4 E84D           205 	jr udclose1
                    206  
00B6 8369           207 udst5:	sub r9, r6
00B8 E64F           208 	jr z, udclose3	!1 Block fertig uebertragen!
00BA E74E           209 	jr c, udclose3
00BC E8EB           210 	jr udstloop
00BE                211     end _udstrat
                    212  
                    213 !*----------------------------------------------------------------------------*
                    214  * Unterprogramme
                    215  *---------------------------------------------------------------------------*!
                    216  
                    217   internal
                    218  
00BE                219     udread procedure	!Lesen 1 Block von udos System (64 Byte)!
                    220       entry
00BE C70A           221 	ldb rh7, #10	!retries!
00C0 BD20           222 	ldk r2, #0	!kein Fehler!
00C2 BD60           223 	ldk r6, #0	!init lenght!
00C4 4D04  0000'    224 	test udflag1
00C8 E602           225 	jr z, udr0	!Sprung 1.Aufruf!
00CA C806           226 	ldb rl0, #ACK	!Ack fuer letzen Aufruf!
00CC 7F22           227 	sc #UDWR
                    228  
00CE CF00           229 udr0:	ldb rl7, #0	!Checksumme init!
00D0 4D05  0000'    230 	ld udflag1, #-1
00D4 FFFF  
00D6 A185           231 	ld r5, r8	!Buffer Pointer retten!
                    232  
00D8 7F20           233 	sc #UDIN
00DA A2B7           234 	resb rl3, #7
00DC 0A0B  0404     235 	cpb rl3, #EOT
00E0 9E06           236 	ret z		!file fertig uebertragen!
                    237  
00E2 0A0B  1818     238 	cpb rl3, #CAN
00E6 E626           239 	jr z, udrerr	!udos gibt Abbruch!
00E8 0A0B  1B1B     240 	cpb rl3, #ESC
00EC E623           241 	jr z, udrerr	!udos gibt Abbruch!
                    242  
00EE 0A0B  0202     243 	cpb rl3, #STX	!Start of text muss 1.Zeichen sein!
00F2 EE0A           244 	jr nz, udr2	!warten auf ETX und Uebertragung wiederholen!
                    245  
00F4 7F20           246 	sc #UDIN
00F6 A0B4           247 	ldb rh4, rl3	!high count!
00F8 7F20           248 	sc #UDIN
00FA A0BC           249 	ldb rl4, rl3	!low count!
00FC A146           250 	ld r6, r4
00FE 7F20           251 udr1:	sc #UDIN	!Daten lesen!
0100 2E8B           252 	ldb @r8, rl3	!in Buffer!
0102 A980           253 	inc r8, #1
0104 88BF           254 	xorb rl7, rl3	!Checksumme berechnen!
0106 F485           255 	djnz r4, udr1
                    256  
0108 7F20           257 udr2:	sc #UDIN	!warten auf ETX!
010A A2B7           258 	resb rl3, #7
010C 0A0B  1B1B     259 	cpb rl3, #ESC
0110 E611           260 	jr z, udrerr
0112 0A0B  1818     261 	cpb rl3, #CAN
0116 E60E           262 	jr z, udrerr
0118 0A0B  0303     263 	cpb rl3, #ETX
011C EEF5           264 	jr nz, udr2
                    265  
011E 7F20           266 	sc #UDIN	!Checksumme!
0120 8AFB           267 	cpb rl3, rl7	!uebertragene = berechnete ?!
0122 CB00           268 	ldb rl3, #0	!falls zufaellig EOT!
0124 9E06           269 	ret z		!ja!
                    270  
0126 AAF0           271 	decb rl7, #1
0128 E605           272 	jr z, udrerr	!Abbruch!
                    273  
012A 6008  0015     274 	ldb rl0, NAK	!n mal wiederholen!
012E A158           275 	ld r8, r5	!Buffer Pointer auf Anfang zurueck!
0130 7F22           276 	sc #UDWR
0132 E8CD           277 	jr udr0
                    278  
0134 2102  FFFF     279 udrerr:	ld r2, #-1
0138 9E08           280 	ret
013A                281     end udread
                    282  
                    283  
013A                284     uderror procedure
                    285       entry
013A C818           286 	ldb rl0, #CAN	!udos abbrechen!
013C 7F22           287 	sc #UDWR
013E 7F20           288 	sc #UDIN
0140 E802           289 	jr uderror1
0142                290     end uderror
                    291  
0142                292     udwerror procedure
                    293       entry
0142 7607  002A'    294 	lda r7, MSG_WERR
0146                295     end udwerror
                    296  
0146                297     uderror1 procedure
                    298       entry
0146 5F00  0000*    299 	call _printf
014A 2102  FFFF     300 	ld r2, #-1
014E E801           301 	jr udclose2
0150                302     end uderror1
                    303  
0150                304     udclose1 procedure
                    305       entry
0150 7F20           306 	sc #UDIN
0152                307     end udclose1
                    308  
0152                309     udclose2 procedure
                    310       entry
0152 4D05  0002'    311 	ld udflag2, #-1	!udos close!
0156 FFFF  
0158                312     end udclose2
                    313  
0158                314     udclose3 procedure
                    315       entry
0158                316     end udclose3
                    317  
0158                318     udclose4 procedure
                    319       entry
0158 95F8           320 	popl rr8, @r15
015A 9E08           321 	ret
015C                322     end udclose4
                    323  
                    324 end ud_s

   0 errors
Assembly complete
