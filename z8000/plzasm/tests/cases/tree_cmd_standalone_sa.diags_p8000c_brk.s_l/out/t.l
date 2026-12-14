

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 	P8000-PROM (MONITOR)	Modul: p_brk
                      6 
                      7 	Bearbeiter:	J. Zabel
                      8 	Datum:		12.12.1986
                      9 	Version:	1.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_brk
                     16 -----------------------------
                     17 Dieser Modul umfasst Monitorroutinen zur Programmtestung (R, B, G, N,)
                     18 
                     19 Prozeduren
                     20 ----------
                     21 REGISTER
                     22 WR_REGBEZ1
                     23 WR_REGBEZ2
                     24 WR_WERTE1
                     25 WR_WERTE2
                     26 
                     27 SAVREG
                     28 GETREG
                     29 
                     30 BREAK
                     31 
                     32 GO
                     33 GO_NXT
                     34 GO_INT
                     35 
                     36 NEXT
                     37 NXT_INT
                     38 
                     39 RETI_CTC0_3
                     40 ==============================================================================!
                     41 
                     42 
                     43 p_brk module
                     44 
                     45 $SECTION PROM
                     46 
                     47 !anfang prom.include!
                     48 !******************************************************************************
                     49 allgemeine Vereinbarungen (Stand: 12.12.1986)
                     50 ******************************************************************************!
                     51 
                     52 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     53 externe Prozeduren und Marken
                     54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     55 
                     56   EXTERNAL
                     57 INIT_CTC0_0		procedure		!Modul p_init!
                     58 INIT_CTC0_1		procedure		!Modul p_init!
                     59 INIT_SIO0_A		procedure		!Modul p_init!
                     60 INIT_SIO0_B		procedure		!Modul p_init!
                     61 CMDLOP			procedure		!Modul p_init!
                     62 ERROR			procedure		!Modul p_init!
                     63 NMI_INT			procedure		!Modul p_init!
                     64 
                     65 PTY_INT			procedure		!Modul p_term!
                     66 PTY_ERR			procedure		!Modul p_term!
                     67 KOPPEL_INT		procedure		!Modul p_term!
                     68 INCPTR			procedure		!Modul p_term!
                     69 TYRD			procedure		!Modul p_term!
                     70 TYWR			procedure		!Modul p_term!
                     71 TYRD_UDOS_INT		procedure		!Modul p_term!
                     72 TYRD_UDOS_POL		procedure		!Modul p_term!
                     73 TYWR_UDOS_INT		procedure		!Modul p_term!
                     74 TYWR_UDOS_POL		procedure		!Modul p_term!
                     75 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     76 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     77 KP_OUTB			procedure		!Modul p_term!
                     78 KP_INB			procedure		!Modul p_term!
                     79 RD_LINE_BFF		procedure		!Modul p_term!
                     80 RD_LINE_INBFF		procedure		!Modul p_term!
                     81 WR_CRLF			procedure		!Modul p_term!
                     82 WR_MSG			procedure		!Modul p_term!
                     83 WR_OUTBFF_CR		procedure		!Modul p_term!
                     84 WR_OUTBFF		procedure		!Modul p_term!
                     85 HTOB			procedure		!Modul p_term!
                     86 BTOH16			procedure		!Modul p_term!
                     87 BTOH8			procedure		!Modul p_term!
                     88 GET_CHR			procedure		!Modul p_term!
                     89 GET_SIGN		procedure		!Modul p_term!
                     90 GET_SIGNW		procedure		!Modul p_term!
                     91 GET_SGNR		procedure		!Modul p_term!
                     92 GET_HEXZ		procedure		!Modul p_term!
                     93 GET_ADR			procedure		!Modul p_term!
                     94 GET_PAR			procedure		!Modul p_term!
                     95 RD_DATA			procedure		!Modul p_term!
                     96 GET_DATA		procedure		!Modul p_term!
                     97 WR_R5_RDDATA		procedure		!Modul p_term!
                     98 WR_OBF_RDDATA		procedure		!Modul p_term!
                     99 PUT_CHR			procedure		!Modul p_term!
                    100 PUT_3C			procedure		!Modul p_term!
                    101 PUT_2CHR		procedure		!Modul p_term!
                    102 PUT_SEGNR		procedure		!Modul p_term!
                    103 PUT_SGNR		procedure		!Modul p_term!
                    104 
                    105 DISPLAY			procedure		!Modul p_comm!
                    106 COMPARE			procedure		!Modul p_comm!
                    107 FILL			procedure		!Modul p_comm!
                    108 MOVE			procedure		!Modul p_comm!
                    109 PORT_READ		procedure		!Modul p_comm!
                    110 PORT_WRITE		procedure		!Modul p_comm!
                    111 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    112 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    113 HARD_DISK_READ		procedure		!Modul p_comm!
                    114 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    115 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    116 FLOPPY_READ		procedure		!Modul p_comm!
                    117 FLOPPY_WRITE		procedure		!Modul p_comm!
                    118 
                    119 REGISTER		procedure		!Modul p_brk!
                    120 SAVREG			procedure		!Modul p_brk!
                    121 BREAK			procedure		!Modul p_brk!
                    122 GO			procedure		!Modul p_brk!
                    123 GO_NXT			procedure		!Modul p_brk!
                    124 NEXT			procedure		!Modul p_brk!
                    125 RETI_CTC0_3		procedure		!Modul p_brk!
                    126 
                    127 TEST_			procedure		!Modul p_test!
                    128 
                    129 GET			procedure		!Modul p_gesa!
                    130 SAVE			procedure		!Modul p_gesa!
                    131 QUIT8			procedure		!Modul p_gesa!
                    132 QUIT8_RESET		procedure		!Modul p_gesa!
                    133 FLOPPY			procedure		!Modul p.gesa!
                    134 RM_GET			procedure		!Modul p_gesa!
                    135 RM_SAVE			procedure		!Modul p_gesa!
                    136 RM_QUIT			procedure		!Modul p_gesa!
                    137 
                    138 OS_BOOT			procedure		!Modul p_boot!
                    139 AUTOBOOT		procedure		!Modul p_boot!
                    140 
                    141 DISK			procedure		!Modul p_disk!
                    142 
                    143 QUIT			procedure		!Modul p_ldsd!
                    144 LOAD			procedure		!Modul p_ldsd!
                    145 MCZ_INT			procedure		!Modul p_ldsd!
                    146 MCZ_ERR			procedure		!Modul p_ldsd!
                    147 TYWR_MCZ		procedure		!Modul p_ldsd!
                    148 WOCF_MCZ		procedure		!Modul p_ldsd!
                    149 SEND			procedure		!Modul p_ldsd!
                    150 
                    151 MON16_1H		word			!Modul p.crc!
                    152 N_MON16_1H		word			!Modul p.crc!
                    153 MON16_1L		word			!Modul p.crc!
                    154 N_MON16_1L		word			!Modul p.crc!
                    155 MON16_2H		word			!Modul p.crc!
                    156 N_MON16_2H		word			!Modul p.crc!
                    157 MON16_2L		word			!Modul p.crc!
                    158 N_MON16_2L		word			!Modul p.crc!
                    159 
                    160 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    161 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    162 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    163 
                    164   EXTERNAL
                    165 RAM_ANF		ARRAY [%10 WORD]
                    166 NSP_OFF		WORD
                    167 		ARRAY [%3F WORD]	!Stackbereich!
                    168 STACK		WORD
                    169 		ARRAY [4 WORD]
                    170 _numterm	WORD 			!Anzahl der Terminals!
                    171 PTYPORT		BYTE			!Terminalkanal:
                    172 					 00 - SIO0_B (16-Bit-Teil)
                    173 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    174 					      Koppelschnittstelle!
                    175 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    176 					 betrieb ueber Koppelschnittstelle:
                    177 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    178 									leer
                    179 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    180 								  nicht leer!
                    181 		BYTE
                    182 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    183 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    184 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    185 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    186 					 gesteuerte Eingabe vom Terminal-
                    187 					 kanal!
                    188 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer ZLOAD/ZSEND!
                    189 MAXLEN		WORD			!maximale Zeilenlaenge!
                    190 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    191 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    192 		                         (Pufferlaenge)!
                    193 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    194 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    195 					 (naechster freier Platz)!
                    196 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    197 					 (naechstes auszulesende Zeichen)!
                    198 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    199 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    200 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    201 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    202 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    203 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    204 W23B4		WORD
                    205 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    206 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    207 					 schreibenden PORT-Datenwert!	
                    208 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    209 		WORD			!unbenutzt!
                    210 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    211 SVSTK		LONG
                    212 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    213 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    214 FCW_		WORD			!FCW im Registerrettungsbereich!
                    215 RF_CTR		WORD			!Merker: Refresh Control Register!
                    216 N4_		WORD			!Normalstack R14!
                    217 N5_		WORD			!Normalstack R15!
                    218 PS_		WORD			!Program-Status-Area Segment!
                    219 PO_	 	WORD			!Program-Status-Area Offset!
                    220 		WORD			!unbenutzt!
                    221 !Flags!
                    222 FLAG0	BYTE
                    223 FLAG1	BYTE
                    224 !Variablen (initialisiert bei Systemstart)!
                    225 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    226 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    227 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    228 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    229 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    230 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    231 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    232 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    233 PROMT	WORD		!Promt-Zeichen (%2000)!
                    234 !---------------------------------------------------!
                    235 !Program Status Area (initialisiert bei Systemstart)!
                    236 PSAREA
                    237 !		                    ID    FCW   PCSEG PCOFF!
                    238 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    239 		               RESERVED!
                    240 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    241 		               UNIMLEMENTED INSTRUCTIONS!
                    242 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    243 		               PRIVILEGED INSTRUCTIONS!
                    244 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    245 		               SYSTEM_CALL INSTRUCTIONS!
                    246 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    247 		               SEGMENT TRAP!
                    248 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    249 		               NONMASKABLE INTERRUPT
                    250 		               (AUTOBOOT vor erster Terminaleingabe;
                    251 		                NMI_INT nach erster Terminaleingabe)!
                    252 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    253 		               NONVECTORED INTERRUPT!
                    254 ! VECTORED INTERRUPT!
                    255 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    256 		               VECTORED INTERRUPT (ID, FCW)!
                    257 ! VI - Sprung-Tabelle (128 Eintraege) !
                    258 !		                    SEG   OFFSET!
                    259 !CTC0!
                    260 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    261 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    262 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    263 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    264 		               fuer GO bzw. NEXT!
                    265 !PIO1!
                    266 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    267 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    268 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    269 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    270 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    271 !SIO0!
                    272 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    273 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    274 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    275 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    276 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    277 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    278 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    279 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    280 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    281 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    282 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    283 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    284 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    285 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    286 !---------------------------------------------------!
                    287  
                    288 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    289 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    290 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    291 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    292 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    293 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    294 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    295 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    296 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    297 ERR_CNT		WORD	!Fehlerzaehler!
                    298 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    299 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
                    300 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    301 		                 (%0000-->nein / %FFFF-->ja)!
                    302 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    303 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    304 REM_MMU1	WORD
                    305 REM_MMU2	WORD
                    306 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    307 		ARRAY [%36 WORD] !unbenutzt!
                    308 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    309 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    310 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    311 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    312 					 (naechster freier Platz)!
                    313 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    314 			 		 naechstes auszulesende Zeichen)!
                    315 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    316 					 gesteuerte Eingabe bei Dateitransfer
                    317 					 von/zu UDOS bzw. Blocktransfer!
                    318 
                    319 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    320 System Calls
                    321 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    322 
                    323   CONSTANT
                    324 SC_SEGV			:= %01		!Modul p.term!
                    325 SC_NSEGV		:= %02		!Modul p.term!
                    326 SC_TYRD			:= %04		!Modul p.term!
                    327 SC_TYWR			:= %06		!Modul p.term!
                    328 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    329 SC_WR_CRLF		:= %0A		!Modul p.term!
                    330 SC_WR_MSG		:= %0C		!Modul p.term!
                    331 SC_BTOH16		:= %0E		!Modul p.term!
                    332 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    333 SC_BTOH8		:= %12		!Modul p.term!
                    334 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    335 SC_PUT_CHR		:= %16		!Modul p.term!
                    336 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    337 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    338 SC_CMDLOP		:= %1C		!Modul p.init!
                    339 SC_DISK			:= %1E		!Modul p.disk!
                    340 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    341 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    342 SC_FLOPPY		:= %24		!Modul p.gesa!
                    343 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    344 
                    345 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    346 spezielle ASCII-Zeichen
                    347 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    348 
                    349   CONSTANT
                    350 SOH	:= %01
                    351 STX	:= %02
                    352 ETX	:= %03
                    353 EOT	:= %04
                    354 ACK	:= %06
                    355 BEL	:= %07
                    356 BS	:= %08
                    357 LF	:= %0A
                    358 CR	:= %0D
                    359 NAK	:= %15
                    360 CAN	:= %18
                    361 ESC	:= %1B
                    362 
                    363 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    364 Hardwareadressen
                    365 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    366 
                    367   CONSTANT
                    368 
                    369 !8-Bit-Teil!
                    370 
                    371 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    372 SIO0C_B_8	:= %27
                    373 
                    374 !16-Bit-Teil!
                    375 
                    376 SIO0	:= %FF81	!Kanal A (XB1/TTY4): LOAD/SEND/QUIT;
                    377 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    378 SIO0D_A	:= SIO0 + 0
                    379 SIO0D_B	:= SIO0 + 2
                    380 SIO0C_A	:= SIO0 + 4
                    381 SIO0C_B	:= SIO0 + 6
                    382 
                    383 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    384 			 Kanal B (XB4/TTY7): unbenutzt!
                    385 SIO1D_A	:= SIO1 + 0
                    386 SIO1D_B	:= SIO1 + 2
                    387 SIO1C_A	:= SIO1 + 4
                    388 SIO1C_B	:= SIO1 + 6
                    389 
                    390 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    391 			 fuer Terminal und Kommandos "GE", "S", 
                    392 			 "Q", "QRES", "O U" und Floppytreiber
                    393 			 Kanal A: Datenausgabe
                    394 			 Kanal B: Statusausgabe/Steuerport!
                    395 PIO0D_A	:= PIO0 + 0
                    396 PIO0D_B	:= PIO0 + 2
                    397 PIO0C_A	:= PIO0 + 4
                    398 PIO0C_B	:= PIO0 + 6
                    399 
                    400 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    401 			 fuer Terminal und Kommandos "GE", "S",
                    402 			 "Q", "QRES", "O U" und Floppytreiber
                    403                          Kanal A: Dateneingabe
                    404 			 Kanal B: Statuseingabe/Steuerport!
                    405 PIO1D_A	:= PIO1 + 0
                    406 PIO1D_B	:= PIO1 + 2
                    407 PIO1C_A	:= PIO1 + 4
                    408 PIO1C_B	:= PIO1 + 6
                    409 
                    410 PIO2	:= %FFA1	!(XB5): Winchester
                    411                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    412 PIO2D_A	:= PIO2 + 0
                    413 PIO2D_B	:= PIO2 + 2
                    414 PIO2C_A	:= PIO2 + 4
                    415 PIO2C_B	:= PIO2 + 6
                    416 
                    417 CTC0	:= %FFA9
                    418 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    419 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    420 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    421 CTC0_3	:= CTC0 + 6	! Next !
                    422 
                    423 CTC1	:= %FFB1
                    424 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    425 CTC1_1	:= CTC1 + 2
                    426 CTC1_2	:= CTC1 + 4
                    427 CTC1_3	:= CTC1 + 6
                    428 
                    429 S_BNK	:= %FFC1	!SWITCH-BANK:
                    430 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    431 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    432 				=1 - Monitor PROM+RAM ausschalten
                    433 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    434 			 Bit 2: Seg. Usr.
                    435 			 Bit 3: =0 - Clear Parity
                    436 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    437 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    438 
                    439 SBREAK	:= %FFC9	!System Break Register!
                    440 NBREAK	:= %FFD1	!Normal Break Register!
                    441 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U800-Systems!
                    442 
                    443 ALL_MMU	  := %F0
                    444 STACK_MMU := %F6
                    445 DATA_MMU  := %FA
                    446 CODE_MMU  := %FC
                    447 
                    448 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    449 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    450 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    451 (INT8-Bit jeweils = 0)
                    452 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    453 
                    454   CONSTANT
                    455 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    456 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    457 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    458 
                    459 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    460 			 bzw. eines Blocktransfers von/zu UDOS!
                    461 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    462 
                    463 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    464 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    465 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    466 (INT16-Bit jeweils = 0)
                    467 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    468 
                    469   CONSTANT
                    470 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    471 
                    472 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    473 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    474 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    475 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    476 
                    477 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    478 			 bzw. eines Blocktransfers von/zu UDOS!
                    479 !ende prom.include!
                    480 
                    481 
                    482 !******************************************************************************
                    483 Prozeduren
                    484 ******************************************************************************!
                    485 
                    486 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    487 PROCEDURE REGISTER
                    488 REGISTER-Routine (Monitorkommando)
                    489 Registerinhalte anzeigen und veraendern
                    490 
                    491 Kommandoeingabe: R [ [R]0,...,[R]15; [R]L0,...,[R]L7; [R]H0,...,[R]H7;
                    492                      RR0, RR2, RR4, RR6, RR8, RR10, RR12, RR14;
                    493                      [R]PC, FC, [R]RF, [R]N4, [R]N5, [R]PS, [R]PO ]
                    494 (wenn keine Parameter angegeben, dann Anzeige aller Register)
                    495 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    496 
                    497   GLOBAL
