

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Module rm.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		04/01/87 11:20:45
                     10 	Version:	1.2
                     11  
                     12 *******************************************************************************
                     13  
                     14 	Device Treiber zum Laden von Wega Procedure Dateien
                     15 	von einem Local System wie GDS 6000 unter UDOS ueber
                     16 	den Console TTY Kanal.
                     17  
                     18 	Der Modul liegt leider nur als PLZ/ASM Quelle vor.
                     19 	Bei Aenderungen der Struktur iob in saio.h und
                     20 	der inode in inode.h mussen die Referenzen zu dieser
                     21 	Struktur per Hand geaendert werden.
                     22  
                     23 *******************************************************************************
                     24 ******************************************************************************!
                     25  
                     26 
                     27  
                     28 rm_s module
                     29 
                     30  
                     31   constant
                     32  
                     33 	TTIN := %04
                     34 	TTWR := %06
                     35  
                     36 	FLAG0 := %3F0		!relative Adresse zu Beginn Monitor RAM!
                     37  
                     38 	SOH := %01
                     39 	ESC := %1B
                     40 	ETX := %03
                     41 	ACK := %06
                     42 	CAN := %18
                     43 	STX := %02
                     44 	EOT := %04
                     45 	NAK := %15
                     46  
                     47 	typ := %01	!binary file!
                     48  
                     49 !Referenzen auf iob Struktur!
                     50  
                     51   constant
                     52  
                     53 	iob_i_ino_i_number := 6	!in rm Pointer auf Filename!
                     54 	iob_i_unit	:= 80
                     55 	iob_i_ma	:= 98
                     56 	iob_i_cc	:= 100
                     57  
                     58  
                     59   internal
                     60  
0000                 61 	rmflag1 word
0002                 62 	rmflag2 word
                     63  
0004 72  6D  3A      64 	MSG_OERR array [* byte] := 'rm: cannot open file on local system%l%00'
0007 20  63  61  
000A 6E  6E  6F  
000D 74  20  6F  
0010 70  65  6E  
0013 20  66  69  
0016 6C  65  20  
0019 6F  6E  20  
001C 6C  6F  63  
001F 61  6C  20  
0022 73  79  73  
0025 74  65  6D  
0028 0A  00  
002A 72  6D  3A      65 	MSG_RERR array [* byte] := 'rm: read error from local system%l%00'
002D 20  72  65  
0030 61  64  20  
0033 65  72  72  
0036 6F  72  20  
0039 66  72  6F  
003C 6D  20  6C  
003F 6F  63  61  
0042 6C  20  73  
0045 79  73  74  
0048 65  6D  0A  
004B 00  
004C 72  6D  3A      66 	MSG_WERR array [* byte] := 'rm: cannot write to local system%l%00'
004F 20  63  61  
0052 6E  6E  6F  
0055 74  20  77  
0058 72  69  74  
005B 65  20  74  
005E 6F  20  6C  
0061 6F  63  61  
0064 6C  20  73  
0067 79  73  74  
006A 65  6D  0A  
006D 00  
                     67  
                     68  
                     69  
                     70 !*------------------------------------------ Proceduren ---------------------*!
                     71  
                     72  
                     73   global
                     74  
                     75  
                     76 !*----------------------------------------------------------------------------*
                     77  *
                     78  *rmopen
                     79  * Open Request
                     80  *
                     81  * Nur Open fuer Read moeglich
                     82  * rmopen sendet an das Local System den Filenamen, das Local
                     83  * System beginnt mit dem Senden des 1. Datenblocks, falls die
                     84  * Datei vorhanden ist.
                     85  * input r7: Pointer auf Struktur iob
                     86  *
                     87  *---------------------------------------------------------------------------*!
                     88  
0000                 89     _rmopen procedure
                     90       entry
0000 91F8            91 	pushl @r15, rr8
0002 7D85            92 	ldctl r8, PSAP
0004 0308  0010      93 	sub r8, #(%400-FLAG0)
0008 2480            94 	setb @r8, #0	!control S und esc abschalten!
                     95  
