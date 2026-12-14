

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 disk module
                      2 $nonsegmented
                      3 constant
                      4 !Port-Adressen!
                      5 	PIOAD := %FFA1
                      6 	PIOBD := %FFA3
                      7 	PIOAC := %FFA5
                      8 	PIOBC := %FFA7
                      9 !PIO-Programmierung!
                     10 	OUTPUT  := %0F
                     11 	INPUT   := %4F
                     12 	BITMODE := %CF
                     13 	INTVEC  := %18
                     14 ! Anschlussbelegung des Controlers am PIO des 16-Bit-Teils
                     15  	Port A   : 8 Bit bidirektionale Daten (D0 bis D7)
                     16  	Port B   : Steuerport
                     17  	  Bit0   : /ST0     (Statusbit 0)
                     18  	  Bit1   : /ST1     (Statusbit 1)
                     19  	  Bit2   : /ST2     (Statusbit 2)
                     20  	  Bit3   : frei                        Ausgang
                     21  	  Bit4   : frei                        Ausgang
                     22  	  Bit5   : RESET    (WDC-Reset)        Ausgang
                     23  	  Bit6   : TE       (Richtung)         Ausgang
                     24  	  Bit7   : TR       (Anforderung)      Eingang
                     25 !
                     26 ! Steuerport WDC !
                     27 	RDATA := %4000
                     28 	WDATA := %00
                     29  
                     30 ! Uebergabe der Parameter an den Host-Treiber
                     31 	rh7 : Kommandocode
                     32 	rl7 : Laufwerksnummer
                     33 	r6  : Zylindernummer
                     34 	rh5 : Kopfnummer
                     35 	rl5 : Sektornummer
                     36 	r4  : Datenlaenge (rh4: low, rl4: high)
                     37 	r3  : Host-Datenadresse (rh3: high, rl3: low)
                     38   Uebergabe der Parameter byteweise (9 Byte) an den WDC-Controler:
                     39 	-- Kommandocode
                     40 	-- Laufwerksnummer
                     41 	-- Zyl (low)
                     42 	-- Zyl (high)
                     43 	-- Kopf
                     44 	-- Sektor
                     45 	-- Datenlaenge (low)
                     46 	-- Datenlaenge (high)
                     47 	-- Pruefsumme (wird nicht ausgewertet)
                     48 !
                     49 
                     50 	global
0000                 51 _wdc procedure
                     52  entry
                     53 ! Initialisierung des PIO !
                     54 ! und RESET an den WDC    !
0000 DF12            55 	calr	disk_in
                     56 ! PIO-Programmierung Host-->WDC !
0002 2100  000F      57 	ld	r0,#WDATA+OUTPUT
0006 3A06  FFA3      58 	outb	PIOBD,rh0
000A 3A86  FFA5      59 	outb	PIOAC,rl0
                     60 ! Loeschen Fehlerregister !
000E BD20            61 	ldk	r2,#0
                     62 ! Warten auf WDC-Bereitschaft !
                     63 w_st1:
0010 3A84  FFA3      64 	inb	rl0,PIOBD
0014 0608  0707      65 	andb	rl0,#%7
0018 0A08  0000      66 	cpb	rl0,#0
001C 5E06  017E'     67 	jp	z,stat7
0020 0A08  0101      68 	cpb	rl0,#%1		!Status 6: PROM-Fehler!
0024 5E06  01D8'     69 	jp	z,err_20
0028 0A08  0606      70 	cpb	rl0,#6
002C EEF1            71 	jr	nz,w_st1
                     72 ! Ausgabe der neun Kommandobytes an den WDC !
002E 3A76  FFA1      73 	outb	PIOAD,rh7	!Kommandocode!
0032 3AF6  FFA1      74 	outb	PIOAD,rl7	!Laufwerk!
0036 3A66  FFA1      75 	outb	PIOAD,rh6	!Zylinder low!
003A 3AE6  FFA1      76 	outb	PIOAD,rl6	!Zylinder high!
003E 3A56  FFA1      77 	outb	PIOAD,rh5	!Head!
0042 3AD6  FFA1      78 	outb	PIOAD,rl5	!Sektor!
0046 3A46  FFA1      79 	outb	PIOAD,rh4	!Laenge low!
004A 3AC6  FFA1      80 	outb	PIOAD,rl4	!Laenge high!
004E 3A36  FFA1      81 	outb	PIOAD,rh3	!Leerbyte!
0052 A040            82 	ldb	rh0,rh4
0054 A0C4            83 	ldb	rh4,rl4
0056 A00C            84 	ldb	rl4,rh0
                     85 ! Warten auf Status=0 !
0058 3A84  FFA3      86 w_st2:	inb	rl0,PIOBD
005C 0608  0707      87 	andb	rl0,#%7
0060 0A08  0707      88 	cpb	rl0,#%7
0064 EEF9            89 	jr	nz,w_st2
                     90 ! Warten auf Ergebnis-Status !
