

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 	P8000-PROM (MONITOR)	Modul: p_comm
                      6 
                      7 	Bearbeiter:	J. Zabel
                      8 	Datum:		15.04.1987
                      9 	Version:	2.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_comm
                     16 ------------------------------
                     17 Dieser Modul umfasst verschiedene Monitorkommandos
                     18 (D, C, F, M, PR, PW, PRS, PWS, HR, HW, FF, FR, FW).
                     19 
                     20 Prozeduren
                     21 ----------
                     22 DISPLAY
                     23 TST_WBL
                     24 
                     25 COMPARE
                     26 PUT_ADR_INHALT
                     27 
                     28 FILL
                     29 
                     30 MOVE
                     31 
                     32 PORT_READ
                     33 PORT_WRITE
                     34 PORT_READ_SPECIAL
                     35 PORT_WRITE_SPECIAL
                     36 PORT_RD
                     37 PORT_WR
                     38 P_IN
                     39 PS_IN
                     40 P_OUT
                     41 PS_OUT
                     42 
                     43 HARD_DISK_READ
                     44 HARD_DISK_WRITE
                     45 HARD_DISK
                     46 FLOPPY_FORMAT
                     47 FLOPPY_READ
                     48 FLOPPY_WRITE
                     49 FLOPPY_BLOCK
                     50 ==============================================================================!
                     51 
                     52 
                     53 p_comm module
                     54 
                     55 $SECTION PROM
                     56 
                     57 !anfang prom.include!
                     58 !******************************************************************************
                     59 allgemeine Vereinbarungen (Stand: 12.12.1986)
                     60 ******************************************************************************!
                     61 
                     62 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     63 externe Prozeduren und Marken
                     64 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     65 
                     66   EXTERNAL
                     67 INIT_CTC0_0		procedure		!Modul p_init!
                     68 INIT_CTC0_1		procedure		!Modul p_init!
                     69 INIT_SIO0_A		procedure		!Modul p_init!
                     70 INIT_SIO0_B		procedure		!Modul p_init!
                     71 CMDLOP			procedure		!Modul p_init!
                     72 ERROR			procedure		!Modul p_init!
                     73 NMI_INT			procedure		!Modul p_init!
                     74 
                     75 PTY_INT			procedure		!Modul p_term!
                     76 PTY_ERR			procedure		!Modul p_term!
                     77 KOPPEL_INT		procedure		!Modul p_term!
                     78 INCPTR			procedure		!Modul p_term!
                     79 TYRD			procedure		!Modul p_term!
                     80 TYWR			procedure		!Modul p_term!
                     81 TYRD_UDOS_INT		procedure		!Modul p_term!
                     82 TYRD_UDOS_POL		procedure		!Modul p_term!
                     83 TYWR_UDOS_INT		procedure		!Modul p_term!
                     84 TYWR_UDOS_POL		procedure		!Modul p_term!
                     85 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     86 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     87 KP_OUTB			procedure		!Modul p_term!
                     88 KP_INB			procedure		!Modul p_term!
                     89 RD_LINE_BFF		procedure		!Modul p_term!
                     90 RD_LINE_INBFF		procedure		!Modul p_term!
                     91 WR_CRLF			procedure		!Modul p_term!
                     92 WR_MSG			procedure		!Modul p_term!
                     93 WR_OUTBFF_CR		procedure		!Modul p_term!
                     94 WR_OUTBFF		procedure		!Modul p_term!
                     95 HTOB			procedure		!Modul p_term!
                     96 BTOH16			procedure		!Modul p_term!
                     97 BTOH8			procedure		!Modul p_term!
                     98 GET_CHR			procedure		!Modul p_term!
                     99 GET_SIGN		procedure		!Modul p_term!
                    100 GET_SIGNW		procedure		!Modul p_term!
                    101 GET_SGNR		procedure		!Modul p_term!
                    102 GET_HEXZ		procedure		!Modul p_term!
                    103 GET_ADR			procedure		!Modul p_term!
                    104 GET_PAR			procedure		!Modul p_term!
                    105 RD_DATA			procedure		!Modul p_term!
                    106 GET_DATA		procedure		!Modul p_term!
                    107 WR_R5_RDDATA		procedure		!Modul p_term!
                    108 WR_OBF_RDDATA		procedure		!Modul p_term!
                    109 PUT_CHR			procedure		!Modul p_term!
                    110 PUT_3C			procedure		!Modul p_term!
                    111 PUT_2CHR		procedure		!Modul p_term!
                    112 PUT_SEGNR		procedure		!Modul p_term!
                    113 PUT_SGNR		procedure		!Modul p_term!
                    114 
                    115 DISPLAY			procedure		!Modul p_comm!
                    116 COMPARE			procedure		!Modul p_comm!
                    117 FILL			procedure		!Modul p_comm!
                    118 MOVE			procedure		!Modul p_comm!
                    119 PORT_READ		procedure		!Modul p_comm!
                    120 PORT_WRITE		procedure		!Modul p_comm!
                    121 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    122 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    123 HARD_DISK_READ		procedure		!Modul p_comm!
                    124 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    125 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    126 FLOPPY_READ		procedure		!Modul p_comm!
                    127 FLOPPY_WRITE		procedure		!Modul p_comm!
                    128 
                    129 REGISTER		procedure		!Modul p_brk!
                    130 SAVREG			procedure		!Modul p_brk!
                    131 BREAK			procedure		!Modul p_brk!
                    132 GO			procedure		!Modul p_brk!
                    133 GO_NXT			procedure		!Modul p_brk!
                    134 NEXT			procedure		!Modul p_brk!
                    135 RETI_CTC0_3		procedure		!Modul p_brk!
                    136 
                    137 TEST_			procedure		!Modul p_test!
                    138 
                    139 GET			procedure		!Modul p_gesa!
                    140 SAVE			procedure		!Modul p_gesa!
                    141 QUIT8			procedure		!Modul p_gesa!
                    142 QUIT8_RESET		procedure		!Modul p_gesa!
                    143 FLOPPY			procedure		!Modul p.gesa!
                    144 RM_GET			procedure		!Modul p_gesa!
                    145 RM_SAVE			procedure		!Modul p_gesa!
                    146 RM_QUIT			procedure		!Modul p_gesa!
                    147 
                    148 OS_BOOT			procedure		!Modul p_boot!
                    149 AUTOBOOT		procedure		!Modul p_boot!
                    150 
                    151 DISK			procedure		!Modul p_disk!
                    152 
                    153 QUIT			procedure		!Modul p_ldsd!
                    154 LOAD			procedure		!Modul p_ldsd!
                    155 MCZ_INT			procedure		!Modul p_ldsd!
                    156 MCZ_ERR			procedure		!Modul p_ldsd!
                    157 TYWR_MCZ		procedure		!Modul p_ldsd!
                    158 WOCF_MCZ		procedure		!Modul p_ldsd!
                    159 SEND			procedure		!Modul p_ldsd!
                    160 
                    161 MON16_1H		word			!Modul p.crc!
                    162 N_MON16_1H		word			!Modul p.crc!
                    163 MON16_1L		word			!Modul p.crc!
                    164 N_MON16_1L		word			!Modul p.crc!
                    165 MON16_2H		word			!Modul p.crc!
                    166 N_MON16_2H		word			!Modul p.crc!
                    167 MON16_2L		word			!Modul p.crc!
                    168 N_MON16_2L		word			!Modul p.crc!
                    169 
                    170 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    171 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    172 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    173 
                    174   EXTERNAL
                    175 RAM_ANF		ARRAY [%10 WORD]
                    176 NSP_OFF		WORD
                    177 		ARRAY [%3F WORD]	!Stackbereich!
                    178 STACK		WORD
                    179 		ARRAY [4 WORD]
                    180 _numterm	WORD 			!Anzahl der Terminals!
                    181 PTYPORT		BYTE			!Terminalkanal:
                    182 					 00 - SIO0_B (16-Bit-Teil)
                    183 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    184 					      Koppelschnittstelle!
                    185 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    186 					 betrieb ueber Koppelschnittstelle:
                    187 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    188 									leer
                    189 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    190 								  nicht leer!
                    191 		BYTE
                    192 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    193 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    194 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    195 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    196 					 gesteuerte Eingabe vom Terminal-
                    197 					 kanal!
                    198 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer ZLOAD/ZSEND!
                    199 MAXLEN		WORD			!maximale Zeilenlaenge!
                    200 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    201 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    202 		                         (Pufferlaenge)!
                    203 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    204 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    205 					 (naechster freier Platz)!
                    206 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    207 					 (naechstes auszulesende Zeichen)!
                    208 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    209 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    210 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    211 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    212 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    213 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    214 W23B4		WORD
                    215 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    216 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    217 					 schreibenden PORT-Datenwert!	
                    218 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    219 		WORD			!unbenutzt!
                    220 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    221 SVSTK		LONG
                    222 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    223 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    224 FCW_		WORD			!FCW im Registerrettungsbereich!
                    225 RF_CTR		WORD			!Merker: Refresh Control Register!
                    226 N4_		WORD			!Normalstack R14!
                    227 N5_		WORD			!Normalstack R15!
                    228 PS_		WORD			!Program-Status-Area Segment!
                    229 PO_	 	WORD			!Program-Status-Area Offset!
                    230 		WORD			!unbenutzt!
                    231 !Flags!
                    232 FLAG0	BYTE
                    233 FLAG1	BYTE
                    234 !Variablen (initialisiert bei Systemstart)!
                    235 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    236 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    237 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    238 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    239 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    240 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    241 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    242 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    243 PROMT	WORD		!Promt-Zeichen (%2000)!
                    244 !---------------------------------------------------!
                    245 !Program Status Area (initialisiert bei Systemstart)!
                    246 PSAREA
                    247 !		                    ID    FCW   PCSEG PCOFF!
                    248 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    249 		               RESERVED!
                    250 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    251 		               UNIMLEMENTED INSTRUCTIONS!
                    252 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    253 		               PRIVILEGED INSTRUCTIONS!
                    254 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    255 		               SYSTEM_CALL INSTRUCTIONS!
                    256 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    257 		               SEGMENT TRAP!
                    258 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    259 		               NONMASKABLE INTERRUPT
                    260 		               (AUTOBOOT vor erster Terminaleingabe;
                    261 		                NMI_INT nach erster Terminaleingabe)!
                    262 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    263 		               NONVECTORED INTERRUPT!
                    264 ! VECTORED INTERRUPT!
                    265 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    266 		               VECTORED INTERRUPT (ID, FCW)!
                    267 ! VI - Sprung-Tabelle (128 Eintraege) !
                    268 !		                    SEG   OFFSET!
                    269 !CTC0!
                    270 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    271 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    272 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    273 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    274 		               fuer GO bzw. NEXT!
                    275 !PIO1!
                    276 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    277 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    278 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    279 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    280 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    281 !SIO0!
                    282 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    283 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    284 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    285 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    286 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    287 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    288 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    289 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    290 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    291 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    292 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    293 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    294 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    295 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    296 !---------------------------------------------------!
                    297  
                    298 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    299 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    300 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    301 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    302 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    303 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    304 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    305 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    306 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    307 ERR_CNT		WORD	!Fehlerzaehler!
                    308 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    309 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
                    310 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    311 		                 (%0000-->nein / %FFFF-->ja)!
                    312 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    313 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    314 REM_MMU1	WORD
                    315 REM_MMU2	WORD
                    316 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    317 		ARRAY [%36 WORD] !unbenutzt!
                    318 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    319 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    320 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    321 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    322 					 (naechster freier Platz)!
                    323 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    324 			 		 naechstes auszulesende Zeichen)!
                    325 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    326 					 gesteuerte Eingabe bei Dateitransfer
                    327 					 von/zu UDOS bzw. Blocktransfer!
                    328 
                    329 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    330 System Calls
                    331 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    332 
                    333   CONSTANT
                    334 SC_SEGV			:= %01		!Modul p.term!
                    335 SC_NSEGV		:= %02		!Modul p.term!
                    336 SC_TYRD			:= %04		!Modul p.term!
                    337 SC_TYWR			:= %06		!Modul p.term!
                    338 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    339 SC_WR_CRLF		:= %0A		!Modul p.term!
                    340 SC_WR_MSG		:= %0C		!Modul p.term!
                    341 SC_BTOH16		:= %0E		!Modul p.term!
                    342 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    343 SC_BTOH8		:= %12		!Modul p.term!
                    344 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    345 SC_PUT_CHR		:= %16		!Modul p.term!
                    346 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    347 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    348 SC_CMDLOP		:= %1C		!Modul p.init!
                    349 SC_DISK			:= %1E		!Modul p.disk!
                    350 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    351 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    352 SC_FLOPPY		:= %24		!Modul p.gesa!
                    353 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    354 
                    355 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    356 spezielle ASCII-Zeichen
                    357 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    358 
                    359   CONSTANT
                    360 SOH	:= %01
                    361 STX	:= %02
                    362 ETX	:= %03
                    363 EOT	:= %04
                    364 ACK	:= %06
                    365 BEL	:= %07
                    366 BS	:= %08
                    367 LF	:= %0A
                    368 CR	:= %0D
                    369 NAK	:= %15
                    370 CAN	:= %18
                    371 ESC	:= %1B
                    372 
                    373 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    374 Hardwareadressen
                    375 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    376 
                    377   CONSTANT
                    378 
                    379 !8-Bit-Teil!
                    380 
                    381 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    382 SIO0C_B_8	:= %27
                    383 
                    384 !16-Bit-Teil!
                    385 
                    386 SIO0	:= %FF81	!Kanal A (XB1/TTY4): LOAD/SEND/QUIT;
                    387 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    388 SIO0D_A	:= SIO0 + 0
                    389 SIO0D_B	:= SIO0 + 2
                    390 SIO0C_A	:= SIO0 + 4
                    391 SIO0C_B	:= SIO0 + 6
                    392 
                    393 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    394 			 Kanal B (XB4/TTY7): unbenutzt!
                    395 SIO1D_A	:= SIO1 + 0
                    396 SIO1D_B	:= SIO1 + 2
                    397 SIO1C_A	:= SIO1 + 4
                    398 SIO1C_B	:= SIO1 + 6
                    399 
                    400 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    401 			 fuer Terminal und Kommandos "GE", "S", 
                    402 			 "Q", "QRES", "O U" und Floppytreiber
                    403 			 Kanal A: Datenausgabe
                    404 			 Kanal B: Statusausgabe/Steuerport!
                    405 PIO0D_A	:= PIO0 + 0
                    406 PIO0D_B	:= PIO0 + 2
                    407 PIO0C_A	:= PIO0 + 4
                    408 PIO0C_B	:= PIO0 + 6
                    409 
                    410 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    411 			 fuer Terminal und Kommandos "GE", "S",
                    412 			 "Q", "QRES", "O U" und Floppytreiber
                    413                          Kanal A: Dateneingabe
                    414 			 Kanal B: Statuseingabe/Steuerport!
                    415 PIO1D_A	:= PIO1 + 0
                    416 PIO1D_B	:= PIO1 + 2
                    417 PIO1C_A	:= PIO1 + 4
                    418 PIO1C_B	:= PIO1 + 6
                    419 
                    420 PIO2	:= %FFA1	!(XB5): Winchester
                    421                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    422 PIO2D_A	:= PIO2 + 0
                    423 PIO2D_B	:= PIO2 + 2
                    424 PIO2C_A	:= PIO2 + 4
                    425 PIO2C_B	:= PIO2 + 6
                    426 
                    427 CTC0	:= %FFA9
                    428 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    429 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    430 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    431 CTC0_3	:= CTC0 + 6	! Next !
                    432 
                    433 CTC1	:= %FFB1
                    434 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    435 CTC1_1	:= CTC1 + 2
                    436 CTC1_2	:= CTC1 + 4
                    437 CTC1_3	:= CTC1 + 6
                    438 
                    439 S_BNK	:= %FFC1	!SWITCH-BANK:
                    440 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    441 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    442 				=1 - Monitor PROM+RAM ausschalten
                    443 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    444 			 Bit 2: Seg. Usr.
                    445 			 Bit 3: =0 - Clear Parity
                    446 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    447 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    448 
                    449 SBREAK	:= %FFC9	!System Break Register!
                    450 NBREAK	:= %FFD1	!Normal Break Register!
                    451 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U800-Systems!
                    452 
                    453 ALL_MMU	  := %F0
                    454 STACK_MMU := %F6
                    455 DATA_MMU  := %FA
                    456 CODE_MMU  := %FC
                    457 
                    458 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    459 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    460 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    461 (INT8-Bit jeweils = 0)
                    462 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    463 
                    464   CONSTANT
                    465 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    466 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    467 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    468 
                    469 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    470 			 bzw. eines Blocktransfers von/zu UDOS!
                    471 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    472 
                    473 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    474 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    475 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    476 (INT16-Bit jeweils = 0)
                    477 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    478 
                    479   CONSTANT
                    480 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    481 
                    482 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    483 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    484 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    485 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    486 
                    487 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    488 			 bzw. eines Blocktransfers von/zu UDOS!
                    489 !ende prom.include!
                    490 
                    491 
                    492 !******************************************************************************
                    493 Prozeduren
                    494 ******************************************************************************!
                    495 
                    496 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    497 PROCEDURE DISPLAY
                    498 DISPLAY-Routine (Monitorkommando)
                    499 Anzeigen eines Speicherbereiches bzw. Aenderung von Speicherzellen
                    500 
                    501 Kommandoeingabe: D [[<segnr>]offset [count] [W,B,L]]
                    502                    (Anfangsadresse, Datenanzahl, Datentyp)
                    503 Fehler, wenn anstelle 'W,B,L' ein anderes Zeichen eingegeben wurde bzw. wenn
                    504 Datenanzahl = 0
                    505 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    506 
                    507   GLOBAL
