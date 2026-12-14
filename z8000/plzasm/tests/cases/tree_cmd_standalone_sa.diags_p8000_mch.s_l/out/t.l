

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Modul mch.s
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:11
                     11 	Version:	1.2
                     12  
                     13 *******************************************************************************
                     14  
                     15 	Boot Proceduren die nicht in C geschrieben werden
                     16 	koennen.
                     17  
                     18 *******************************************************************************
                     19 ******************************************************************************!
                     20  
                     21 
                     22  
                     23 mch_s module
                     24 
                     25 $nonsegmented
                     26 
                     27   external
                     28  
                     29 	_numterm word
                     30 
                     31  
                     32   constant
                     33  
                     34 	SCR := %FFC1
                     35 	SBR := %FFC9
                     36 	NBR := %FFD1
                     37 	LOFF := %FFB9
                     38 	LON :=  %FFD9
                     39 
                     40   constant
                     41  
                     42 	STACK_MMU := %00F6
                     43 	DATA_MMU := %00FA
                     44 	CODE_MMU := %00FC
                     45 
                     46   constant
                     47  
                     48 	SEGMENT_00 := %0000
                     49 	SEGMENT_03 := %0003
                     50 	SEGMENT_62 := %003E
                     51 	SEGMENT_63 := %003F
                     52  
                     53 	BREAK := %00
                     54 	STACK := %F800
                     55 	MEMBOOT:= %0300		!030000 Beginn boot im RAM!
                     56  
                     57   constant	!System Calls!
                     58  
                     59 	TTIN  := %04
                     60 	TTWR  := %06
                     61 	DISK  := %1E
                     62 	FDISK := %24
                     63  
                     64  
                     65  
                     66 
                     67  
                     68  
                     69 !*------------------------------------------ Proceduren ---------------------*!
                     70  
                     71  
                     72 !Programm Boot wird in Segment 0 geladen und dann nach Segment 63 umgeladen!
                     73 !Segment 0 ab Adresse %8000, Monitor liegt ab %0000!
                     74  
                     75   global
                     76 
                     77 !*---------------------------------------------------------------------------*!
                     78 !*
                     79  * Ausgabe an alle 3 MMU's
                     80  * (fuer Initialisierung)
                     81  *!
                     82 !*---------------------------------------------------------------------------*!
                     83 !$nonsegmented!
                     84  
                     85   internal
                     86  
0000                 87     init_mmus procedure
                     88       entry
0000 A158            89 	ld	r8, r5
0002 CFFC            90 	ldb	rl7, #CODE_MMU
0004 DFF9            91 	calr	_loadsd
0006 CFFA            92 	ldb	rl7, #DATA_MMU
0008 A185            93 	ld	r5, r8
000A DFFC            94 	calr	_loadsd
000C CFF6            95 	ldb	rl7, #STACK_MMU
000E A185            96 	ld	r5, r8
0010 DFFF            97 	calr	_loadsd
0012 9E08            98 	ret	
0014                 99     end init_mmus
                    100 
                    101   global
                    102  
                    103 !*---------------------------------------------------------------------------*!
                    104 !*
                    105  * Programmierung einer MMU
                    106  *!
                    107 !*---------------------------------------------------------------------------*!
                    108  
0014                109     _loadsd procedure
                    110       entry
0014 C701           111 	ldb	rh7, #%01	!Ausgabe Segmentadr Register!
                    112 	
0016 ABF1           113 	dec	r15, #2
0018 A1F1           114 	ld	r1, r15
001A 2E1E           115 	ldb	@r1, rl6	!Daten in Stack!
001C 3A13  0078     116 	soutib	@r7, @r1, r0
0020 A9F1           117 	inc	r15, #2
0022 C70B           118 	ldb	rh7, #%0B	!Ausgabe Segmentdescriptor 4 Byte!
0024 BD24           119 	ldk	r2, #%04	!4 Byte ausgeben!
0026 3A53  0270     120 	sotirb	@r7, @r5, r2
002A 9E08           121 	ret	
002C                122     end _loadsd
                    123 
                    124 !*---------------------------------------------------------------------------*!
                    125 !*
                    126  * Entry fuer printf (in misc.c)
                    127  * Parameter in Stack bringen
                    128  *!
                    129 !*---------------------------------------------------------------------------*!
                    130  
002C                131     _printf procedure
                    132       entry
