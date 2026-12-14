

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5  
                      6 	KERN 3.2	Modul:	disk.s fuer P8000-WDC
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		5.4.88
                     10 	Version:	1.3
                     11  
                     12 *******************************************************************************
                     13 ******************************************************************************!
                     14  
                     15 disk module
                     16 
                     17 $segmented
                     18 
                     19   constant
                     20 
                     21 !Port Adressen!
                     22  
                     23 	PIOAD	:= %FFA1	!Daten lesen / schreiben!
                     24 	PIOBD	:= %FFA3	!Steuerport !
                     25 	PIOAC	:= %FFA5
                     26 	PIOBC	:= %FFA7
                     27 
                     28 	RETI	:= %FFE1
                     29 
                     30 !PIO Programmierung!
                     31  
                     32 	OUTPUT	:= %0F
                     33 	INPUT	:= %4F
                     34 	BITMODE	:= %CF
                     35 	INTVEC	:= %18
                     36 	PIOEI	:= %97FE
                     37 	PIODI	:= %17FF
                     38  
                     39 !Anschlussbelegung des Controlers am U880 PIO
                     40  
                     41 	PORT A: 8 bit bidirektionale Daten (D0 bis D7)
                     42 	PORT B:
                     43 	bit 0:	/ST0 (Interrupt Request), Eingang
                     44 	bit 1:	/ST1 (Anforderung der Daten), Eingang
                     45 	bit 2:	/ST2 (Error), Eingang
                     46 	bit 3:	frei, Ausgang
                     47 	bit 4:	frei, Ausgang
                     48 	bit 5:	RESET (WDC-Reset), Ausgang
                     49 	bit 6:	TE und Richtung Datentreiber 0=write 1=read Ausgang
                     50 	bit 7:	TR (Transfer Request), Eingang
                     51 !
                     52 !WDC Steuerport!
                     53  
                     54 	RDATA	:= %4000	!Daten lesen!
                     55 	WDATA	:= %00		!Daten schreiben!
                     56 	RESET	:= %80		!Reset an Controler ausgeben!
                     57 
                     58 !WDC-Kommandos!
                     59 
                     60 	READ	:= %21		!Read ab Blocknummer!
                     61 	WRITE	:= %22		!Write ab Blocknummer!
                     62  
                     63  
                     64   global
                     65  
                     66 !*
                     67  *mdcmd
                     68  * Kommando an WDC ausgeben
                     69  *
                     70  * r7	Request-Code (1=Read, 2=Write)
                     71  * r6	Drive-Nr.
                     72  * rr4	Blocknummer
                     73  * r3	Laenge
                     74  *!
                     75  
0000                 76     _mdcmd procedure
                     77       entry
0000 7C04            78 	ei	vi, nvi
0002 2101  FFA1      79 	ld	r1, #PIOAD
0006 2102  FFA3      80 	ld	r2, #PIOBD
000A 2100  000F      81 	ld	r0, #WDATA+OUTPUT
000E 3E20            82 	outb	@r2, rh0	!Datentreiber auf Ausgabe!
0010 3A86  FFA5      83 	outb	PIOAC, rl0	!Datenport auf Ausgaberichtung!
                     84 
0014 3C28            85 wready:	inb	rl0, @r2
0016 A680            86 	bitb	rl0, #0
0018 EEFD            87 	jr	nz,wready	!Warten bis WDC bereit!
                     88 
001A 2100  97FE      89 	ld	r0, #PIOEI	!PIO-Interrupt freigeben!
001E 3A06  FFA7      90 	outb	PIOBC, rh0
0022 3A86  FFA7      91 	outb	PIOBC, rl0
0026 BD00            92 	ldk	r0, #0		!M1 fuer PIO erzeugen!
0028 3A86  FFE1      93 	outb	RETI, rl0
                     94  
                     95 !WDC-Kommando ausgeben!
                     96 
002C C021            97 	ldb	rh0, #READ
002E 8CF4            98 	testb	rl7
0030 EE01            99 	jr	nz, cmd
0032 C022           100 	ldb	rh0, #WRITE
0034 3E10           101 cmd:	outb	@r1, rh0	!Kommando ausgeben!
0036 3E1E           102 	outb	@r1, rl6	!Laufwerknummer!
0038 3E1D           103 	outb	@r1, rl5	!Blocknummer low!
003A 3E15           104 	outb	@r1, rh5	!Blocknummer mitte low!
003C 3E1C           105 	outb	@r1, rl4	!Blocknummer mitte high!
003E 3E14           106 	outb	@r1, rh4	!Blocknummer high!
0040 3E1B           107 	outb	@r1, rl3	!Laenge!
0042 3E13           108 	outb	@r1, rh3
0044 3E18           109 	outb	@r1, rl0	!Pruefsumme, nicht benutzt!
0046 8CF4           110 	testb	rl7
0048 9E0E           111 	ret	nz		!Read!
                    112 
