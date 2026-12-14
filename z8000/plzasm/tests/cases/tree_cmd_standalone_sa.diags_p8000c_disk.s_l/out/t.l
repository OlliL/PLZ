

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5  
                      6 	PROM	Modul:	DISK.S fuer P8000-WDC
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		$D$
                     10 	Version:	$R$
                     11  
                     12 *******************************************************************************
                     13 ******************************************************************************!
                     14  
                     15 disk module
                     16 
                     17 
                     18 $SECTION PROM
                     19 $nonsegmented
                     20 
                     21   constant
                     22 
                     23 !Port Adressen!
                     24  
                     25 	PIOAD	:= %FFA1	!Daten lesen / schreiben!
                     26 	PIOBD	:= %FFA3	!Steuerport !
                     27 	PIOAC	:= %FFA5
                     28 	PIOBC	:= %FFA7
                     29 
                     30 !PIO Programmierung!
                     31  
                     32 	OUTPUT	:= %0F
                     33 	INPUT	:= %4F
                     34 	BITMODE	:= %CF
                     35 	INTVEC	:= %18
                     36  
                     37 !Anschlussbelegung des Controlers am U880 PIO
                     38  
                     39 	PORT A: 8 bit bidirektionale Daten (D0 bis D7)
                     40 	PORT B:
                     41 	bit 0:	/ST0 (Interrupt Request), Eingang
                     42 	bit 1:	/ST1 (Anforderung der Daten), Eingang
                     43 	bit 2:	/ST2 (Error), Eingang
                     44 	bit 3:	frei, Ausgang
                     45 	bit 4:	frei, Ausgang
                     46 	bit 5:	RESET (WDC-Reset), Ausgang
                     47 	bit 6:	TE und Richtung Datentreiber 0=write 1=read Ausgang
                     48 	bit 7:	TR (Transfer Request), Eingang
                     49 !
                     50 !WDC Steuerport!
                     51  
                     52 	RDATA	:= %4000	!Daten lesen!
                     53 	WDATA	:= %00		!Daten schreiben!
                     54 	RESET	:= %80		!Reset an Controler ausgeben!
                     55 
                     56 !WDC-Kommandos!
                     57 
                     58 	COMMAND	:= %20		!Read/Write ab Blocknummer!
                     59 	READ	:= %21		!Read ab Blocknummer!
                     60 	WRITE	:= %22		!Write ab Blocknummer!
                     61  
                     62  
                     63   global
                     64  
                     65 !------------------------------------------------------------------!
                     66 ! Eingabeparameter:   r7      .... Request-Code (1=Read, 2=Write)  !
                     67 !                     r6      .... Drive-Nr.                       !
                     68 !                     rr4     .... Blocknummer                     !
                     69 !                     rr8     .... Pufferadresse                   !
                     70 !		      r10     .... Laenge (<=%200)		   !
                     71 ! Der Return-Code wird in r2 zurueckgegeben			   !
                     72 !------------------------------------------------------------------!
                     73  
0000                 74     DISK procedure
                     75       entry
0000 DFB5            76 	callr	_disk_in	!Hardware init!
                     77 
0002 9442            78 	ldl	rr2, rr4
0004 2104  FFA1      79 	ld	r4, #PIOAD
0008 2105  FFA3      80 	ld	r5, #PIOBD
000C 2100  000F      81 	ld	r0, #WDATA+OUTPUT
0010 3E50            82 	outb	@r5, rh0	!Datentreiber auf Ausgabe!
0012 3A86  FFA5      83 	outb	PIOAC, rl0	!Daten-PIO auf Ausgabe!
                     84 
0016 3C58            85 wready:	inb	rl0, @r5
0018 A680            86 	bitb	rl0, #0
001A EEFD            87 	jr	nz, wready	!Warten bis WDC bereit!
                     88 
                     89 !WDC-Kommando ausgeben!
                     90 
001C 040F  2020      91 	orb	rl7, #COMMAND
0020 3E4F            92 	outb	@r4, rl7	!Kommando ausgeben!
0022 3E4E            93 	outb	@r4, rl6	!Laufwerknummer!
0024 3E4B            94 	outb	@r4, rl3	!Blocknummer low!
0026 3E43            95 	outb	@r4, rh3
0028 3E4A            96 	outb	@r4, rl2
002A 3E42            97 	outb	@r4, rh2	!Blocknummer high!
002C A1A3            98 	ld	r3, r10		!Laenge!
002E 3E4B            99 	outb	@r4, rl3
0030 3E43           100 	outb	@r4, rh3
0032 3E46           101 	outb	@r4, rh6	!Pruefsumme, nicht benutzt!
                    102 