0000                498     REGISTER procedure
                    499       entry
0000 5F00  0000*    500 	call	GET_SIGN	!rl0:=1.Zeichen ungleich Space aus INBFF!
0004 5E06  0150'    501 	jp	z, ALL_RG	!keine Parameter angegeben -->
                    502 				 alle Registerinhalte ausgeben!
0008 0A08  5252     503 	cpb	rl0, #'R'
000C EE08           504 	jr	nz, RG1		!1. Zeichen beginnt nicht mit 'R'!
                    505 
000E 5F00  0000*    506 	call	GET_CHR		!rl0 := 2. Zeichen!
0012 E653           507 	jr	z, R_ERROR	!kein weiteres Zeichen angegeben!
                    508 
0014 0A08  4646     509 	cpb	rl0, #'F'
0018 EE02           510 	jr	nz, RG1		!2. Zeichen ungleich 'F'!
                    511 
001A C152           512 	ldb	rh1,#'R'	!1. Zeichen bei 'RF'!
001C E815           513 	jr	RG6
                    514 
                    515 RG1:
001E 8D68           516 	clr	r6		!r6=0 bei 'RL'-Register!
0020 0A08  4C4C     517 	cpb	rl0, #'L'	
0024 E609           518 	jr	z, R_L
0026 A961           519 	inc	r6, #%02	!r6=2 bei 'RH'-Register!
0028 0A08  4848     520 	cpb	rl0, #'H'
002C E605           521 	jr	z, R_L
002E A963           522 	inc	r6, #%04	!r6=6 wenn nicht 'RL', 'RH' oder 'RR'-Reg.!
0030 0A08  5252     523 	cpb	rl0, #'R'
0034 EE04           524 	jr	nz, RG5		!kein 'RL', 'RH', 'RR'-Register!
0036 AB61           525 	dec	r6, #%02	!r6=4 bei 'RR'-Register!
                    526 R_L:
0038 5F00  0000*    527 	call	GET_CHR		!rl0:=naechstes Zeichen
                    528 				 (=Registernummer 0-15, 1.Zeichen)!
003C E63E           529 	jr	z, R_ERROR	!keine Registernummer angegeben!
                    530 
                    531 RG5:
003E A081           532 	ldb	rh1, rl0	!rh1:=Registerbez. (siehe R_BEZ) 1. Zeichen!
0040 5F00  0000*    533 	call	GET_CHR		!rl0 := 2. Zeichen der Registerbez.!
0044 EE01           534 	jr	nz, RG6		!2. Zeichen des Registerbezeichnung vorh.!
                    535 
0046 C820           536 	ldb	rl0, #' '	!nur einzeichige Registerbezeichnung!
                    537 RG6:
0048 A089           538 	ldb	rl1, rl0	!rl1:=Registerbez. (siehe R_BEZ) 2. Zeichen!
004A 2107  0018     539 	ld	r7, #%0018
004E 2108  0186'    540 	ld	r8, #R_BEZ + 46
0052 BB8C  0716     541 	cpdr	r1, @r8, r7, z	!Registerbez. (in r1) in Tabelle R_BEZ suchen!
0056 EE31           542 	jr	nz, R_ERROR	!Falsche Registerbezeichnung!
                    543 
