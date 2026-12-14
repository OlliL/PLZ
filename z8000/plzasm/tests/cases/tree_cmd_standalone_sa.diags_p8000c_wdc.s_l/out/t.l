

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !*******************************************************************
                      2 ********************************************************************
                      3 
                      4 P8000-Firmware                (c) ZFT/KEAW Abt. Basissoftware - 1988
                      5 U8000-Stand alone software    Modul:  hd
                      6 
                      7 Bearbeiter:	F.Spielmann
                      8 Datum:		1988
                      9 Version:	3.0
                     10 
                     11 ********************************************************************
                     12 *******************************************************************!
                     13 
                     14 hd module
                     15 
                     16 $nonsegmented
                     17 
                     18 constant
                     19 
                     20 !Port-Adressen!
                     21 	PIOAD := %FFA1
                     22 	PIOBD := %FFA3
                     23 	PIOAC := %FFA5
                     24 	PIOBC := %FFA7
                     25 
                     26 !PIO-Programmierung!
                     27 	OUTPUT  := %0F
                     28 	INPUT   := %4F
                     29 	BITMODE := %CF
                     30 	INTVEC  := %18
                     31 
                     32 ! Anschlussbelegung des Controlers am PIO des 16-Bit-Teils
                     33  	Port A   : 8 Bit bidirektionale Daten (D0 bis D7)
                     34  	Port B   : Steuerport
                     35  	  Bit0   : /ST0     (Statusbit 0)
                     36  	  Bit1   : /ST1     (Statusbit 1)
                     37  	  Bit2   : /ST2     (Statusbit 2)
                     38  	  Bit3   : frei                        Ausgang
                     39  	  Bit4   : frei                        Ausgang
                     40  	  Bit5   : RESET    (WDC-Reset)        Ausgang
                     41  	  Bit6   : TE       (Richtung)         Ausgang
                     42  	  Bit7   : TR       (Anforderung)      Eingang
                     43 !
                     44 ! Steuerport WDC !
                     45 	RDATA := %4000
                     46 	WDATA := %00
                     47  
                     48 ! Uebergabe der Parameter an den Host-Treiber
                     49 	rh7 : Kommandocode
                     50 	rl7 : Laufwerksnummer
                     51 	r6  : Zylindernummer
                     52 	rh5 : Kopfnummer
                     53 	rl5 : Sektornummer
                     54 	r4  : Datenlaenge
                     55 	r3  : Host-Datenadresse
                     56   Uebergabe der Parameter byteweise (9 Byte) an den WDC-Controler:
                     57 	-- Kommandocode
                     58 	-- Laufwerksnummer
                     59 	-- Zyl (low/rl6)
                     60 	-- Zyl (high/rh6)
                     61 	-- Kopf
                     62 	-- Sektor
                     63 	-- Datenlaenge (rl4)
                     64 	-- Datenlaenge (rh4)
                     65 	-- Pruefsumme (wird nicht ausgewertet)
                     66 !
                     67 
                     68 	global
0000                 69 wdc procedure
                     70  entry
                     71 
                     72 ! Initialisierung des PIO !
                     73 ! und RESET an den WDC    !
0000 DF19            74 	calr	disk_in
                     75 
                     76 ! PIO-Programmierung Host-->WDC !
0002 2100  000F      77 	ld	r0,#WDATA+OUTPUT
0006 3A06  FFA3      78 	outb	PIOBD,rh0
000A 3A86  FFA5      79 	outb	PIOAC,rl0
                     80 
                     81 ! Loeschen Fehlerregister !
000E BD20            82 	ldk	r2,#0
                     83 ! Warten auf WDC-Bereitschaft !
                     84 w_st1:
0010 3A84  FFA3      85 	inb	rl0,PIOBD
0014 0608  0707      86 	andb	rl0,#%7
0018 0A08  0000      87 	cpb	rl0,#0
001C 5E06  0170'     88 	jp	z,stat7
0020 0A08  0101      89 	cpb	rl0,#%1		!Status 6: PROM-Fehler!
0024 5E06  01CA'     90 	jp	z,err_20
0028 0A08  0606      91 	cpb	rl0,#6
002C EEF1            92 	jr	nz,w_st1
                     93 ! Ausgabe der neun Kommandobytes an den WDC !
002E 3A76  FFA1      94 	outb	PIOAD,rh7	!Kommandocode!
0032 3AF6  FFA1      95 	outb	PIOAD,rl7	!Laufwerk!
0036 3AE6  FFA1      96 	outb	PIOAD,rl6	!Zylinder low!
003A 3A66  FFA1      97 	outb	PIOAD,rh6	!Zylinder high!
003E 3A56  FFA1      98 	outb	PIOAD,rh5	!Head!
0042 3AD6  FFA1      99 	outb	PIOAD,rl5	!Sektor-Nr.		!
0046 3AC6  FFA1     100 	outb	PIOAD,rl4	!Sektorlaenge low	!
004A 3A46  FFA1     101 	outb	PIOAD,rh4	!Sektorlaenge high	!
004E 3A36  FFA1     102 	outb	PIOAD,rh3
                    103 ! Warten auf Status=0 !
