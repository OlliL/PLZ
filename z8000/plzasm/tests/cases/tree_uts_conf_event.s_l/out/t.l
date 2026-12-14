

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 	KERN 3.2	Modul:	event.s fuer P8000
                      6  
                      7 	Bearbeiter:	U. Wiesner P. Hoge
                      8 	Datum:		29.7.88
                      9 	Version:	1.2
                     10  
                     11 *******************************************************************************
                     12 *******************************************************************************
                     13  
                     14 	Dieser Modul ist von der speziellen Hardware abhaengig
                     15  
                     16 	Erstellung der Objektdatei:
                     17 	as -u [-l] -o event.o event.s
                     18 	cp event.o /usr/sys/conf/event.o
                     19  
                     20 *******************************************************************************
                     21 ******************************************************************************!
                     22  
                     23 event_s module
                     24 
                     25 $segmented
                     26  
                     27   constant
                     28 	sp := r15
                     29 
                     30 !Port Adressen!
                     31 
                     32 	CTC0 := %FFA9
                     33 	CTC1 := %FFB1
                     34 	RETI := %FFE1
                     35 
                     36   internal
                     37 
0000 03  C7  50      38     clkctc array [6 byte] := [
0003 03  47  00  
                     39 
                     40 			%03	!CTC1 Kanal 3 Reset!
                     41 			%c7
                     42 			%50	!Zeitkonstante!
                     43 			%03	!CTC1 Kanal 2 Reset!
                     44 			%47
                     45 			%00]
                     46 
                     47 !*---------------------------------------------------------------------------*!
                     48 !*
                     49  * Programm Status Arrea
                     50  * (liegt stets im Code Bereich)
                     51  *!
                     52 !*---------------------------------------------------------------------------*!
                     53 
                     54   global
                     55  
                     56 $SECTION event_s_p
                     57  
0000 0000  0000      58 _psa	array [* long] := [
0004 0000  0000  
0008 0000  C000  
000C 8000' 02E0' 
0010 0000  C000  
0014 8000' 027C' 
0018 0000  C000  
001C 8000' 02CC' 
0020 0000  C000  
0024 8000' 0286' 
0028 0000  C000  
002C 8000' 0268' 
0030 0000  C000  
0034 8000' 0272' 
0038 0000  C000  
                     59  
                     60 	%0000	!reserviert!
                     61 	%0000
                     62  
                     63 	%c000	!ext instruction trap!
                     64 	UNIMINS
                     65  
                     66 	%c000	!priveliged instr trap!
                     67 	PRIVINS
                     68  
                     69 	%c000	!system call trap!
                     70 	SYSCALL
                     71  
                     72 	%c000	!segment trap!
                     73 	SEGVIO
                     74  
                     75 	%c000	!NMI interrupt!
                     76 	NMINT
                     77  
                     78 	%c000	!NVI interrupt!
                     79 	NVINT
                     80  
                     81 	%c000	!VI interrupt!
                     82 	] 
                     83 
003C 8000' 02D6'     84 array [* long] := [			!Vektor 00!
0040 8000' 02D6' 
0044 8000' 02D6' 
0048 8000' 02C2' 
004C 8000' 025E' 
0050 8000' 0254' 
0054 8000' 02D6' 
0058 8000' 0240' 
005C 8000' 02D6' 
0060 8000' 02D6' 
0064 8000' 02D6' 
0068 8000' 02D6' 
006C 8000' 024A' 
0070 8000' 02D6' 
0074 8000' 02D6' 
0078 8000' 02D6' 
                     85 	UNEXINT UNEXINT UNEXINT STEPINT
                     86 	KINT    MTINT   UNEXINT CLOKINT
                     87 	UNEXINT UNEXINT UNEXINT UNEXINT
                     88 	MDINT   UNEXINT UNEXINT UNEXINT
                     89 	] 
                     90 !SIO Kanaele!