0058 A981           544 	inc	r8, #%02	!r8 zeigt auf Reg.-bez.!
005A 8177           545 	add	r7, r7		!r7:= rel. Adr. bzgl. R_BEZ!
005C 0A0E  0404     546 	cpb	rl6, #%04
0060 E755           547 	jr	c, RG17		!'RL' bzw. 'RH'-Reg.!
0062 E62D           548 	jr	z, RG13		!'RR'-Reg.!
                    549 
                    550 !Schleife fuer {kein RL*, RH*, RR* - Register}!
                    551 
                    552 !ab aktuellen Register werden die Register entsprechend der Tabelle R_BEZ
                    553  abgearbeitet (Anzeige Inhalt + Dateneingabe)!
                    554 
                    555 RG8:
0064 2101  5220     556 	ld	r1, #'R '
0068 5F00  0000*    557 	call	PUT_2CHR
006C 6B00  0000*    558 	dec	OUTPTR, #1
0070 2181           559 	ld	r1, @r8
0072 5F00  0000*    560 	call	PUT_2CHR
0076 6900  0000*    561 	inc	OUTPTR, #1
007A 6175  0000*    562 	ld	r5, SV_R(r7)
007E 5F00  0000*    563 	call	WR_R5_RDDATA
0082 9E07           564 	ret	c		!'Q' eingegeben!
0084 E614           565 	jr	z, RG12
0086 2182           566 	ld	r2, @r8
0088 0B02  5043     567 	cp	r2, #'PC'
008C EE02           568 	jr	nz, RG9
008E A330           569 	res	r3, #%0
0090 E80C           570 	jr	RG11
                    571 
                    572 RG9:
0092 0B02  5246     573 	cp	r2, # 'RF'
0096 EE01           574 	jr	nz, RG10
0098 7D3B           575 	ldctl	REFRESH, r3
                    576 RG10:
009A 0B02  5347     577 	cp	r2, #'SG'
009E EE05           578 	jr	nz, RG11
00A0 0A03  0000     579 	cpb	rh3, #%0
00A4 EE02           580 	jr	nz, RG11
00A6 A0B3           581 	ldb	rh3, rl3
00A8 8CB8           582 	clrb	rl3
                    583 RG11:
00AA 6F73  0000*    584 	ld	SV_R(r7), r3
                    585 RG12:
00AE A971           586 	inc	r7, #%02
00B0 A981           587 	inc	r8, #%02
00B2 0B08  0187'    588 	cp	r8, #R_BEZ + 47
00B6 E7D6           589 	jr	c, RG8
00B8 9E08           590 	ret			!alle Register abgearbeitet!
                    591 
                    592 R_ERROR:
00BA 5E08  0000*    593 	jp	ERROR
                    594 
                    595 !Schleife fuer RR* - Register!
                    596 
                    597 !ab aktuellen Register werden alle Register in der Reihenfolge
                    598  RR0 ... RR14 abgearbeitet!
                    599 
                    600 RG13:
00BE 0B08  0176'    601 	cp	r8, #R_BEZ + 30
00C2 EFFB           602 	jr	nc, R_ERROR
                    603 
00C4 0A09  2020     604 	cpb	rl1, #' '
00C8 E602           605 	jr	z, RG14		!einzeichige Registerbezeichnung!
00CA A710           606 	bit	r1, #%0
00CC E801           607 	jr	RG_ERR
                    608 RG14:
00CE A718           609 	bit	r1, #%08
                    610 RG_ERR:
00D0 EEF4           611 	jr	nz, R_ERROR	!Registerbezeichnung nicht gerade (0-14)!
                    612 RG15:
00D2 2101  5252     613 	ld	r1, #'RR'
00D6 5F00  0000*    614 	call	PUT_2CHR
00DA 2181           615 	ld	r1, @r8
00DC 5F00  0000*    616 	call	PUT_2CHR
00E0 6900  0000*    617 	inc	OUTPTR, #1
00E4 6175  0000*    618 	ld	r5, SV_R(r7)
00E8 5F00  0000*    619 	call	BTOH16
00EC 6175  0002*    620 	ld	r5, SV_R + 2(r7)
00F0 5F00  0000*    621 	call	WR_R5_RDDATA
00F4 9E07           622 	ret	c		!'Q' eingegeben!
00F6 E604           623 	jr	z, RG16
00F8 6F72  0000*    624 	ld	SV_R(r7), r2
00FC 6F73  0002*    625 	ld	SV_R + 2(r7), r3
                    626 RG16:
0100 A973           627 	inc	r7, #%04
0102 A983           628 	inc	r8, #%04
0104 0B08  0177'    629 	cp	r8, #R_BEZ + 31
0108 E7E4           630 	jr	c, RG15
010A 9E08           631 	ret			!alle Register abgearbeitet!
                    632 
                    633 !Schleife fuer RL* bzw. RH* - Register!
                    634 
                    635 !ab aktuellen Register werden alle Register in der Reihenfolge
                    636  RH0, RL0,...,RH7, RL7 abgearbeitet!
                    637 
                    638 RG17:
010C 0B08  0168'    639 	cp	r8, #R_BEZ + 16
0110 EFD4           640 	jr	nc, R_ERROR
                    641 
0112 8D64           642 	test	r6
0114 EE01           643 	jr	nz, RG18
0116 A970           644 	inc	r7, #1
                    645 RG18:
0118 6161  0188'    646 	ld	r1, R_LH(r6)	!r1:=Registerbezeichnung (RH bzw. RL)!
011C 5F00  0000*    647 	call	PUT_2CHR
0120 2181           648 	ld	r1, @r8
0122 5F00  0000*    649 	call	PUT_2CHR
0126 607D  0000*    650 	ldb	rl5, SV_R(r7)
012A 5F00  0000*    651 	call	BTOH8
012E 6900  0000*    652 	inc	OUTPTR, #1
0132 5F00  0000*    653 	call	WR_OBF_RDDATA
0136 9E07           654 	ret	c
0138 E602           655 	jr	z, RG19
013A 6E7B  0000*    656 	ldb	SV_R(r7), rl3
                    657 RG19:
013E A970           658 	inc	r7, #1
0140 AB61           659 	dec	r6, #%02
0142 E6EA           660 	jr	z, RG18
0144 A963           661 	inc	r6, #%04
0146 A981           662 	inc	r8, #%02
0148 0B08  0168'    663 	cp	r8, #R_BEZ + 16
014C E7E5           664 	jr	c, RG18
014E 9E08           665 	ret			!alle Register angegeben!
                    666 
                    667 !Alle Registerinhalte anzeigen!
                    668 
                    669 ALL_RG:
0150 DFE3           670 	calr	WR_REGBEZ1
0152 DFBD           671 	CALR	WR_WERTE1
0154 DFC5           672 	CALR	WR_REGBEZ2
0156 E85A           673 	jr	WR_WERTE2
0158                674     end REGISTER
                    675 
                    676 !Registerbezeichnungen!
                    677 
                    678   INTERNAL
0158 30  20  31     679 R_BEZ	 ARRAY [* BYTE] := '0 1 2 3 4 5 6 7 8 9 101112131415SGPCFCRFN4N5PSPO'
015B 20  32  20  
015E 33  20  34  
0161 20  35  20  
0164 36  20  37  
0167 20  38  20  
016A 39  20  31  
016D 30  31  31  
0170 31  32  31  
0173 33  31  34  
0176 31  35  53  
0179 47  50  43  
017C 46  43  52  
017F 46  4E  34  
0182 4E  35  50  
0185 53  50  4F  
0188 52  4C  52     680 R_LH ARRAY [* BYTE] := 'RLRH'
018B 48  
                    681 
                    682 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    683 PROCEDURE WR_REGBEZ1
                    684 Ausgabe der Registerbezeichnungen 1. Zeile
                    685 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    686 
                    687   INTERNAL
018C                688     WR_REGBEZ1 procedure
                    689       entry
018C BD0C           690 	ldk	r0, #%0C
018E 2104  0158'    691 	ld	r4, #R_BEZ
0192 BD68           692 	ldk	r6, #%08
0194 2108  0176'    693 	ld	r8, #R_BEZ + 30
                    694 L_B1:
0198 6103  0000*    695 	ld	r3, OUTPTR
019C 4C35  0000*    696 	ldb	OUTBFF(r3), #'R'
01A0 5252  
                    697 L_B2:
01A2 6900  0000*    698 	inc	OUTPTR, #1
01A6 2141           699 	ld	r1, @r4
01A8 5F00  0000*    700 	call	PUT_2CHR
01AC AB00           701 	dec	r0, #1
01AE 5E06  0000*    702 	jp	z, WR_OUTBFF_CR
01B2 AB60           703 	dec	r6, #1
01B4 EE01           704 	jr	nz, L_B3
01B6 A184           705 	ld	r4, r8
                    706 L_B3:
01B8 A941           707 	inc	r4, #%02
01BA 0B06  0000     708 	cp	r6, #0
01BE EA03           709 	jr	gt, L_B4
01C0 6903  0000*    710 	inc	OUTPTR, #%04
01C4 E8EE           711 	jr	L_B2
                    712 L_B4:
01C6 6901  0000*    713 	inc	OUTPTR, #%02
01CA E8E6           714 	jr	L_B1
01CC                715     end WR_REGBEZ1
                    716 
                    717 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    718 PROCEDURE WR_REGBEZ2
                    719 Ausgabe der Registerbezeichnungen 2. Zeile
                    720 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    721 
                    722   INTERNAL
01CC                723     WR_REGBEZ2 procedure
                    724       entry
01CC BD0C           725 	ldk	r0, #%0C
01CE 2104  0168'    726 	ld	r4, #R_BEZ + 16
01D2 2108  017E'    727 	ld	r8, #R_BEZ + 38
01D6 BD68           728 	ldk	r6, #%08
01D8 E8DF           729 	jr	L_B1
01DA                730     end WR_REGBEZ2
                    731  
                    732 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    733 PROCEDURE WR_WERTE1
                    734 Ausgabe der Registerwerte 1. Zeile
                    735 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    736 
                    737   INTERNAL
01DA                738     WR_WERTE1 procedure
                    739       entry
01DA BD2C           740 	ldk	r2, #%0C
01DC 2106  0000*    741 	ld	r6, #SV_R
01E0 BD88           742 	ldk	r8, #%08
01E2 210A  0002*    743 	ld	r10, #SVSTK + 2
                    744 L_W1:
01E6 2165           745 	ld	r5, @r6
01E8 5F00  0000*    746 	call	BTOH16
01EC AB20           747 	dec	r2, #1
01EE 5E06  0000*    748 	jp	z, WR_OUTBFF_CR
01F2 AB80           749 	dec	r8, #1
01F4 EE01           750 	jr	nz, L_W2
01F6 A1A6           751 	ld	r6, r10
                    752 L_W2:
01F8 A961           753 	inc	r6, #%02
01FA 0B08  0000     754 	cp	r8, #0
01FE EA03           755 	jr	gt, L_W3
0200 6902  0000*    756 	inc	OUTPTR, #%03
0204 E8F0           757 	jr	L_W1
                    758 L_W3:
0206 6900  0000*    759 	inc	OUTPTR, #1
020A E8ED           760 	jr	L_W1
020C                761     end WR_WERTE1
                    762 
                    763 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    764 PROCEDURE WR_WERTE2
                    765 Ausgabe der Registerwerte 2. Zeile
                    766 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    767 
                    768   INTERNAL
020C                769     WR_WERTE2 procedure
                    770       entry
020C BD2C           771 	ldk	r2, #%0C
020E 2106  0010*    772 	ld	r6, #SV_R + %10
0212 BD88           773 	ldk	r8, #%08
0214 210A  0000*    774 	ld	r10, #RF_CTR
0218 E8E6           775 	jr	L_W1
021A                776     end WR_WERTE2
                    777 
                    778 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    779 PROCEDURE SAVREG
                    780 Registerrettung
                    781 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    782 
                    783   GLOBAL
021A                784     SAVREG procedure
                    785       entry