004A 3C28           113 wwait:	inb	rl0, @r2	!Write!
004C A681           114 	bitb	rl0, #1		!Warten, bis WDC bereit fuer Daten!
004E EEFD           115 	jr	nz, wwait
0050 9E08           116 	ret
0052                117     end _mdcmd
                    118 
                    119 !*
                    120  *mdin
                    121  *!
0052                122     _mdin procedure
                    123       entry
0052 7C04           124 	ei	vi, nvi
0054 2104  FFA1     125 	ld	r4, #PIOAD
0058 3A40  0560     126 	inirb	@rr6, @r4, r5
005C 7C00           127 	di	vi, nvi
005E 9E08           128 	ret
0060                129     end _mdin
                    130 
                    131 !*
                    132  *mdout
                    133  *!
0060                134     _mdout procedure
                    135       entry
0060 2104  FFA1     136 	ld	r4, #PIOAD
0064 3A62  0540     137 	otirb	@r4, @rr6, r5
0068 9E08           138 	ret
006A                139     end _mdout
                    140  
                    141 !*
                    142  *mdint2
                    143  * Return: r2 Fehlercode
                    144  *!
006A                145     _mdint2 procedure
                    146       entry
006A 2100  17FF     147 	ld	r0, #PIODI	!Interrupt PIO sperren!
006E 3A06  FFA7     148 	outb	PIOBC, rh0
0072 3A86  FFA7     149 	outb	PIOBC, rl0
0076 2104  FFA1     150 	ld	r4, #PIOAD
007A 2105  FFA3     151 	ld	r5, #PIOBD
007E BD20           152 	ldk	r2, #0		!Returncode kein Fehler!
0080 3C59           153 	inb	rl1, @r5	!Status einlesen!
0082 8C90           154 	comb	rl1		!logisch negieren!
0084 0609  0707     155 	andb	rl1, #%07	!Maske!
0088 0A09  0101     156 	cpb	rl1, #%01	!Status 1 = fertig, kein Fehler!
008C 9E06           157 	ret	z
                    158 
008E 2100  404F     159 	ld	r0, #RDATA+INPUT
0092 3A86  FFA5     160 	outb	PIOAC, rl0	!Daten-PIO auf Eingabe!
0096 3E50           161 	outb	@r5, rh0	!Treiber auf Eingabe!
0098 3C48           162 	inb	rl0, @r4	!Scheineingabe!
009A 0A09  0303     163 	cpb	rl1, #%03	!Fehler ?!
009E 9E06           164 	ret	z		!nein!
                    165 
00A0 3C4A           166 error:	inb	rl2, @r4	!Fehlercode einlesen!
00A2 9E08           167 	ret
00A4                168     end _mdint2
                    169  
                    170  
                    171 !Initialisierung der Ports und des Controlers!
                    172  
                    173   internal
                    174  
0000 A7  18  A3     175     init array [* byte] := [
0003 00  A7  CF  
0006 A7  87  
                    176 	PIOBC, INTVEC		!Int Vektor holt PIO Port aus Reset!
                    177 	PIOBD, WDATA		!Reset wegnehmen, Richtung auf Write!
                    178 	PIOBC, BITMODE		!Port B auf Bitmode programmieren!
                    179 	PIOBC, %87		!bit 7,2,1,0 auf Eingabe!
                    180 		]
                    181 
                    182   global
                    183  
00A4                184     _mdinit procedure
                    185       entry
00A4 2105  FFA3     186 	ld	r5, #PIOBD
00A8 7602  8100'    187 	lda	rr2, init
00AC 0000' 
00AE BD04           188 	ldk	r0, #(sizeof init)/2	!Anzahl der Ausgaben!
00B0 202D           189 iloop:	ldb	rl5, @rr2		!low Portadresse!
00B2 A930           190 	inc	r3, #1
00B4 3A22  0058     191 	outib	@r5, @rr2, r0
00B8 ECFB           192 	jr	nov, iloop
00BA 9E08           193 	ret
00BC                194     end _mdinit
                    195 end disk

   0 errors
Assembly complete