0000                508     DISPLAY procedure
                    509       entry
                    510 
                    511 !*** Parameterauswertung ***!
                    512 
0000 6201  0000*    513 	resb	FLAG1, #1	!Flag: noch Parameter einlesen!
0004 5F00  0000*    514 	call	GET_SIGN	!rl0:=1. Zeichen nach Space in INBFF!
0008 2107  0202     515 	ld	r7, #%0202	!IMPLIZIT WORD AUSGEBEN!
000C 610A  0000*    516 	ld	r10, PC_SEG	!implizite Segmentnummer!
0010 EE02           517 	jr	nz, D_PARA	!Parameter wurden angegeben!
                    518 
0012 A131           519 	ld	r1, r3		!IMPLIZITER OFFSET!
0014 E855           520 	jr	D_WRITE		!keine Parameter angegeben!
                    521 
                    522 D_PARA:
0016 5F00  0000*    523 	call	GET_ADR		!rr2:=eingegebene Anfangsadresse / 
                    524 				 rl0:=naechstes Zeichen in INBFF!
001A EE02           525 	JR	NZ, D2		!weitere Parameter vorhanden!
                    526 
001C 6401  0000*    527 	setb	FLAG1, #1	!MERKER: ALLE PARAMETER EINGELESEN!
                    528 D2:
0020 942A           529 	ldl	rr10, rr2	!rr10:=Anfangsadresse (r10-segnr/r11-offset)!
0022 6601  0000*    530 	bitb	FLAG1, #1
0026 EE48           531 	jr	nz, D_WRITE0	!Sprung zu "Speicher schreiben" (keine
                    532 				 Datenanzahl und kein Datentyp angegeben!
0028 DF83           533 	calr	TST_WBL		!Test: Datentyp (W,B,L)
                    534 				 r7 := %0202 bzw. %0101 bzw. %0404!
002A E646           535 	jr	z, D_WRITE0	!Sprung zu "Speicher schreiben" (keine
                    536 				 Datenanzahl, aber Datentyp (W,B,L) angegeben)!
002C 5F00  0000*    537 	call	GET_HEXZ		!Datenanzahl angegeben!
0030 A13D           538 	ld	r13, r3		!r13 := Datenanzahl!
0032 E602           539 	jr	z, D_LEN0	!CR gelesen (kein Datentyp angegeben)!
                    540 
0034 DF89           541 	calr	TST_WBL		!Test: Datentyp (W,B,L)
                    542 				 r7 := %0202 bzw. %0101 bzw. %0404!
0036 EE74           543 	jr	nz, D_ERROR	!falscher Datentyp angegeben (nicht W,B,L)!
                    544 
                    545 D_LEN0:
0038 8DD4           546 	test	r13
003A E672           547 	jr	z, D_ERROR	!Datenanzahl = 0!
                    548 
                    549 !*** DISPLAY READ ***!
                    550 ! Aufbau der Ausgabezeile !
                    551 
                    552 D_READ:
003C 2106  0010     553 	ld	r6, #%0010	!%10 Bytes je Ausgabezeile anzeigen!
0040 5F00  0000*    554 	call	PUT_3C		!Zeichen '<' in OUTBFF eintragen!
0044 A1A5           555 	ld	r5, r10
0046 A05D           556 	ldb	rl5, rh5
0048 5F00  0000*    557 	call	PUT_SGNR	!'segnr>' in OUTBFF eintragen!
004C A1B5           558 	ld	r5, r11
004E 5F00  0000*    559 	call	BTOH16		!'offset' in OUTBFF eintragen!
0052 6900  0000*    560 	inc	OUTPTR, #1	!1 Leerzeichen in OUTBFF!
0056 2108  003A     561 	ld	r8, #%003A
005A 4C85  0000*    562 	ldb	OUTBFF(r8), #'*' !'*' auf Pos. %3A in OUTBFF eintragen!
005E 2A2A  
0060 A980           563 	inc	r8, #1
                    564 D5:
0062 7F01           565 	sc	#SC_SEGV
0064 20AD           566 	ldb	rl5, @r10	!BYTE VOM SPEICHER LESEN!
0066 7F02           567 	sc	#SC_NSEGV
0068 6E8D  0000*    568 	ldb	OUTBFF(r8), rl5
006C 0A0D  2020     569 	cpb	rl5, #' '	!TEST UNTERE GRENZE ASCII-CODE!
0070 E703           570 	jr	c, D6
0072 0A0D  7F7F     571 	cpb	rl5, #%7F	!TEST OBERE GRENZE ASCII-CODE!
0076 E703           572 	jr	c, D7
                    573 D6:	
0078 4C85  0000*    574 	ldb	OUTBFF(r8), #'.' !kein ASCII-Code --> Punkt in OUTBFF eintr.!
007C 2E2E  
                    575 D7:
007E A980           576 	inc	r8, #1
0080 4C85  0000*    577 	ldb	OUTBFF(r8), #'*' !'*' am Ende der ASCII-Zeichen in OUTBFF!
0084 2A2A  
0086 5F00  0000*    578 	call	BTOH8		!Datenbyte (im ASCII-Code) in OUTBFF eintragen!
008A A9B0           579 	inc	r11, #1
008C AB60           580 	dec	r6, #1
008E EE09           581 	jr	nz, D8		!Zeile noch nicht vollst. aufgebaut (%10 Byte)!
                    582 
                    583 ! Ausgabe der vollstaendigen Zeile !
                    584 
0090 A980           585 	inc	r8, #1
0092 6F08  0000*    586 	ld	OUTPTR, r8	!Laenge der Ausgabezeile!
0096 5F00  0000*    587 	call	WR_OUTBFF_CR	!Ausgabe OUTBFF auf Terminal (mit CR)!
009A A07F           588 	ldb	rl7, rh7	!WORD-BYTE-LONG MERKER NEULADEN!
009C ABD0           589 	dec	r13, #1		!dec Datenanzahl!
009E EECE           590 	jr	nz, D_READ	!noch nicht alle Daten angezeigt!
00A0 9E08           591 	ret			!fertig!
                    592 
                    593 ! Steuerung der Leerzeichen zwischen den Dateneinheiten (W,B,L) !
                    594 
                    595 D8:
00A2 FF21           596 	dbjnz	rl7, D5		!naechstes Byte, wenn Dateneinheit (W,L)
                    597  				 noch nicht vollstaendig!
00A4 6900  0000*    598 	inc	OUTPTR, #1	!1 Leerzeichen zwischen 2 Dateneinheiten!
00A8 A07F           599 	ldb	rl7, rh7	!Anz. der Bytes je Dateneinheit wieder setzen!
00AA ABD0           600 	dec	r13, #1		!dec Anzahl der Dateneinheiten!
00AC EEDA           601 	jr	nz, D5		!naechste Dateneinheit!
                    602 
00AE A980           603 	inc	r8, #1		!Datenanzahl abgearbeitet!
00B0 6F08  0000*    604 	ld	OUTPTR, r8
00B4 5E08  0000*    605 	jp	WR_OUTBFF_CR	!Ausgabe der letzten Zeile auf Terminal!
                    606 
                    607 !*** DISPLAY WRITE ***!
                    608 ! Aufbau und Ausgabe der Ausgabezeile !
                    609 
                    610 D_WRITE0:
00B8 0A0F  0101     611 	cpb	rl7, #1		!BYTE AUSGABE ?  !
00BC E601           612 	jr	z, D_WRITE
00BE A3B0           613 	res	r11, #%0	!gerade Offsetadresse bei 'W' und 'L'!
                    614 D_WRITE:
00C0 94A8           615 	ldl	rr8, rr10	!rr8 := Zeilenadresse!
00C2 5F00  0000*    616 	call	PUT_3C		!Zeichen '<' in OUTBFF eintragen!
00C6 A1A5           617 	ld	r5, r10
00C8 A05D           618 	ldb	rl5, rh5
00CA 5F00  0000*    619 	call	PUT_SGNR	!'segnr>' in OUTBFF eintragen!
00CE A1B5           620 	ld	r5, r11
00D0 5F00  0000*    621 	call	BTOH16		!'offset' in OUTBFF eintragen!
00D4 6900  0000*    622 	inc	OUTPTR, #1	!1 Leerzeichen nach Zeilenadresse in OUTBFF!
                    623 D11:
00D8 7F01           624 	sc	#SC_SEGV
00DA 20AD           625 	ldb	rl5, @r10	!BYTE VOM SPEICHER LESEN!
00DC 7F02           626 	sc	#SC_NSEGV
00DE 5F00  0000*    627 	call	BTOH8		!Datenbyte in OUTBFF eintragen (ASCII)!
00E2 A9B0           628 	inc	r11, #1		!OFFSET INKREMENTIEREN!
00E4 FF07           629 	dbjnz	rl7, D11	!alle Bytes der Dateneinheit in OUTBFF eintr.;
                    630 				 r11:= Offsetadr. des folg. Datenwertes!
00E6 6900  0000*    631 	inc	OUTPTR, #1	!1 Leerzeichen nach Dateneinheit!
00EA A07F           632 	ldb	rl7, rh7	!Bytezaehler je Dateneinheit neu setzen!
00EC 5F00  0000*    633 	call	WR_OBF_RDDATA	!Ausgabe OUTBFF auf Terminal; Ausgabe '?';
                    634 				 einlesen des zu schreibenden Datenwertes!
00F0 EF09           635 	jr	nc, D12		!kein 'Q' oder '-' eingegeben!	
                    636 
00F2 0A08  5151     637 	cpb	rl0, #'Q'
00F6 9E06           638 	ret	z		!'Q' eingegeben --> Abbruch!
                    639 
00F8 93F7           640 	push	@r15, r7	!'-' eingegeben!
00FA 8C78           641 	clrb	rh7
00FC 837B           642 	sub	r11, r7
00FE 837B           643 	sub	r11, r7		!Offsetadresse um 2 Dateneinheiten dec!
0100 97F7           644 	pop	r7, @r15
0102 E8DE           645 	jr	D_WRITE		!vorherige Dateneinheit betrachten!
                    646 
                    647 D12:
0104 E6DD           648 	jr	z, D_WRITE	!kein Datenwert wurde engegeben!
                    649 
0106 AAF0           650 	decb	rl7, #1
0108 7F01           651 	sc	#SC_SEGV	!Datenwert in Speicher schreiben!
010A EE02           652 	jr	nz, D13
010C 2E8B           653 	ldb	@r8, rl3	! Byte !
010E E805           654 	jr	D15
                    655 D13:
0110 AAF0           656 	decb	rl7, #1
0112 EE02           657 	jr	nz, D14
0114 2F83           658 	ld	@r8, r3		! Word !
0116 E801           659 	jr	D15
                    660 D14:
0118 1D82           661 	ldl	@r8, rr2	! Long !
                    662 D15:
011A 7F02           663 	sc	#SC_NSEGV
011C A07F           664 	ldb	rl7, rh7
011E E8D0           665 	jr	D_WRITE
                    666 
                    667 D_ERROR:
0120 5E08  0000*    668 	jp	ERROR
0124                669     end DISPLAY
                    670 
                    671 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    672 PROCEDURE TST_WBL
                    673 Test WORD-BYTE-LONG
                    674 Input: 	rl0 - Datentyp ('W','B','L')
                    675 Output: rh7/rl7 - Anzahl der Byte des Datentyps
                    676 	
                    677 	} %0101		wenn rl0='B'
                    678 r7 =	} %0404		wenn rl0='L'
                    679 	} %0202, Z=1	wenn rl0=CR oder rl0='W'
                    680 	} %0202, Z=0	ansonsten (Fehler)
                    681 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    682 
                    683   INTERNAL
