

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1987
                      5 	P8000-PROM (MONITOR)	Modul: p_init
                      6 
                      7 	Bearbeiter:	J. Zabel
                      8 	Datum:		15.04.1987
                      9 	Version:	2.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_init
                     16 ------------------------------
                     17 Dieser Modul umfasst:
                     18 - die U8000-Initialisierung, 
                     19 - den Test und die Initialisierung der Koppelschnittstelle 
                     20   (fuer Terminalbetrieb ueber SIO0_B des 8-Bit-Teils und Dateitransfer 
                     21   von/zu UDOS und Blocktransfer zur Floppy), 
                     22 - falls die Koppelschnittstelle inaktiv ist, die Initialisierung des seriellen
                     23   Kanals fuer das Terminal (SIO0_B),
                     24 - die Initialisierung des seriellen Kanals fuer das LOAD/SEND-System (SIO0_A),
                     25 - die Initialisierung des Arbeitsspeichers,
                     26 - die Ausgabe der Systemmeldung und
                     27 - die Kommandoeingabeschleife.
                     28 
                     29 Prozeduren
                     30 ----------
                     31 ENTRY_
                     32 CMDLOP
                     33 INIT_CTC0_0
                     34 INIT_CTC0_1
                     35 INIT_SIO0_A
                     36 INIT_SIO0_B
                     37 ERROR
                     38 UINSTR_ERR
                     39 PINSTR_ERR
                     40 SC_ENTRY
                     41 MMU_ERR
                     42 NMI_INT
                     43 NVI_INT
                     44 VI_ERR
                     45 ==============================================================================!
                     46 
                     47 
                     48 p_init module
                     49 
                     50 $SECTION PROM
                     51 
                     52 !anfang prom.include!
                     53 !******************************************************************************
                     54 allgemeine Vereinbarungen (Stand: 12.12.1986)
                     55 ******************************************************************************!
                     56 
                     57 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     58 externe Prozeduren und Marken
                     59 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     60 
                     61   EXTERNAL
                     62 INIT_CTC0_0		procedure		!Modul p_init!
                     63 INIT_CTC0_1		procedure		!Modul p_init!
                     64 INIT_SIO0_A		procedure		!Modul p_init!
                     65 INIT_SIO0_B		procedure		!Modul p_init!
                     66 CMDLOP			procedure		!Modul p_init!
                     67 ERROR			procedure		!Modul p_init!
                     68 NMI_INT			procedure		!Modul p_init!
                     69 
                     70 PTY_INT			procedure		!Modul p_term!
                     71 PTY_ERR			procedure		!Modul p_term!
                     72 KOPPEL_INT		procedure		!Modul p_term!
                     73 INCPTR			procedure		!Modul p_term!
                     74 TYRD			procedure		!Modul p_term!
                     75 TYWR			procedure		!Modul p_term!
                     76 TYRD_UDOS_INT		procedure		!Modul p_term!
                     77 TYRD_UDOS_POL		procedure		!Modul p_term!
                     78 TYWR_UDOS_INT		procedure		!Modul p_term!
                     79 TYWR_UDOS_POL		procedure		!Modul p_term!
                     80 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     81 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     82 KP_OUTB			procedure		!Modul p_term!
                     83 KP_INB			procedure		!Modul p_term!
                     84 RD_LINE_BFF		procedure		!Modul p_term!
                     85 RD_LINE_INBFF		procedure		!Modul p_term!
                     86 WR_CRLF			procedure		!Modul p_term!
                     87 WR_MSG			procedure		!Modul p_term!
                     88 WR_OUTBFF_CR		procedure		!Modul p_term!
                     89 WR_OUTBFF		procedure		!Modul p_term!
                     90 HTOB			procedure		!Modul p_term!
                     91 BTOH16			procedure		!Modul p_term!
                     92 BTOH8			procedure		!Modul p_term!
                     93 GET_CHR			procedure		!Modul p_term!
                     94 GET_SIGN		procedure		!Modul p_term!
                     95 GET_SIGNW		procedure		!Modul p_term!
                     96 GET_SGNR		procedure		!Modul p_term!
                     97 GET_HEXZ		procedure		!Modul p_term!
                     98 GET_ADR			procedure		!Modul p_term!
                     99 GET_PAR			procedure		!Modul p_term!
                    100 RD_DATA			procedure		!Modul p_term!
                    101 GET_DATA		procedure		!Modul p_term!
                    102 WR_R5_RDDATA		procedure		!Modul p_term!
                    103 WR_OBF_RDDATA		procedure		!Modul p_term!
                    104 PUT_CHR			procedure		!Modul p_term!
                    105 PUT_3C			procedure		!Modul p_term!
                    106 PUT_2CHR		procedure		!Modul p_term!
                    107 PUT_SEGNR		procedure		!Modul p_term!
                    108 PUT_SGNR		procedure		!Modul p_term!
                    109 
                    110 DISPLAY			procedure		!Modul p_comm!
                    111 COMPARE			procedure		!Modul p_comm!
                    112 FILL			procedure		!Modul p_comm!
                    113 MOVE			procedure		!Modul p_comm!
                    114 PORT_READ		procedure		!Modul p_comm!
                    115 PORT_WRITE		procedure		!Modul p_comm!
                    116 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    117 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    118 HARD_DISK_READ		procedure		!Modul p_comm!
                    119 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    120 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    121 FLOPPY_READ		procedure		!Modul p_comm!
                    122 FLOPPY_WRITE		procedure		!Modul p_comm!
                    123 
                    124 REGISTER		procedure		!Modul p_brk!
                    125 SAVREG			procedure		!Modul p_brk!
                    126 BREAK			procedure		!Modul p_brk!
                    127 GO			procedure		!Modul p_brk!
                    128 GO_NXT			procedure		!Modul p_brk!
                    129 NEXT			procedure		!Modul p_brk!
                    130 RETI_CTC0_3		procedure		!Modul p_brk!
                    131 
                    132 TEST_			procedure		!Modul p_test!
                    133 
                    134 GET			procedure		!Modul p_gesa!
                    135 SAVE			procedure		!Modul p_gesa!
                    136 QUIT8			procedure		!Modul p_gesa!
                    137 QUIT8_RESET		procedure		!Modul p_gesa!
                    138 FLOPPY			procedure		!Modul p.gesa!
                    139 RM_GET			procedure		!Modul p_gesa!
                    140 RM_SAVE			procedure		!Modul p_gesa!
                    141 RM_QUIT			procedure		!Modul p_gesa!
                    142 
                    143 OS_BOOT			procedure		!Modul p_boot!
                    144 AUTOBOOT		procedure		!Modul p_boot!
                    145 
                    146 DISK			procedure		!Modul p_disk!
                    147 
                    148 QUIT			procedure		!Modul p_ldsd!
                    149 LOAD			procedure		!Modul p_ldsd!
                    150 MCZ_INT			procedure		!Modul p_ldsd!
                    151 MCZ_ERR			procedure		!Modul p_ldsd!
                    152 TYWR_MCZ		procedure		!Modul p_ldsd!
                    153 WOCF_MCZ		procedure		!Modul p_ldsd!
                    154 SEND			procedure		!Modul p_ldsd!
                    155 
                    156 MON16_1H		word			!Modul p.crc!
                    157 N_MON16_1H		word			!Modul p.crc!
                    158 MON16_1L		word			!Modul p.crc!
                    159 N_MON16_1L		word			!Modul p.crc!
                    160 MON16_2H		word			!Modul p.crc!
                    161 N_MON16_2H		word			!Modul p.crc!
                    162 MON16_2L		word			!Modul p.crc!
                    163 N_MON16_2L		word			!Modul p.crc!
                    164 
                    165 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    166 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    167 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    168 
                    169   EXTERNAL
                    170 RAM_ANF		ARRAY [%10 WORD]
                    171 NSP_OFF		WORD
                    172 		ARRAY [%3F WORD]	!Stackbereich!
                    173 STACK		WORD
                    174 		ARRAY [4 WORD]
                    175 _numterm	WORD 			!Anzahl der Terminals!
                    176 PTYPORT		BYTE			!Terminalkanal:
                    177 					 00 - SIO0_B (16-Bit-Teil)
                    178 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    179 					      Koppelschnittstelle!
                    180 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    181 					 betrieb ueber Koppelschnittstelle:
                    182 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    183 									leer
                    184 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    185 								  nicht leer!
                    186 		BYTE
                    187 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    188 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    189 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    190 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    191 					 gesteuerte Eingabe vom Terminal-
                    192 					 kanal!
                    193 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer ZLOAD/ZSEND!
                    194 MAXLEN		WORD			!maximale Zeilenlaenge!
                    195 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    196 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    197 		                         (Pufferlaenge)!
                    198 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    199 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    200 					 (naechster freier Platz)!
                    201 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    202 					 (naechstes auszulesende Zeichen)!
                    203 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    204 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    205 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    206 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    207 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    208 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    209 W23B4		WORD
                    210 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    211 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    212 					 schreibenden PORT-Datenwert!	
                    213 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    214 		WORD			!unbenutzt!
                    215 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    216 SVSTK		LONG
                    217 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    218 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    219 FCW_		WORD			!FCW im Registerrettungsbereich!
                    220 RF_CTR		WORD			!Merker: Refresh Control Register!
                    221 N4_		WORD			!Normalstack R14!
                    222 N5_		WORD			!Normalstack R15!
                    223 PS_		WORD			!Program-Status-Area Segment!
                    224 PO_	 	WORD			!Program-Status-Area Offset!
                    225 		WORD			!unbenutzt!
                    226 !Flags!
                    227 FLAG0	BYTE
                    228 FLAG1	BYTE
                    229 !Variablen (initialisiert bei Systemstart)!
                    230 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    231 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    232 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    233 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    234 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    235 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    236 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    237 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    238 PROMT	WORD		!Promt-Zeichen (%2000)!
                    239 !---------------------------------------------------!
                    240 !Program Status Area (initialisiert bei Systemstart)!
                    241 PSAREA
                    242 !		                    ID    FCW   PCSEG PCOFF!
                    243 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    244 		               RESERVED!
                    245 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    246 		               UNIMLEMENTED INSTRUCTIONS!
                    247 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    248 		               PRIVILEGED INSTRUCTIONS!
                    249 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    250 		               SYSTEM_CALL INSTRUCTIONS!
                    251 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    252 		               SEGMENT TRAP!
                    253 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    254 		               NONMASKABLE INTERRUPT
                    255 		               (AUTOBOOT vor erster Terminaleingabe;
                    256 		                NMI_INT nach erster Terminaleingabe)!
                    257 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    258 		               NONVECTORED INTERRUPT!
                    259 ! VECTORED INTERRUPT!
                    260 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    261 		               VECTORED INTERRUPT (ID, FCW)!
                    262 ! VI - Sprung-Tabelle (128 Eintraege) !
                    263 !		                    SEG   OFFSET!
                    264 !CTC0!
                    265 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    266 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    267 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    268 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    269 		               fuer GO bzw. NEXT!
                    270 !PIO1!
                    271 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    272 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    273 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    274 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    275 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    276 !SIO0!
                    277 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    278 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    279 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    280 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    281 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    282 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    283 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    284 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    285 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    286 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    287 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    288 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    289 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    290 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    291 !---------------------------------------------------!
                    292  
                    293 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    294 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    295 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    296 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    297 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    298 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    299 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    300 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    301 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    302 ERR_CNT		WORD	!Fehlerzaehler!
                    303 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    304 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
                    305 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    306 		                 (%0000-->nein / %FFFF-->ja)!
                    307 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    308 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    309 REM_MMU1	WORD
                    310 REM_MMU2	WORD
                    311 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    312 		ARRAY [%36 WORD] !unbenutzt!
                    313 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    314 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    315 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    316 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    317 					 (naechster freier Platz)!
                    318 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    319 			 		 naechstes auszulesende Zeichen)!
                    320 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    321 					 gesteuerte Eingabe bei Dateitransfer
                    322 					 von/zu UDOS bzw. Blocktransfer!
                    323 
                    324 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    325 System Calls
                    326 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    327 
                    328   CONSTANT
                    329 SC_SEGV			:= %01		!Modul p.term!
                    330 SC_NSEGV		:= %02		!Modul p.term!
                    331 SC_TYRD			:= %04		!Modul p.term!
                    332 SC_TYWR			:= %06		!Modul p.term!
                    333 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    334 SC_WR_CRLF		:= %0A		!Modul p.term!
                    335 SC_WR_MSG		:= %0C		!Modul p.term!
                    336 SC_BTOH16		:= %0E		!Modul p.term!
                    337 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    338 SC_BTOH8		:= %12		!Modul p.term!
                    339 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    340 SC_PUT_CHR		:= %16		!Modul p.term!
                    341 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    342 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    343 SC_CMDLOP		:= %1C		!Modul p.init!
                    344 SC_DISK			:= %1E		!Modul p.disk!
                    345 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    346 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    347 SC_FLOPPY		:= %24		!Modul p.gesa!
                    348 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    349 
                    350 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    351 spezielle ASCII-Zeichen
                    352 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    353 
                    354   CONSTANT
                    355 SOH	:= %01
                    356 STX	:= %02
                    357 ETX	:= %03
                    358 EOT	:= %04
                    359 ACK	:= %06
                    360 BEL	:= %07
                    361 BS	:= %08
                    362 LF	:= %0A
                    363 CR	:= %0D
                    364 NAK	:= %15
                    365 CAN	:= %18
                    366 ESC	:= %1B
                    367 
                    368 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    369 Hardwareadressen
                    370 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    371 
                    372   CONSTANT
                    373 
                    374 !8-Bit-Teil!
                    375 
                    376 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    377 SIO0C_B_8	:= %27
                    378 
                    379 !16-Bit-Teil!
                    380 
                    381 SIO0	:= %FF81	!Kanal A (XB1/TTY4): LOAD/SEND/QUIT;
                    382 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    383 SIO0D_A	:= SIO0 + 0
                    384 SIO0D_B	:= SIO0 + 2
                    385 SIO0C_A	:= SIO0 + 4
                    386 SIO0C_B	:= SIO0 + 6
                    387 
                    388 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    389 			 Kanal B (XB4/TTY7): unbenutzt!
                    390 SIO1D_A	:= SIO1 + 0
                    391 SIO1D_B	:= SIO1 + 2
                    392 SIO1C_A	:= SIO1 + 4
                    393 SIO1C_B	:= SIO1 + 6
                    394 
                    395 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    396 			 fuer Terminal und Kommandos "GE", "S", 
                    397 			 "Q", "QRES", "O U" und Floppytreiber
                    398 			 Kanal A: Datenausgabe
                    399 			 Kanal B: Statusausgabe/Steuerport!
                    400 PIO0D_A	:= PIO0 + 0
                    401 PIO0D_B	:= PIO0 + 2
                    402 PIO0C_A	:= PIO0 + 4
                    403 PIO0C_B	:= PIO0 + 6
                    404 
                    405 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    406 			 fuer Terminal und Kommandos "GE", "S",
                    407 			 "Q", "QRES", "O U" und Floppytreiber
                    408                          Kanal A: Dateneingabe
                    409 			 Kanal B: Statuseingabe/Steuerport!
                    410 PIO1D_A	:= PIO1 + 0
                    411 PIO1D_B	:= PIO1 + 2
                    412 PIO1C_A	:= PIO1 + 4
                    413 PIO1C_B	:= PIO1 + 6
                    414 
                    415 PIO2	:= %FFA1	!(XB5): Winchester
                    416                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    417 PIO2D_A	:= PIO2 + 0
                    418 PIO2D_B	:= PIO2 + 2
                    419 PIO2C_A	:= PIO2 + 4
                    420 PIO2C_B	:= PIO2 + 6
                    421 
                    422 CTC0	:= %FFA9
                    423 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    424 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    425 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    426 CTC0_3	:= CTC0 + 6	! Next !
                    427 
                    428 CTC1	:= %FFB1
                    429 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    430 CTC1_1	:= CTC1 + 2
                    431 CTC1_2	:= CTC1 + 4
                    432 CTC1_3	:= CTC1 + 6
                    433 
                    434 S_BNK	:= %FFC1	!SWITCH-BANK:
                    435 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    436 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    437 				=1 - Monitor PROM+RAM ausschalten
                    438 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    439 			 Bit 2: Seg. Usr.
                    440 			 Bit 3: =0 - Clear Parity
                    441 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    442 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    443 
                    444 SBREAK	:= %FFC9	!System Break Register!
                    445 NBREAK	:= %FFD1	!Normal Break Register!
                    446 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U800-Systems!
                    447 
                    448 ALL_MMU	  := %F0
                    449 STACK_MMU := %F6
                    450 DATA_MMU  := %FA
                    451 CODE_MMU  := %FC
                    452 
                    453 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    454 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    455 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    456 (INT8-Bit jeweils = 0)
                    457 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    458 
                    459   CONSTANT
                    460 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    461 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    462 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    463 
                    464 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    465 			 bzw. eines Blocktransfers von/zu UDOS!
                    466 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    467 
                    468 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    469 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    470 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    471 (INT16-Bit jeweils = 0)
                    472 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    473 
                    474   CONSTANT
                    475 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    476 
                    477 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    478 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    479 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    480 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    481 
                    482 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    483 			 bzw. eines Blocktransfers von/zu UDOS!
                    484 !ende prom.include!
                    485 
                    486 !******************************************************************************
                    487 modulspezifische Vereinbarungen
                    488 ******************************************************************************!
                    489 
                    490 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    491 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    492 
                    493   INTERNAL