000A BD80            96 	ldk r8, #0
000C 6F08  0000'     97 	ld rmflag1, r8	!init rmflag!
0010 6F08  0002'     98 	ld rmflag2, r8
                     99  
0014 4D75  0050     100 	ld iob_i_unit(r7), #'r'!remote open drive nr setzen!
0018 0072  
                    101  
001A 2671           102 	bitb @r7, #1	!bit 1 = 1 = open for write!
001C 5E0E  0162'    103 	jp nz, rmwerror	!write nicht moeglich!
                    104  
0020 BD01           105 	ldk r0, #SOH	!Kommando Send file an local!
0022 7F06           106 	sc #TTWR
0024 C81B           107 	ldb rl0, #ESC
0026 7F06           108 	sc #TTWR
0028 C853           109 	ldb rl0, #'S'
002A 7F06           110 	sc #TTWR
002C 7F04           111 	sc #TTIN	!acknowledge von local!
                    112  
002E C801           113 	ldb rl0, #typ	!file typ an local!
0030 7F06           114 	sc #TTWR
0032 7F04           115 	sc #TTIN	!acknowledge von local!
                    116  
                    117 			!Ausgabe filename an local!
0034 6172  0006     118 	ld r2, iob_i_ino_i_number(r7)	!file name Pointer!
0038 C70A           119 	ldb rh7, #10	!retries!
003A A125           120 	ld r5, r2
003C CF00           121 rmo0:	ldb rl7, #0	!Checksumme init!
003E A152           122 	ld r2, r5
0040 C802           123 	ldb rl0, #STX	!Start of Text!
0042 7F06           124 	sc #TTWR
                    125  
0044 2028           126 rmo1:	ldb rl0 ,@r2	!Zeichen von filename!
0046 A920           127 	inc r2, #1
0048 0A08  0000     128 	cpb rl0, #0	!ende filename ?!
004C E603           129 	jr z, rmo2
004E 888F           130 	xorb rl7, rl0	!Checksumme berechnen!
0050 7F06           131 	sc #TTWR
0052 E8F8           132 	jr rmo1
                    133  
0054 C803           134 rmo2:	ldb rl0, #ETX	!end of text!
0056 7F06           135 	sc #TTWR
0058 ACF8           136 	exb rl0, rl7
005A 7F06           137 	sc #TTWR	!Checksumme ausgeben!
005C 7F04           138 	sc #TTIN	!Warten auf Quittung!
005E A2B7           139 	resb rl3, #7
0060 0A0B  0606     140 	cpb rl3, #ACK
0064 BD20           141 	ldk r2, #0	!kein Fehler!
0066 5E06  0180'    142 	jp z, rmclose4
                    143  
006A 0A0B  1818     144 	cpb rl3, #CAN	!Abbrechen ?!
006E E601           145 	jr z,rmoerr
0070 F71B           146 	dbjnz rh7, rmo0	!naechster Versuch!
                    147  
                    148 rmoerr:
0072 7607  0004'    149 	lda r7, MSG_OERR
0076 E871           150 	jr rmerror
0078                151     end _rmopen
                    152  
                    153 !*----------------------------------------------------------------------------*
                    154  *rmclose
                    155  * Close Request
                    156  * 
                    157  * rm beendet die Fileuebertragung mit dem Local System
                    158  *
                    159  *---------------------------------------------------------------------------*!
                    160  
0078                161     _rmclose procedure
                    162 	entry
0078 91F8           163 	pushl @r15, rr8
007A 7D85           164 	ldctl r8, PSAP
007C 0308  0010     165 	sub r8, #(%400-FLAG0)
0080 2480           166 	setb @r8, #0	!control S und esc abschalten!
                    167  
0082 4D04  0002'    168 	test rmflag2
0086 EE78           169 	jr nz, rmclose3	!file war schon zu Ende!
0088 C818           170 	ldb rl0, #CAN	!file transfer abbrechen!
008A 7F06           171 	sc #TTWR
008C E871           172 	jr rmclose1
008E                173     end _rmclose
                    174  
                    175 !*----------------------------------------------------------------------------*
                    176  *
                    177  *rmstrategy
                    178  * Block Read Request (Write nicht moeglich)
                    179  *
                    180  * Einlesen eines Blocks der eroeffneten Datei vom Local System
                    181  * input r7: Pointer auf iob Struktur
                    182  *
                    183  *---------------------------------------------------------------------------*!
                    184  