0124                684     TST_WBL procedure
                    685       entry
0124 2107  0202     686 	ld	r7, #%0202
0128 0A08  0D0D     687 	cpb	rl0, #CR
012C 9E06           688 	ret	z
012E 0A08  5757     689 	cpb	rl0, #'W'
0132 9E06           690 	ret	z
0134 2107  0101     691 	ld	r7, #%0101
0138 0A08  4242     692 	cpb	rl0, #'B'
013C 9E06           693 	ret	z
013E 2107  0404     694 	ld	r7, #%0404
0142 0A08  4C4C     695 	cpb	rl0, #'L'
0146 9E06           696 	ret	z
0148 2107  0202     697 	ld	r7, #%0202
014C 9E08           698 	ret	
014E                699     end TST_WBL
                    700 
                    701 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    702 PROCEDURE COMPARE
                    703 COMPARE-Routine (Monitorkommando)
                    704 Vergleich zweier Speicherbereiche
                    705 
                    706 Kommandoeingabe: C [<segnr1>]offset1 [<segnr2>]offset2 count
                    707                    (1. Anfangsadresse, 2. Anfangsadresse, Bytezahl)
                    708 unterschiedliche Bytes werden ausgegeben:
                    709 	<segnr2>offset2= inhalt  <segnr1>offset1= inhalt
                    710 Fehler, wenn Bytezahl = 0
                    711 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    712 
                    713   GLOBAL
014E                714     COMPARE procedure
                    715       entry