021A 5D0E  0000*    786 	ldl	RR14_V, rr14	!ORIGINAL STACKWERTE IN SAV BEREICH UMLADEN!
021E 540E  0000*    787 	ldl	rr14, SVSTK
0222 31F0  0000     788 	ld	r0, r15(#0)	!IDENTIFIER LADEN!
0226 6F00  0004*    789 	ld	RR14_V + 4, r0
022A 31F0  0002     790 	ld	r0, r15(#%2)	!FCW LADEN!
022E 6F00  0000*    791 	ld	FCW_, r0
0232 31F0  0004     792 	ld	r0, r15(#%4)	!SEGMENTADRESSE LADEN!
0236 6F00  0000*    793 	ld	PC_SEG, r0
023A 31F0  0006     794 	ld	r0, r15(#%6)	!OFFSET LADEN!
023E 6F00  0000*    795 	ld	PC_OFF, r0
0242 7F01           796 	sc	#SC_SEGV
0244 7D06           797 	ldctl	r0, NSPSEG 
                    798 	
0246 7F02           799 	sc	#SC_NSEGV
0248 6F00  0002*    800 	ld	RF_CTR + 2, r0
024C 7D07           801 	ldctl	r0, NSPOFF
                    802 	
024E 6F00  0004*    803 	ld	RF_CTR + 4, r0
0252 7F01           804 	sc	#SC_SEGV
0254 7D04           805 	ldctl	r0, PSAPSEG 
                    806 	
0256 7F02           807 	sc	#SC_NSEGV
0258 6F00  0000*    808 	ld	PS_, r0
025C 7DF5           809 	ldctl	r15, PSAP
                    810 	
025E 6F0F  0000*    811 	ld	PO_, r15
0262 7DF3           812 	ldctl	r15, REFRESH
                    813 	
0264 6F0F  0000*    814 	ld	RF_CTR, r15
0268 210F  0002*    815 	ld	r15, #SV_R + 2
026C 1CF9  010C     816 	ldm	@r15, r1, #%0D	!REGISTERWERTE RETTEN!
0270 540E  0000*    817 	ldl	rr14, RR14_V
0274 9E08           818 	ret	
0276                819     end SAVREG
                    820  
                    821 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    822 PROCEDURE GETREG
                    823 Register-Lade-Routine
                    824 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    825 
                    826   INTERNAL
0276                827     GETREG procedure
                    828       entry
0276 5D0E  0000*    829 	ldl	RR14_V, rr14
027A 540E  0000*    830 	ldl	rr14, SVSTK
027E ABF7           831 	dec	r15, #%08
0280 6101  0000*    832 	ld	r1, W23B4
0284 33F1  0000     833 	ld	r15(#%0000), r1
0288 6101  0000*    834 	ld	r1, FCW_
028C 33F1  0002     835 	ld	r15(#%0002), r1
0290 6101  0000*    836 	ld	r1, PC_SEG
0294 33F1  0004     837 	ld	r15(#%0004), r1
0298 6101  0000*    838 	ld	r1, PC_OFF
029C 33F1  0006     839 	ld	r15(#%0006), r1
02A0 6101  0000*    840 	ld	r1, N4_
02A4 7F01           841 	sc	#SC_SEGV
02A6 7D1E           842 	ldctl	NSPSEG, r1
02A8 7F02           843 	sc	#SC_NSEGV
02AA 6101  0000*    844 	ld	r1, N5_
02AE 7D1F           845 	ldctl	NSP, r1
02B0 6101  0000*    846 	ld	r1, PS_
02B4 7F01           847 	sc	#SC_SEGV
02B6 7D1C           848 	ldctl	PSAPSEG, r1
02B8 7F02           849 	sc	#SC_NSEGV
02BA 6101  0000*    850 	ld	r1, PO_
02BE 7D1D           851 	ldctl	PSAPOFF, r1
02C0 210F  0000*    852 	ld	r15, #SV_R
02C4 1CF1  000D     853 	ldm	r0, @r15, #%0E
02C8 540E  0000*    854 	ldl	rr14, RR14_V
02CC 9E08           855 	ret	
02CE                856     end GETREG
                    857 
                    858 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    859 PROCEDURE BREAK
                    860 BREAKPOINT-Routine (Monitorkommando)
                    861 Setzen bzw. Loeschen eines Unterbrechungspunktes
                    862 
                    863 Kommandoeingabe: B [<segnr>offset [count]]
                    864                    (BREAK-Adresse Schleifenanzahl)
                    865 (wird kein Parameter angegeben, wird Unterbrechungspunkt geloescht)
                    866 Fehler, wenn Unterbrechungspunkt nicht im RAM liegt
                    867 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    868 
                    869   GLOBAL
02CE                870     BREAK procedure
                    871       entry
02CE 5402  0000*    872 	ldl	rr2, B_ADR_S	!rr2:=BREAK-Adresse!
02D2 6101  0000*    873 	ld	r1, B_WORD	!r1:=urspruenglicher Inhalt auf BREAK-Adresse!
02D6 7F01           874 	sc	#SC_SEGV
02D8 2F21           875 	ld	@r2, r1		!BREAK_WORD ZURUECKLADEN!
02DA 7F02           876 	sc	#SC_NSEGV
                    877 
02DC 4D08  0000*    878 	clr	B_ADR_S		!BREAK-Adresse loeschen!
02E0 4D08  0000*    879 	clr	B_ADR_O
02E4 4D08  0000*    880 	clr	B_WORD
                    881 
02E8 4D05  0000*    882 	ld	NXTCTR, #1	!IMPLIZIT 1 ALS Schleifenzaehler FESTLEGEN!
02EC 0001  
02EE 5F00  0000*    883 	call	GET_SIGN	!rl0:=1. Zeichen ungleich Space nach 
                    884 				 naechstem Space im Eingabepuffer INBFF!
02F2 9E06           885 	RET	Z		!RUECKSPRUNG WENN kein Parameter angegeben!
                    886 
02F4 5F00  0000*    887 	call	GET_ADR		!rr2 := BREAK_ADRESSE !
02F8 9424           888 	ldl	rr4, rr2
02FA E606           889 	jr	z, BR1		!Schleifenzaehler NICHT ANGEGEBEN!
                    890 
02FC 5F00  0000*    891 	call	GET_HEXZ	!r3:=Schleifenanzahl!
0300 8D34           892 	test	r3
0302 E602           893 	jr	z, BR1		!angegebene Schleifenanzahl=0!
                    894 
0304 6F03  0000*    895 	ld	NXTCTR, r3	!eingegebene Schleifenanzahl in Schleifen-
                    896 				 zaehler NXTCTR laden!
                    897 
                    898 BR1:
0308 9442           899 	ldl	rr2, rr4
030A A330           900 	res	r3, #%00	!rr2:=gerade BREAK-Adresse!
030C 5D02  0000*    901 	ldl	B_ADR_S, rr2	!BREAK_ADRESSE RETTEN!
0310 6101  0000*    902 	ld	r1, B_CODE	!Unterbrechungscode!
0314 7F01           903 	sc	#SC_SEGV
0316 2D21           904 	ex	r1, @r2		!r1:=Inhalt auf der BREAK-Adresse;
                    905 				 BREAK-Adresse mit Unterbrechungscode laden!
0318 A114           906 	ld	r4, r1
031A 2121           907 	ld	r1, @r2
031C 7F02           908 	sc	#SC_NSEGV
031E 6F04  0000*    909 	ld	B_WORD, r4	!urspruenglichen Inhalt auf BREAK-Adr. retten!
0322 4B01  0000*    910 	cp	r1, B_CODE	!wurde Unterbrechungscode auf BREAK-Adresse
                    911 				 eingetragen, d.h. liegt BREAK-Adr. im RAM?!
0326 9E06           912 	ret	z		!ja!
                    913 	
0328 4D05  0000*    914 	ld	NXTCTR, #1
032C 0001  
032E 4D08  0000*    915 	clr	B_ADR_S		!BREAK-Adresse loeschen!
0332 4D08  0000*    916 	clr	B_ADR_O
0336 4D08  0000*    917 	clr	B_WORD
033A 5E08  0000*    918 	jp	ERROR		!BREAK-Adresse liegt nicht im RAM!
033E                919     end BREAK
                    920 
                    921 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    922 PROCEDURE GO
                    923 GO-Routine (Monitorkommando)
                    924 Programmabarbeitung bei eingegebener Ansprungadresse bzw. beim
                    925 aktuellen PC-Stand starten
                    926 
                    927 Kommandoeingabe: GO [<segnr>offset]
                    928                    (Ansprungadresse)
                    929 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    930 
                    931   GLOBAL
033E                932     GO procedure
                    933       entry
033E 5F00  0000*    934 	call	GET_SIGN	!rl0:=1.Zeichen ungleich Space nach naechstem
                    935 				 Space im Eingabepuffer INBFF!
0342 E605           936 	jr	z, GO_PC	!keine Ansprungadresse vorhanden!
                    937 
0344 5F00  0000*    938 	call	GET_ADR		!rr2:=Ansprungadresse!
0348 A330           939 	res	r3, #%00	!Adresse muss gerade sein!
034A 5D02  0000*    940 	ldl	PC_SEG, rr2	!PC_SEG/PC_OFF := Ansprungadresse!
                    941 
                    942 GO_PC:
034E 5402  0000*    943 	ldl	rr2, PC_SEG	!rr2:=Startadresse!
0352 5002  0000*    944 	cpl	rr2, B_ADR_S	!=BREAK-Adresse?!
0356 E606           945 	jr	z, GO_NXT	!ja!
                    946 
0358 D072           947 	calr	GETREG		!Register laden!
035A 540E  0000*    948 	ldl	rr14, SVSTK
035E ABF7           949 	dec	r15, #8
0360 7F01           950 	sc	#SC_SEGV
0362 7B00           951 	iret			!Programm starten!
0364                952     end GO
                    953 	
                    954 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    955 PROCEDURE GO_NXT
                    956 Abarbeitung des naechsten Befehls, wenn auf diesem Befehl Unterbrechungspunkt
                    957 steht
                    958 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    959 
                    960   GLOBAL
0364                961     GO_NXT procedure
                    962       entry
0364 5402  0000*    963 	ldl	rr2, B_ADR_S	!rr2:=BREAK-Adresse!
0368 6101  0000*    964 	ld	r1, B_WORD	!r1:=urspruenglicher Inhalt der BREAK-Adresse!
036C 7F01           965 	sc	#SC_SEGV
036E 2F21           966 	ld	@r2, r1		!BREAK-Inhalt wird zurueckgeladen, um den
                    967 				 Befehl abarbeiten zu koennen!
0370 7F02           968 	sc	#SC_NSEGV
0372 2102  03BC'    969 	ld	r2, #GO_INT	!Adresse der VI-Routine:
                    970 				 Interrup erfolgt nach Abarbeitung des Befehls;
                    971 				 in der GO_INT - Routine wird dann der Unter-
                    972 				 brechungspunkt wieder gesetzt!
                    973 
                    974 G2:
0376 7C01           975 	di	vi
                    976 	
0378 6F02  0002*    977 	ld	VI_CTC0_3+2, r2	!Adresse der VI-Routine eintragen!
037C D084           978 	calr	GETREG		!REGISTER ZURUECKLADEN!
037E 540E  0000*    979 	ldl	rr14, SVSTK
0382 ABF7           980 	dec	r15, #8
0384 7F01           981 	sc	#SC_SEGV
0386 93E1           982 	push	@r14, r1
0388 31E1  0004     983 	ld	r1, r14(#%0004)	!FCW_V AUS DEM STACK LADEN!
038C 7F02           984 	sc	#SC_NSEGV
038E 6F01  0000*    985 	ld	FCW_V, r1
0392 0501  1000     986 	or	r1, #%1000	!VIE BIT IM FCW SETZEN!
0396 7F01           987 	sc	#SC_SEGV
0398 33E1  0004     988 	ld	r14(#%0004), r1
039C 7F02           989 	sc	#SC_NSEGV
                    990 
                    991 !CTC als Zaehler programmieren - Interrupt nach Abarbeitung des kommenden
                    992 Befehls im zu testenden Programm!
039E 8C98           993 	CLRB	RL1
03A0 3A96  FFA9     994 	OUTB	CTC0_0, RL1	!Interruptvektor in den CTC laden!
03A4 C9C7           995 	LDB	RL1, #%C7	!Zaehlermode!
03A6 3A96  FFAF     996 	OUTB	CTC0_3, RL1
03AA 6101  0000*    997 	LD	R1, STKCTR	!4 Stackoperationen!
03AE 3A96  FFAF     998 	OUTB	CTC0_3,RL1	!Zeitkonstante!
                    999 
03B2 7D12          1000 	ldctl	r1, FCW
03B4 A51F          1001 	set	r1, #%0F	!SEG BIT IM FCW SETZEN!
03B6 7D1A          1002 	ldctl	FCW, r1
                   1003 	
03B8 97E1          1004 	pop	r1, @r14
03BA 7B00          1005 	iret			!Programmstart!
03BC               1006     end GO_NXT
                   1007 
                   1008 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1009 PROCEDURE GO_INT
                   1010 VI-Routine fuer GO
                   1011 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1012 
                   1013   INTERNAL
03BC               1014     GO_INT procedure
                   1015       entry
03BC 93F2          1016 	push	@r15, r2
03BE 93F1          1017 	push	@r15, r1
03C0 DFB1          1018 	calr	RETI_CTC0_3	!Interruptquelle ausschalten!
03C2 5402  0000*   1019 	ldl	rr2, B_ADR_S
03C6 6101  0000*   1020 	ld	r1, B_CODE
03CA 7F01          1021 	sc	#SC_SEGV
03CC 2F21          1022 	ld	@r2, r1		!Unterbrechungspunkt wieder setzen!
03CE 7F02          1023 	sc	#SC_NSEGV
03D0 670C  0000*   1024 	bit	FCW_V, #%0C
03D4 EE05          1025 	jr	nz, G_VIE	!VIE BIT GESETZT ? !
03D6 31F2  0006    1026 	ld	r2, r15(#%6)
03DA A32C          1027 	res	r2, #%0C
03DC 33F2  0006    1028 	ld	r15(#%0006), r2
                   1029 G_VIE:
03E0 97F1          1030 	pop	r1, @r15
03E2 97F2          1031 	pop	r2, @r15
03E4 7F01          1032 	sc	#SC_SEGV
03E6 7B00          1033 	iret	
                   1034 	
03E8               1035     end GO_INT
                   1036  
                   1037 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1038 PROCEDURE NEXT
                   1039 NEXT-Routine (Monitorkommando)
                   1040 Abarbeitung einer bestimmten Anzahl von Befehlen
                   1041 
                   1042 Kommandoeingabe: N [count]
                   1043                    (Anzahl der Befehle (implizit %1))
                   1044 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1045 
                   1046   GLOBAL
03E8               1047     NEXT procedure
                   1048       entry
03E8 6402  0000*   1049 	setb	FLAG1, #%02	!Next-Betrieb!
                   1050 				!dient in Kommandoeingabeschleife zur Kenn-
                   1051 				 zeichnung, ob letztes Kommando NEXT-Kommando
                   1052 				 war; wenn ja, kann Next-Kommando durch
                   1053 				 Eingabe von nur CR wiederholt werden!
                   1054 
03EC 5F00  0000*   1055 	call	GET_SIGN	!rl0:=1. Zeichen ungleich Space nach dem
                   1056 				 naechsten Space im Eingabepuffer INBFF!
03F0 E604          1057 	jr	z, N1		!keine Anzahl eingegeben!
                   1058 	
03F2 5F00  0000*   1059 	call	GET_HEXZ	!r3:=Anzahl der Befehle!	
03F6 8D34          1060 	test	r3
03F8 EE01          1061 	jr	nz, N2		!ungleich 0!
                   1062 
                   1063 N1:
03FA BD31          1064 	LDK	R3, #1		!implizit Einzelschrittbetrieb, wenn keine
                   1065 				 Anzahl bzw. Anzahl=0 eingegeben wurde!
                   1066 N2:
03FC 6F03  0000*   1067 	ld	NXTCTR, r3	!Befehlszaehler!
                   1068 N3:
0400 2102  041A'   1069 	ld	r2, #NXT_INT	!Adresse der VI-Routine!
                   1070 				!Interrupt erfolgt nach Abarbeitung des
                   1071 				 naechsten Befehls des zu testenden Programms!
0404 5404  0000*   1072 	ldl	rr4, B_ADR_S	!rr4:=BREAK-Adresse!
0408 5004  0000*   1073 	cpl	rr4, PC_SEG	!=Adresse des naechsten Befehls?!	
040C EEB4          1074 	jr	nz, G2		!nein!
                   1075 
040E 6101  0000*   1076 	ld	r1, B_WORD
0412 7F01          1077 	sc	#SC_SEGV
0414 2F41          1078 	ld	@r4, r1		!ehemaligen Inhalt der BREAK-Adresse zurueck-
                   1079 				 laden, um Befehl abarbeiten zu koennen
                   1080 				 (Unterbrechungspunkt wird nach Abarbeitung des
                   1081 				 Befehls in VI-Routine NXT_INT wieder gesetzt)!
0416 7F02          1082 	sc	#SC_NSEGV
0418 E8AE          1083 	jr	G2
041A               1084     end NEXT
                   1085 
                   1086 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1087 PROCEDURE NXT_INT
                   1088 VI-Routine fuer NEXT
                   1089 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1090 
                   1091   INTERNAL
041A               1092     NXT_INT procedure
                   1093       entry
041A 5D0E  0000*   1094 	ldl	SVSTK, rr14
041E 210F  0000*   1095 	ld	r15, #STACK
0422 6F00  0000*   1096 	ld	SV_R, r0
0426 D107          1097 	calr	SAVREG		!Register retten!
0428 6907  0002*   1098 	inc	SVSTK + 2, #8
042C DFE7          1099 	calr	RETI_CTC0_3	!Interrupt-Quelle loeschen!
042E 5402  0000*   1100 	ldl	rr2, B_ADR_S
0432 6101  0000*   1101 	ld	r1, B_CODE
0436 7F01          1102 	sc	#SC_SEGV
0438 2F21          1103 	ld	@r2, r1		!Unterbrechungspunkt wieder setzen!
043A 7F02          1104 	sc	#SC_NSEGV
043C 670C  0000*   1105 	bit	FCW_V, #%0C
0440 EE02          1106 	jr	nz, N_I
0442 630C  0000*   1107 	res	FCW_, #%0C
                   1108 N_I:				!AUSGABE DER REGISTERBEZEICHNUNGEN UND WERTE!
0446 D15E          1109 	calr	WR_REGBEZ1
0448 D138          1110 	calr	WR_WERTE1
044A D140          1111 	calr	WR_REGBEZ2
044C D121          1112 	calr	WR_WERTE2
044E 6B00  0000*   1113 	dec	NXTCTR, #1	!DURCHLAUFZAEHLER DEKREMENTIEREN!
0452 EED6          1114 	jr	nz, N3		!NAECHSTEN BEFEHL ABARBEITEN!
                   1115 
0454 4D05  0000*   1116 	ld	NXTCTR, #1	!Einzelschrittbetrieb bei Eingabe von nur CR
0458 0001  
                   1117 				 in Kommandoeingabeschleife!
045A 7C05          1118 	ei	vi
045C 5E08  0000*   1119 	jp	CMDLOP
0460               1120     end NXT_INT
                   1121 
                   1122 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1123 PROCEDURE RETI_CTC0_3
                   1124 Interruptquelle (CTC0_3) loeschen
                   1125 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1126 
                   1127   GLOBAL
0460               1128     RETI_CTC0_3 procedure
                   1129       entry
0460 C9ED          1130 	LDB	RL1, #%ED	!U880-RETI (ED4D) ausgeben!
0462 3A96  FFE1    1131 	OUTB	RETI_P, RL1
0466 C94D          1132 	LDB	RL1, #%4D
0468 3A96  FFE1    1133 	OUTB	RETI_P, RL1
046C C903          1134 	LDB	RL1, #%03
046E 3A96  FFAF    1135 	OUTB	CTC0_3, RL1	!CTC-Kanal ruecksetzen!
0472 9E08          1136 	ret	
0474               1137     end RETI_CTC0_3
                   1138 
                   1139 END p_brk

   0 errors
Assembly complete