0066 3A84  FFA3      91 w_st3:	inb	rl0,PIOBD
006A 0608  0707      92 	andb	rl0,#%7
006E 0A08  0707      93 	cpb	rl0,#%7
0072 E6F9            94 	jr	z,w_st3
0074 3A84  FFA3      95 	inb	rl0,PIOBD
0078 0608  0707      96 	andb	rl0,#%7
007C 0A08  0000      97 	cpb	rl0,#0
0080 5E06  017E'     98 	jp	z,stat7
0084 0A08  0606      99 	cpb	rl0,#6
0088 5E06  00A0'    100 	jp	z,stat1
008C 0A08  0505     101 	cpb	rl0,#5
0090 5E06  00C2'    102 	jp	z,stat2
0094 0A08  0404     103 	cpb	rl0,#4
0098 5E06  0120'    104 	jp	z,stat3
009C 5E08  01C0'    105 	jp	err_0
                    106 !*******************************************!
                    107 !       Auswertung Status=1                 !
                    108 !*******************************************!
                    109 stat1:
00A0 0A07  4141     110 	cpb	rh7,#%41
00A4 5E06  01BE'    111 	jp	z,h_ret
00A8 0A07  C2C2     112 	cpb	rh7,#%c2
00AC 5E06  01BE'    113 	jp	z,h_ret
00B0 0A07  4848     114 	cpb	rh7,#%48
00B4 5E06  01BE'    115 	jp	z,h_ret
00B8 A672           116 	bitb	rh7,#2
00BA 5E06  01C4'    117 	jp	z,err_1
00BE 5E08  01BE'    118 	jp	h_ret
                    119 
                    120 !*******************************************!
                    121 !       Auswertung Status=2                 !
                    122 !*******************************************!
                    123 stat2:
00C2 0A07  1818     124 	cpb	rh7,#%18
00C6 5E06  00E0'    125 	jp	z,wdc_wt
00CA 0A07  7878     126 	cpb	rh7,#%78	!Schreiben PAR aus Host!
00CE 5E06  00E0'    127 	jp	z,wdc_wt
00D2 0A07  6868     128 	cpb	rh7,#%68	!Schreiben BTT aus Host!
00D6 5E06  00E0'    129 	jp	z,wdc_wt
00DA A671           130 	bitb	rh7,#1		!Schreibkommandos!
00DC 5E06  01C8'    131 	jp	z,err_2
                    132 wdc_wt:	
00E0 2101  FFA1     133 	ld	r1,#PIOAD
00E4 3A32  0410     134 	otirb	@r1,@r3,r4
                    135 ! Warten auf Status=0 !
                    136 w_st4:
00E8 3A84  FFA3     137 	inb	rl0,PIOBD
00EC 0608  0707     138 	andb	rl0,#7
00F0 0A08  0707     139 	cpb	rl0,#7
00F4 EEF9           140 	jr	nz,w_st4
                    141 ! Warten auf Ergebnis-Status !
                    142 w_st5:
00F6 3A84  FFA3     143 	inb	rl0,PIOBD
00FA 0608  0707     144 	andb	rl0,#7
00FE 0A08  0707     145 	cpb	rl0,#7
0102 E6F9           146 	jr	z,w_st5
0104 3A84  FFA3     147 	inb	rl0,PIOBD
0108 0608  0707     148 	andb	rl0,#%7
010C 0A08  0000     149 	cpb	rl0,#0
0110 5E06  017E'    150 	jp	z,stat7
0114 0A08  0606     151 	cpb	rl0,#6
0118 5E06  01BE'    152 	jp	z,h_ret
011C 5E08  01D4'    153 	jp	err_5
                    154 
                    155 !*******************************************!
                    156 !       Auswertung Status=3                 !
                    157 !*******************************************!
                    158 stat3:
0120 0A07  0000     159 	cpb	rh7,#%0		!Ready-Test!
0124 5E06  0156'    160 	jp	z,wdc_rd
0128 0A07  0808     161 	cpb	rh7,#%08	!Lesen WDC-RAM!
012C 5E06  0156'    162 	jp	z,wdc_rd
0130 0A07  2828     163 	cpb	rh7,#%28	!Lesen WDC-Parameterblock!
0134 5E06  0156'    164 	jp	z,wdc_rd
0138 0A07  3838     165 	cpb	rh7,#%38	!Lesen WDC-Fehlerstatistik!
013C 5E06  0156'    166 	jp	z,wdc_rd
0140 0A07  5858     167 	cpb	rh7,#%58
0144 5E06  0156'    168 	jp	z,wdc_rd
0148 0A07  2424     169 	cpb	rh7,#%24	!Formatieren mit Defektspurtabelle!
014C 5E06  0156'    170 	jp	z,wdc_rd
0150 A670           171 	bitb	rh7,#0		!HD-Lesekommandos!
0152 5E06  01CC'    172 	jp	z,err_3
                    173 ! PIO-Umprogrammierung !
                    174 wdc_rd:
0156 2100  404F     175 	ld	r0,#RDATA+INPUT
015A 3A86  FFA5     176 	outb	PIOAC,rl0
015E 3A06  FFA3     177 	outb	PIOBD,rh0
0162 3A84  FFA1     178 	inb	rl0,PIOAD	!Scheineingabe!
                    179 ! Uebernahme der Bytes !
0166 2101  FFA1     180 	ld	r1,#PIOAD
016A 3A10  0430     181 	inirb	@r3,@r1,r4
016E 0A07  2424     182 	cpb	rh7,#%24	!Formatieren mit Defektspur?!
0172 5E0E  0192'    183 	jp	nz,w_stat
0176 2102  0021     184 	ld	r2,#%21
017A 5E08  0192'    185 	jp	w_stat
                    186 
                    187 !*******************************************!
                    188 !       Auswertung Status=7                 !
                    189 !*******************************************!
                    190 stat7:
                    191 ! PIO-Umprogrammierung !
017E 2100  404F     192 	ld	r0,#RDATA+INPUT
0182 3A86  FFA5     193 	outb	PIOAC,rl0
0186 3A06  FFA3     194 	outb	PIOBD,rh0
018A 3A84  FFA1     195 	inb	rl0,PIOAD	!Scheineingabe!
                    196 ! Uebernahme des Fehlerbytes! 
018E 3AA4  FFA1     197 	inb	rl2,PIOAD
                    198  
                    199 w_stat:
                    200 ! Warten auf Ergebnis-Status !
0192 3A84  FFA3     201 	inb	rl0,PIOBD
0196 0608  0707     202 	andb	rl0,#7
019A 0A08  0707     203 	cpb	rl0,#7
019E EEF9           204 	jr	nz,w_stat
                    205 w_stat1:
01A0 3A84  FFA3     206 	inb	rl0,PIOBD
01A4 0608  0707     207 	andb	rl0,#%7
01A8 0A08  0707     208 	cpb	rl0,#%7
01AC E6F9           209 	jr	z,w_stat1
01AE 3A84  FFA3     210 	inb	rl0,PIOBD
01B2 0608  0707     211 	andb	rl0,#%7
01B6 0A08  0606     212 	cpb	rl0,#6
01BA 5E0E  01D0'    213 	jp	nz,err_4
                    214 h_ret:
01BE 9E08           215 	ret
                    216 
                    217 ! Fehlerbehandlung !
                    218 err_0:
01C0 CAC0           219 	ldb	rl2,#%c0
01C2 E80B           220 	jr	err_rt
                    221 err_1:
01C4 CAC1           222 	ldb	rl2,#%c1
01C6 E809           223 	jr	err_rt
                    224 err_2:
01C8 CAC2           225 	ldb	rl2,#%c2
01CA E807           226 	jr	err_rt
                    227 err_3:
01CC CAC3           228 	ldb	rl2,#%c3
01CE E805           229 	jr	err_rt
                    230 err_4:
01D0 CAC4           231 	ldb	rl2,#%c4
01D2 E803           232 	jr	err_rt
                    233 err_5:
01D4 CAC5           234 	ldb	rl2,#%c5
01D6 E801           235 	jr	err_rt
01D8 CA20           236 err_20:	ldb	rl2,#%20
                    237 err_rt:
01DA 5E08  01BE'    238 	jp	h_ret
01DE                239 end _wdc
                    240 
                    241 	internal
                    242 ! Initialisierung des PIO und des WDC !
0000 A7  18  A3     243  init array [* byte] := [
0003 00  A7  CF  
0006 A7  87  
                    244 	PIOBC, INTVEC,
                    245 	PIOBD, WDATA,
                    246 	PIOBC, BITMODE,
                    247 	PIOBC, %87,
                    248 		]
                    249 
01DE                250 disk_in procedure
                    251  entry
01DE 2102  FFA3     252 	ld	r2,#PIOBD
01E2 3C29           253 	inb	rl1,@r2
01E4 A695           254 	bitb	rl1,#5		!Reset weggenommen ?!
01E6 9E06           255 	ret	z
01E8 7601  0000'    256 	lda	r1,init
01EC BD04           257 	ldk	r0,#4		!Anzahl der Ausgaben!
01EE 201A           258 iloop:	ldb	rl2,@r1		!Portadresse!
01F0 A910           259 	inc	r1,#1
01F2 3A12  0028     260 	outib	@r2,@r1,r0
01F6 ECFB           261 	jr	nov,iloop
01F8 9E08           262 	ret
01FA                263 end disk_in
                    264 end disk
                    265 

   0 errors
Assembly complete