0000 0000           494 	WORD := 0000
0002 C000           495 	WORD := %C000	! FCW !
0004 8000           496 	WORD := %8000	! PC Segment-Nr. !
0006 01D0'          497 	WORD := ENTRY_	! PC Offset !
                    498  
                    499 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    500 Copyright
                    501 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    502  
                    503   INTERNAL
0008 28  43  29     504 COPYRIGHT
000B 20  5A  46  
000E 54  2F  4B  
0011 45  41  57  
0014 20  42  65  
0017 72  6C  69  
001A 6E  2C  20  
001D 44  41  54  
0020 45  20  31  
0023 35  2E  30  
0026 34  2E  31  
0029 39  38  37  
                    505 	ARRAY	[* BYTE]	:= '(C) ZFT/KEAW Berlin, DATE 15.04.1987'
                    506  
                    507 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    508 Systemmeldung
                    509 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    510  
                    511   INTERNAL
002C 002E           512 SYSMSG	WORD := 46
002E 55  38  30     513 	ARRAY [* BYTE] := 'U8000-Softwaremonitor Version 2.0 - '
0031 30  30  2D  
0034 53  6F  66  
0037 74  77  61  
003A 72  65  6D  
003D 6F  6E  69  
0040 74  6F  72  
0043 20  56  65  
0046 72  73  69  
0049 6F  6E  20  
004C 32  2E  30  
004F 20  2D  20  
0052 50  72  65     514 	ARRAY [* BYTE] := 'Press NMI%0D'
0055 73  73  20  
0058 4E  4D  49  
005B 0D  
                    515 	
                    516 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    517 Monitorkommandoliste
                    518 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    519 
                    520   INTERNAL
                    521 CMD_LISTE:
005C 0001           522 	WORD	:= 1
005E 44             523 	ARRAY [* BYTE] := 'D'
0060 0000*          524 	WORD	:= DISPLAY
                    525 