014E 5F00  0000*    716 	call	GET_PAR		!Einlesen und Konvertierung der Eingabezeile!
                    717 				!rr6:=1. Adr./rr4:=2. Adr./r3:=Bytezahl!
0152 E715           718 	jr	c, C_ERROR	!falsche Parameterfolge!
                    719 
0154 9448           720 	ldl	rr8, rr4	!rr8 := 2. Adresse!
0156 A13A           721 	ld	r10, r3		!r10 := Bytezahl!
0158 8D34           722 	test	r3
015A E611           723 	jr	z, C_ERROR	!Bytezahl = 0!
                    724 C1:
015C 7F01           725 	sc	#SC_SEGV
015E 2069           726 	ldb	rl1, @r6
0160 BA80  0A96     727 	cpib	rl1, @r8, r10, z	!inc offset2, dec r10!
0164 7F02           728 	sc	#SC_NSEGV
0166 E607           729 	jr	z, C2		!Vergleich: identisch!
                    730 
0168 9484           731 	ldl	rr4, rr8	!rr4 := 2. Adresse!
016A AB50           732 	dec	r5, #1
016C DFF6           733 	calr	PUT_ADR_INHALT	!Eintragung 2. Adr. und Inhalt in OUTBFF!
016E 9464           734 	ldl	rr4, rr6	!rr4 := 1. Adresse!
0170 DFF8           735 	calr	PUT_ADR_INHALT	!Eintragung 1. Adr. und Inhalt in OUTBFF!
0172 5F00  0000*    736 	call	WR_OUTBFF_CR	!Ausgabe des Inhaltes von OUTBFF auf Terminal!
                    737 C2:
0176 8DA4           738 	test	r10
0178 9E06           739 	ret	z		!alle Bytes verglichen!
                    740 
017A A970           741 	inc	r7, #1		!inc offset1!
017C E8EF           742 	jr	C1
                    743     
                    744 C_ERROR:
017E 5E08  0000*    745 	jp	ERROR
0182                746 end COMPARE
                    747 
                    748 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    749 PROCEDURE PUT_ADR_INHALT
                    750 Eintragung von '<segnr>offset= inhalt' in Ausgabepuffer (OUTBFF)
                    751 Input: rr4 - Adresse
                    752 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    753 
                    754   INTERNAL
0182                755     PUT_ADR_INHALT procedure
                    756       entry
0182 5F00  0000*    757 	call	PUT_3C		!Zeichen '<' in OUTBFF eintragen!
0186 A152           758 	ld	r2, r5
0188 A04D           759 	ldb	rl5, rh4
018A 5F00  0000*    760 	call	PUT_SGNR	!'segnr>' in OUTBFF eintragen!
018E A125           761 	ld	r5, r2
0190 5F00  0000*    762 	call	BTOH16		!'offset' in OUTBFF eintragen!
0194 2101  3D20     763 	ld	r1, #'= '
0198 5F00  0000*    764 	call	PUT_2CHR	!'= ' in OUTBFF eintragen!
019C 7F01           765 	sc	#SC_SEGV
019E 204D           766 	ldb	rl5, @r4
01A0 7F02           767 	sc	#SC_NSEGV
01A2 5F00  0000*    768 	call	BTOH8		!Adresseninhalt in OUTBFF eintragen!
01A6 6901  0000*    769 	inc	OUTPTR, #%02	!2 Leerzeichen in OUTBFF!
01AA 9E08           770 	ret	
01AC                771     end PUT_ADR_INHALT
                    772 
                    773 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    774 PROCEDURE FILL
                    775 FILL-Routine (Monitorkommando)
                    776 Fuellen eines Speicherbereiches
                    777 
                    778 Kommandoeingabe: F [<segnr>]offset1 offset2 word
                    779                    (Anfangsadresse, Endadresse, Datenwort)
                    780 Fehler, wenn offset1 ungerade oder (offset2 < offset1)
                    781 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    782 
                    783   GLOBAL
01AC                784     FILL procedure
                    785       entry
01AC 5F00  0000*    786 	call	GET_PAR		!Einlesen und Konvertierung der Eingabezeile!
                    787 				!rr6:=1. Adr./rr4:=2. Adr./r3:=Datenwort!
01B0 E70D           788 	jr	c, F_ERROR	!falsche Parameterfolge!
                    789 
01B2 A770           790 	bit	r7, #%0
01B4 EE0B           791 	jr	nz, F_ERROR
                    792 
01B6 8375           793 	sub	r5, r7		!r5 := Adressendifferenz!
01B8 E709           794 	jr	c, F_ERROR      !2.Adr. < 1.Adr.!
                    795 
01BA B351  FFFF     796 	srl	r5, #1
01BE A950           797 	inc	r5, #1		!r5 := Wortanzahl!
01C0 7F01           798 	sc	#SC_SEGV
                    799 F2:
01C2 2F63           800 	ld	@r6, r3		!Speicherbereich fuellen!
01C4 A971           801 	inc	r7, #%02
01C6 F583           802 	djnz	r5, F2
01C8 7F02           803 	sc	#SC_NSEGV
01CA 9E08           804 	ret	
                    805 
                    806 F_ERROR:
01CC 5E08  0000*    807 	jp	ERROR
01D0                808     end FILL
                    809 
                    810 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    811 PROCEDURE MOVE
                    812 MOVE-Routine (Monitorkommando)
                    813 Verschieben eines Speicherbereiches
                    814 
                    815 Kommandoeingabe: M [<segnr1>]offset1 [<segnr2>]offset2 count
                    816                    (Adresse Quelle, Adresse Ziel, Bytezahl)
                    817 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    818 
                    819   GLOBAL
01D0                820     MOVE procedure
                    821       entry
01D0 5F00  0000*    822 	call	GET_PAR		!Einlesen und Konvertierung der Eingabezeile!
                    823 				!rr6:=1. Adr./rr4:=2. Adr./r3:=Bytezahl!
01D4 5E07  0000*    824 	jp	c, ERROR	!falsche Parameterfolge!
                    825 
01D8 8B64           826 	cp	r4, r6		!Vergleich der Segmentnummern!
01DA EE02           827 	jr	nz, M1		!ungleich!
                    828 
01DC 8B57           829 	cp	r7, r5		!Vergleich der Offsetadressen, wenn Segment-
                    830                                  nummern gleich sind!
01DE E705           831 	jr	c, M2		!1.Adr. < 2. Adr.!
                    832 M1:
01E0 7F01           833 	sc	#SC_SEGV
01E2 BA61  0340     834 	ldirb	@r4, @r6, r3	!Speicherbereich verschieben (bei ungleichen
                    835 				 Segmentnummern bzw. bei gleichen Segment-
                    836 				 nummern und 1.Adr.>=2.Adr.)!
01E6 7F02           837 	sc	#SC_NSEGV
01E8 9E08           838 	ret	
                    839 M2:
01EA 8137           840 	add	r7, r3
01EC AB70           841 	dec	r7, #1
01EE 8135           842 	add	r5, r3
01F0 AB50           843 	dec	r5, #1
01F2 7F01           844 	sc	#SC_SEGV
01F4 BA69  0340     845 	lddrb	@r4, @r6, r3	!Speicherbereich verschieben (bei gleichen
                    846 				 Segmentnummern und 1.Adr.<2.Adr.)!
01F8 7F02           847 	sc	#SC_NSEGV
01FA 9E08           848 	ret	
01FC                849     end MOVE
                    850 
                    851 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    852 PROCEDURE PORT_READ
                    853 PORT Lese-Routine (Monitorkommando PR)
                    854 
                    855 Kommandoeingabe: PR portadr [W]
                    856                     (Portadresse, Datentyp)
                    857 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    858 
                    859   GLOBAL
01FC                860     PORT_READ procedure
                    861       entry