007C 8000' 02AE'     91 array [* long] := [			!Vektor 20!
0080 8000' 0290' 
0084 8000' 029A' 
0088 8000' 02A4' 
008C 8000' 02AE' 
0090 8000' 0290' 
0094 8000' 029A' 
0098 8000' 02A4' 
                     92 	SIOXINT SIOEINT SIORINT SIOSINT
                     93 	SIOXINT SIOEINT SIORINT SIOSINT
                     94 	] 
009C 8000' 02AE'     95 array [* long] := [			!Vektor 30!
00A0 8000' 0290' 
00A4 8000' 029A' 
00A8 8000' 02A4' 
00AC 8000' 02AE' 
00B0 8000' 0290' 
00B4 8000' 029A' 
00B8 8000' 02A4' 
                     96 	SIOXINT SIOEINT SIORINT SIOSINT
                     97 	SIOXINT SIOEINT SIORINT SIOSINT
                     98 	] 
                     99 ! unerwartete Interrupts !
00BC 8000' 02D6'    100 array [* long] := [			!Vektor 40!
00C0 8000' 02D6' 
00C4 8000' 02D6' 
00C8 8000' 02D6' 
00CC 8000' 02D6' 
00D0 8000' 02D6' 
00D4 8000' 02D6' 
00D8 8000' 02D6' 
                    101 	UNEXINT UNEXINT UNEXINT UNEXINT
                    102 	UNEXINT UNEXINT UNEXINT UNEXINT
                    103 	] 
00DC 8000' 02D6'    104 array [* long] := [			!Vektor 50!
00E0 8000' 02D6' 
00E4 8000' 02D6' 
00E8 8000' 02D6' 
00EC 8000' 02D6' 
00F0 8000' 02D6' 
00F4 8000' 02D6' 
00F8 8000' 02D6' 
                    105 	UNEXINT UNEXINT UNEXINT UNEXINT
                    106 	UNEXINT UNEXINT UNEXINT UNEXINT
                    107 	] 
00FC 8000' 02D6'    108 array [* long] := [			!Vektor 60!
0100 8000' 02D6' 
0104 8000' 02D6' 
0108 8000' 02D6' 
010C 8000' 02D6' 
0110 8000' 02D6' 
0114 8000' 02D6' 
0118 8000' 02D6' 
                    109 	UNEXINT UNEXINT UNEXINT UNEXINT
                    110 	UNEXINT UNEXINT UNEXINT UNEXINT
                    111 	] 
011C 8000' 02D6'    112 array [* long] := [			!Vektor 70!
0120 8000' 02D6' 
0124 8000' 02D6' 
0128 8000' 02D6' 
012C 8000' 02D6' 
0130 8000' 02D6' 
0134 8000' 02D6' 
0138 8000' 02D6' 
                    113 	UNEXINT UNEXINT UNEXINT UNEXINT
                    114 	UNEXINT UNEXINT UNEXINT UNEXINT
                    115 	] 
013C 8000' 02D6'    116 array [* long] := [			!Vektor 80!
0140 8000' 02D6' 
0144 8000' 02D6' 
0148 8000' 02D6' 
014C 8000' 02D6' 
0150 8000' 02D6' 
0154 8000' 02D6' 
0158 8000' 02D6' 
                    117 	UNEXINT UNEXINT UNEXINT UNEXINT
                    118 	UNEXINT UNEXINT UNEXINT UNEXINT
                    119 	] 
015C 8000' 02D6'    120 array [* long] := [			!Vektor 90!
0160 8000' 02D6' 
0164 8000' 02D6' 
0168 8000' 02D6' 
016C 8000' 02D6' 
0170 8000' 02D6' 
0174 8000' 02D6' 
0178 8000' 02D6' 
                    121 	UNEXINT UNEXINT UNEXINT UNEXINT
                    122 	UNEXINT UNEXINT UNEXINT UNEXINT
                    123 	] 