002C 2DF2           133 	ex	r2, @r15
002E 93F3           134 	push	@r15, r3
0030 93F4           135 	push	@r15, r4
0032 93F5           136 	push	@r15, r5
0034 93F6           137 	push	@r15, r6
0036 A1F6           138 	ld	r6, r15
0038 93F2           139 	push	@r15, r2
003A 5F00  0000*    140 	call	_printfv
003E 21F2           141 	ld	r2, @r15
0040 A9FB           142 	inc	r15, #%0C	!Korrektur Stack!
0042 1E28           143 	jp	@r2		!return!
0044                144     end _printf
                    145  
                    146 !*---------------------------------------------------------------------------*!
                    147 !*
                    148  * Ausgabe ein Zeichen (in rl7) an Console
                    149  * ueber Systemcall an Monitor- Programm
                    150  *!
                    151 !*---------------------------------------------------------------------------*!
                    152  
0044                153     _putchar procedure	!Ausgabe rl7 auf Console!
                    154       entry
0044 93F0           155 	push	@r15, r0
0046 93F3           156 	push	@r15, r3
0048 A172           157 	ld	r2, r7
004A 0A0F  0A0A     158 	cpb	rl7, #%0A
004E EE02           159 	jr	nz, PUTCHAR1
0050 BD0D           160 	ldk	r0, #%0D
0052 7F06           161 	sc	#TTWR		!bei LF CRLF ausgeben!
                    162 PUTCHAR1:
0054 A120           163 	ld	r0, r2
0056 7F06           164 	sc	#TTWR
0058 97F3           165 	pop	r3, @r15
005A 97F0           166 	pop	r0, @r15
005C 9E08           167 	ret	
005E                168     end _putchar
                    169 
                    170 !*---------------------------------------------------------------------------*!
                    171 !*
                    172  * Eingabe ein Zeichen (nach r2) von Console
                    173  * durch Systemcall an Monitor-Programm
                    174  *!
                    175 !*---------------------------------------------------------------------------*!
                    176  
005E                177     _getchar procedure
                    178       entry
005E 93F0           179 	push	@r15, r0
0060 93F3           180 	push	@r15, r3
0062 7F04           181 	sc	#TTIN
0064 A130           182 	ld	r0, r3
0066 0700  007F     183 	and	r0, #%7F	!Zeichen eingelesen, reset bit 7!
006A 0B00  000D     184 	cp	r0, #%0D
006E EE01           185 	jr	nz, GETCHAR1
0070 BD0A           186 	ldk	r0, #%0A
                    187 GETCHAR1:
0072 A102           188 	ld	r2, r0
0074 A127           189 	ld	r7, r2
0076 D01A           190 	calr	_putchar
0078 97F3           191 	pop	r3, @r15
007A 97F0           192 	pop	r0, @r15
007C 9E08           193 	ret	
007E                194     end _getchar
                    195  
                    196 !*---------------------------------------------------------------------------*!
                    197 !*
                    198  * Realisierung von in und out Befehlen fuer C
                    199  *!
                    200 !*---------------------------------------------------------------------------*!
                    201  
007E                202     _otirb !@r7 @r6 r5! procedure
                    203       entry
007E 3A62  0570     204 	otirb	@r7, @r6, r5
0082 9E08           205 	ret	
0084                206     end _otirb
                    207 
0084                208     _outb !@r7 rl6! procedure
                    209       entry
0084 3E7E           210 	outb	@r7, rl6
0086 9E08           211 	ret	
0088                212     end _outb !@r7 rl6!
                    213 
0088                214     _inb !rl2 @r7! procedure
                    215       entry
0088 3C7A           216 	inb	rl2, @r7
008A 8822           217 	xorb	rh2, rh2
008C 9E08           218 	ret	
008E                219     end _inb !rl2 @r7!
                    220 
                    221 !*---------------------------------------------------------------------------*!
                    222 !*
                    223  * Aufruf Disk Treiber im Monitor mit System Call
                    224  * vorher Register umladen
                    225  *!
                    226 !*---------------------------------------------------------------------------*!
                    227  
008E                228     _disk procedure
                    229       entry
008E ABF5           230 	dec	r15, #6
0090 1CF9  0802     231 	ldm	@r15, r8, #3
0094 6102  0000     232 	ld	r2, SEGMENT_00	!Ersetzen physische Adresse durch!
0098 AC2A           233 	exb	rl2, rh2	!Segmentnummer, da kein DMA!
009A 9428           234 	ldl	rr8, rr2
009C 61FA  0008     235 	ld	r10, 8(r15)	!Laenge!
00A0 7F1E           236 	sc	#DISK
00A2 1CF1  0802     237 	ldm	r8, @r15, #3
00A6 A9F5           238 	inc	r15, #6
00A8 9E08           239 	ret
00AA                240     end _disk
                    241  
                    242 end mch_s

   0 errors
Assembly complete