01FC 2105  02A2'    862 	ld	r5, #P_IN	!r5:=Adresse der PORT-I/O-Routine!
0200 E809           863 	jr	PORT_RD
0202                864     end PORT_READ
                    865 
                    866 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    867 PROCEDURE PORT_WRITE
                    868 PORT Schreib-Routine (Monitorkommando PW)
                    869 
                    870 Kommandoeingabe: PW portadr [W] X1 [X2...Xn]
                    871                     (Portadresse, Datentyp, Datenwerte)
                    872 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    873 
                    874   GLOBAL
0202                875     PORT_WRITE procedure
                    876       entry
0202 2105  02C2'    877 	ld	r5, #P_OUT	!r5:=Adresse der PORT-I/O-Routine!
0206 E82C           878 	jr	PORT_WR
0208                879     end PORT_WRITE
                    880 
                    881 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    882 PROCEDURE PORT_READ_SPECIAL
                    883 SPECIAL-PORT Lese-Routine (Monitorkommando PRS)
                    884 
                    885 Kommandoeingabe: PRS portadr [W]
                    886                      (Portadresse, Datentyp)
                    887 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    888 
                    889   GLOBAL
0208                890     PORT_READ_SPECIAL procedure
                    891       entry
0208 2105  02B2'    892 	ld	r5, #PS_IN	!r5:=Adresse der PORT-I/O-Routine!
020C E803           893 	jr	PORT_RD
020E                894     end PORT_READ_SPECIAL
                    895 
                    896 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    897 PROCEDURE PORT_WRITE_SPECIAL
                    898 SPECIAL-PORT Schreib-Routine (Monitorkommando PWS)
                    899 
                    900 Kommandoeingabe: PWS portadr [W] X1 [X2...Xn]
                    901                      (Portadresse, Datentyp, Datenwerte)
                    902 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    903 
                    904   GLOBAL
020E                905     PORT_WRITE_SPECIAL procedure
                    906       entry
020E 2105  02D2'    907 	ld	r5, #PS_OUT	!r5:=Adresse der PORT-I/O-Routine!
0212 E826           908 	jr	PORT_WR
0214                909     end PORT_WRITE_SPECIAL
                    910 
                    911 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    912 PROCEDURE PORT_RD
                    913 PORT/SPECIAL-PORT Lese-Routine
                    914 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    915 
                    916   INTERNAL
0214                917     PORT_RD procedure
                    918       entry
0214 6F05  0000*    919 	ld	PORT_IO, r5	!Adresse der PORT-I/O-Routine retten!
                    920 
0218 5F00  0000*    921 	call	GET_SIGN	!rl0:=1.Zeichen nach naechstem Space in INBFF
                    922 				 (= 1. Zeichen der Portadresse)!
021C 5E06  0000*    923 	jp	z, ERROR	!Zeichen=CR, d.h. keine Portadr. angegeben!
                    924 
0220 5F00  0000*    925 	call	GET_HEXZ	!r3:=Hexazahl (binaer) aus INBFF (Portadr.);
                    926 				 rl0:=1.Zeichen nach Portadr. ungleich Space
                    927 				      (Datentyp)!
0224 A136           928 	ld	r6, r3		!r6:=Portadresse!
0226 BD71           929 	ldk	r7, #1		!r7=Datentyp:=1 (implizit Datentyp 'BYTE')!
0228 E605           930 	jr	z, PORE1	!kein Datentyp angegeben-->Datentyp 'BYTE'!
                    931 
022A 0A08  5757     932 	cpb	rl0, #'W'
022E 5E0E  0000*    933 	jp	nz, ERROR	!falscher Parameter (Datentyp)!
0232 8D78           934 	clr	r7		!r7=Datentyp:=0 (Datentyp 'WORD')!
                    935 
                    936 PORE1:
0234 2105  0000*    937 	ld	r5, #PORT_BF
0238 8175           938 	add	r5, r7		!r5:=Adresse, wo gelesener Portinhalt abge-
                    939 				 speichert werden soll (=#PORT_BF bei 'WORD'-
                    940 				 bzw. =#PORT_BF+1 bei 'BYTE'-Lesen)!
023A 6103  0000*    941 	ld	r3, PORT_IO	!r3:=Adresse der PORT-I/O-Routine!	
023E 1F30           942 	call	@r3		!PORT LESEN!
                    943 
0240 A165           944 	ld	r5, r6		!r5:=Portadresse!
0242 5F00  0000*    945 	call	BTOH16		!Portadresse IN OUTBFF EINTRAGEN!
0246 6900  0000*    946 	inc	OUTPTR, #1	!1 Leerzeichen in OUTBFF eintragen!
024A 6105  0000*    947 	ld	r5, PORT_BF	!r5:=gelesener Portinhalt!
024E A770           948 	bit	r7, #%0
0250 EE03           949 	jr	nz, PORE2	!Datentyp 'BYTE'!
0252 5F00  0000*    950 	call	BTOH16		!gelesenes Datenwort in OUTBFF eintragen!
0256 E802           951 	jr	PORE3
                    952 PORE2:
0258 5F00  0000*    953 	call	BTOH8		!gelesenes Datenbyte in OUTBFF eintragen!
                    954 PORE3:
025C 5E08  0000*    955 	jp	WR_OUTBFF_CR	!Inhalt OUTBFF auf Terminal ausgeben!
0260                956     end PORT_RD
                    957 
                    958 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    959 PROCEDURE PORT_WR
                    960 PORT/SPECIAL-PORT Schreib-Routine
                    961 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    962 
                    963   INTERNAL
0260                964     PORT_WR procedure
                    965       entry
0260 6F05  0000*    966 	ld	PORT_IO, r5	!Adresse der PORT-I/O-Routine retten!
                    967 
0264 5F00  0000*    968 	call	GET_SIGN	!rl0:=1.Zeichen nach naechstem Space in INBFF
                    969 				 (=1. Zeichen der Portadresse)!
0268 5E06  0000*    970 	jp	z, ERROR	!CR gelesen, d.h. keine Parameter angegeben!
                    971 
026C 5F00  0000*    972 	call	GET_HEXZ	!r3:=Hexazahl (binaer) aus INBFF (Portadr.);
                    973 				 rl0:=1.Zeichen nach Portadr. ungleich Space
                    974 				      (Datentyp bzw. 1. Datenwert)!
0270 5E06  0000*    975 	jp	z, ERROR	!CR gelesen, d.h. keine weiteren Parameter!
                    976 
0274 A136           977 	ld	r6, r3		!r6:=Portadresse!
0276 BD71           978 	ldk	r7, #1		!r7=Datentyp:=1 (implizit Datentyp 'BYTE')!
0278 0A08  5757     979 	cpb	rl0, #'W'	
027C EE05           980 	jr	nz, POWR_LOOP	!kein Datentyp angegeben-->Datentyp 'BYTE'!
027E 8D78           981 	clr	r7		!r7=Datentyp:=0 (Datentyp 'WORD')!
0280 5F00  0000*    982 	call	GET_SIGN	!rl0:=1.Zeichen nach naechstem Space in INBFF
                    983 				 (=1. Zeichen des 1. Datenwertes)!
0284 5E06  0000*    984 	jp	z, ERROR	!CR gelesen, d.h. keine weiteren Parameter
                    985 				 (Datenwerte) angegeben!
                    986 
                    987 POWR_LOOP:
0288 5F00  0000*    988 	call	GET_HEXZ	!r3:=Hexazahl (binaer) aus INBFF (Datenwert);
                    989 				 rl0:=1.Zeichen nach Datenwert ungleich Space
                    990 				      (naechster Datenwert)!
028C 8C01           991 	ldctlb	rh0, FLAGS	!Stand Z-Flag retten!
                    992 
028E 2105  0000*    993 	ld	r5, #PORT_BF
0292 2F53           994 	ld	@r5, r3		!an Port auszugebenden Datenwert in #PORT_BF
                    995 				 abspeichern!
0294 8175           996 	add	r5, r7		!r5:=Adresse, wo auszugebender Datenwert steht
                    997 				 (=#PORT_BF bei 'WORD'/=#PORT_BF+1 bei 'BYTE')!
0296 6103  0000*    998 	ld	r3, PORT_IO	!r3:=Adresse der PORT-I/O-Routine!
029A 1F30           999 	call	@r3		!PORT SCHREIBEN!
                   1000 	
029C A606          1001 	bitb	rh0, #%06	!Z-Flag testen!
029E 9E0E          1002 	ret	nz		!Z-Flag war nach GET_HEXZ gesetzt, d.h. CR
                   1003 				 wurde gelesen, d.h. keine weiteren Daten-
                   1004 				 werte vorhanden!
02A0 E8F3          1005 	jr	POWR_LOOP	!naechsten Datenwert an Port ausgeben!
02A2               1006     end PORT_WR
                   1007 
                   1008 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1009 PROCEDURE P_IN
                   1010 Normal-Port-Input
                   1011 Input:	r7 - einzulesender Datentyp (0-'WORD' / 1-'BYTE')
                   1012 	r5 - Adresse, wo gelesener Portinhalt abgespeichert werden soll
                   1013 	r6 - Portadresse
                   1014 Output:	auf urspruenglicher Adresse r5 - gelesener Portinhalt
                   1015 zerstoerte Register:	r3, r5
                   1016 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1017 
                   1018   INTERNAL
02A2               1019     P_IN procedure
                   1020       entry
02A2 A770          1021 	bit	r7, #%0
02A4 EE03          1022 	jr	nz, P_INB
02A6 3B60  0358    1023 	ini	@r5, @r6, r3	!Normal Input ('WORD')!
02AA 9E08          1024 	ret	
                   1025 P_INB:
02AC 3A60  0358    1026 	inib	@r5, @r6, r3	!Normal Input ('BYTE')!
02B0 9E08          1027 	ret	
02B2               1028     end P_IN
                   1029 
                   1030 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1031 PROCEDURE PS_IN
                   1032 Special-Port-Input
                   1033 Input:	r7 - einzulesender Datentyp (0-'WORD' / 1-'BYTE')
                   1034 	r5 - Adresse, wo gelesener Portinhalt abgespeichert werden soll
                   1035 	r6 - Portadresse
                   1036 Output:	auf urspruenglicher Adresse r5 - gelesener Portinhalt
                   1037 zerstoerte Register:	r3, r5
                   1038 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1039 
                   1040   INTERNAL
02B2               1041     PS_IN procedure
                   1042       entry
02B2 A770          1043 	bit	r7, #%0
02B4 EE03          1044 	jr	nz, PS_INB
02B6 3B61  0358    1045 	sini	@r5, @r6, r3	!Special Input ('WORD')!
02BA 9E08          1046 	ret	
                   1047 PS_INB:
02BC 3A61  0358    1048 	sinib	@r5, @r6, r3	!Special Input ('BYTE')!
02C0 9E08          1049 	ret	
02C2               1050     end PS_IN
                   1051 
                   1052 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1053 PROCEDURE P_OUT
                   1054 Normal-Port-Input
                   1055 Input:	r7 - auszugebender Datentyp (0-'WORD' / 1-'BYTE')
                   1056 	r5 - Adresse, auf der der auszugebende Datenwert abgespeichert ist
                   1057 	r6 - Portadresse
                   1058 zerstoerte Register:	r3, r5
                   1059 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1060 
                   1061   INTERNAL
02C2               1062     P_OUT procedure
                   1063       entry
02C2 A770          1064 	bit	r7, #%0
02C4 EE03          1065 	jr	nz, P_OUTB
02C6 3B52  0368    1066 	outi	@r6, @r5, r3	!Normal Output ('WORD')!
02CA 9E08          1067 	ret	
                   1068 P_OUTB:
02CC 3A52  0368    1069 	outib	@r6, @r5, r3	!Normal Output ('BYTE')!
02D0 9E08          1070 	ret	
02D2               1071     end P_OUT
                   1072 
                   1073 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1074 PROCEDURE PS_OUT
                   1075 Special-Port-Output
                   1076 Input:	r7 - auszugebender Datentyp (0-'WORD' / 1-'BYTE')
                   1077 	r5 - Adresse, auf der der auszugebende Datenwert abgespeichert ist
                   1078 	r6 - Portadresse
                   1079 zerstoerte Register:	r3, r5
                   1080 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1081 
                   1082   INTERNAL
02D2               1083     PS_OUT procedure
                   1084       entry
02D2 A770          1085 	bit	r7, #%0
02D4 EE03          1086 	jr	nz, PS_OUTB
02D6 3B53  0368    1087 	souti	@r6, @r5, r3	!Special Output ('WORD')!
02DA 9E08          1088 	ret	
                   1089 PS_OUTB:
02DC 3A53  0368    1090 	soutib	@r6, @r5, r3	!Special Output ('BYTE')!
02E0 9E08          1091 	ret	
02E2               1092     end PS_OUT
                   1093 
                   1094 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1095 PROCEDURE HARD_DISK_READ
                   1096 Lesen eines Blockes von Hard-Disk (Monitorkommando)
                   1097 
                   1098 Kommandoeingabe: HR block [<segnr>]offset [dev]
                   1099                     (Blocknummer(32 Bit), Pufferadresse,
                   1100                                             Devicenummer (0-3, implizit 0))
                   1101 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1102 
                   1103   GLOBAL
02E2               1104     HARD_DISK_READ PROCEDURE
                   1105       entry
02E2 2107  0001    1106 	ld	r7, #1
02E6 E803          1107 	jr	HARD_DISK
02E8               1108     end HARD_DISK_READ
                   1109 
                   1110 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1111 PROCEDURE HARD_DISK_WRITE
                   1112 Schreiben eines Blockes auf Hard-Disk (Monitorkommando)
                   1113 
                   1114 Kommandoeingabe: HW block <segnr>offset [dev]
                   1115                     (Blocknummer(32 Bit), Pufferadresse,
                   1116                                             Devicenummer (0-3, implizit 0))
                   1117 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1118 
                   1119   GLOBAL
02E8               1120     HARD_DISK_WRITE PROCEDURE
                   1121       entry
02E8 2107  0002    1122 	ld	r7, #2
02EC E800          1123 	jr	HARD_DISK
02EE               1124     end HARD_DISK_WRITE
                   1125 
                   1126 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1127 PROCEDURE HARD_DISK
                   1128 Lesen bzw. Schreiben eines Blockes auf Hard-Disk 
                   1129 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1130 
                   1131   INTERNAL
02EE               1132     HARD_DISK PROCEDURE
                   1133       entry
02EE 5F00  0000*   1134 	CALL	GET_DATA	!rr2:=eingeg. Blocknummer;
                   1135 				 INPTR zeigt auf 2 Zeichen nach Blocknr.!
02F2 9424          1136 	ldl	rr4, rr2	!rr4:=Blocknummer!
02F4 5E06  0000*   1137 	jp	z, ERROR	!keine Blocknummer angeg. (CR gelesen)!
                   1138 
02F8 5F00  0000*   1139 	call	GET_SIGNW	!rl0:=naechstes Zeichen ungl. Space aus INBFF 
                   1140 				 (=1.Zeichen der eingeg. Pufferadresse)!
02FC 5F00  0000*   1141 	call	GET_ADR		!rr2:=eingeg. Pufferadresse;
                   1142 				 rl0:=Zeichen ungl. Space nach Pufferadresse;
                   1143 				 INPTR zeigt auf darauffolgendes Zeichen!
0300 5E07  0000*   1144 	jp	c, ERROR	!keine Pufferadresse angegeben!
0304 9428          1145 	ldl	rr8, rr2	!rr8:=Pufferadresse!
                   1146 
0306 2106  0000    1147 	ld	r6, #0		!implizit DRIVE 0!
030A E607          1148 	jr	z, HD_E		!keine Devicenr. angeg.!
                   1149 
030C 0208  3030    1150 	subb	rl0, #%30	!DRIVE ADRESSE BILDEN!
0310 0A08  0404    1151 	cpb	rl0, #4		!MAX. 4 DRIVES!
0314 5E0F  0000*   1152 	jp	nc, ERROR	!Drivenr. >= 4!
                   1153 
0318 A08E          1154 	ldb	rl6, rl0	!r6:=Drivenr.!
                   1155 HD_E:
031A 210A  0200    1156 	ld	r10, #%200	!r10:=Blocklaenge!
031E 7F1E          1157 	sc	#SC_DISK	!Aufruf DISK!
0320 8D24          1158 	test	r2		!Test Returncode!
0322 9E06          1159 	ret	z		!kein Fehler aufgetreten!
                   1160 
0324 93F2          1161 	push	@r15, r2
0326 2102  0336'   1162 	ld	r2, #T_HD_ERR
032A 7F0C          1163 	sc	#SC_WR_MSG	!Textausgabe!
032C 97F5          1164 	pop	r5, @r15	!rl5 := Returncode!
032E 5F00  0000*   1165 	call	BTOH8		!rl5 (ASCII) in OUTBFF eintragen!
0332 7F10          1166 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Returncode!
0334 9E08          1167 	ret
0336               1168     end HARD_DISK
                   1169 
                   1170   INTERNAL
                   1171 T_HD_ERR:
0336 0010          1172 	WORD	:= %0010
0338 48  41  52    1173 	ARRAY [* BYTE] := 'HARD DISK ERROR '
033B 44  20  44  
033E 49  53  4B  
0341 20  45  52  
0344 52  4F  52  
0347 20  
                   1174 
                   1175 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1176 PROCEDURE FLOPPY_FORMAT
                   1177 Formatieren einer blockorientierten Floppy-Disk (Monitorkommando)
                   1178 
                   1179 Kommandoeingabe: FF typ/dev
                   1180                     (Floppytyp (0-F)/Devicenummer (0-3))
                   1181 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1182 
                   1183   GLOBAL
0348               1184     FLOPPY_FORMAT PROCEDURE
                   1185       entry
0348 2107  0003    1186 	ld	r7, #3
034C 5F00  0000*   1187 	call	GET_SIGN	!rl0:=1. Zeichen nach naechsten Space in INBFF
                   1188 				 (= Zeichen der Devicenummer)!
0350 5E06  0000*   1189 	jp	z, ERROR	!keine Devicenummer angegeben!
0354 E815          1190 	jr	FLOPPY_BLOCK1
0356               1191     end FLOPPY_FORMAT
                   1192 
                   1193 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1194 PROCEDURE FLOPPY_READ
                   1195 Lesen eines Blockes von blockorientierter Floppy-Disk (Monitorkommando)
                   1196 
                   1197 Kommandoeingabe: FR block [<segnr>]offset [typ/dev]
                   1198                     (Blocknummer(16 Bit), Pufferadresse,
                   1199                     			   Floppytyp (0-F)/Devicenummer (0-3) 
                   1200 								 (implizit 60))
                   1201 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1202 
                   1203   GLOBAL
0356               1204     FLOPPY_READ PROCEDURE
                   1205       entry
0356 2107  0001    1206 	ld	r7, #1
035A E803          1207 	jr	FLOPPY_BLOCK
035C               1208     end FLOPPY_READ
                   1209 
                   1210 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1211 PROCEDURE FLOPPY_WRITE
                   1212 Schreiben eines Blockes auf blockorientierte Floppy-Disk (Monitorkommando)
                   1213 
                   1214 Kommandoeingabe: FW block [<segnr>]offset [typ/dev]
                   1215                     (Blocknummer(16 Bit), Pufferadresse,
                   1216                     			   Floppytyp (0-F)/Devicenummer (0-3) 
                   1217 								 (implizit 60))
                   1218 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1219 
                   1220   GLOBAL
035C               1221     FLOPPY_WRITE PROCEDURE
                   1222       entry
035C 2107  0002    1223 	ld	r7, #2
0360 E800          1224 	jr	FLOPPY_BLOCK
0362               1225     end FLOPPY_WRITE
                   1226 
                   1227 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1228 PROCEDURE FLOPPY_BLOCK
                   1229 Lesen bzw. Schreiben eines Blockes auf blockorientierte Floppy-Disk 
                   1230 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1231 
                   1232   INTERNAL
0362               1233     FLOPPY_BLOCK PROCEDURE
                   1234       entry
0362 5F00  0000*   1235 	CALL	GET_DATA	!rr2:=eingeg. Blocknummer;
                   1236 				 INPTR zeigt auf 2 Zeichen nach Blocknr.!
0366 9424          1237 	ldl	rr4, rr2	!rr4:=Blocknummer!
0368 5E06  0000*   1238 	jp	z, ERROR	!keine Blocknummer angeg. (CR gelesen)!
                   1239 
036C 5F00  0000*   1240 	call	GET_SIGNW	!rl0:=naechstes Zeichen ungl. Space aus INBFF 
                   1241 				 (=1.Zeichen der eingeg. Pufferadresse)!
0370 5F00  0000*   1242 	call	GET_ADR		!rr2:=eingeg. Pufferadresse;
                   1243 				 rl0:=Zeichen ungl. Space nach Pufferadresse;
                   1244 				 INPTR zeigt auf darauffolgendes Zeichen!
0374 5E07  0000*   1245 	jp	c, ERROR	!keine Pufferadresse angegeben!
0378 9428          1246 	ldl	rr8, rr2	!rr8:=Pufferadresse!
                   1247 
037A 2106  0060    1248 	ld	r6, #%60	!implizit Floppytyp 6/Devicenummer 0!
037E E60B          1249 	jr	z, FD_E		!keine Devicenr. angeg.!
                   1250 
                   1251 FLOPPY_BLOCK1:
0380 5F00  0000*   1252 	call	GET_HEXZ	!r3:=eingeg. typ/dev!
0384 A136          1253 	ld	r6, r3
0386 C600          1254 	ldb	rh6, #0
0388 A0E8          1255 	ldb	rl0, rl6
038A 0608  0F0F    1256 	andb	rl0, #%0F
038E 0A08  0404    1257 	cpb	rl0, #4		!MAX. 4 DRIVES!
0392 5E0F  0000*   1258 	jp	nc, ERROR	!Drivenr. >= 4!
                   1259 
                   1260 FD_E:
0396 210A  0200    1261 	ld	r10, #%200	!r10:=Blocklaenge!
039A 7F24          1262 	sc	#SC_FLOPPY	!Aufruf Floppytreiber!
039C 8D24          1263 	test	r2		!Test Returncode!
039E 9E06          1264 	ret	z		!kein Fehler aufgetreten!
                   1265 
03A0 93F2          1266 	push	@r15, r2
03A2 2102  03B2'   1267 	ld	r2, #T_FLP_ERR
03A6 7F0C          1268 	sc	#SC_WR_MSG	!Textausgabe!
03A8 97F5          1269 	pop	r5, @r15	!rl5 := Returncode!
03AA 5F00  0000*   1270 	call	BTOH8		!rl5 (ASCII) in OUTBFF eintragen!
03AE 7F10          1271 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Returncode!
03B0 9E08          1272 	ret
03B2               1273     end FLOPPY_BLOCK
                   1274 
                   1275   INTERNAL
                   1276 T_FLP_ERR:
03B2 000D          1277 	WORD	:= 13
03B4 46  4C  4F    1278 	ARRAY [* BYTE] := 'FLOPPY ERROR '
03B7 50  50  59  
03BA 20  45  52  
03BD 52  4F  52  
03C0 20  
                   1279 
                   1280 end p_comm

   0 errors
Assembly complete