017C 8000' 02D6'    124 array [* long] := [			!Vektor A0!
0180 8000' 02D6' 
0184 8000' 02D6' 
0188 8000' 02D6' 
018C 8000' 02D6' 
0190 8000' 02D6' 
0194 8000' 02D6' 
0198 8000' 02D6' 
                    125 	UNEXINT UNEXINT UNEXINT UNEXINT
                    126 	UNEXINT UNEXINT UNEXINT UNEXINT
                    127 	] 
019C 8000' 02D6'    128 array [* long] := [			!Vektor B0!
01A0 8000' 02D6' 
01A4 8000' 02D6' 
01A8 8000' 02D6' 
01AC 8000' 02D6' 
01B0 8000' 02D6' 
01B4 8000' 02D6' 
01B8 8000' 02D6' 
                    129 	UNEXINT UNEXINT UNEXINT UNEXINT
                    130 	UNEXINT UNEXINT UNEXINT UNEXINT
                    131 	] 
01BC 8000' 02D6'    132 array [* long] := [			!Vektor C0!
01C0 8000' 02D6' 
01C4 8000' 02D6' 
01C8 8000' 02D6' 
01CC 8000' 02D6' 
01D0 8000' 02D6' 
01D4 8000' 02D6' 
01D8 8000' 02D6' 
                    133 	UNEXINT UNEXINT UNEXINT UNEXINT
                    134 	UNEXINT UNEXINT UNEXINT UNEXINT
                    135 	] 
01DC 8000' 02D6'    136 array [* long] := [			!Vektor D0!
01E0 8000' 02D6' 
01E4 8000' 02D6' 
01E8 8000' 02D6' 
01EC 8000' 02D6' 
01F0 8000' 02D6' 
01F4 8000' 02D6' 
01F8 8000' 02D6' 
                    137 	UNEXINT UNEXINT UNEXINT UNEXINT
                    138 	UNEXINT UNEXINT UNEXINT UNEXINT
                    139 	] 
01FC 8000' 02D6'    140 array [* long] := [			!Vektor E0!
0200 8000' 02D6' 
0204 8000' 02D6' 
0208 8000' 02D6' 
020C 8000' 02D6' 
0210 8000' 02D6' 
0214 8000' 02D6' 
0218 8000' 02D6' 
                    141 	UNEXINT UNEXINT UNEXINT UNEXINT
                    142 	UNEXINT UNEXINT UNEXINT UNEXINT
                    143 	] 
                    144 ! User Devices !
021C 8000' 0302'    145 array [* long] := [			!Vektor F0!
0220 8000' 030C' 
0224 8000' 0316' 
0228 8000' 0320' 
022C 8000' 032A' 
0230 8000' 0334' 
0234 8000' 02D6' 
                    146 	USR1INT USR2INT USR3INT USR4INT
                    147 	USR5INT USR6INT UNEXINT
                    148 	]
0238 0000           149 word := 0
023A 8000' 02B8'    150 long := SPURINT
                    151 
                    152 ! fuer 1/2" Magnetband!
023E                153 word !realisiert die Adresse %0240 fuer mtcom!
                    154 !
                    155 _mtcom	array [16 byte]
                    156 _mtbuf	array [20*%200 byte]
                    157 !
                    158  
                    159 !*---------------------------------------------------------------------------*!
                    160 !*
                    161  * Adressen der Trap/IS Routinen abstacken
                    162  * gemeinsame Int/Trap Eintritt
                    163  * Call zur speziellen Int/Trap Routine
                    164  * gemeinsamer Int/Trap Austritt
                    165  * bei Trace Step programmieren
                    166  *!
                    167 !*---------------------------------------------------------------------------*!
                    168  
0240                169 event procedure
                    170     entry
                    171 
                    172 CLOKINT:
0240 0DE9  03B2'    173 	push	@rr14, #OFFSET clokint
0244 0DE9  8000'    174 	push	@rr14, #SEG clokint
0248 E879           175 	jpr	GO_INT
                    176 MDINT:
024A 0DE9  0000*    177 	push	@rr14, #OFFSET _mdint
024E 0DE9  0000*    178 	push	@rr14, #SEG _mdint
0252 E84A           179 	jpr	GO_INT1
                    180 MTINT:
0254 0DE9  0000*    181 	push	@rr14, #OFFSET _mtint
0258 0DE9  0000*    182 	push	@rr14, #SEG _mtint
025C E86F           183 	jpr	GO_INT
                    184 KINT:
025E 0DE9  0000*    185 	push	@rr14, #OFFSET _kint
0262 0DE9  0000*    186 	push	@rr14, #SEG _kint
0266 E840           187 	jpr	GO_INT1
                    188 NMINT:
0268 0DE9  0000*    189 	push	@rr14, #OFFSET _nmint
026C 0DE9  0000*    190 	push	@rr14, #SEG _nmint
0270 E865           191 	jpr	GO_INT
                    192 NVINT:
0272 0DE9  0000*    193 	push	@rr14, #OFFSET _cpu2int
0276 0DE9  0000*    194 	push	@rr14, #SEG _cpu2int
027A E860           195 	jpr	GO_INT
                    196 PRIVINS:
027C 0DE9  0000*    197 	push	@rr14, #OFFSET _privins
0280 0DE9  0000*    198 	push	@rr14, #SEG _privins
0284 E85B           199 	jpr	GO_INT
                    200 SEGVIO:
0286 0DE9  0000*    201 	push	@rr14, #OFFSET _segvio
028A 0DE9  0000*    202 	push	@rr14, #SEG _segvio
028E E856           203 	jpr	GO_INT
                    204 SIOEINT:
0290 0DE9  0000*    205 	push	@rr14, #OFFSET _sioeint
0294 0DE9  0000*    206 	push	@rr14, #SEG _sioeint
0298 E851           207 	jpr	GO_INT
                    208 SIORINT:
029A 0DE9  0000*    209 	push	@rr14, #OFFSET _siorint
029E 0DE9  0000*    210 	push	@rr14, #SEG _siorint
02A2 E84C           211 	jpr	GO_INT
                    212 SIOSINT:
02A4 0DE9  0000*    213 	push	@rr14, #OFFSET _siosint
02A8 0DE9  0000*    214 	push	@rr14, #SEG _siosint
02AC E847           215 	jpr	GO_INT
                    216 SIOXINT:
02AE 0DE9  0000*    217 	push	@rr14, #OFFSET _sioxint
02B2 0DE9  0000*    218 	push	@rr14, #SEG _sioxint
02B6 E818           219 	jpr	GO_INT1
                    220 SPURINT:
02B8 0DE9  0000*    221 	push	@rr14, #OFFSET _spurint
02BC 0DE9  0000*    222 	push	@rr14, #SEG _spurint
02C0 E83D           223 	jpr	GO_INT
                    224 STEPINT:
02C2 0DE9  0000*    225 	push	@rr14, #OFFSET _stepint
02C6 0DE9  0000*    226 	push	@rr14, #SEG _stepint
02CA E838           227 	jpr	GO_INT
                    228 SYSCALL:
02CC 0DE9  0000*    229 	push	@rr14, #OFFSET _syscall
02D0 0DE9  0000*    230 	push	@rr14, #SEG _syscall
02D4 E833           231 	jpr	GO_INT
                    232 UNEXINT:
02D6 0DE9  0000*    233 	push	@rr14, #OFFSET _unexint
02DA 0DE9  0000*    234 	push	@rr14, #SEG _unexint
02DE E82E           235 	jpr	GO_INT
                    236 UNIMINS:
02E0 0DE9  0000*    237 	push	@rr14, #OFFSET _unimins
02E4 0DE9  0000*    238 	push	@rr14, #SEG _unimins
                    239 GO_INT1:
02E8 030F  001C     240 	sub	sp, #%001c
02EC 1CE9  000D     241 	ldm	@rr14, r0, #14
02F0 7D86           242 	ldctl	r8, nspseg
02F2 6DF8  001C*    243 	ex	r8, |_stkseg + %1c|(sp)
02F6 7D97           244 	ldctl	r9, nspoff
02F8 6DF9  001E*    245 	ex	r9, |_stkseg + %1e|(sp)
02FC 94E6           246 	ldl	rr6, rr14
02FE 1F80           247 	call	@rr8
0300 E84D           248 	jpr	RLOAD
                    249 
                    250 USR1INT:
0302 0DE9  0000*    251 	push	@rr14, #OFFSET _usr1int
0306 0DE9  0000*    252 	push	@rr14, #SEG _usr1int
030A E818           253 	jpr	GO_INT
                    254 USR2INT:
030C 0DE9  0000*    255 	push	@rr14, #OFFSET _usr2int
0310 0DE9  0000*    256 	push	@rr14, #SEG _usr2int
0314 E813           257 	jpr	GO_INT
                    258 USR3INT:
0316 0DE9  0000*    259 	push	@rr14, #OFFSET _usr3int
031A 0DE9  0000*    260 	push	@rr14, #SEG _usr3int
031E E80E           261 	jpr	GO_INT
                    262 USR4INT:
0320 0DE9  0000*    263 	push	@rr14, #OFFSET _usr4int
0324 0DE9  0000*    264 	push	@rr14, #SEG _usr4int
0328 E809           265 	jpr	GO_INT
                    266 USR5INT:
032A 0DE9  0000*    267 	push	@rr14, #OFFSET _usr5int
032E 0DE9  0000*    268 	push	@rr14, #SEG _usr5int
0332 E804           269 	jpr	GO_INT
                    270 USR6INT:
0334 0DE9  0000*    271 	push	@rr14, #OFFSET _usr6int
0338 0DE9  0000*    272 	push	@rr14, #SEG _usr6int
                    273 
                    274 GO_INT:
                    275 ! r0 ... r13 in state.s_reg retten !
033C 030F  001C     276 	sub	sp, #%001c
0340 1CE9  000D     277 	ldm	@rr14, r0, #14
                    278 ! nsp Segno  in state.s_reg[14] retten !
0344 7D86           279 	ldctl	r8, nspseg
0346 6DF8  001C*    280 	ex	r8, |_stkseg + %1c|(sp)
                    281 ! nsp Offset in state.s_sp retten !
034A 7D97           282 	ldctl	r9, nspoff
034C 6DF9  001E*    283 	ex	r9, |_stkseg + %1e|(sp)
                    284 !M1 an U880-Schaltkreise !
0350 BD00           285 	ldk	r0, #0
0352 3A86  FFE1     286 	outb	RETI, rl0
                    287 ! Trap-Vorbereitung !
0356 94E6           288 	ldl	rr6, rr14
0358 5F00  0000     289 	call	_evntent
035C 0000* 
                    290 ! Absprung in Serviceroutine !
035E 94E6           291 	ldl	rr6, rr14
0360 1F80           292 	call	@rr8
                    293 ! Trap-Nachbereitung !
0362 94E6           294 	ldl	rr6, rr14
0364 5F00  0000     295 	call	_evntret
0368 0000* 
                    296 !M1 an U880-Schaltkreise !
036A BD00           297 	ldk	r0, #0
036C 3A86  FFE1     298 	outb	RETI, rl0
                    299 ! Test TRACE-Bit im state.s_ps !
0370 67F0  0022*    300 	bit	|_stkseg + %22|(sp), #0
0374 E613           301 	jpr	z, RLOAD
                    302 ! TRACE !
0376 7C00           303 	di	vi,nvi
                    304    ! state.s_ps &= FCWBITS !
0378 61F0  0022*    305 	ld	r0, |_stkseg + %22|(sp)
037C 0700  F8FC     306 	and	r0, #%f8fc
0380 6FF0  0022*    307 	ld	|_stkseg + %22|(sp), r0
                    308    ! STEP-Int scharfmachen !