0062 0001           526 	WORD	:= 1
0064 43             527 	ARRAY [* BYTE] := 'C'
0066 0000*          528 	WORD	:= COMPARE
                    529 
0068 0001           530 	WORD	:= 1
006A 46             531 	ARRAY [* BYTE] := 'F'
006C 0000*          532 	WORD	:= FILL
                    533 
006E 0001           534 	WORD	:= 1
0070 4D             535 	ARRAY [* BYTE] := 'M'
0072 0000*          536 	WORD	:= MOVE
                    537 
0074 0002           538 	WORD	:= 2
0076 50  52         539 	ARRAY [* BYTE] := 'PR'
0078 0000*          540 	WORD	:= PORT_READ
                    541 
007A 0003           542 	WORD	:= 3
007C 50  52  53     543 	ARRAY [* BYTE] := 'PRS'
0080 0000*          544 	WORD	:= PORT_READ_SPECIAL
                    545 
0082 0003           546 	WORD	:= 3
0084 50  53  52     547 	ARRAY [* BYTE] := 'PSR'
0088 0000*          548 	WORD	:= PORT_READ_SPECIAL
                    549 
008A 0002           550 	WORD	:= 2
008C 50  57         551 	ARRAY [* BYTE] := 'PW'
008E 0000*          552 	WORD	:= PORT_WRITE
                    553 
0090 0003           554 	WORD	:= 3
0092 50  57  53     555 	ARRAY [* BYTE] := 'PWS'
0096 0000*          556 	WORD	:= PORT_WRITE_SPECIAL
                    557 
0098 0003           558 	WORD	:= 3
009A 50  53  57     559 	ARRAY [* BYTE] := 'PSW'
009E 0000*          560 	WORD	:= PORT_WRITE_SPECIAL
                    561 
00A0 0002           562 	WORD	:= 2
00A2 48  52         563 	ARRAY [* BYTE] := 'HR'
00A4 0000*          564 	WORD	:= HARD_DISK_READ
                    565 
00A6 0002           566 	WORD	:= 2
00A8 48  57         567 	ARRAY [* BYTE] := 'HW'
00AA 0000*          568 	WORD	:= HARD_DISK_WRITE
                    569 
00AC 0002           570 	WORD	:= 2
00AE 46  46         571 	ARRAY [* BYTE] := 'FF'
00B0 0000*          572 	WORD	:= FLOPPY_FORMAT
                    573 
00B2 0002           574 	WORD	:= 2
00B4 46  52         575 	ARRAY [* BYTE] := 'FR'
00B6 0000*          576 	WORD	:= FLOPPY_READ
                    577 
00B8 0002           578 	WORD	:= 2
00BA 46  57         579 	ARRAY [* BYTE] := 'FW'
00BC 0000*          580 	WORD	:= FLOPPY_WRITE
                    581 
00BE 0001           582 	WORD	:= 1
00C0 52             583 	ARRAY [* BYTE] := 'R'
00C2 0000*          584 	WORD	:= REGISTER
                    585 
00C4 0001           586 	WORD	:= 1
00C6 42             587 	ARRAY [* BYTE] := 'B'
00C8 0000*          588 	WORD	:= BREAK
                    589 
00CA 0001           590 	WORD	:= 1
00CC 47             591 	ARRAY [* BYTE] := 'G'
00CE 0000*          592 	WORD	:= GO
                    593 
00D0 0001           594 	WORD	:= 1
00D2 4E             595 	ARRAY [* BYTE] := 'N'
00D4 0000*          596 	WORD	:= NEXT
                    597 
00D6 0001           598 	WORD	:= 1
00D8 54             599 	ARRAY [* BYTE] := 'T'
00DA 0000*          600 	WORD	:= TEST_
                    601 
00DC 0002           602 	WORD	:= 2
00DE 47  45         603 	ARRAY [* BYTE] := 'GE'
00E0 0000*          604 	WORD	:= GET
                    605 
00E2 0001           606 	WORD	:= 1
00E4 53             607 	ARRAY [* BYTE] := 'S'
00E6 0000*          608 	WORD	:= SAVE
                    609 
00E8 0001           610 	WORD	:= 1
00EA 51             611 	ARRAY [* BYTE] := 'Q'
00EC 0000*          612 	WORD	:= QUIT8
                    613 
00EE 0004           614 	WORD	:= 4
00F0 51  52  45     615 	ARRAY [* BYTE] := 'QRES'
00F3 53  
00F4 0000*          616 	WORD	:= QUIT8_RESET
                    617 
00F6 0003           618 	WORD	:= 3
00F8 52  47  45     619 	ARRAY [* BYTE] := 'RGE'
00FC 0000*          620 	WORD	:= RM_GET
                    621 
00FE 0002           622 	WORD	:= 2
0100 52  53         623 	ARRAY [* BYTE] := 'RS'
0102 0000*          624 	WORD	:= RM_SAVE
                    625 
0104 0002           626 	WORD	:= 2
0106 52  51         627 	ARRAY [* BYTE] := 'RQ'
0108 0000*          628 	WORD	:= RM_QUIT
                    629 
010A 0004           630 	WORD	:= 4
010C 4C  4F  41     631 	ARRAY [* BYTE] := 'LOAD'
010F 44  
0110 0000*          632 	WORD	:= LOAD
                    633 
0112 0004           634 	WORD	:= 4
0114 53  45  4E     635 	ARRAY [* BYTE] := 'SEND'
0117 44  
0118 0000*          636 	WORD	:= SEND
                    637 
011A 0004           638 	WORD	:= 4
011C 51  55  49     639 	ARRAY [* BYTE] := 'QUIT'
011F 54  
0120 0000*          640 	WORD	:= QUIT
                    641 
0122 0001           642 	WORD	:= 1
0124 4F             643 	ARRAY [* BYTE] := 'O'
0126 0000*          644 	WORD	:= OS_BOOT
                    645 
0128 FFFF           646 	WORD	:= %FFFF
                    647 
                    648 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    649 PIO/SIO/CTC-Initialisierungstabellen
                    650 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    651  
                    652   INTERNAL
                    653 
012A CF  60         654 ITAB_PIO0_B ARRAY [* BYTE] := [%CF	!Bit-Ein-Ausgabemode!
                    655 			       %60]	!Bit 0-4: Ausgabe; Bit 5,6: Eingabe!
                    656 
012C 08  CF  FF     657 ITAB_PIO1_B ARRAY [* BYTE] := [%08	!VI_PIO1_B in PSAREA!
012F B7  FE  
                    658 			       %CF	!Bit-Ein-Ausgabemode!
                    659 			       %FF	!Bit 0-6: Eingabe! 
                    660 			       %B7	!Interruptsteuerwort:
                    661 					 EI/OR/HIGH/MASK folgt!
                    662 			       %FE]	!Bit 0 loest Interrupt aus!
                    663 
0131 18  14  8C     664 ITAB_SIO0_A ARRAY [* BYTE] := [COMM3
0134 03  C1  05  
0137 EA  11  18  
                    665                                SIO_R4 + COMM2
                    666                                S2 + C32 + NOPRTY       !original S2+C64+NOPRTY!
                    667                                SIO_R3
                    668                                RENABLE + B8
                    669                                SIO_R5
                    670                                XENABLE + T8 + DTR + RTS
                    671                                SIO_R1 + COMM2
                    672                                PDAVCT]
                    673 
013A 18  14  8C     674 ITAB_SIO0_B ARRAY [* BYTE] := [COMM3
013D 03  C1  05  
0140 EA  11  1C  
                    675                                SIO_R4 + COMM2
                    676                                S2 + C32 + NOPRTY       !original S2+C64+NOPRTY!
                    677                                SIO_R3
                    678                                RENABLE + B8
                    679                                SIO_R5
                    680                                XENABLE + T8 + DTR + RTS
                    681                                SIO_R1 + COMM2
                    682                                PDAVCT + SAVECT]
                    683 
