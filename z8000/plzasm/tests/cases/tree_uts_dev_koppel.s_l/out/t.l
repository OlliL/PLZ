

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4        W E G A - Quelle      (C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 
                      6        KERN 3.2  Modul:	koppel.s
                      7 
                      8        Bearbeiter:	U. Wiesner
                      9        Datum:		02/13/87 10:16:01
                     10        Version:		1.1
                     11 
                     12 *******************************************************************************
                     13 ******************************************************************************!
                     14 
                     15 koppel module
                     16 	
                     17 $segmented
                     18 
                     19 !------------------------------------------ Kommentar  -----------------------!
                     20 
                     21 ! 
                     22   Dieser Modul enthaelt Routinen zur Bedienung der Koppelschnittstelle
                     23   zum 8-Bit-Mikrorechnerteil
                     24   (Bedienung der 4 Terminals des 8-Bit-Teils;
                     25    Dateitransfer von/zu UDOS;
                     26    Blocktransfer zur Floppy des 8-Bit-Teils)
                     27 !
                     28 
                     29 !------------------------------------------ Vereinbarungen  ------------------!
                     30 
                     31 
                     32 !* Hardwareadressen *!
                     33 
                     34 constant
                     35 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                     36 			 Kanal A: Datenausgabe
                     37 			 Kanal B: Statusausgabe/Steuerport!
                     38 PIO0D_A	:= PIO0 + 0
                     39 PIO0D_B	:= PIO0 + 2
                     40 PIO0C_A	:= PIO0 + 4
                     41 PIO0C_B	:= PIO0 + 6
                     42 
                     43 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                     44                          Kanal A: Dateneingabe
                     45 			 Kanal B: Statuseingabe/Steuerport!
                     46 PIO1D_A	:= PIO1 + 0
                     47 PIO1D_B	:= PIO1 + 2
                     48 PIO1C_A	:= PIO1 + 4
                     49 PIO1C_B	:= PIO1 + 6
                     50 
                     51 RETI_P	:= %FFE1
                     52 
                     53 !* Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                     54    fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                     55    (INT8-Bit jeweils = 1) *!
                     56 
                     57 constant
                     58 
                     59 ST_INT		:= 1	!Interrupt INT8 ausloesen!
                     60 STAT8_ENDE	:= %00	!Ende eines Read-/Write-Requests (INT8-Bit = 0)!
                     61 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                     62 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                     63 STAT8_RETI	:= %1C	!Reti-Request!
                     64 
                     65 STAT8_REMOTE	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers!
                     66 
                     67 !* Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                     68    fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                     69    (INT16-Bit jeweils = 0) *!
                     70 
                     71 constant
                     72 STAT16_ENDE	:= %00	!keine weiteren Zeichen vom SIO!
                     73 STAT16_TRANS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers!
                     74 
                     75 !Status %0x	REC INT (SIO-Empfaengerinterrupt)!
                     76 !Status %2x	TRANS INT (SIO-Interrupt Sendepuffer leer)!
                     77 !Status %4x	EXT STAT INT (SIO-Externer-Statusinterrupt)!
                     78 !Status %6x	SPEC REC INT (SIO-Interrupt Empfangssonderfall)!
                     79 
                     80 !Status %x2	SIO 0 Kanal A!
                     81 !Status %x4	SIO 0 Kanal B!
                     82 !Status %x6	SIO 0 Kanal A!
                     83 !Status %x8	SIO 0 Kanal B!
                     84 
                     85 UD :=  %10
                     86 WRITE := 2
                     87 ACK := 6
                     88 
                     89 constant
                     90 sp := r15
                     91 
                     92 internal
                     93 
0000 0000  0000*     94 atab array [* long] := [_rint, _xint, _eint, _sint]
0004 0000  0000* 
0008 0000  0000* 
000C 0000  0000* 
0010                 95 kopf array [3 word]	!f. Blocktreiber!
                     96 
                     97 
                     98 global
                     99 
                    100 !------------------------------------------------------------------------------
                    101 	kint ()
                    102 VI-Routine bei Interrupt der Koppelschnittstelle
                    103 ------------------------------------------------------------------------------!
                    104 
0000                105 _kint procedure
                    106     entry
0000 4D05  0000     107 	ld	_last_int_serv, #13	!KP-INT!
0004 0000* 000D  
                    108 $1:
0008 3A24  FF9B     109 	inb	rh2, PIO1D_B	!Statuseingabe!
000C 0602  7F7F     110 	andb	rh2, #%7f	!Status ungleich 0 ?!
0010 E6FB           111 	jr	z, $1
                    112 
                    113 !Status/Datenbyte von Koppelschnittstelle einlesen!
                    114 $2:
0012 3A24  FF9B     115 	inb	rh2, PIO1D_B	!Statuseingabe, da Einschwingen!
0016 8366           116 	sub	r6, r6
0018 3AE4  FF99     117 	inb	rl6, PIO1D_A	!Dateneingabe!
                    118 
                    119 !U880-RETI (ED4D) an PIO ausgeben!
001C 2101  ED4D     120 	ld	r1, #%ED4d
0020 3A16  FFE1     121 	outb	RETI_P, rh1
0024 3A96  FFE1     122 	outb	RETI_P, rl1
                    123 
                    124 !Test Remote-Interrupt!
0028 0602  7E7E     125 	andb	rh2, #%7E		!Statusbits sind Bit 1-6!
002C 0A02  1010     126 	cpb	rh2, #STAT8_REMOTE
0030 EE0B           127 	jr	nz, $3
0032 A167           128 	ld	r7, r6
0034 4D01  0000     129 	cp	_ksflag, #UD
0038 0000* 0010  
003C 5E06  0000     130 	jpr	z, _udint		!Int. fuer /dev/ud!
0040 0000* 
0042 5E08  0000     131 	jpr	_fdint			!Int. fuer /dev/fd!
0046 0000* 
                    132 
                    133 $3:
                    134 !Interrupts eines SIO-Kanals (SIO0_A, SIO0_B, SIO1_A, SIO1_B)!
                    135 !Bestimmung der dev-Nr.!
0048 BD70           136 	ldk	r7, #0
004A A02F           137 	ldb	rl7, rh2
004C B2F4           138 	rrb	rl7, #1
004E AB70           139 	dec	r7, #1
0050 060F  0303     140 	andb	rl7, #3		!r7 = dev !
                    141 
                    142 !Programmverzweigung entsprechend dem eingelesenen Status!
                    143 	
0054 BD40           144 	ldk	r4, #0
0056 A02C           145 	ldb	rl4, rh2
0058 B2C1  FFFD     146 	srlb	rl4, #3
005C 0704  000C     147 	and	r4, #%0c
0060 5444  8100'    148 	ldl	rr4, atab(r4)
0064 0000' 
0066 1E48           149 	jp	@rr4
0068                150 end _kint
                    151 
                    152 !---------------------------------------------------------------------------
                    153 	_siooutb ((unsigned)addr, (char)val)
                    154 Out-Befehl an SIO (sowohl auf 16-Bit-Teil als auch auf 8-Bit-Teil)
                    155 Input:	r7 - Portadresse
                    156 	rl6 - auszugebendes Byte
                    157 ----------------------------------------------------------------------------!
0068                158 _siooutb procedure
                    159 entry
0068 0B07  FF00     160 	cp	r7, #%ff00
006C E702           161 	jr	c, _koutb
006E 3E7E           162 	outb	@r7, rl6
0070 9E08           163 	ret
0072                164 end _siooutb
                    165 
                    166 !------------------------------------------------------------------------------
                    167 	koutb ((char)ioaddr, (char)val)
                    168 OUT-Befehl an Peripherieschaltkreis auf 8-Bit-Teil (ueber Koppelschnittstelle)
                    169 Input:	rl7 - Portadresse
                    170 	rl6 - auszugebendes Datenbyte
                    171 ------------------------------------------------------------------------------!
                    172 
0072                173 _koutb procedure
                    174     entry
0072 7D22           175 	ldctl	r2, fcw
0074 7C00           176 	di	vi,nvi
0076 3A14  FF93     177 ko1:	inb	rh1, PIO0D_B
007A A616           178 	bitb	rh1, #6		!ENABLE OUTPUT?!
007C EEFC           179 	jr	nz, ko1		!ja!
                    180 
007E 2100  0005     181 	ld	r0, #STAT8_WRITE lor ST_INT	!rh0: Ende-Status 0!
                    182 	
0082 3AF6  FF91     183 	outb	PIO0D_A, rl7	!Portadresse an 8-Bit-Teil senden!
0086 3A06  FF93     184 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
008A 3A86  FF93     185 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Write Request" senden!
008E 3A14  FF93     186 ko2:	inb	rh1, PIO0D_B
0092 A616           187 	bitb	rh1, #6		!ENABLE OUTPUT?!
0094 EEFC           188 	jr	nz, ko2		!ja!
                    189 
0096 3A06  FF93     190 	outb	PIO0D_B, rh0	!Status "Ende des Write-Requests" senden!
009A 3AE6  FF91     191 	outb	PIO0D_A, rl6	!Datenbyte senden!
                    192 
009E 7D2A           193 	ldctl	fcw, r2
00A0 9E08           194 	ret
00A2                195 end _koutb
                    196 
                    197 !---------------------------------------------------------------------------
                    198 	_siootirb ((unsigned)addr, (char)val)
                    199 Otirb-Befehl an SIO (sowohl auf 16-Bit-Teil als auch auf 8-Bit-Teil)
                    200 Input:	rl7 - Portadresse
                    201 	rr4 - Speicheranfangsadresse fuer auszugebende Datenbytes
                    202 	r3  - Anzahl der auszugebenden Datenbytes
                    203 ----------------------------------------------------------------------------!
00A2                204 _siootirb procedure
                    205 entry
00A2 0B07  FF00     206 	cp	r7, #%ff00
00A6 E706           207 	jr	c, _kotirb
00A8 7D22           208 	ldctl	r2, FCW
00AA 7C00           209 	di	vi, nvi
00AC 3A42  0370     210 	otirb	@r7, @rr4, r3
00B0 7D2A           211 	ldctl	FCW, r2
00B2 9E08           212 	ret
00B4                213 end _siootirb
                    214 
                    215 !------------------------------------------------------------------------------
                    216 	kotirb ((char)ioaddr, (long)memaddr, size)
                    217 OTIR-Befehl an Peripherieschaltkreis auf 8-Bit-Teil (ueber Koppelschnittstelle)
                    218 Input:	rl7 - Portadresse
                    219 	rr4 - Speicheranfangsadresse fuer auszugebende Datenbytes
                    220 	r3  - Anzahl der auszugebenden Datenbytes
                    221 ------------------------------------------------------------------------------!
                    222 
00B4                223 _kotirb procedure
                    224     entry
00B4 7D22           225 	ldctl	r2, fcw		!altes FCW in r2!
00B6 7C00           226 	di	vi,nvi
00B8 3A14  FF93     227 koir1:	inb	rh1, PIO0D_B
00BC A616           228 	bitb	rh1, #6		!ENABLE OUTPUT?!
00BE EEFC           229 	jr	nz, koir1	!ja!
                    230 
00C0 2100  0005     231 	ld	r0, #STAT8_WRITE lor ST_INT
00C4 3AF6  FF91     232 	outb	PIO0D_A, rl7	!Portadresse an 8-Bit-Teil senden!
00C8 3A06  FF93     233 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
00CC 3A86  FF93     234 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Write Request" senden!
                    235 
00D0 2107  FF91     236 	ld	r7, #PIO0D_A
                    237 koirloop:
00D4 3A14  FF93     238 	inb	rh1, PIO0D_B
00D8 A616           239 	bitb	rh1, #6		!ENABLE OUTPUT?!
00DA EEFC           240 	jr	nz, koirloop	!ja!
                    241 
00DC 0B03  0001     242 	cp	r3, #1
00E0 EE03           243 	jr	nz, koir2	!zur noch 1 Datenbyte auszugeben!
00E2 A008           244 	ldb	rl0, rh0	!Status "Ende des Write-Requests"!
00E4 3A86  FF93     245 	outb	PIO0D_B, rl0	!Status senden!
                    246 koir2:
00E8 3A42  0378     247 	outib 	@r7, @rr4, r3	!Datenbyte senden!
00EC ECF3           248 	jr	nov, koirloop	!naechstes Datenbyte!
                    249 
00EE 7D2A           250 	ldctl	fcw, r2
00F0 9E08           251 	ret
                    252 
00F2                253 end _kotirb
                    254 
                    255 !------------------------------------------------------------------------------
                    256 int	_sioinb ((unsigned)ioaddr)
                    257 IN-Befehl an SIO auf 16-Bit-Teil oder 8-Bit-Teil (ueber Koppelschnittstelle)
                    258 Input:	r7 - Portadresse
                    259 Output:	rl2 - eingelesener Datenwert
                    260 ------------------------------------------------------------------------------!
00F2                261 _sioinb procedure
                    262 entry
00F2 0B07  FF00     263 	cp	r7, #%ff00
00F6 E703           264 	jr	c, _kinb
00F8 8322           265 	sub	r2, r2
00FA 3C7A           266 	inb	rl2, @r7
00FC 9E08           267 	ret
00FE                268 end _sioinb
                    269 
                    270 !------------------------------------------------------------------------------
                    271 int	kinb ((char)ioaddr)
                    272 IN-Befehl an Peripherieschaltkreis auf 8-Bit-Teil (ueber Koppelschnittstelle)
                    273 Input:	rl7 - Portadresse
                    274 Output:	rl2 - eingelesener Datenwert
                    275 ------------------------------------------------------------------------------!
                    276 
00FE                277 _kinb procedure
                    278     entry
00FE 7D32           279 	ldctl	r3, fcw
0100 7C00           280 	di	vi,nvi
0102 3A14  FF93     281 ki1:	inb	rh1, PIO0D_B
0106 A616           282 	bitb	rh1, #6		!ENABLE OUTPUT?!
0108 EEFC           283 	jr	nz, ki1		!ja!
                    284 
010A 2100  0003     285 	ld	r0, #STAT8_READ lor ST_INT
010E 3AF6  FF91     286 	outb	PIO0D_A, rl7	!Portadresse senden!
0112 3A06  FF93     287 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
0116 3A86  FF93     288 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Read Request" senden!
                    289 ki2:
011A 3A14  FF93     290 	inb	rh1, PIO0D_B
011E A616           291 	bitb	rh1, #6		!ENABLE OUTPUT?!
0120 EEFC           292 	jr	nz, ki2		!ja!
0122 A615           293 	bitb	rh1, #5		!DATEN DA?!
0124 EEFA           294 	jr	nz, ki2		!ja!
                    295 
0126 3A24  FF9B     296 	inb	rh2, PIO1D_B	!Status 0 ?!
012A 0602  7E7E     297 	andb	rh2, #%7e
012E EEF5           298 	jr	nz, ki2
0130 3AA4  FF99     299 	inb	rl2, PIO1D_A	!eingel. Datenbyte von Peripherieschaltkreis!
0134 7D3A           300 	ldctl	fcw, r3
0136 9E08           301 	ret
0138                302 end _kinb
                    303 
                    304 !------------------------------------------------------------------------------
                    305 	koutinb ((char)ioaddr, (char)val)
                    306 OUT-Befehl an Peripherieschaltkreis auf 8-Bit-Teil (ueber Koppelschnittstelle)
                    307 mit anschliessender Eingabe vom gleichen Port
                    308 Input:	rl7 - Portadresse
                    309 	rl6 - auszugebendes Datenbyte
                    310 Output:	rl2 = eingegebenes Datenbyte
                    311 	rh2 = 0, falls kein Fehler
                    312 ------------------------------------------------------------------------------!
0138                313 _koutinb procedure
                    314     entry
0138 7D32           315 	ldctl	r3, fcw
013A 7C00           316 	di	vi,nvi
013C 3A14  FF93     317 koi1:	inb	rh1, PIO0D_B
0140 A616           318 	bitb	rh1, #6		!ENABLE OUTPUT?!
0142 EEFC           319 	jr	nz, koi1		!ja!
                    320 
0144 2100  0005     321 	ld	r0, #STAT8_WRITE lor ST_INT	!rh0: Ende-Status 0!
0148 3AF6  FF91     322 	outb	PIO0D_A, rl7	!Portadresse an 8-Bit-Teil senden!
014C 3A06  FF93     323 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
0150 3A86  FF93     324 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Write Request" senden!
0154 3A14  FF93     325 koi2:	inb	rh1, PIO0D_B
0158 A616           326 	bitb	rh1, #6		!ENABLE OUTPUT?!
015A EEFC           327 	jr	nz, koi2	!ja!
                    328 
015C C802           329 	ldb	rl0, #STAT8_READ
015E 3A86  FF93     330 	outb	PIO0D_B, rl0	!Status READ anlegen!
0162 3AE6  FF91     331 	outb	PIO0D_A, rl6	!Datenbyte ausgeben!
                    332 
0166 3A14  FF93     333 koi3:	inb	rh1, PIO0D_B
016A A616           334 	bitb	rh1, #6		!ENABLE OUTPUT?!
016C EEFC           335 	jr	nz, koi3	!ja!
                    336 
016E 3AF6  FF91     337 	outb	PIO0D_A, rl7	!Portadresse ausgeben!
0172 E8D3           338 	jpr	ki2		!weiter in _kinb!
0174                339 end _koutinb
                    340 
                    341 !------------------------------------------------------------------------------
                    342 	routb ((char)val)
                    343 REMOTE: Ausgabe eines Datenbytes an 8-Bit-Teil (ueber Koppelschnittstelle)
                    344 Input:	rl7 - auszugebendes Datenbyte
                    345 ------------------------------------------------------------------------------!
                    346 
0174                347 _routb procedure
                    348     entry
0174 7D22           349 	ldctl	r2, fcw
0176 7C00           350 	di	vi,nvi	
0178 3A14  FF93     351 ro1:	inb	rh1, PIO0D_B
017C A616           352 	bitb	rh1, #6		!ENABLE OUTPUT?!
017E EEFC           353 	jr	nz, ro1		!ja!
                    354 
0180 2100  0011     355 	ld	r0, #STAT8_REMOTE lor ST_INT	!rh0: Ende-Status 0!
0184 3AF6  FF91     356 	outb	PIO0D_A, rl7	!Datenbyte an 8-Bit-Teil senden!
0188 3A06  FF93     357 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
018C 3A86  FF93     358 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Write Request" senden!
0190 7D2A           359 	ldctl	fcw, r2
0192 9E08           360 	ret
0194                361 end _routb
                    362 
                    363 !------------------------------------------------------------------------------
                    364 	_fd_disk:
                    365 Treiber zur Arbeit mit einer blockorientierten Diskette auf 8-Bit-Teil -
                    366 Lesen/Schreiben eines Blockes
                    367 
                    368 Input:	r7  - Requestcode (1=Read / 2=Write)
                    369 	r6  - Bit 0-3: Drivenummer (0-3)
                    370 	      Bit 4-7: Floppytyp (0-F)
                    371 	rr4 - Blocknummer (r4=0)
                    372 
                    373 	_fd_addr - Pufferadresse
                    374 	_fd_len  - Laenge in Byte
                    375 
                    376 ------------------------------------------------------------------------------!
                    377 
0194                378 _fd_disk procedure
                    379       entry
0194 A162           380 	ld	r2, r6
0196 0A0F  0202     381 	cpb	rl7, #WRITE	!Startmeldung an 8-Bit-Teil senden!
019A 7606  8100'    382 	lda	rr6, kopf
019E 0010' 
01A0 C257           383 	ldb	rh2, #'W'
01A2 E601           384 	jr	z, $1
01A4 C252           385 	ldb	rh2, #'R'
                    386 $1:
                    387 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
01A6 2F62           388 	ld	@rr6, r2
                    389 	!Ausgabe Blocknummer an 8-Bit-Teil!
01A8 6F05  8100'    390 	ld	kopf+2, r5
01AC 0012' 
                    391 	!Ausgabe der Datenlaenge in Byte!
01AE 6100  0000     392 	ld	r0, _fd_len
01B2 0000* 
01B4 6F00  8100'    393 	ld	kopf+4, r0
01B8 0014' 
                    394 
01BA 2105  0006     395 	ld	r5, #sizeof kopf
01BE 2100  0011     396 	ld	r0, #STAT8_REMOTE lor ST_INT
01C2 2101  FF91     397 	ld	r1, #PIO0D_A	!Portadresse!
01C6 3A34  FF93     398 roir1:	inb	rh3, PIO0D_B
01CA A636           399 	bitb	rh3, #6		!ENABLE OUTPUT?!
01CC EEFC           400 	jr	nz, roir1	!ja!
                    401 
01CE 3A62  0518     402 	outib 	@r1, @rr6, r5	!1. Datenbyte senden!
01D2 3A06  FF93     403 	outb	PIO0D_B, rh0	!INT8-Bit auf 0 setzen!
01D6 3A86  FF93     404 	outb	PIO0D_B, rl0	!INT8-Bit und Status "Write Request" senden!
                    405 roirloop:
01DA 3A34  FF93     406 	inb	rh3, PIO0D_B
01DE A636           407 	bitb	rh3, #6		!ENABLE OUTPUT?!
01E0 EEFC           408 	jr	nz, roirloop	!ja!
                    409 
01E2 3A62  0518     410 	outib 	@r1, @rr6, r5	!Datenbyte senden!
01E6 ECF9           411 	jr	nov, roirloop	!naechstes Datenbyte!
                    412 
                    413 !Auswertung des angegebenen Requests!
01E8 0A02  5757     414 	cpb	rh2, #'W'
                    415 	!Bei Lesen: Warten auf Bereitmeldung von 8-Bit-Teil ueber Interrupt
                    416 	 (erfolgt, wenn Block von Diskette gelesen wurde)!
01EC 9E0E           417 	ret	nz
                    418 
                    419 !Schreiben eines Blockes auf eine blockorientierte Diskette!
01EE 8C28           420 	clrb	rh2
01F0 6105  0000     421 	ld	r5, _fd_len
01F4 0000* 
01F6 5406  0000     422 	ldl	rr6, _fd_addr	!Memory Adresse!
01FA 0000* 
01FC E8EE           423 	jr	roirloop
01FE                424 end _fd_disk
                    425 
                    426 !---------------------------------------------------------------------------
                    427  Block einlesen!
                    428 
01FE                429 _fdrint procedure
                    430 entry
                    431 
01FE 6102  0000     432 	ld	r2, _fd_len
0202 0000* 
0204 5406  0000     433 	ldl	rr6, _fd_addr	!Memory Adresse!
0208 0000* 
020A 2104  FF99     434 	ld	r4, #PIO1D_A	!Portadresse Daten!
                    435 rloop:
020E 3A34  FF93     436 	inb	rh3, PIO0D_B
0212 A635           437 	bitb	rh3, #5		!Daten Da?!
0214 EEFC           438 	jr	nz, rloop
0216 3A40  0268     439 	inib	@rr6, @r4, r2	!Daten lesen!
021A ECF9           440 	jr	nov, rloop
021C CB06           441 	ldb	rl3, #ACK
                    442 r1loop:
021E 3A34  FF93     443 	inb	rh3, PIO0D_B
0222 A636           444 	bitb	rh3, #6		!OUTPUT ENABLE!
0224 EEFC           445 	jr	nz, r1loop
0226 3AB6  FF91     446 	outb	PIO0D_A, rl3	!ACK senden!
022A 9E08           447 	ret
022C                448 end _fdrint
                    449 end koppel

   0 errors
Assembly complete