0384 C903           309 	ldb	rl1, #%03
0386 3A96  FFAF     310 	outb	CTC0+6, rl1
038A C900           311 	ldb	rl1, #%00	!Int Vektor!
038C 3A96  FFA9     312 	outb	CTC0, rl1
0390 C9C7           313 	ldb	rl1, #%c7
0392 3A96  FFAF     314 	outb	CTC0+6, rl1
0396 C911           315 	ldb	rl1, #%11
0398 3A96  FFAF     316 	outb	CTC0+6, rl1
                    317 RLOAD:
                    318 ! nsp rueckladen !
039C 61F0  001C*    319 	ld	r0, |_stkseg + %1c|(sp)
03A0 7D0E           320 	ldctl	nspseg, r0
03A2 61F0  001E*    321 	ld	r0, |_stkseg + %1e|(sp)
03A6 7D0F           322 	ldctl	nspoff, r0
                    323 ! r0 ... r13 rueckladen !
03A8 1CE1  000D     324 	ldm	r0, @rr14, #14
03AC 010F  0020     325 	add	sp, #%0020
03B0 7B00           326 	iret	
03B2                327 end event
                    328 
                    329 !*---------------------------------------------------------------------------*!
                    330 !*
                    331  *clokint
                    332  * Aufruf von _clokint und _cpu2clk
                    333  *!
                    334 !*---------------------------------------------------------------------------*!
                    335 
03B2                336     clokint procedure
                    337       entry
03B2 5F00  0000     338 	call	_clokint
03B6 0000* 
03B8 5E08  0000     339 	jp	_cpu2clk
03BC 0000* 
03BE                340     end clokint
                    341 
                    342 !*---------------------------------------------------------------------------*!
                    343 !*
                    344  *clkreti
                    345  * reti fuer Clock Kanal
                    346  *!
                    347 !*---------------------------------------------------------------------------*!
                    348  
                    349     global _reti label
                    350  
03BE                351     _clkreti procedure
                    352       entry
                    353 _reti:
03BE 2107  FFE1     354 	ld	r7, #RETI
03C2 2106  ED4D     355 	ld	r6, #%ED4D
03C6 3E76           356 	outb	@r7, rh6
03C8 3E7E           357 	outb	@r7, rl6
03CA 9E08           358 	ret
03CC                359     end _clkreti
                    360  
                    361 !*---------------------------------------------------------------------------*!
                    362 !*
                    363  *resstep
                    364  * Reset Step Kanal
                    365  *!
                    366 !*---------------------------------------------------------------------------*!
                    367  
03CC                368     _resstep procedure
                    369       entry
03CC CE03           370 	ldb	rl6, #%03
03CE 3AE6  FFAF     371 	outb	CTC0+6, rl6
03D2 D00B           372 	calr	_reti
03D4 9E08           373 	ret
03D6                374     end _resstep
                    375  
                    376 !----------------------------------------------------------------------------*!
                    377 !*
                    378  *clkstart
                    379  * Start des Clock Kanals
                    380  *!
                    381 !*---------------------------------------------------------------------------*!
                    382  
03D6                383     _clkstart procedure
                    384       entry
03D6 2107  FFB1     385 	ld	r7, #CTC1
03DA CE08           386 	ldb	rl6, #%8	!Interrupt Vektor!
03DC 3E7E           387 	outb	@r7, rl6
03DE A975           388 	inc	r7, #6		!Kanal 3!
03E0 1404  8100'    389 	ldl	rr4, #clkctc
03E4 0000' 
03E6 DFFF           390 	calr	clk1
03E8 AB71           391 	dec	r7, #2		!Kanal 2!
03EA BD63           392 clk1:	ldk	r6, #3
03EC 3A42  0670     393 	otirb	@r7, @rr4, r6
03F0 9E08           394 	ret
03F2                395     end _clkstart
                    396 end event_s

   0 errors
Assembly complete