008E                185     _rmstrat procedure
                    186       entry
008E 91F8           187 	pushl @r15, rr8
0090 7D85           188 	ldctl r8, PSAP
0092 0308  0010     189 	sub r8, #(%400-FLAG0)
0096 2480           190 	setb @r8, #0	!control S und esc abschalten!
                    191  
0098 0B06  0001     192 	cp r6, #1	!Read!
009C EE62           193 	jr nz,rmwerror	!write nicht moeglich!
                    194  
009E 4D04  0002'    195 rmst1:	test rmflag2
00A2 E602           196 	jr z,rmst2
                    197  
00A4 BD20           198 	ldk r2, #0		!file schon close!
00A6 E868           199 	jr rmclose3
                    200  
00A8 6178  0062     201 rmst2:	ld r8, iob_i_ma(r7)	!Lade Adr!
00AC 6179  0064     202 	ld r9, iob_i_cc(r7)	!Laenge!
00B0 8D94           203 	test r9
00B2 E605           204 	jr z, rmst3	!0 nicht zulaessig!
                    205  
                    206 rmstloop:
00B4 93F7           207 	push @r15, r7
00B6 DFED           208 	calr rmread	!64 byte von local!
00B8 97F7           209 	pop r7, @r15
00BA 8D24           210 	test r2
00BC E603           211 	jr z,rmst4
                    212  
00BE 7607  002A'    213 rmst3:	lda r7, MSG_RERR
00C2 E84B           214 	jr rmerror	!Read Error!
                    215  
00C4 6172  0064     216 rmst4:	ld r2, iob_i_cc(r7)	!Laenge!
00C8 0A0B  0404     217 	cpb rl3, #EOT
00CC EE04           218 	jr nz,rmst5
                    219  
00CE 8369           220 	sub r9, r6	!file uebertragen!
00D0 E74F           221 	jr c, rmclose1
00D2 8392           222 	sub r2, r9	!uebertragene Anzahl Byte!
00D4 E84D           223 	jr rmclose1
                    224  
00D6 8369           225 rmst5:	sub r9, r6
00D8 E64F           226 	jr z, rmclose3	!1 Block fertig uebertragen!
00DA E74E           227 	jr c, rmclose3
00DC E8EB           228 	jr rmstloop
00DE                229     end _rmstrat
                    230  
                    231 !*----------------------------------------------------------------------------*
                    232  * Unterprogramme
                    233  *---------------------------------------------------------------------------*!
                    234  
                    235   internal
                    236  
00DE                237     rmread procedure	!Lesen 1 Block von local System (64 Byte)!
                    238       entry
00DE C70A           239 	ldb rh7, #10	!retries!
00E0 BD20           240 	ldk r2, #0	!kein Fehler!
00E2 BD60           241 	ldk r6, #0	!init lenght!
00E4 4D04  0000'    242 	test rmflag1
00E8 E602           243 	jr z, rmr0	!Sprung 1.Aufruf!
00EA C806           244 	ldb rl0, #ACK	!Ack fuer letzen Aufruf!
00EC 7F06           245 	sc #TTWR
                    246  
00EE CF00           247 rmr0:	ldb rl7, #0	!Checksumme init!
00F0 4D05  0000'    248 	ld rmflag1, #-1
00F4 FFFF  
00F6 A185           249 	ld r5, r8	!Buffer Pointer retten!
                    250  
00F8 7F04           251 	sc #TTIN
00FA A2B7           252 	resb rl3, #7
00FC 0A0B  0404     253 	cpb rl3, #EOT
0100 9E06           254 	ret z		!file fertig uebertragen!
                    255  