0143 02  10         684 ITAB_SIO0_INTVEK ARRAY [* BYTE] := [SIO_R2
                    685 				    %10]		!VI_SIO0_B in PSAREA!
                    686 
                    687   CONSTANT
                    688 BAUD9600 := %02
                    689 
                    690 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    691 SIO-Kommandos
                    692 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    693  
                    694 !Command Identifiers and Values
                    695 Includes all control bytes for asynchronous and synchronous I/O !
                    696  
                    697   CONSTANT
                    698 !WR0 Commands!
                    699 !SIO_R0	:=	%00!	!SIO register pointers!
                    700 SIO_R1	:=	%01
                    701 SIO_R2	:=	%02
                    702 SIO_R3	:=	%03
                    703 SIO_R4	:=	%04
                    704 SIO_R5	:=	%05
                    705 !SIO_R6	:=	%06!
                    706 !SIO_R7	:=	%07!
                    707  
                    708 !COMM0	:=	%00!	!Null Code!
                    709 !COMM1	:=	%08!	!Send Abort (SDLC)!
                    710 COMM2	:=	%10	!Reset Ext/Stat Int!
                    711 COMM3	:=	%18	!Channel Reset!
                    712 !COMM4	:=	%20!	!Enable Int On Next Rx Char!
                    713 !COMM5	:=	%28!	!Reset Tx Int Pending!
                    714 !COMM6	:=	%30!	!Error Reset!
                    715  
                    716 !RFI	:=	%38!	!Return from Int!
                    717 !RRCC	:=	%40!	!Reset Rx CRC Checker!
                    718 !RTCG	:=	%80!	!Reset Tx CRC Generator!
                    719 !RTUEL	:=	%C0!	!Reset Tx Under/EOM Latch!
                    720  
                    721 !WR1 Commands!
                    722 !WAIT	:=	%00!	!Wait function!
                    723 !DRCVRI	:=	%00!	!Disable Receive Interrupts!
                    724 !EXTIE	:=	%01!	!External interrupt enable!
                    725 !XMTRIE	:=	%02!	!Transmit Int Enable!
                    726 SAVECT	:=	%04	!Status affects vector!
                    727 !FIRSTC	:=	%08!	!Rx interrupt on first character!
                    728 !PAVECT	:=	%10!	!Rx interrupt on all characters!
                    729 			!(parity affects vector)!
                    730 PDAVCT	:=	%18	!Rx interrupt on all characters!
                    731 			!(parity doesn't affect vector)!
                    732 !WRONRT	:=	%20!	!Wait/ready on receive!
                    733 !RDY	:=	%40!	!Ready function!
                    734 !WRDYEN	:=	%80!	!Wait/Ready enable!
                    735  
                    736 !WR2 Commands!
                    737 IV	:=	%00
                    738  
                    739 !WR3 Commands!
                    740 !B5	:=	%00!	!Receive 5 bits/character!
                    741 RENABLE	:=	%01	!Receiver enable!
                    742 !SCLINH	:=	%02!	!Sync character load inhibit!
                    743 !ADSRCH	:=	%04!	!Address search mode!
                    744 !RCRCEN	:=	%08!	!Receive CRC enable!
                    745 !HUNT	:=	%10!	!Enter hunt mode!
                    746 !AUTOEN	:=	%20!	!Auto enable!
                    747 !B7	:=	%40!	!Receive 7 bits/character!
                    748 !B6	:=	%80!	!Receive 6 bits/character!
                    749 B8	:=	%C0	!Receive 8 bits/character!
                    750  
                    751 !WR4 Commands!
                    752 !SYNC	:=	%00!	!Sync modes enable!
                    753 NOPRTY	:=	%00	!Disable partity!
                    754 !ODD	:=	%00!	!Odd parity!
                    755 !MONO	:=	%00!	!8 bit sync character!
                    756 !C1	:=	%00!	!x1 clock mode!
                    757 !PARITY	:=	%01!	!Enable Parity!
                    758 !EVEN	:=	%02!	!Even parity!
                    759 !S1	:=	%04!	!1 stop bit/character!
                    760 !S1HALF	:=	%08!	!1+1/2 stop bit/character!
                    761 S2	:=	%0C	!2 stop bits/character!
                    762 !BISYNC	:=	%10!	!16 bit sync character!
                    763 !SDLC	:=	%20!	!SDLC mode!
                    764 !ESYNC	:=	%30!	!External sync mode!
                    765 !C16	:=	%40!	!x16 clock mode!
                    766 C32	:=	%80	!x32 clock mode!
                    767 !C64	:=	%C0!	!x64 clock mode!
                    768  
                    769 !WR5 Commands!
                    770 !T5	:=	%00!	!Transmit 5 bits/character!
                    771 !XCRCEN	:=	%01!	!Transmit CRC enable!
                    772 RTS	:=	%02	!Request to send!
                    773 !SELCRC	:=	%04!	!Select CRC-16 polynomial!
                    774 XENABLE	:=	%08	!Transmitter enable!
                    775 !XBREAK	:=	%10!	!Send break!
                    776 !T7	:=	%20!	!Transmit 7 bits/character!
                    777 !T6	:=	%40!	!Transmit 6 bits/character!
                    778 T8	:=	%60	!Transmit 8 bits/character!
                    779 DTR	:=	%80	!Data terminal ready!
                    780 
                    781 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    782 Variablenliste zur RAM-Initialisierung fuer CHRDEL-PROMT
                    783 (siehe Modul p_ram)
                    784 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    785  
                    786   INTERNAL
                    787 !VARIABLENLISTE: CHRDEL,LINDEL/^Q,^S/N_CNT/B_CODE/STACK_CT/N_/PROMT!
0146 087F  1113     788 VAR_LISTE_PROM
014A 0000  7F00  
014E 0004  0001  
0152 2000  
                    789 	ARRAY [7 WORD] := [%087f %1113 %0000 %7f00 %0004 %0001 %2000]
                    790  
                    791 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    792 Initialisierungsfeld zur RAM-Initialisierung 
                    793 fuer Program Status Area
                    794 (siehe Modul p_ram)
                    795 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    796  
                    797   INTERNAL
                    798 PSAREA_PROM:
                    799 !			   ID    FCW   PCSEG PCOFF!
0154 0000  0000     800 	ARRAY [4 WORD] := [%0000 %0000 %0000 %0000] !RESERVED!
0158 0000  0000  
015C 0000  4000     801 	ARRAY [4 WORD] := [%0000 %4000 %8000 UINSTR_ERR] 
0160 8000  04C8' 
                    802 						    !UNIMLEMENTED INSTRUCTIONS!
0164 0000  4000     803 	ARRAY [4 WORD] := [%0000 %4000 %8000 PINSTR_ERR] 
0168 8000  04F6' 
                    804 						    !PRIVILEGED INSTRUCTIONS!
016C 0000  C000     805 	ARRAY [4 WORD] := [%0000 %C000 %8000 SC_ENTRY] 
0170 8000  0520' 
                    806 						    !SYSTEM CALL INSTRUCT.!
0174 0000  4000     807 	ARRAY [4 WORD] := [%0000 %4000 %8000 MMU_ERR] !SEGMENT TRAP!
0178 8000  05E2' 
017C 0000  4000     808 	ARRAY [4 WORD] := [%0000 %4000 %8000 AUTOBOOT] !NONMASKABLE INTERRUPT!
0180 8000  0000* 
0184 0000  4000     809 	ARRAY [4 WORD] := [%0000 %4000 %8000 NVI_ERR]  !NONVECTORED INTERRUPT!
0188 8000  0646' 
                    810 
018C 0000  4000     811 	ARRAY [2 WORD] := [%0000 %4000]             !VECTORED INTERRUPT!
                    812  
                    813 !VECTORED INTERRUPT JUMP TABLE!
                    814 !                          SEG   OFFSET!
0190 8000  067E'    815 	ARRAY [2 WORD] := [%8000 VI_ERR]
0194 8000  067E'    816 	ARRAY [2 WORD] := [%8000 VI_ERR]
0198 8000  067E'    817 	ARRAY [2 WORD] := [%8000 VI_ERR]
019C 8000  067E'    818 	ARRAY [2 WORD] := [%8000 VI_ERR]
01A0 8000  0000*    819 	ARRAY [2 WORD] := [%8000 KOPPEL_INT]
01A4 8000  067E'    820 	ARRAY [2 WORD] := [%8000 VI_ERR]
01A8 8000  067E'    821 	ARRAY [2 WORD] := [%8000 VI_ERR]
01AC 8000  067E'    822 	ARRAY [2 WORD] := [%8000 VI_ERR]
01B0 8000  067E'    823 	ARRAY [2 WORD] := [%8000 VI_ERR]
01B4 8000  067E'    824 	ARRAY [2 WORD] := [%8000 VI_ERR]
01B8 8000  0000*    825 	ARRAY [2 WORD] := [%8000 PTY_INT]
01BC 8000  0000*    826 	ARRAY [2 WORD] := [%8000 PTY_ERR]
01C0 8000  067E'    827 	ARRAY [2 WORD] := [%8000 VI_ERR]
01C4 8000  067E'    828 	ARRAY [2 WORD] := [%8000 VI_ERR]
01C8 8000  0000*    829 	ARRAY [2 WORD] := [%8000 MCZ_INT]
01CC 8000  0000*    830 	ARRAY [2 WORD] := [%8000 MCZ_ERR]
                    831 
                    832 !******************************************************************************
                    833 Prozeduren
                    834 ******************************************************************************!
                    835 
                    836 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    837 PROCEDURE ENTRY_
                    838 Startprozedur
                    839 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    840 
                    841   INTERNAL
01D0                842     ENTRY_ procedure
                    843       entry
                    844 !PSAPSEG laden (Segment 00)!
01D0 8DE8           845 	clr	r14
01D2 7DEC           846 	ldctl	PSAPSEG, r14	!Program Status Area Pointer Segment Register!
                    847 !Umschaltung auf nichtsegmentierten Mode!
01D4 2101  4000     848 	ld	r1, #%4000
01D8 7D1A           849 	ldctl	FCW, r1		!Flag and Control Word Register!
                    850 !MMU's ausschalten! 
01DA 8D38           851 	clr	R3
01DC 3B37  00F0     852 	sout	ALL_MMU, r3	!MMU in Tristate bringen!
                    853 !RAM loeschen!
01E0 2104  0000*    854 	ld	r4, #RAM_ANF
01E4 2102  0002*    855 	ld	r2, #RAM_ANF+2
01E8 0D45  0000     856 	ld	@r4, #0
01EC 2101  0400     857 	ld	r1, #%0400 
01F0 BB41  0120     858 	ldir	@r2, @r4, r1
                    859 !Refresh-Register laden!
01F4 2101  9E00     860 	ld	r1, #%9E00	!REFRESH-Anpassung!
01F8 7D1B           861 	ldctl	REFRESH, r1	!Refresh Control Register!
01FA 6F01  0000*    862 	ld	RF_CTR, r1
                    863 !Eingabepuffer (INBFF) und Ausgabepuffer (OUTBFF) mit Space initialisieren!
01FE 4D05  0000*    864 	ld	INBFF, #%2020
0202 2020  
0204 2104  0000*    865 	ld	r4, #INBFF
0208 2102  0002*    866 	ld	r2, #INBFF+2
020C 2101  0080     867 	ld	r1, #%80
0210 BB41  0120     868 	ldir	@r2, @r4, r1
                    869 !Variablen-Transfer in den RAM!
0214 2104  0146'    870 	ld	r4, #VAR_LISTE_PROM
0218 2102  0000*    871 	ld	r2, #CHRDEL
021C BD17           872 	ldk	r1, #%07
021E BB41  0120     873 	ldir	@r2, @r4, r1
                    874 !Program Status Area im RAM initialisieren!
0222 2104  0154'    875 	ld	r4, #PSAREA_PROM
0226 2102  0000*    876 	ld	r2, #PSAREA
022A 2101  003E     877 	ld	r1, #%3E
022E BB41  0120     878 	ldir	@r2, @r4, r1
                    879 !Rest der VI-Sprungtabelle in PSAREA fuellen!
0232 2106  8000     880 	ld	r6, #%8000	!Segmentadresse!
0236 2107  067E'    881 	ld	r7, #VI_ERR
023A 2103  0070     882 	ld	r3, #128-16	!Zaehler!
023E 2102  0000*    883 	ld	r2, #VI_TAB_REST
0242 1D26           884 E1:	ldl	@r2, rr6
0244 A923           885 	inc	r2, #%0004
0246 F383           886 	djnz	r3, E1
                    887 !Stack-Bereich initialisieren!
0248 210E  8000     888 	ld	r14, #%8000	!Normal-Stackpointer (Segment)!
024C 210F  0000*    889 	ld	r15, #NSP_OFF	!Normal-Stackpointer (Offset)!
0250 5D0E  0000*    890 	ldl	SVSTK, rr14
0254 210F  0000*    891 	ld	r15, #STACK
                    892 !PSAPOFF laden!
0258 2101  0000*    893 	ld	r1, #PSAREA
025C 7D1D           894 	ldctl	PSAP, r1	!Program Status Area Pointer Offset Register!
                    895 !Registerbereich laden!	
025E 6F0E  0000*    896 	ld	PS_, r14
0262 6F0E  0000*    897 	ld	PC_SEG, r14
0266 6F01  0000*    898 	ld	PO_, r1
026A 4D05  0000*    899 	ld	PC_OFF, #%8000	!PC im Registerbereich initialisieren
026E 8000  
                    900 				 (in Vs.1.7: %5000)!
0270 4D05  0000*    901 	ld	FCW_, #%C000	!FCW im Registerbereich initialisieren!
0274 C000  
                    902 !Flags setzen!
0276 6403  0000*    903 	setb	FLAG1, #3	!Flag=1 --> Klein-/Grossbuchstaben erlaubt!
027A 6204  0000*    904 	resb	FLAG1, #4	!Flag=0 --> Ausgabe bei CR abbrechen!
                    905 
                    906 !------------------------------------------------------------------------------
                    907 Test, ob Koppelschnittstelle aktiv ist und fehlerfrei arbeitet
                    908 ja   --> PTYPORT:=1
                    909 	 Terminalbetrieb ueber Koppelschnittstelle;
                    910 	 UDOS auf 8-Bit-Teil nicht verfuegbar;
                    911 	 Kommandos "Q", "QRES" ausfuehrbar;
                    912 	 Kommandos "GE", "S", "O U" und Floppytreiber ("O F", "FF", "FR", "FW")
                    913          nicht ausfuehrbar;
                    914      bzw.
                    915          PTYPORT:=2
                    916 	 Terminalbetrieb ueber Koppelschnittstelle;
                    917 	 UDOS auf 8-Bit-Teil verfuegbar;
                    918 	 Kommandos "GE", "S", "Q", "QRES", "O U" und Floppytreiber 
                    919          ("O F", "FF", "FR", "FW") ausfuehrbar;
                    920 nein --> PTYPORT:=0
                    921 	 Terminalbetrieb ueber SIO0_B des 16-Bit-Teils;
                    922 	 Kommandos "GE", "S", "Q", "QRES", "O U" und Floppytreiber
                    923          ("O F", "FF", "FR", "FW") nicht ausfuehrbar
                    924 ------------------------------------------------------------------------------!
                    925 
027E 7C01           926 	di	vi
                    927 
                    928 !PIO0/PIO1 initialisieren (fuer Koppelschnittstelle)!
                    929     !PIO0_A: Byteausgabe!
0280 C80F           930 	ldb	rl0, #%0F	!Byteausgabe!
0282 3A86  FF95     931 	outb	PIO0C_A, rl0
                    932     !PIO0_B: Bit-Ein-Ausgabe (Bit 0-4: Ausgabe, Bit 5,6: Eingabe)!
0286 2102  012A'    933 	ld	r2, #ITAB_PIO0_B
028A 2100  0002     934 	ld	r0, #2
028E 2101  FF97     935 	ld	r1, #PIO0C_B
0292 3A22  0010     936 	otirb	@r1, @r2, r0
                    937     !PIO1_A: Byteeingabe!
0296 C84F           938 	ldb	rl0, #%4F	!Byteeingabe!
0298 3A86  FF9D     939 	outb	PIO1C_A, rl0
029C 3A84  FF99     940 	inb	rl0, PIO1D_A	!Scheineingabe!
                    941     !PIO1_B: Bit-Eingabe (Bit 0-6: Eingabe, Bit 0 loest Interrupt aus)!
                    942  	!Programmierung erst nach Test der Koppelschnittstelle (s. KP_AKTIV:)!
                    943 
                    944 !Test Datentransfer ueber Koppelschnittstelle:
                    945  1. Empfangen Status-INT16 0101010/Datenbyte %AA von 8-Bit-Teil
                    946     Zuruecksenden empfangenen Status-INT8/Datenbyte
                    947  2. Empfangen Status-INT16 1010101/Datenbyte %55 von 8-Bit-Teil
                    948     Zuruecksenden empfangenen Status-INT8/Datenbyte
                    949  3. Empfangen von 8-Bit-Teil:
                    950     Status-INT16 0000000/
                    951     Datenbyte %01, wenn Start des U8000-Softwaremonitors von 
                    952                    U880-Softwaremonitor aus erfolgte
                    953                    (d.h. UDOS ist nicht verfuegbar)
                    954     bzw.
                    955     Datenbyte %02, wenn Start des U8000-Softwaremonitors von 
                    956                    UDOS aus erfolgte
                    957                    (d.h. UDOS ist verfuegbar)!
                    958 
                    959 
                    960     !Initialisierung PIO1_B (nur fuer Test der Koppelschnittstelle):
                    961      Bit-Eingabe (Bit 0-6: Eingabe, Bit 0 loest keinen Interrupt aus)!
02A0 2102  012D'    962 	ld	r2, #ITAB_PIO1_B+1
02A4 2100  0002     963 	ld	r0, #2
02A8 2101  FF9F     964 	ld	r1, #PIO1C_B
02AC 3A22  0010     965 	otirb	@r1, @r2, r0
                    966 
                    967 ! 1. !
02B0 2102  FFFF     968 	ld	r2, #%FFFF	!bestimmte Zeit auf Datenbyte von 8-Bit-Teil
                    969 				 warten!
02B4 3A94  FF93     970 KP1:	inb	rl1, PIO0D_B
02B8 A695           971 	bitb	rl1, #5		!DATEN DA?!
02BA E602           972 	jr	z, KP2		!ja!
02BC F285           973 	djnz	r2, KP1
02BE E863           974 	jr	KP_INAKTIV	!Wartezeit abgelaufen!
                    975 
02C0 3A84  FF9B     976 KP2:	inb	rl0, PIO1D_B	!Statuseingabe!
02C4 0608  7F7F     977 	andb	rl0, #%7F	!Bit 7 unbenutzt!
02C8 3A04  FF99     978 	inb	rh0, PIO1D_A	!Datenbyte einlesen!
                    979 
02CC 2102  FFFF     980 	ld	r2,#%FFFF	!bestimmte Zeit auf ENABLE OUTPUT warten!
02D0 3A94  FF93     981 KP3:	inb	rl1, PIO0D_B
02D4 A696           982 	bitb	rl1, #6		!ENABLE OUTPUT?!
02D6 E602           983 	jr	z, KP4		!ja!
02D8 F285           984 	djnz	r2, KP3
02DA E855           985 	jr	KP_INAKTIV	!Wartezeit abgelaufen!
02DC 3A86  FF93     986 KP4:	outb	PIO0D_B, rl0	!empf. Status-INT8 zuruecksenden (nur Bit 0-4)!
02E0 3A06  FF91     987 	outb	PIO0D_A, rh0	!empf. Datenbyte zuruecksenden!
                    988 
02E4 0A08  2A2A     989 	cpb	rl0, #%2A	!Status-INT16 0101010!
02E8 EE4E           990 	jr	nz, KP_INAKTIV	!Statusuebertragung fehlerhaft!
02EA 0A00  AAAA     991 	cpb	rh0, #%AA
02EE EE4B           992 	jr	nz, KP_INAKTIV	!Datenbyteuebertragung fehlerhaft!
                    993 
                    994 ! 2. !
02F0 2102  FFFF     995 	ld	r2, #%FFFF	!bestimmte Zeit auf Datenbyte von 8-Bit-Teil
                    996 				 warten!
02F4 3A94  FF93     997 KP5:	inb	rl1, PIO0D_B
02F8 A695           998 	bitb	rl1, #5		!DATEN DA?!
02FA E602           999 	jr	z, KP6		!ja!
02FC F285          1000 	djnz	r2, KP5
02FE E843          1001 	jr	KP_INAKTIV	!Wartezeit abgelaufen!
                   1002 
0300 3A84  FF9B    1003 KP6:	inb	rl0, PIO1D_B	!Statuseingabe!
0304 0608  7F7F    1004 	andb	rl0, #%7F	!Bit 7 unbenutzt!
0308 3A04  FF99    1005 	inb	rh0, PIO1D_A	!Datenbyte einlesen!
                   1006 
030C 2102  FFFF    1007 	ld	r2,#%FFFF	!bestimmte Zeit auf ENABLE OUTPUT warten!
0310 3A94  FF93    1008 KP7:	inb	rl1, PIO0D_B
0314 A696          1009 	bitb	rl1, #6		!ENABLE OUTPUT?!
0316 E602          1010 	jr	z, KP8		!ja!
0318 F285          1011 	djnz	r2, KP7
031A E835          1012 	jr	KP_INAKTIV	!Wartezeit abgelaufen!
031C 3A86  FF93    1013 KP8:	outb	PIO0D_B, rl0	!empf. Status-INT8 zuruecksenden (nur Bit 0-4)!
0320 3A06  FF91    1014 	outb	PIO0D_A, rh0	!empf. Datenbyte zuruecksenden!
                   1015 
0324 0A08  5555    1016 	cpb	rl0, #%55	!Status-INT16 1010101!
0328 EE2E          1017 	jr	nz, KP_INAKTIV	!Statusuebertragung fehlerhaft!
032A 0A00  5555    1018 	cpb	rh0, #%55
032E EE2B          1019 	jr	nz, KP_INAKTIV	!Datenbyteuebertragung fehlerhaft!
                   1020 
                   1021 ! 3. !
0330 2102  FFFF    1022 	ld	r2, #%FFFF	!bestimmte Zeit auf Datenbyte von 8-Bit-Teil
                   1023 				 warten!
0334 3A94  FF93    1024 KP9:	inb	rl1, PIO0D_B
0338 A695          1025 	bitb	rl1, #5		!DATEN DA?!
033A E602          1026 	jr	z, KP10		!ja!
033C F285          1027 	djnz	r2, KP9
033E E823          1028 	jr	KP_INAKTIV	!Wartezeit abgelaufen!
                   1029 
0340 3A84  FF9B    1030 KP10:	inb	rl0, PIO1D_B	!Statuseingabe!
0344 0608  7F7F    1031 	andb	rl0, #%7F	!Bit 7 unbenutzt!
0348 3A04  FF99    1032 	inb	rh0, PIO1D_A	!Datenbyte einlesen!
                   1033 
034C 0A08  0000    1034 	cpb	rl0, #%00	!Status-INT16 0000000!
0350 EE1A          1035 	jr	nz, KP_INAKTIV	!Statusuebertragung fehlerhaft!
0352 0A00  0101    1036 	cpb	rh0, #%01	!Kennzeichen: Koppelschnittstelle aktiv;
                   1037 				              UDOS nicht verfuegbar!
0356 E603          1038 	jr	z, KP_AKTIV
0358 0A00  0202    1039 	cpb	rh0, #%02  	!Kennzeichen: Koppelschnittstelle aktiv;
                   1040 				              UDOS verfuegbar!
035C EE14          1041 	jr	nz, KP_INAKTIV	!Datenbyteuebertragung fehlerhaft!
                   1042 
                   1043 !Koppelschnittstelle aktiv:
                   1044  - SIO0_B deaktivieren
                   1045  - PIO1_B (Koppelschnittstelle) fuer Interruptbetrieb aktivieren!
                   1046 KP_AKTIV:
035E 6E00  0000*   1047 	ldb	PTYPORT, rh0	!Kennzeichnung: Koppelschnittstelle aktiv
                   1048 					   01 - UDOS nicht verfuegbar
                   1049 				           02 - UDOS verfuegbar!
0362 C808          1050 	ldb	rl0, #%08	!Anzahl der Terminals!
0364 6F00  0000*   1051 	ld	_numterm, r0
                   1052 
0368 C818          1053 	ldb	rl0, #COMM3
036A 3A86  FF87    1054 	outb	SIO0C_B, rl0	!SIO0_B Reset!
                   1055 
                   1056     !PIO1_B: Bit-Eingabe (Bit 0-6: Eingabe, Bit 0 loest Interrupt aus)!
036E 2102  012C'   1057 	ld	r2, #ITAB_PIO1_B
0372 2100  0005    1058 	ld	r0, #5
0376 2101  FF9F    1059 	ld	r1, #PIO1C_B
037A 3A22  0010    1060 	otirb	@r1, @r2, r0
                   1061 
                   1062     !RETI-Port initialisieren (fuer Koppelschnittstelle)!
037E C800          1063 	ldb	rl0, #0
0380 3A86  FFE1    1064 	outb	RETI_P, rl0
                   1065 
0384 E80B          1066 	jr	E0
                   1067 
                   1068 !Koppelschnittstelle inaktiv:
                   1069  - PIO1_B (Koppelschnittstelle) deaktivieren
                   1070  - SIO0_B fuer Terminalbetrieb aktivieren!
                   1071 KP_INAKTIV:
0386 C000          1072 	ldb	rh0, #%00
0388 6E00  0000*   1073 	ldb	PTYPORT, rh0	!Kennzeichnung: Koppelschnittstelle inaktiv!
038C C804          1074 	ldb	rl0, #%04	!Anzahl der Terminals!
038E 6F00  0000*   1075 	ld	_numterm, r0
                   1076 
0392 C807          1077 	ldb	rl0, #%07
0394 3A86  FF9F    1078 	outb	PIO1C_B, rl0	!Interrupt Koppelschnittstelle aus!
                   1079 
0398 DFAA          1080 	calr	INIT_CTC0_1
039A DF8B          1081 	calr	INIT_SIO0_B
                   1082 !-----------------------------------------------------------------------------!
                   1083 
                   1084 !SIO0_A initialisieren (fuer LOAD/SEND/QUIT)!
                   1085 E0:
039C DFB5          1086 	calr	INIT_CTC0_0
039E DFA4          1087 	calr	INIT_SIO0_A
                   1088 
                   1089 !Ausgabe der Systemmeldung!
03A0 7C05          1090 	ei	vi
03A2 5F00  0000*   1091 	call	WR_CRLF		!Ausgabe CRLF!
03A6 2102  002C'   1092 	ld	r2, #SYSMSG
03AA 5F00  0000*   1093 	call	WR_MSG		!Ausgabe der Systemmeldung!
03AE               1094     end ENTRY_			!Weiterlauf bei CMDLOP!
                   1095 
                   1096 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1097 PROCEDURE CMDLOP
                   1098 Kommandoeingabeschleife
                   1099 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1100 
                   1101   GLOBAL
03AE               1102     CMDLOP procedure
                   1103       entry
03AE 7C05          1104 	ei	vi		!zusaetzlich!
03B0 210F  0000*   1105 	ld	r15, #STACK
03B4 0DF9  03AE'   1106 	push	@r15, #CMDLOP	!Rueckkehradresse fuer die Monitorroutinen!
03B8 6009  0000*   1107 	ldb	rl1, FLAG0
03BC 0701  0006    1108 	and	r1, #%0006
03C0 6E09  0000*   1109 	ldb	FLAG0, rl1	!set Bit1,2!
03C4 6008  0000*   1110 	ldb	rl0, PROMT
03C8 5F00  0000*   1111 	call	TYWR		!PROMT ausgeben!
03CC 5F00  0000*   1112 	call	RD_LINE_INBFF	!Einlesen der eingegebenen Zeile in INBFF;
                   1113 				 rl0:=1. Zeichen der Eingabezeile ungl. Space;
                   1114 				 INPTR zeigt auf dieses Zeichen!
03D0 EE08          1115 	jr	nz, CMDL1	!rl0 ungleich CR!
                   1116 
03D2 6602  0000*   1117 	bitb	FLAG1, #%02	!Bit 2 = NEXT-Flag!
03D6 E605          1118 	jr	z, CMDL1	!kein NEXT-Betrieb!
                   1119 
                   1120 !NEXT-Flag gesetzt und nur CR als Kommando eingegeben!
03D8 C84E          1121 	ldb	rl0, #'N'	!nach Abarbeitung des NEXT-Kommandos kann
                   1122 				 durch Eingabe von CR in der Kommandoeingabe-
                   1123 				 schleife das NEXT-Kommando wiederholt werden!
03DA 6101  0000*   1124 	ld	r1, INPTR
03DE 6E18  0000*   1125 	ldb	INBFF(r1), rl0	!Next-Kommando in Eingabepuffer eintragen!
                   1126 
                   1127 !Berechnen der Zeichenzahl des eingeg. Kommandonamens!
                   1128 CMDL1:
03E2 6202  0000*   1129 	resb	FLAG1, #%02	!Flag: NEXT-Betrieb ruecksetzen!
03E6 610B  0000*   1130 	ld	r11, INPTR	!Stand INPTR retten (zeigt auf 1. Zeichen)!
03EA 2108  0000    1131 	ld	r8, #0		!r8 - Zeichenzaehler des eingeg. Kommandos!
                   1132 CMDL2:
03EE 5F00  0000*   1133 	call	GET_CHR		!rl0 := Zeichen, auf das INPTR zeigt,
                   1134 				 INPTR := INPTR + 1!
03F2 E605          1135 	jr	z, CMDL3	!Zeichen = CR!
03F4 0A08  2020    1136 	cpb	rl0, #' '
03F8 E602          1137 	jr	z, CMDL3	!Zeichen = SPACE!
03FA A980          1138 	inc	r8, #1		!Zeichenzaehler erhoehen!
03FC E8F8          1139 	jr	CMDL2		!naechstes Zeichen!
                   1140 !Kommando in Kommandoliste suchen!
                   1141 CMDL3:
03FE 210A  005C'   1142 	ld	r10, #CMD_LISTE	!r10 - Zeiger auf akt. Pos. in CMD_LISTE!
                   1143 CMDL4:
0402 6F0B  0000*   1144 	ld	INPTR, r11	!INPTR zeigt auf 1. Zeichen des eingegebenen
                   1145 				 Kommandos,
                   1146 				 r8 = Laenge des eingegebenen Kommandos!
0406 21A9          1147 	ld	r9, @r10	!r9:=Laenge des akt. Kommandos in CMD_LISTE!
0408 0B09  FFFF    1148 	cp	r9, #%FFFF
040C E653          1149 	jr	z, ERROR	!Ende Kommandoliste, Kommando nicht gefunden!
040E A9A1          1150 	inc	r10, #2		!r10 zeigt auf 1. Zeichen des akt. Kommandos
                   1151 				 in CMD_LISTE!
0410 8B89          1152 	cp	r9, r8	
0412 E605          1153 	jr	z, CMDL6	!Kommandolaengen sind gleich!
                   1154 CMDL5:
0414 819A          1155 	add	r10, r9		!Kommandonamen ueberspringen!
0416 A9A2          1156 	inc	r10, #3
0418 070A  FFFE    1157 	and	r10, #%FFFE	!Kommandoadresse ueberspringen,
                   1158 				 r10 zeigt auf naechstes Kommando in CMD_LISTE!
041C E8F2          1159 	jr	CMDL4		!naechstes Kommando vergleichen!
                   1160 
                   1161 CMDL6:
041E 5F00  0000*   1162 	call	GET_CHR		!rl0 := Zeichen, auf das INPTR zeigt,
                   1163 				 INPTR := INPTR + 1!
0422 0AA8          1164 	cpb	rl0, @r10	!Vergleich der Kommandozeichen!
0424 EEF7          1165 	jr	nz, CMDL5	!Kommandonamen nicht identisch!
0426 A9A0          1166 	inc	r10, #1
0428 F986          1167 	djnz	r9, CMDL6	!naechstes Zeichen!
                   1168 
042A A9A0          1169 	inc	r10, #1
042C 070A  FFFE    1170 	and	r10, #%FFFE	!r10 zeigt auf Adresse der Monitorroutine!
0430 21A2          1171 	ld	r2, @r10
0432 1E28          1172 	jp	@r2		!Absprung in die Monitorroutine!
0434               1173     end CMDLOP
                   1174 
                   1175 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1176 PROCEDURE INIT_CTC0_0
                   1177 Initialisierung CTC0_0 fuer Baudrate SIO0_A
                   1178 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1179 
                   1180   GLOBAL
0434               1181     INIT_CTC0_0 procedure
                   1182       entry
0434 93F0          1183 	push	@r15, r0
0436 C057          1184 	ldb	rh0, #%57	!kein Int., Zaehler, Vorteiler 16, Zeitkonst.!
0438 C802          1185 	ldb	rl0, #BAUD9600	!Baudrate SIO0 Kanal A!
043A 3A06  FFA9    1186 	outb	CTC0_0, rh0
043E 3A86  FFA9    1187 	outb	CTC0_0, rl0
0442 97F0          1188 	pop	r0, @r15
0444 9E08          1189 	ret
0446               1190     end INIT_CTC0_0 
                   1191  
                   1192 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1193 PROCEDURE INIT_CTC0_1
                   1194 Initialisierung CTC0_1 fuer Baudrate SIO0_B
                   1195 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1196 
                   1197   GLOBAL
0446               1198     INIT_CTC0_1 procedure
                   1199       entry
0446 93F0          1200 	push	@r15, r0
0448 C057          1201 	ldb	rh0, #%57	!kein Int., Zaehler, Vorteiler 16, Zeitkonst.!
044A C802          1202 	ldb	rl0, #BAUD9600	!Baudrate SIO0 Kanal B!
044C 3A06  FFAB    1203 	outb	CTC0_1, rh0
0450 3A86  FFAB    1204 	outb	CTC0_1, rl0
0454 97F0          1205 	pop	r0, @r15
0456 9E08          1206 	ret
0458               1207     end INIT_CTC0_1 
                   1208  
                   1209 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1210 PROCEDURE INIT_SIO0_A
                   1211 Initialisierung SIO0_A fuer LOAD/SEND/QUIT
                   1212 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1213 
                   1214   GLOBAL
0458               1215     INIT_SIO0_A procedure
                   1216       entry
0458 93F0          1217 	push	@r15, r0
045A 93F1          1218 	push	@r15, r1
045C 93F2          1219 	push	@r15, r2
                   1220 
045E 2102  0131'   1221 	ld	r2, #ITAB_SIO0_A
0462 2100  0009    1222 	ld	r0, #9
0466 2101  FF85    1223 	ld	r1, #SIO0C_A
046A 3A22  0010    1224 	otirb	@r1, @r2, r0
                   1225 
046E 2102  0143'   1226 	ld	r2, #ITAB_SIO0_INTVEK
0472 2100  0002    1227 	ld	r0, #2
0476 2101  FF87    1228 	ld	r1, #SIO0C_B
047A 3A22  0010    1229 	otirb	@r1, @r2, r0
                   1230 
047E 97F2          1231 	pop	r2, @r15
0480 97F1          1232 	pop	r1, @r15
0482 97F0          1233 	pop	r0, @r15
0484 9E08          1234 	ret
0486               1235     end INIT_SIO0_A 
                   1236  
                   1237 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1238 PROCEDURE INIT_SIO0_B
                   1239 Initialisierung SIO0_B fuer Terminalbetrieb
                   1240 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1241 
                   1242   GLOBAL
0486               1243     INIT_SIO0_B procedure
                   1244       entry
0486 93F0          1245 	push	@r15, r0
0488 93F1          1246 	push	@r15, r1
048A 93F2          1247 	push	@r15, r2
                   1248 
048C 2102  013A'   1249 	ld	r2, #ITAB_SIO0_B
0490 2100  0009    1250 	ld	r0, #9
0494 2101  FF87    1251 	ld	r1, #SIO0C_B
0498 3A22  0010    1252 	otirb	@r1, @r2, r0
                   1253 
049C 2102  0143'   1254 	ld	r2, #ITAB_SIO0_INTVEK
04A0 2100  0002    1255 	ld	r0, #2
04A4 2101  FF87    1256 	ld	r1, #SIO0C_B
04A8 3A22  0010    1257 	otirb	@r1, @r2, r0
                   1258 
04AC 97F2          1259 	pop	r2, @r15
04AE 97F1          1260 	pop	r1, @r15
04B0 97F0          1261 	pop	r0, @r15
04B2 9E08          1262 	ret
04B4               1263     end INIT_SIO0_B 
                   1264 
                   1265 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1266 PROCEDURE ERROR
                   1267 allgemeine Fehlerprozedur
                   1268 Ausgabe von '?' und Sprung in Kommandoeingabeschleife
                   1269 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1270 
                   1271   GLOBAL
04B4               1272     ERROR procedure
                   1273       entry
04B4 C83F          1274 	ldb	rl0, #'?'
04B6 5F00  0000*   1275 	call	TYWR
04BA 4D05  0000*   1276 	ld	OUTPTR, #0
04BE 0000  
04C0 210F  0000*   1277 	ld	r15, #STACK
04C4 5E08  03AE'   1278 	jp	CMDLOP
04C8               1279     end ERROR
                   1280 
                   1281 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1282 PROCEDURE UINSTR_ERR
                   1283 Trap-Routine fuer nichtimplementierte Befehle
                   1284 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1285 
                   1286   INTERNAL
04C8               1287     UINSTR_ERR procedure
                   1288       entry
04C8 2102  04D0'   1289 	ld	r2, #UINSTR_TXT
04CC 5E08  05E6'   1290 	jp	_ERR
04D0               1291     end UINSTR_ERR
                   1292 
                   1293 UINSTR_TXT:
04D0 0024          1294 	WORD := UINSTR_END - UINSTR_TXT - 2
04D2 55  4E  49    1295 	ARRAY [* BYTE] := 'UNIMPLEMENTED INSTRUCTION TRAP  ID= '
04D5 4D  50  4C  
04D8 45  4D  45  
04DB 4E  54  45  
04DE 44  20  49  
04E1 4E  53  54  
04E4 52  55  43  
04E7 54  49  4F  
04EA 4E  20  54  
04ED 52  41  50  
04F0 20  20  49  
04F3 44  3D  20  
                   1296 UINSTR_END:
                   1297 
                   1298 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1299 PROCEDURE PINSTR_ERR
                   1300 Trap-Routine fuer priviligierte Befehle
                   1301 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1302 
                   1303   INTERNAL
04F6               1304     PINSTR_ERR procedure
                   1305       entry
04F6 2102  04FC'   1306 	ld	r2, #PINSTR_TXT
04FA E875          1307 	jr	_ERR
04FC               1308     end PINSTR_ERR
                   1309 
                   1310 PINSTR_TXT:
04FC 0021          1311 	WORD := PINSTR_END - PINSTR_TXT - 2
04FE 50  52  49    1312 	ARRAY [* BYTE] := 'PRIVILEGED INSTRUCTION TRAP  ID= '
0501 56  49  4C  
0504 45  47  45  
0507 44  20  49  
050A 4E  53  54  
050D 52  55  43  
0510 54  49  4F  
0513 4E  20  54  
0516 52  41  50  
0519 20  20  49  
051C 44  3D  20  
                   1313 PINSTR_END:
                   1314  
                   1315 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1316 PROCEDURE SC_ENTRY
                   1317 SYSTEM-CALL-ENTRY
                   1318 
                   1319 Bei Aufruf eines Unterprogramms ueber System Call:
                   1320 Input:	r3 darf keine Eingabewerte fuer das Unterprogramm enthalten
                   1321 Output: r3 enthaelt Wert von r0 nach Ausfuehrung des Unterprogramms
                   1322 	   (d.h. evtl. in r0 vom Unterprogramm zurueckgegebene Werte werden
                   1323 	   bei Aufruf ueber System Call in r3 zurueckgegeben)
                   1324 zerstoerte Register : r3
                   1325 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1326 
                   1327   INTERNAL
0520               1328     SC_ENTRY procedure
                   1329       entry
0520 93E0          1330 	push	@r14, r0
0522 7D02          1331 	ldctl	r0, FCW
0524 A30F          1332 	res	r0, #%0F
0526 7D0A          1333 	ldctl	FCW, r0
0528 4CF1  0003    1334 	cpb	3(r15), #1	!SC_01 = segmentierte Arbeitsweise!
052C 0101  
052E EE03          1335 	jr	nz, SC_02
                   1336  
0530 65FF  0004    1337 	set	4(r15), #15	!Segment-Bit im FCW setzen!
0534 E839          1338 	jr	SC_END
                   1339 	
                   1340 SC_02:
0536 4CF1  0003    1341 	cpb	3(r15), #2	!SC_02 = nichtsegmentierte Arbeitsweise!
053A 0202  
053C EE03          1342 	jr	nz, SC_X3
053E 63FF  0004    1343 	res	%04(r15), #15	!Segment-Bit im FCW ruecksetzen!
0542 E832          1344 	jr	SC_END
                   1345 	
                   1346 SC_X3:
0544 97F0          1347 	pop	r0, @r15
0546 4CF4  0001    1348 	testb	1(r15)		!SC_00 = BREAK ?!
054A EE22          1349 	jr	nz, NO_BRK
054C 6F00  0000*   1350 	ld	SV_R, r0
0550 5D0E  0000*   1351 	ldl	SVSTK, rr14
0554 210F  0000*   1352 	ld	r15, #STACK
0558 5F00  0000*   1353 	call	SAVREG
055C 6907  0002*   1354 	inc	SVSTK + 2, #8
0560 6B01  0000*   1355 	dec	PC_OFF, #%02
0564 6B00  0000*   1356 	dec	NXTCTR, #%01
0568 5E0E  0000*   1357 	jp	nz, GO_NXT
056C 4D05  0000*   1358 	ld	NXTCTR, #1
0570 0001  
0572 5F00  0000*   1359 	call	RETI_CTC0_3
0576 7C05          1360 	ei	vi
                   1361 	
0578 2102  05B2'   1362 	ld	r2, #T_BRK	!Text: BREAK AT ....!
057C 5F00  0000*   1363 	call	WR_MSG
0580 6105  0000*   1364 	ld	r5, PC_OFF
0584 5F00  0000*   1365 	call	BTOH16
0588 5F00  0000*   1366 	call	WR_OUTBFF_CR
058C 5E08  03AE'   1367 	jp	CMDLOP
                   1368 
                   1369 NO_BRK:
0590 93F0          1370 	push	@r15, r0
0592 60F0  0003    1371 	ldb	rh0, 3(r15)	!Nummer des SC laden!
0596 A00B          1372 	ldb	rl3, rh0
0598 8C38          1373 	clrb	rh3
059A 0303  0004    1374 	sub	r3, #4		!SC_04 = 1. Adresse in SC_ADR-Liste!
059E 6133  05BE'   1375 	ld	r3, SC_ADR(r3)	!Adresse des UP zur Ausfuehrung des SC laden!
05A2 7C05          1376 	ei	vi
                   1377 	
05A4 1F30          1378 	call	@r3		!Aufruf des UP!
05A6 A103          1379 	ld	r3, r0
                   1380 SC_END:
05A8 7D02          1381 	ldctl	r0, FCW
                   1382 	
05AA A50F          1383 	set	r0, #%0F	!segmentierter Mode einstellen!
05AC 7D0A          1384 	ldctl	FCW, r0
                   1385 	
05AE 97E0          1386 	pop	r0, @r14
05B0 7B00          1387 	iret	
05B2               1388     end SC_ENTRY
                   1389 
                   1390   INTERNAL
05B2 0009          1391 T_BRK:	WORD := %0009
05B4 42  52  45    1392 	ARRAY [* BYTE] := 'BREAK AT  '
05B7 41  4B  20  
05BA 41  54  20  
05BD 20  
                   1393 
                   1394 !------------------------------------------------------------------------------
                   1395 Tabelle der Monitorroutinen, die ueber System Calls aufrufbar sind
                   1396 ------------------------------------------------------------------------------!
                   1397  
                   1398   INTERNAL
05BE 0000* 0000*   1399 SC_ADR	ARRAY [* WORD] := [TYRD TYWR RD_LINE_BFF WR_CRLF WR_MSG BTOH16
05C2 0000* 0000* 
05C6 0000* 0000* 
05CA 0000* 0000* 
05CE 0000* 0000* 
05D2 0000* 0000* 
05D6 03AE' 0000* 
05DA 0000* 0000* 
05DE 0000* 0000* 
                   1400                            WR_OUTBFF_CR BTOH8 PUT_SEGNR PUT_CHR
                   1401 			   WOCF_MCZ TYWR_MCZ CMDLOP DISK
                   1402 			   TYRD_UDOS_INT TYWR_UDOS_INT FLOPPY WR_OUTBFF]
                   1403 
                   1404 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1405 PROCEDURE MMU_ERR
                   1406 Segment-Trap-Routine fuer MMU-Fehler
                   1407 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1408 
                   1409   INTERNAL
05E2               1410     MMU_ERR procedure
                   1411       entry
05E2 2102  05F8'   1412 	ld     	r2, #MMU_TXT
                   1413 _ERR:
05E6 21F5          1414 	ld	r5, @r15
05E8 5F00  0000*   1415 	call	WR_MSG
05EC 5F00  0000*   1416 	call	BTOH16
05F0 5F00  0000*   1417 	call	WR_OUTBFF_CR
05F4 5E08  03AE'   1418 	jp	CMDLOP
05F8               1419     end MMU_ERR 
                   1420  
                   1421 MMU_TXT:
05F8 000D          1422 	WORD := MMU_END - MMU_TXT - 2
05FA 4D  4D  55    1423 	ARRAY [* BYTE] := 'MMU TRAP ID= '
05FD 20  54  52  
0600 41  50  20  
0603 49  44  3D  
0606 20  
                   1424 MMU_END:
                   1425  
                   1426 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1427 PROCEDURE NMI_INT
                   1428 NMI-Routine
                   1429 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1430 
                   1431   GLOBAL
0608               1432     NMI_INT procedure		!Routine wird nach dem ersten Tastendruck
                   1433 				 in PSAREA aktiviert!
                   1434       entry
0608 6600  0000*   1435 	bitb	FLAG0, #%00
060C EE0B          1436 	jr	nz, NMI1	!Bit0/Flag0 gesetzt:--> ruecksetzen
                   1437 				 (empf. Zeichen ist ASCII-Zeichen)!
060E 5D0E  0000*   1438 	ldl	SVSTK, rr14
0612 210F  0000*   1439 	ld	r15, #STACK
0616 6F00  0000*   1440 	ld	SV_R, r0
061A 5F00  0000*   1441 	call	SAVREG		!Register im Rettungsbereich eintragen!
061E 6907  0002*   1442 	inc	SVSTK + 2, #8
0622 E804          1443 	jr	NMI2
                   1444 
                   1445 NMI1:
0624 6200  0000*   1446 	resb	FLAG0, #%00	!ruecksetzen!
0628 210F  0000*   1447 	ld	r15, #STACK
                   1448 NMI2:
062C 7C05          1449 	ei	vi
                   1450 	
062E 5F00  0000*   1451 	call	WR_CRLF		!Ausgabe CR LF an Terminal!
0632 2102  063E'   1452 	ld	r2, #T_NMI	!Ausgabe: 'NMI'!
0636 5F00  0000*   1453 	call	WR_MSG
063A 5E08  03AE'   1454 	jp	CMDLOP
063E               1455     end NMI_INT
                   1456 
                   1457   INTERNAL
063E 0005          1458 T_NMI:	WORD := %0005
0640 4E  4D  49    1459 	ARRAY [* BYTE] := 'NMI %0D'
0643 20  0D  
                   1460 
                   1461 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1462 PROCEDURE NVI_ERR
                   1463 Interrupt-Routine fuer uninitialisierten nichtvektorisierten Interrupt (NVI)
                   1464 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1465 
                   1466   INTERNAL
0646               1467     NVI_ERR procedure
                   1468       entry
0646 2102  064C'   1469 	ld	r2, #NVI_TXT
064A E8CD          1470 	jr	_ERR
064C               1471     end NVI_ERR
                   1472 
                   1473 NVI_TXT:
064C 002F          1474 	WORD := NVI_END - NVI_TXT - 2
064E 55  4E  49    1475 	ARRAY [* BYTE] := 'UNINITIALIZED NONVECTORED INTERRUPT ENTRY  ID= '
0651 4E  49  54  
0654 49  41  4C  
0657 49  5A  45  
065A 44  20  4E  
065D 4F  4E  56  
0660 45  43  54  
0663 4F  52  45  
0666 44  20  49  
0669 4E  54  45  
066C 52  52  55  
066F 50  54  20  
0672 45  4E  54  
0675 52  59  20  
0678 20  49  44  
067B 3D  20  
                   1476 NVI_END:
                   1477  
                   1478 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1479 PROCEDURE VI_ERR
                   1480 Interrupt-Routine fuer uninitialisierten vektorisierten Interrupt (VI)
                   1481 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1482 
                   1483   INTERNAL
067E               1484     VI_ERR procedure
                   1485       entry
067E 2102  0684'   1486 	ld	r2, #VI_TXT
0682 E8B1          1487 	jr	_ERR
0684               1488     end VI_ERR
                   1489 
                   1490 VI_TXT:
0684 002C          1491 	WORD := VI_END - VI_TXT - 2
0686 55  4E  49    1492 	ARRAY [* BYTE] := 'UNINITIALIZED VECTORED INTERRUPT ENTRY  ID= '
0689 4E  49  54  
068C 49  41  4C  
068F 49  5A  45  
0692 44  20  56  
0695 45  43  54  
0698 4F  52  45  
069B 44  20  49  
069E 4E  54  45  
06A1 52  52  55  
06A4 50  54  20  
06A7 45  4E  54  
06AA 52  59  20  
06AD 20  49  44  
06B0 3D  20  
                   1493 VI_END:
                   1494  
                   1495 END p_init

   0 errors
Assembly complete