0034 3C58           103 wwait0:	inb	rl0, @r5	!Warten bis WDC Status 0!
0036 A680           104 	bitb	rl0, #0
0038 E6FD           105 	jr	z,wwait0
                    106 
003A 2106  C000     107 	ld	r6, #%C000	!FCW!
003E 0A0F  2222     108 	cpb	rl7, #WRITE
0042 EE0B           109 	jr	nz, rwwait
                    110 
0044 3C58           111 wwait1:	inb	rl0, @r5	!Write!
0046 A681           112 	bitb	rl0, #1		!Warten, bis WDC bereit fuer Daten!
0048 EEFD           113 	jr	nz, wwait1
004A 7D12           114 	ldctl	r1, FCW
004C 7D6A           115 	ldctl	FCW, r6
                    116 !$segmented!
004E 3A82  0340     117 	otirb	@r4, @r8, r3	!otirb @r4, @rr8, r3!
0052 7D1A           118 	ldctl	FCW, r1
                    119 !nonsegmented!
                    120  
0054 3C58           121 wwait2:	inb	rl0, @r5	!Warten bis WDC Status 0!
0056 A681           122 	bitb	rl0, #1
0058 E6FD           123 	jr	z,wwait2
                    124 
005A 3C59           125 rwwait:	inb	rl1, @r5	!Status einlesen!
005C A690           126 	bitb	rl1, #0
005E EEFD           127 	jr	nz, rwwait	!auf Beendigung des Kommandos warten!
0060 3C59           128 	inb	rl1, @r5
0062 0609  0707     129 	andb	rl1, #%07	!Maske!
0066 BD20           130 	ldk	r2, #0		!Returncode kein Fehler!
0068 0A09  0606     131 	cpb	rl1, #%06	!Status 1 = fertig, kein Fehler!
006C 9E06           132 	ret	z
                    133 
006E 2100  404F     134 	ld	r0, #RDATA+INPUT
0072 3A86  FFA5     135 	outb	PIOAC, rl0	!Daten-PIO auf Eingabe!
0076 3E50           136 	outb	@r5, rh0	!Treiber auf Eingabe!
0078 3C48           137 	inb	rl0, @r4	!Scheineingabe!
007A 0A09  0404     138 	cpb	rl1, #%04	!Status 3 Daten einlesen ?!
007E EE06           139 	jr	nz, error	!nein, Fehler!
                    140 
0080 7D12           141 	ldctl	r1, FCW
0082 7D6A           142 	ldctl	FCW, r6
                    143 !$segmented!
0084 3A40  0380     144 	inirb	@r8, @r4, r3	!inirb rr8, @r4, r3!
0088 7D1A           145 	ldctl	FCW, r1
                    146 !$nonsegmented!
008A 9E08           147 	ret
                    148 
008C 3C4A           149 error:	inb	rl2, @r4	!Fehlercode einlesen!
008E 9E08           150 	ret
0090                151     end DISK
                    152  
                    153  
                    154 !Initialisierung der Ports und des Controlers!
                    155  
                    156   internal
                    157  
0090 A7  18  A3     158     init array [* byte] := [
0093 00  A7  CF  
0096 A7  87  
                    159 	PIOBC, INTVEC		!Int Vektor holt PIO Port aus Reset!
                    160 	PIOBD, WDATA		!Reset wegnehmen, Richtung auf Write!
                    161 	PIOBC, BITMODE		!Port B auf Bitmode programmieren!
                    162 	PIOBC, %87		!bit 7,2,1,0 auf Eingabe!
                    163 		]
                    164 
0098                165     _disk_in procedure
                    166       entry
0098 2102  FFA3     167 	ld	r2, #PIOBD
009C 3C29           168 	inb	rl1, @r2	!PIOBD schon initialisiert ?!
009E A695           169 	bitb	rl1, #5
00A0 9E06           170 	ret	z		!ja!
                    171 
00A2 7601  0090'    172 	lda	r1, init
00A6 BD04           173 	ldk	r0, #(sizeof init)/2	!Anzahl der Ausgaben!
00A8 201A           174 iloop:	ldb	rl2, @r1	!low Portadresse!
00AA A910           175 	inc	r1, #1
00AC 3A12  0028     176 	outib	@r2, @r1, r0
00B0 ECFB           177 	jr	nov, iloop
00B2 9E08           178 	ret
00B4                179     end _disk_in
                    180 
                    181   internal
00B4                182 	array [%13c byte]	!auffuellung auf %1f0 byte!
                    183  
                    184 end disk

   0 errors
Assembly complete