0102 0A0B  1818     256 	cpb rl3, #CAN
0106 E626           257 	jr z, rmrerr	!local gibt Abbruch!
0108 0A0B  1B1B     258 	cpb rl3, #ESC
010C E623           259 	jr z, rmrerr	!local gibt Abbruch!
                    260  
010E 0A0B  0202     261 	cpb rl3, #STX	!Start of text muss 1.Zeichen sein!
0112 EE0A           262 	jr nz, rmr2	!warten auf ETX und Uebertragung wiederholen!
                    263  
0114 7F04           264 	sc #TTIN
0116 A0B4           265 	ldb rh4, rl3	!high count!
0118 7F04           266 	sc #TTIN
011A A0BC           267 	ldb rl4, rl3	!low count!
011C A146           268 	ld r6, r4
011E 7F04           269 rmr1:	sc #TTIN	!Daten lesen!
0120 2E8B           270 	ldb @r8, rl3	!in Buffer!
0122 A980           271 	inc r8, #1
0124 88BF           272 	xorb rl7, rl3	!Checksumme berechnen!
0126 F485           273 	djnz r4, rmr1
                    274  
0128 7F04           275 rmr2:	sc #TTIN	!warten auf ETX!
012A A2B7           276 	resb rl3, #7
012C 0A0B  1B1B     277 	cpb rl3, #ESC
0130 E611           278 	jr z, rmrerr
0132 0A0B  1818     279 	cpb rl3, #CAN
0136 E60E           280 	jr z, rmrerr
0138 0A0B  0303     281 	cpb rl3, #ETX
013C EEF5           282 	jr nz, rmr2
                    283  
013E 7F04           284 	sc #TTIN	!Checksumme!
0140 8AFB           285 	cpb rl3, rl7	!uebertragene = berechnete ?!
0142 CB00           286 	ldb rl3, #0	!falls zufaellig EOT!
0144 9E06           287 	ret z		!ja!
                    288  
0146 AAF0           289 	decb rl7, #1
0148 E605           290 	jr z, rmrerr	!Abbruch!
                    291  
014A 6008  0015     292 	ldb rl0, NAK	!n mal wiederholen!
014E A158           293 	ld r8, r5	!Buffer Pointer auf Anfang zurueck!
0150 7F06           294 	sc #TTWR
0152 E8CD           295 	jr rmr0
                    296  
0154 2102  FFFF     297 rmrerr:	ld r2, #-1
0158 9E08           298 	ret
015A                299     end rmread
                    300  
                    301  
015A                302     rmerror procedure
                    303       entry
015A C818           304 	ldb rl0, #CAN	!remote abbrechen!
015C 7F06           305 	sc #TTWR
015E 7F04           306 	sc #TTIN
0160 E802           307 	jr rmerror1
0162                308     end rmerror
                    309  
0162                310     rmwerror procedure
                    311       entry
0162 7607  004C'    312 	lda r7, MSG_WERR
0166                313     end rmwerror
                    314  
0166                315     rmerror1 procedure
                    316       entry
0166 5F00  0000*    317 	call _printf
016A 2102  FFFF     318 	ld r2, #-1
016E E801           319 	jr rmclose2
0170                320     end rmerror1
                    321  
0170                322     rmclose1 procedure
                    323       entry
0170 7F04           324 	sc #TTIN
0172                325     end rmclose1
                    326  
0172                327     rmclose2 procedure
                    328       entry
0172 4D05  0002'    329 	ld rmflag2, #-1	!remote close!
0176 FFFF  
0178                330     end rmclose2
                    331  
0178                332     rmclose3 procedure
                    333       entry
0178 7D85           334 	ldctl r8, PSAP
017A 0308  0010     335 	sub r8, #(%400-FLAG0)
017E 2280           336 	resb @r8, #0	!FLAG0 im Monitor RAM ruecksetzen!
0180                337     end rmclose3
                    338  
0180                339     rmclose4 procedure
                    340       entry
0180 95F8           341 	popl rr8, @r15
0182 9E08           342 	ret
0184                343     end rmclose4
                    344  
                    345 end rm_s

   0 errors
Assembly complete