0052 3A84  FFA3     104 w_st2:	inb	rl0,PIOBD
0056 0608  0707     105 	andb	rl0,#%7
005A 0A08  0707     106 	cpb	rl0,#%7
005E EEF9           107 	jr	nz,w_st2
                    108 ! Warten auf Ergebnis-Status !
0060 3A84  FFA3     109 w_st3:	inb	rl0,PIOBD
0064 0608  0707     110 	andb	rl0,#%7
0068 0A08  0707     111 	cpb	rl0,#%7
006C E6F9           112 	jr	z,w_st3
006E 3A84  FFA3     113 	inb	rl0,PIOBD
0072 0608  0707     114 	andb	rl0,#%7
0076 0A08  0000     115 	cpb	rl0,#0
007A 5E06  0170'    116 	jp	z,stat7
007E 0A08  0606     117 	cpb	rl0,#6
0082 5E06  009A'    118 	jp	z,stat1
0086 0A08  0505     119 	cpb	rl0,#5
008A 5E06  00BC'    120 	jp	z,stat2
008E 0A08  0404     121 	cpb	rl0,#4
0092 5E06  0112'    122 	jp	z,stat3
0096 5E08  01B2'    123 	jp	err_0
                    124 !*******************************************!
                    125 !       Auswertung Status=1                 !
                    126 !*******************************************!
                    127 stat1:
009A 0A07  4141     128 	cpb	rh7,#%41
009E 5E06  01B0'    129 	jp	z,h_ret
00A2 0A07  C2C2     130 	cpb	rh7,#%c2
00A6 5E06  01B0'    131 	jp	z,h_ret
00AA 0A07  4848     132 	cpb	rh7,#%48
00AE 5E06  01B0'    133 	jp	z,h_ret
00B2 A672           134 	bitb	rh7,#2
00B4 5E06  01B6'    135 	jp	z,err_1
00B8 5E08  01B0'    136 	jp	h_ret
                    137 
                    138 !*******************************************!
                    139 !       Auswertung Status=2                 !
                    140 !*******************************************!
                    141 stat2:
00BC 0A07  1818     142 	cpb	rh7,#%18
00C0 5E06  00D2'    143 	jp	z,wdc_wt
00C4 0A07  6868     144 	cpb	rh7,#%68	!Schreiben BTT aus Host!
00C8 5E06  00D2'    145 	jp	z,wdc_wt
00CC A671           146 	bitb	rh7,#1		!Schreibkommandos!
00CE 5E06  01BA'    147 	jp	z,err_2
                    148 wdc_wt:	
00D2 2101  FFA1     149 	ld	r1,#PIOAD
00D6 3A32  0410     150 	otirb	@r1,@r3,r4
                    151 ! Warten auf Status=0 !
                    152 w_st4:
00DA 3A84  FFA3     153 	inb	rl0,PIOBD
00DE 0608  0707     154 	andb	rl0,#7
00E2 0A08  0707     155 	cpb	rl0,#7
00E6 EEF9           156 	jr	nz,w_st4
                    157 ! Warten auf Ergebnis-Status !
                    158 w_st5:
00E8 3A84  FFA3     159 	inb	rl0,PIOBD
00EC 0608  0707     160 	andb	rl0,#7
00F0 0A08  0707     161 	cpb	rl0,#7
00F4 E6F9           162 	jr	z,w_st5
00F6 3A84  FFA3     163 	inb	rl0,PIOBD
00FA 0608  0707     164 	andb	rl0,#%7
00FE 0A08  0000     165 	cpb	rl0,#0
0102 5E06  0170'    166 	jp	z,stat7
0106 0A08  0606     167 	cpb	rl0,#6
010A 5E06  01B0'    168 	jp	z,h_ret
010E 5E08  01C6'    169 	jp	err_5
                    170 
                    171 !*******************************************!
                    172 !       Auswertung Status=3                 !
                    173 !*******************************************!
                    174 stat3:
0112 0A07  0000     175 	cpb	rh7,#%0		!Ready-Test!
0116 5E06  0148'    176 	jp	z,wdc_rd
011A 0A07  0808     177 	cpb	rh7,#%08	!Lesen WDC-RAM!
011E 5E06  0148'    178 	jp	z,wdc_rd
0122 0A07  2828     179 	cpb	rh7,#%28	!Lesen WDC-Parameterblock!
0126 5E06  0148'    180 	jp	z,wdc_rd
012A 0A07  3838     181 	cpb	rh7,#%38	!Lesen WDC-Fehlerstatistik!
012E 5E06  0148'    182 	jp	z,wdc_rd
0132 0A07  5858     183 	cpb	rh7,#%58
0136 5E06  0148'    184 	jp	z,wdc_rd
013A 0A07  2424     185 	cpb	rh7,#%24	!Formatieren mit Defektspurtabelle!
013E 5E06  0148'    186 	jp	z,wdc_rd
0142 A670           187 	bitb	rh7,#0		!HD-Lesekommandos!
0144 5E06  01BE'    188 	jp	z,err_3
                    189 ! PIO-Umprogrammierung !
                    190 wdc_rd:
0148 2100  404F     191 	ld	r0,#RDATA+INPUT
014C 3A86  FFA5     192 	outb	PIOAC,rl0
0150 3A06  FFA3     193 	outb	PIOBD,rh0
0154 3A84  FFA1     194 	inb	rl0,PIOAD	!Scheineingabe!
                    195 ! Uebernahme der Bytes !
0158 2101  FFA1     196 	ld	r1,#PIOAD
015C 3A10  0430     197 	inirb	@r3,@r1,r4
0160 0A07  2424     198 	cpb	rh7,#%24	!Formatieren mit Defektspur?!
0164 5E0E  0184'    199 	jp	nz,w_stat
0168 2102  0021     200 	ld	r2,#%21
016C 5E08  0184'    201 	jp	w_stat
                    202 
                    203 !*******************************************!
                    204 !       Auswertung Status=7                 !
                    205 !*******************************************!
                    206 stat7:
                    207 ! PIO-Umprogrammierung !
0170 2100  404F     208 	ld	r0,#RDATA+INPUT
0174 3A86  FFA5     209 	outb	PIOAC,rl0
0178 3A06  FFA3     210 	outb	PIOBD,rh0
017C 3A84  FFA1     211 	inb	rl0,PIOAD	!Scheineingabe!
                    212 ! Uebernahme des Fehlerbytes! 
0180 3AA4  FFA1     213 	inb	rl2,PIOAD
                    214  
                    215 w_stat:
                    216 ! Warten auf Ergebnis-Status !
0184 3A84  FFA3     217 	inb	rl0,PIOBD
0188 0608  0707     218 	andb	rl0,#7
018C 0A08  0707     219 	cpb	rl0,#7
0190 EEF9           220 	jr	nz,w_stat
                    221 w_stat1:
0192 3A84  FFA3     222 	inb	rl0,PIOBD
0196 0608  0707     223 	andb	rl0,#%7
019A 0A08  0707     224 	cpb	rl0,#%7
019E E6F9           225 	jr	z,w_stat1
01A0 3A84  FFA3     226 	inb	rl0,PIOBD
01A4 0608  0707     227 	andb	rl0,#%7
01A8 0A08  0606     228 	cpb	rl0,#6
01AC 5E0E  01C2'    229 	jp	nz,err_4
                    230 h_ret:
01B0 9E08           231 	ret
                    232 
                    233 ! Fehlerbehandlung !
                    234 err_0:
01B2 CAC0           235 	ldb	rl2,#%c0
01B4 E80B           236 	jr	err_rt
                    237 err_1:
01B6 CAC1           238 	ldb	rl2,#%c1
01B8 E809           239 	jr	err_rt
                    240 err_2:
01BA CAC2           241 	ldb	rl2,#%c2
01BC E807           242 	jr	err_rt
                    243 err_3:
01BE CAC3           244 	ldb	rl2,#%c3
01C0 E805           245 	jr	err_rt
                    246 err_4:
01C2 CAC4           247 	ldb	rl2,#%c4
01C4 E803           248 	jr	err_rt
                    249 err_5:
01C6 CAC5           250 	ldb	rl2,#%c5
01C8 E801           251 	jr	err_rt
01CA CA20           252 err_20:	ldb	rl2,#%20
                    253 err_rt:
01CC 5E08  01B0'    254 	jp	h_ret
01D0                255 end wdc
                    256 
                    257 	internal
                    258 ! Initialisierung des PIO und des WDC !
0000 A7  18  A3     259  init array [* byte] := [
0003 00  A7  CF  
0006 A7  87  
                    260 	PIOBC, INTVEC,
                    261 	PIOBD, WDATA,
                    262 	PIOBC, BITMODE,
                    263 	PIOBC, %87,
                    264 		]
                    265 
01D0                266 disk_in procedure
                    267  entry
01D0 2102  FFA3     268 	ld	r2,#PIOBD
01D4 3C29           269 	inb	rl1,@r2
01D6 A695           270 	bitb	rl1,#5		!Reset weggenommen ?!
01D8 9E06           271 	ret	z
01DA 7601  0000'    272 	lda	r1,init
01DE BD04           273 	ldk	r0,#4		!Anzahl der Ausgaben!
01E0 201A           274 iloop:	ldb	rl2,@r1		!Portadresse!
01E2 A910           275 	inc	r1,#1
01E4 3A12  0028     276 	outib	@r2,@r1,r0
01E8 ECFB           277 	jr	nov,iloop
01EA 9E08           278 	ret
01EC                279 end disk_in
                    280 end hd
                    281 

   0 errors
Assembly complete
