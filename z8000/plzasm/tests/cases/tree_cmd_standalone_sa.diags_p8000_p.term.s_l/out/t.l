

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4   P8000-Firmware		       (C) ZFT/KEAW Abt. Basissoftware - 1987
                      5   U8000-Softwaremonitor (MON16)        Modul: p_term
                      6 
                      7   Bearbeiter:	J. Zabel
                      8   Datum:	27.01.1989
                      9   Version:	3.1
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_term
                     16 ------------------------------
                     17 Dieser Modul umfasst:
                     18 - Routinen zur Terminalein- und -ausgabe,
                     19 - Routinen zur Ein- und Ausgabe fuer den Dateitransfer von/zu UDOS ueber
                     20   die 8-Bit-/16-Bit-Koppelschnittstelle,
                     21 - Konvertierungsroutinen (Binaer <--> ASCII-Hexa)
                     22 - Routinen zur Arbeit mit dem Eingabepuffer INBFF und dem Ausgabepuffer OUTBFF.
                     23 
                     24 Routinen, die direkte Eingaben von den Interrupt-Eingabepuffern PTYBFF/UDOSBFF
                     25 bzw. direkte Ausgaben auf den Terminal-Kanal/Koppelschnittstelle durchfuehren,
                     26 sind i.A. mit RD bzw. WR gekennzeichnet.
                     27 Routinen, die Eingaben vom Eingabepuffer INBFF bzw. Ausgaben in den
                     28 Ausgabepuffer OUTBFF durchfuehren, sind i.A. mit GET bzw. PUT gekennzeichnet.
                     29 
                     30 Prozeduren
                     31 ----------
                     32 PTY_INT
                     33 PTY_ERR
                     34 KOPPEL_INT
                     35 INCPTR
                     36 TYRD
                     37 TYWR
                     38 TYRD_UDOS_INT
                     39 TYRD_UDOS_POL
                     40 TYWR_UDOS_INT
                     41 TYWR_UDOS_POL
                     42 TYWR_KOPPEL_INT
                     43 TYWR_KOPPEL_POL
                     44 KP_OUTB
                     45 KP_INB
                     46 TYRDWR
                     47 RD_LINE_BFF
                     48 RD_LINE_INBFF
                     49 CLRCHR
                     50 WR_CRLF
                     51 WR_NULL
                     52 WR_MSG
                     53 WR_OUTBFF_CR
                     54 WR_OUTBFF
                     55 
                     56 HTOB
                     57 BTOH16
                     58 BTOH8
                     59 BTOH4
                     60 
                     61 GET_CHR
                     62 GET_SIGN
                     63 GET_SIGNW
                     64 GET_SGNR
                     65 GET_HEXZ
                     66 GET_ADR
                     67 GET_PAR
                     68 RD_DATA
                     69 GET_DATA
                     70 WR_R5_RDDATA
                     71 WR_OBF_RDDATA
                     72 PUT_CHR
                     73 PUT_3C
                     74 PUT_1CHR
                     75 PUT_2CHR
                     76 PUT_SEGNR
                     77 PUT_SGNR
                     78 ==============================================================================!
                     79 
                     80 
                     81 p_term module
                     82 
                     83 $SECTION PROM
                     84 
                     85 !anfang mon16.include!
                     86 !******************************************************************************
                     87 allgemeine Vereinbarungen (Stand: 27.01.1989)
                     88 ******************************************************************************!
                     89 
                     90   CONSTANT
                     91 PTYPORT			:= %40AC
                     92 
                     93 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     94 externe Prozeduren und Marken
                     95 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     96 
                     97   EXTERNAL
                     98 !INIT_CTC0_0		procedure		 Modul p_init!
                     99 INIT_CTC0_1		procedure		!Modul p_init!
                    100 !INIT_SIO0_A		procedure		 Modul p_init!
                    101 INIT_SIO0_B		procedure		!Modul p_init!
                    102 CMDLOP			procedure		!Modul p_init!
                    103 ERROR			procedure		!Modul p_init!
                    104 NMI_INT			procedure		!Modul p_init!
                    105 
                    106 PTY_INT			procedure		!Modul p_term!
                    107 PTY_ERR			procedure		!Modul p_term!
                    108 KOPPEL_INT		procedure		!Modul p_term!
                    109 INCPTR			procedure		!Modul p_term!
                    110 TYRD			procedure		!Modul p_term!
                    111 TYWR			procedure		!Modul p_term!
                    112 TYRD_UDOS_INT		procedure		!Modul p_term!
                    113 TYRD_UDOS_POL		procedure		!Modul p_term!
                    114 TYWR_UDOS_INT		procedure		!Modul p_term!
                    115 TYWR_UDOS_POL		procedure		!Modul p_term!
                    116 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                    117 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                    118 KP_OUTB			procedure		!Modul p_term!
                    119 KP_INB			procedure		!Modul p_term!
                    120 RD_LINE_BFF		procedure		!Modul p_term!
                    121 RD_LINE_INBFF		procedure		!Modul p_term!
                    122 WR_CRLF			procedure		!Modul p_term!
                    123 WR_MSG			procedure		!Modul p_term!
                    124 WR_OUTBFF_CR		procedure		!Modul p_term!
                    125 WR_OUTBFF		procedure		!Modul p_term!
                    126 HTOB			procedure		!Modul p_term!
                    127 BTOH16			procedure		!Modul p_term!
                    128 BTOH8			procedure		!Modul p_term!
                    129 GET_CHR			procedure		!Modul p_term!
                    130 GET_SIGN		procedure		!Modul p_term!
                    131 GET_SIGNW		procedure		!Modul p_term!
                    132 GET_SGNR		procedure		!Modul p_term!
                    133 GET_HEXZ		procedure		!Modul p_term!
                    134 GET_ADR			procedure		!Modul p_term!
                    135 GET_PAR			procedure		!Modul p_term!
                    136 RD_DATA			procedure		!Modul p_term!
                    137 GET_DATA		procedure		!Modul p_term!
                    138 WR_R5_RDDATA		procedure		!Modul p_term!
                    139 WR_OBF_RDDATA		procedure		!Modul p_term!
                    140 PUT_CHR			procedure		!Modul p_term!
                    141 PUT_3C			procedure		!Modul p_term!
                    142 PUT_2CHR		procedure		!Modul p_term!
                    143 PUT_SEGNR		procedure		!Modul p_term!
                    144 PUT_SGNR		procedure		!Modul p_term!
                    145 
                    146 DISPLAY			procedure		!Modul p_comm!
                    147 COMPARE			procedure		!Modul p_comm!
                    148 FILL			procedure		!Modul p_comm!
                    149 MOVE			procedure		!Modul p_comm!
                    150 PORT_READ		procedure		!Modul p_comm!
                    151 PORT_WRITE		procedure		!Modul p_comm!
                    152 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    153 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    154 HARD_DISK_READ		procedure		!Modul p_comm!
                    155 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    156 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    157 FLOPPY_READ		procedure		!Modul p_comm!
                    158 FLOPPY_WRITE		procedure		!Modul p_comm!
                    159 
                    160 REGISTER		procedure		!Modul p_brk!
                    161 SAVREG			procedure		!Modul p_brk!
                    162 BREAK			procedure		!Modul p_brk!
                    163 GO			procedure		!Modul p_brk!
                    164 GO_NXT			procedure		!Modul p_brk!
                    165 NEXT			procedure		!Modul p_brk!
                    166 RETI_CTC0_3		procedure		!Modul p_brk!
                    167 
                    168 TEST_			procedure		!Modul p_test!
                    169 
                    170 GET			procedure		!Modul p_gesa!
                    171 SAVE			procedure		!Modul p_gesa!
                    172 QUIT8			procedure		!Modul p_gesa!
                    173 QUIT8_RESET		procedure		!Modul p_gesa!
                    174 FLOPPY			procedure		!Modul p.gesa!
                    175 RM_GET			procedure		!Modul p_gesa!
                    176 RM_SAVE			procedure		!Modul p_gesa!
                    177 RM_QUIT			procedure		!Modul p_gesa!
                    178 
                    179 OS_BOOT			procedure		!Modul p_boot!
                    180 AUTOBOOT		procedure		!Modul p_boot!
                    181 
                    182 DISK			procedure		!Modul p_disk!
                    183 
                    184 !
                    185 QUIT			procedure		Modul p_ldsd
                    186 LOAD			procedure		Modul p_ldsd
                    187 MCZ_INT			procedure		Modul p_ldsd
                    188 MCZ_ERR			procedure		Modul p_ldsd
                    189 TYWR_MCZ		procedure		Modul p_ldsd
                    190 WOCF_MCZ		procedure		Modul p_ldsd
                    191 SEND			procedure		Modul p_ldsd
                    192 !
                    193 
                    194 MON16_1H		word			!Modul p.crc!
                    195 N_MON16_1H		word			!Modul p.crc!
                    196 MON16_1L		word			!Modul p.crc!
                    197 N_MON16_1L		word			!Modul p.crc!
                    198 MON16_2H		word			!Modul p.crc!
                    199 N_MON16_2H		word			!Modul p.crc!
                    200 MON16_2L		word			!Modul p.crc!
                    201 N_MON16_2L		word			!Modul p.crc!
                    202 
                    203 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    204 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    205 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    206 
                    207   EXTERNAL
                    208 RAM_ANF		ARRAY [%10 WORD]
                    209 NSP_OFF		WORD
                    210 		ARRAY [%3F WORD]	!Stackbereich!
                    211 STACK		WORD
                    212 		ARRAY [4 WORD]
                    213 _numterm	WORD 			!Anzahl der Terminals!
                    214 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    215 					 betrieb ueber Koppelschnittstelle:
                    216 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    217 									leer
                    218 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    219 								  nicht leer!
                    220 		BYTE
                    221 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    222 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    223 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    224 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    225 					 gesteuerte Eingabe vom Terminal-
                    226 					 kanal!
                    227 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
                    228 MAXLEN		WORD			!maximale Zeilenlaenge!
                    229 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    230 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF
                    231 		                         (Pufferlaenge)!
                    232 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    233 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    234 					 (naechster freier Platz)!
                    235 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    236 					 (naechstes auszulesende Zeichen)!
                    237 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    238 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    239 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    240 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    241 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    242 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    243 W23B4		WORD
                    244 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    245 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    246 					 schreibenden PORT-Datenwert!
                    247 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    248 		WORD			!unbenutzt!
                    249 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    250 SVSTK		LONG
                    251 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    252 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    253 FCW_		WORD			!FCW im Registerrettungsbereich!
                    254 RF_CTR		WORD			!Merker: Refresh Control Register!
                    255 N4_		WORD			!Normalstack R14!
                    256 N5_		WORD			!Normalstack R15!
                    257 PS_		WORD			!Program-Status-Area Segment!
                    258 PO_	 	WORD			!Program-Status-Area Offset!
                    259 		WORD			!unbenutzt!
                    260 !Flags!
                    261 FLAG0	BYTE
                    262 FLAG1	BYTE
                    263 !Variablen (initialisiert bei Systemstart)!
                    264 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    265 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    266 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    267 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    268 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    269 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    270 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    271 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    272 PROMT	WORD		!Promt-Zeichen (%2000)!
                    273 !---------------------------------------------------!
                    274 !Program Status Area (initialisiert bei Systemstart)!
                    275 PSAREA
                    276 !		                    ID    FCW   PCSEG PCOFF!
                    277 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    278 		               RESERVED!
                    279 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR]
                    280 		               UNIMLEMENTED INSTRUCTIONS!
                    281 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR]
                    282 		               PRIVILEGED INSTRUCTIONS!
                    283 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    284 		               SYSTEM_CALL INSTRUCTIONS!
                    285 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR]
                    286 		               SEGMENT TRAP!
                    287 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT]
                    288 		               NONMASKABLE INTERRUPT
                    289 		               (AUTOBOOT vor erster Terminaleingabe;
                    290 		                NMI_INT nach erster Terminaleingabe)!
                    291 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR]
                    292 		               NONVECTORED INTERRUPT!
                    293 ! VECTORED INTERRUPT!
                    294 		ARRAY [2 WORD] !:= [%0000 %4000]
                    295 		               VECTORED INTERRUPT (ID, FCW)!
                    296 ! VI - Sprung-Tabelle (128 Eintraege) !
                    297 !		                    SEG   OFFSET!
                    298 !CTC0!
                    299 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    300 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    301 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    302 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    303 		               fuer GO bzw. NEXT!
                    304 !PIO1!
                    305 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    306 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    307 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    308 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    309 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    310 !SIO0!
                    311 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    312 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    313 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    314 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    315 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    316 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    317 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    318 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    319 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_INT)
                    320 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    321 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_ERR)
                    322 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    323 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    324 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    325 !---------------------------------------------------!
                    326 
                    327 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    328 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    329 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    330 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    331 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    332 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    333 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    334 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    335 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    336 ERR_CNT		WORD	!Fehlerzaehler!
                    337 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    338 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    339 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    340 REM_MMU1	WORD
                    341 REM_MMU2	WORD
                    342 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    343 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    344 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    345 
                    346 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    347 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    348 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    349 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF
                    350 					 (naechster freier Platz)!
                    351 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    352 			 		 naechstes auszulesende Zeichen)!
                    353 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    354 					 gesteuerte Eingabe bei Dateitransfer
                    355 					 von/zu UDOS bzw. Blocktransfer!
                    356 
                    357 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    358 System Calls
                    359 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    360 
                    361   CONSTANT
                    362 SC_SEGV			:= %01		!Modul p.term!
                    363 SC_NSEGV		:= %02		!Modul p.term!
                    364 SC_TYRD			:= %04		!Modul p.term!
                    365 SC_TYWR			:= %06		!Modul p.term!
                    366 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    367 SC_WR_CRLF		:= %0A		!Modul p.term!
                    368 SC_WR_MSG		:= %0C		!Modul p.term!
                    369 SC_BTOH16		:= %0E		!Modul p.term!
                    370 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    371 SC_BTOH8		:= %12		!Modul p.term!
                    372 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    373 SC_PUT_CHR		:= %16		!Modul p.term!
                    374 !
                    375 SC_WOCF_MCZ		:= %18		Modul p.ldsd
                    376 SC_TYWR_MCZ		:= %1A		Modul p.ldsd
                    377 !
                    378 SC_CMDLOP		:= %1C		!Modul p.init!
                    379 SC_DISK			:= %1E		!Modul p.disk!
                    380 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    381 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    382 SC_FLOPPY		:= %24		!Modul p.gesa!
                    383 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    384 
                    385 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    386 spezielle ASCII-Zeichen
                    387 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    388 
                    389   CONSTANT
                    390 SOH	:= %01
                    391 STX	:= %02
                    392 ETX	:= %03
                    393 EOT	:= %04
                    394 ACK	:= %06
                    395 BEL	:= %07
                    396 BS	:= %08
                    397 LF	:= %0A
                    398 CR	:= %0D
                    399 NAK	:= %15
                    400 CAN	:= %18
                    401 ESC	:= %1B
                    402 
                    403 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    404 Hardwareadressen
                    405 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    406 
                    407   CONSTANT
                    408 
                    409 !8-Bit-Teil!
                    410 
                    411 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    412 SIO0C_B_8	:= %27
                    413 
                    414 !16-Bit-Teil!
                    415 
                    416 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    417 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    418 SIO0D_A	:= SIO0 + 0
                    419 SIO0D_B	:= SIO0 + 2
                    420 SIO0C_A	:= SIO0 + 4
                    421 SIO0C_B	:= SIO0 + 6
                    422 
                    423 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    424 			 Kanal B (XB4/TTY7): unbenutzt!
                    425 SIO1D_A	:= SIO1 + 0
                    426 SIO1D_B	:= SIO1 + 2
                    427 SIO1C_A	:= SIO1 + 4
                    428 SIO1C_B	:= SIO1 + 6
                    429 
                    430 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil
                    431 			 fuer Terminal und Kommandos "GE", "S",
                    432 			 "Q", "QRES", "O U" und Floppytreiber
                    433 			 Kanal A: Datenausgabe
                    434 			 Kanal B: Statusausgabe/Steuerport!
                    435 PIO0D_A	:= PIO0 + 0
                    436 PIO0D_B	:= PIO0 + 2
                    437 PIO0C_A	:= PIO0 + 4
                    438 PIO0C_B	:= PIO0 + 6
                    439 
                    440 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    441 			 fuer Terminal und Kommandos "GE", "S",
                    442 			 "Q", "QRES", "O U" und Floppytreiber
                    443                          Kanal A: Dateneingabe
                    444 			 Kanal B: Statuseingabe/Steuerport!
                    445 PIO1D_A	:= PIO1 + 0
                    446 PIO1D_B	:= PIO1 + 2
                    447 PIO1C_A	:= PIO1 + 4
                    448 PIO1C_B	:= PIO1 + 6
                    449 
                    450 PIO2	:= %FFA1	!(XB5): Winchester
                    451                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    452 PIO2D_A	:= PIO2 + 0
                    453 PIO2D_B	:= PIO2 + 2
                    454 PIO2C_A	:= PIO2 + 4
                    455 PIO2C_B	:= PIO2 + 6
                    456 
                    457 CTC0	:= %FFA9
                    458 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    459 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    460 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    461 CTC0_3	:= CTC0 + 6	! Next !
                    462 
                    463 CTC1	:= %FFB1
                    464 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    465 CTC1_1	:= CTC1 + 2
                    466 CTC1_2	:= CTC1 + 4
                    467 CTC1_3	:= CTC1 + 6
                    468 
                    469 LON	:= %FFD9	!RUN16-Lampe ein!
                    470 LOFF	:= %FFB9	!RUN16-Lampe aus!
                    471 
                    472 S_BNK	:= %FFC1	!SWITCH-BANK:
                    473 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    474 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    475 				=1 - Monitor PROM+RAM ausschalten
                    476 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    477 			 Bit 2: Seg. Usr.
                    478 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    479                                      Paritaetsfehler loeschen
                    480                                 =1 - Paritaetspruefung eingeschaltet
                    481 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    482 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    483 
                    484 SBREAK	:= %FFC9	!System Break Register!
                    485 NBREAK	:= %FFD1	!Normal Break Register!
                    486 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
                    487 
                    488 ALL_MMU	  := %F0
                    489 STACK_MMU := %F6
                    490 DATA_MMU  := %FA
                    491 CODE_MMU  := %FC
                    492 
                    493 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    494 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil
                    495 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    496 (INT8-Bit jeweils = 0)
                    497 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    498 
                    499   CONSTANT
                    500 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    501 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    502 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    503 
                    504 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    505 			 bzw. eines Blocktransfers von/zu UDOS!
                    506 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    507 
                    508 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    509 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil
                    510 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    511 (INT16-Bit jeweils = 0)
                    512 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    513 
                    514   CONSTANT
                    515 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    516 
                    517 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    518 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    519 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    520 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    521 
                    522 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    523 			 bzw. eines Blocktransfers von/zu UDOS!
                    524 !ende mon16.include!
                    525 
                    526 
                    527 !******************************************************************************
                    528 Prozeduren
                    529 ******************************************************************************!
                    530 
                    531 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    532 PROCEDURE PTY_INT
                    533 VI-Routine fuer Dateneingabe vom Terminalkanal SIO0_B des 16-Bit-Teils;
                    534 Abspeicherung des Zeichens im Interrupt-Eingabepuffer PTYBFF;
                    535 Aktualisierung von INPTR_PTY und COUNT_PTY;
                    536 Test auf Sonderzeichen (^S, ^Q, ESC) bei Terminaleingaben
                    537 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    538 
                    539   GLOBAL
0000                540     PTY_INT procedure
                    541       entry
0000 93F0           542 	push	@r15, r0
0002 93F1           543 	push	@r15, r1
0004 93F2           544 	push	@r15, r2
                    545 !bei erster TerminaleingabeNMI-Entry in PSAREA aendern und PROMT setzen!
0006 4D01  442E     546 	cp	%442e, #AUTOBOOT	!NMI_ENTRY in PSAREA:
000A 0000* 
                    547 					- nach RESET steht dort #AUTOBOOT, d.h.
                    548 					  bei NMI erfolgt Abarbeitung von
                    549 					  #AUTOBOOT
                    550 					- nach Eingabe des ersten Zeichens vom
                    551 					  Terminal (Abarbeitung von PTY_INT oder
                    552 					  KOPPEL_INT) bzw. nach Abarbeitung
                    553 					  von #AUTOBOOT wird #AUTOBOOT durch
                    554 					  #NMI_INT ersetzt, d.h. bei NMI erfolgt
                    555 					  jetzt Abarbeitung von #NMI_INT !
000C EE06           556 	jr	nz, PTY_RD
000E 4D05  0000*    557 	ld	PROMT, #'* '	!Promt-Zeichen eintragen (d.h. die Zelle PROMT
0012 2A20  
                    558 				 wird erst nach der 1. Zeicheneingabe geladen)!
0014 4D05  442E     559 	ld	%442e, #NMI_INT	!#AUTOBOOT durch #NMI_INT ersetzen in
0018 0000* 
                    560 					 PSAREA!
                    561 !Zeichen vom SIO einlesen!
                    562 PTY_RD:
001A 3A94  FF83     563 	inb	rl1, SIO0D_B	!Zeichen vom SIO einlesen!
                    564 !Test, ob eingelesenes Zeichen vom Terminalkanal als ASCII-Zeichen oder
                    565  als beliebiges Datenbyte zu interpretieren ist!
001E 6600  0000*    566 	bitb	FLAG0, #%00
0022 EE19           567 	jr	nz, PTY_WR	!keine ASCII-Zeichen einzulesen
                    568 				--> Zeichen in PTYBFF abspeichern!
0024 A297           569 	resb	rl1, #%07	!RES BIT7 DES ASCII-ZEICHENS!
                    570 !Test auf ^Q!
0026 4A09  0000*    571 	cpb	rl1, XONCHR	!Test auf ^Q (Terminalausgabe nicht gesperrt)!
002A EE03           572 	jr	nz, PTY1	!Zeichen nicht ^Q!
002C 6202  0000*    573 	resb	FLAG0, #%02	!Bit2/FLAG0=0: Terminalausgabe nicht gesperrt!
0030 E81B           574 	jr	PTYEND
                    575 !Test auf ^S!
                    576 PTY1:
0032 4A09  0000*    577 	cpb	rl1, XOFCHR	!Test auf ^S (Terminalausgabe gesperrt)!
0036 EE03           578 	jr	nz, PTY2	!Zeichen nicht ^S!
0038 6402  0000*    579 	setb	FLAG0, #%02	!Bit2/FLAG0=1: Terminalausgabe nicht gesperrt!
003C E815           580 	jr	PTYEND
                    581 !Test auf ESC!
                    582 PTY2:
003E 0A09  1B1B     583 	cpb	rl1, #ESC	!Test auf ESC (Abbruchtaste)!
0042 EE09           584 	jr	nz, PTY_WR	!Zeichen nicht ESC!
0044 6603  0000*    585 	bitb	FLAG0, #%03	!wenn Bit3/FLAG0 und Bit4/FLAG0 = 0, dann
                    586 				 wird ESC als normales ASCII-Zeichen in PTYBFF
                    587 				 abgespeichert und nicht als Abbruchtaste
                    588 				 behandelt!
0048 EE03           589 	jr	nz, PTY3
004A 6604  0000*    590 	bitb	FLAG0, #%04
004E E603           591 	jr	z, PTY_WR	!ESC in PTYBFF eintragen!
                    592 !ESC als Abbruchtaste behandeln!
0050 6405  0000*    593 PTY3:	setb	FLAG0, #%05	!Bit5/FLAG0=1: Abbruchtaste gedrueckt!
0054 E809           594 	jr	PTYEND
                    595 !Zeichen in PTYBFF abspeichern!
                    596 PTY_WR:
0056 6100  0000*    597 	ld	r0, INPTR_PTY
005A DF80           598 	calr	INCPTR		!r2:=r0; r0:=ro+1!
005C 6F00  0000*    599 	ld	INPTR_PTY, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    600 				 freien Platz in PTYBFF)!
0060 6E29  0000*    601 	ldb	PTYBFF(r2), rl1	!Zeichen in PTYBFF abspeichern!
0064 6800  0000*    602 	incb	COUNT_PTY, #%01	!Zeichenzaehler incr.!
                    603 !SIO ruecksetzen!
                    604 PTYEND:
0068 C938           605 	ldb	rl1, #%38	!RETI an SIO ausgeben!
006A 3A96  FF85     606 	outb	SIO0C_A, rl1
                    607 
006E 97F2           608 	pop	r2, @r15
0070 97F1           609 	pop	r1, @r15
0072 97F0           610 	pop	r0, @r15
0074 7F01           611 	sc	#SC_SEGV
0076 8D07           612 	nop
0078 7B00           613 	iret
007A                614     end PTY_INT
                    615 
                    616 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    617 PROCEDURE PTY_ERR
                    618 VI-Routine fuer Empfangsfehler von Terminalkanal SIO0_B des 16-Bit-Teils
                    619 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    620 
                    621   GLOBAL
007A                622     PTY_ERR procedure
                    623       entry
007A 93F1           624 	push	@r15, r1
007C C930           625 	ldb	rl1, #%30
007E 3A96  FF87     626 	outb	SIO0C_B, rl1	!SIO-Error-Reset!
0082 C938           627 	ldb	rl1, #%38
0084 3A96  FF85     628 	outb	SIO0C_A, rl1	!RETI an SIO senden!
0088 97F1           629 	pop	r1, @r15
008A 7F01           630 	sc	#SC_SEGV
008C 7B00           631 	iret
008E                632     end PTY_ERR
                    633 
                    634 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    635 PROCEDURE KOPPEL_INT
                    636 VI-Routine fuer Dateneingabe von Koppelschnittstelle PIO1 von Terminalkanal
                    637 SIO0_B des 8-Bit Teils bzw. bei Datei-/Blocktransfer von/zu UDOS;
                    638 Abspeicherung des Zeichens im Interrupt-Eingabepuffer PTYBFF bzw. UDOSBFF;
                    639 Aktualisierung von INPTR_PTY/COUNT_PTY bzw. INPTR_UDOS/COUNT_UDOS;
                    640 Test auf Sonderzeichen (^S, ^Q, ESC) bei Terminaleingaben
                    641 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    642 
                    643   GLOBAL
008E                644     KOPPEL_INT procedure
                    645       entry
008E 93F0           646 	push	@r15, r0
0090 93F1           647 	push	@r15, r1
0092 93F2           648 	push	@r15, r2
                    649 
                    650 !Warten, bis Datenbyte anliegt!
                    651 KP_0:
0094 3A94  FF93     652 	inb	rl1, PIO0D_B
0098 A695           653 	bitb	rl1, #5		!DATEN DA?!
009A EEFC           654 	jr	nz, KP_0	!nein!
                    655 !Status/Datenbyte von Koppelschnittstelle einlesen!
009C 3A14  FF9B     656 	inb	rh1, PIO1D_B	!Statuseingabe!
00A0 0601  7E7E     657 	andb	rh1, #%7E	!Statusbits sind Bit1-6!
00A4 3A94  FF99     658 	inb	rl1, PIO1D_A	!Dateneingabe!
                    659 !Statusauswertung!
00A8 0A01  0404     660 	cpb	rh1, #STAT16_SIO0_B_R	!REC INT!
                    661 					!(SIO0_B_8 Empfaengerinterrupt)!
00AC E611           662 	jr	z, KOPPEL_PTY		!Datenbyte fuer PTY_BFF!
                    663 
00AE 0A01  2424     664 	cpb	rh1, #STAT16_SIO0_B_X	!TRANS INT!
00B2 EE04           665 	jr	nz, KP_1		!(SIO0_B_8 Interrupt Sendepuffer leer)!
00B4 4C05  0000*    666 	ldb	XEMPTY, #0		!Kennzeichnung: Sendepuffer leer!
00B8 0000  
00BA E844           667 	jr	KOPPEL_END
                    668 
                    669 KP_1:
00BC 0A01  4444     670 	cpb	rh1, #STAT16_SIO0_B_E	!EXT STAT INT!
00C0 E641           671 	jr	z, KOPPEL_END		!(SIO0_B_8 externer Status-Interrupt)!
                    672 
00C2 0A01  6464     673 	cpb	rh1, #STAT16_SIO0_B_S	!SPEC REC COND INT!
00C6 E63E           674 	jr	z, KOPPEL_END		!(SIO0_B_8 Int. Empfangssonderfall)!
                    675 
00C8 0A01  1010     676 	cpb	rh1, #STAT16_UDOS	!Dateitransfer bzw. Blocktransfer!
00CC E631           677 	jr	z, KOPPEL_UDOS		!Datenbyte fuer UDOS_BFF!
                    678 
00CE E83A           679 	jr	KOPPEL_END	!falscher Status --> Zeichen wird uebergangen!
                    680 
                    681 !*** Datenbyte kam vom Terminal und ist in PTY_BFF abzuspeichern ***!
                    682 KOPPEL_PTY:
                    683 !bei erster Terminaleingabe NMI-Entry in PSAREA aendern und PROMT setzen!
00D0 4D01  442E     684 	cp	%442e, #AUTOBOOT	!NMI_ENTRY in PSAREA:
00D4 0000* 
                    685 					- nach RESET steht dort #AUTOBOOT, d.h.
                    686 					  bei NMI erfolgt Abarbeitung von
                    687 					  #AUTOBOOT
                    688 					- nach Eingabe des ersten Zeichens vom
                    689 					  Terminal (Abarbeitung von PTY_INT oder
                    690 					  KOPPEL_INT) bzw. nach Abarbeitung
                    691 					  von #AUTOBOOT wird #AUTOBOOT durch
                    692 					  #NMI_INT ersetzt, d.h. bei NMI erfolgt
                    693 					  jetzt Abarbeitung von #NMI_INT !
00D6 EE06           694 	jr	nz, KP_PTY_0
00D8 4D05  0000*    695 	ld	PROMT, #'* '	!Promt-Zeichen eintragen (d.h. die Zelle PROMT
00DC 2A20  
                    696 				 wird erst nach der 1. Zeicheneingabe geladen)!
00DE 4D05  442E     697 	ld	%442e, #NMI_INT	!#AUTOBOOT durch #NMI_INT ersetzen in
00E2 0000* 
                    698 					 PSAREA!
                    699 !Test, ob eingelesenes Zeichen vom Terminalkanal als ASCII-Zeichen oder
                    700  als beliebiges Datenbyte zu interpretieren ist!
                    701 KP_PTY_0:
00E4 6600  0000*    702 	bitb	FLAG0, #%00
00E8 EE19           703 	jr	nz, KP_PTY_WR	!keine ASCII-Zeichen einzulesen
                    704 				--> Zeichen in PTYBFF abspeichern!
00EA A297           705 	resb	rl1, #%07	!RES BIT7 DES ASCII-ZEICHENS!
                    706 !Test auf ^Q!
00EC 4A09  0000*    707 	cpb	rl1, XONCHR	!Test auf ^Q (Terminalausgabe nicht gesperrt)!
00F0 EE03           708 	jr	nz, KP_PTY_1	!Zeichen nicht ^Q!
00F2 6202  0000*    709 	resb	FLAG0, #%02	!Bit2/FLAG0=0: Terminalausgabe nicht gesperrt!
00F6 E826           710 	jr	KOPPEL_END
                    711 !Test auf ^S!
                    712 KP_PTY_1:
00F8 4A09  0000*    713 	cpb	rl1, XOFCHR	!Test auf ^S (Terminalausgabe gesperrt)!
00FC EE03           714 	jr	nz, KP_PTY_2	!Zeichen nicht ^S!
00FE 6402  0000*    715 	setb	FLAG0, #%02	!Bit2/FLAG0=1: Terminalausgabe nicht gesperrt!
0102 E820           716 	jr	KOPPEL_END
                    717 !Test auf ESC!
                    718 KP_PTY_2:
0104 0A09  1B1B     719 	cpb	rl1, #ESC	!Test auf ESC (Abbruchtaste)!
0108 EE09           720 	jr	nz, KP_PTY_WR	!Zeichen nicht ESC!
010A 6603  0000*    721 	bitb	FLAG0, #%03	!wenn Bit3/FLAG0 und Bit4/FLAG0 = 0, dann
                    722 				 wird ESC als normales ASCII-Zeichen in PTYBFF
                    723 				 abgespeichert und nicht als Abbruchtaste
                    724 				 behandelt!
010E EE03           725 	jr	nz, KP_PTY_3
0110 6604  0000*    726 	bitb	FLAG0, #%04
0114 E603           727 	jr	z, KP_PTY_WR	!ESC in PTYBFF eintragen!
                    728 !ESC als Abbruchtaste behandeln!
                    729 KP_PTY_3:
0116 6405  0000*    730 	setb	FLAG0, #%05	!Bit5/FLAG0=1: Abbruchtaste gedrueckt!
011A E814           731 	jr	KOPPEL_END
                    732 !Zeichen in PTYBFF abspeichern!
                    733 KP_PTY_WR:
011C 6100  0000*    734 	ld	r0, INPTR_PTY
0120 DFE3           735 	calr	INCPTR		!r2:=r0; r0:=r0+1!
0122 6F00  0000*    736 	ld	INPTR_PTY, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    737 				 freien Platz in PTYBFF)!
0126 6E29  0000*    738 	ldb	PTYBFF(r2), rl1	!Zeichen in PTYBFF abspeichern!
012A 6800  0000*    739 	incb	COUNT_PTY, #%01	!Zeichenzaehler incr!
012E E80A           740 	jr	KOPPEL_END
                    741 
                    742 !*** Datenbyte kam vom Dateitransfer bzw. Blocktransfer von/zu UDOS
                    743 			 	       und ist in UDOS_BFF abzuspeichern ***!
                    744 KOPPEL_UDOS:
                    745 !Zeichen in UDOSBFF abspeichern!
0130 6100  0000*    746 	ld	r0, INPTR_UDOS
0134 DFED           747 	calr	INCPTR		!r2:=r0; r0:=r0+1!
0136 6F00  0000*    748 	ld	INPTR_UDOS, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    749 				 freien Platz in UDOSBFF)!
013A 6E29  0000*    750 	ldb	UDOSBFF(r2), rl1 !Zeichen in UDOSBFF abspeichern!
013E 6800  0000*    751 	incb	COUNT_UDOS, #%01 !Zeichenzaehler incr!
0142 E800           752 	jr	KOPPEL_END
                    753 
                    754 KOPPEL_END:
                    755 !U880-RETI (ED4D) an PIO ausgeben!
0144 C9ED           756 	ldb	rl1, #%ED
0146 3A96  FFE1     757 	outb	RETI_P, rl1
014A C94D           758 	ldb	rl1, #%4D
014C 3A96  FFE1     759 	outb	RETI_P, rl1
                    760 
0150 97F2           761 	pop	r2, @r15
0152 97F1           762 	pop	r1, @r15
0154 97F0           763 	pop	r0, @r15
0156 7F01           764 	sc	#SC_SEGV
0158 8D07           765 	nop
015A 7B00           766 	iret
                    767 
015C                768     end KOPPEL_INT
                    769 
                    770 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    771 PROCEDURE INCPTR
                    772 Pufferzeiger (der Puffer PTYBFF bzw. UDOSBFF) inkrementieren
                    773 und auf Ueberlauf testen
                    774 Input:	r0 - Pufferzeiger
                    775 Output: r2 := r0 (alter Stand des Pufferzeigers)
                    776 	r0 := r0 + 1, wenn C=1, d.h. r0+1 < 256
                    777 	r0 := 0, wenn C=0, d.h. r0+1 >= 256
                    778 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    779 
                    780   GLOBAL
015C                781     INCPTR procedure
                    782       entry
015C A102           783 	ld	r2, r0
015E A900           784 	inc	r0, #%01
0160 0B00  0100     785 	cp	r0, #%0100
0164 9E07           786 	ret	c
0166 8D08           787 	clr	r0
0168 9E08           788 	ret
016A                789     end INCPTR
                    790 
                    791 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    792 PROCEDURE TYRD
                    793 Einlesen eines Zeichens aus Interrupt-Eingabepuffer PTYBFF
                    794 Output:	rl0 - eingelesenes Zeichen
                    795 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    796 
                    797   GLOBAL
016A                798     TYRD procedure
                    799       entry
016A 4C04  0000*    800 TYRD1:	testb	COUNT_PTY	!Zeichen in PTYBFF vorhanden?!
016E E6FD           801 	jr	z, TYRD1	!nein --> warten bis Zeichen empfangen wird!
0170 93F2           802 	push	@r15, r2
0172 6100  0000*    803 	ld	r0, OUTPTR_PTY
0176 D00E           804 	calr	INCPTR		!Ausgabezeiger fuer PTYBFF incr.!
0178 6F00  0000*    805 	ld	OUTPTR_PTY, r0
017C 6028  0000*    806 	ldb	rl0, PTYBFF(r2)	!rl0 := Zeichen aus PTYBFF!
0180 6A00  0000*    807 	decb	COUNT_PTY, #%01 !Zeichenzaehler decr.!
0184 97F2           808 	pop	r2, @r15
0186 9E08           809 	ret
0188                810     end TYRD
                    811 
                    812 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    813 PROCEDURE TYWR
                    814 Ausgabe eines Zeichens auf Terminalkanal
                    815 (im Pollingbetrieb - Interruptbetrieb moeglich)
                    816 (ueber Koppelschnittstelle PIO0 (an SIO0_B des 8-Bit-Teils) bzw.
                    817 ueber SIO0_B des 16-Bit-Teils)
                    818 Input:	rl0 - Zeichen
                    819 Output:	Z=1, wenn Zeichen = CR
                    820 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    821 
                    822   GLOBAL
0188                823     TYWR procedure
                    824       entry
0188 93F0           825 	push	@r15, r0
018A 4C04  40AC     826 	testb	PTYPORT
018E EE0A           827 	jr	nz, TYWR_PIO	!Terminalbetrieb ueber Koppelschnittstelle!
                    828 
                    829 !Ausgabe ueber SIO0_B!
                    830 TYWR_SIO:
0190 6602  0000*    831 	bitb	FLAG0, #%02	!Terminal gesperrt?!
0194 EEFD           832 	jr	nz, TYWR_SIO	!ja!
                    833  
0196 3A04  FF87     834 	inb	rh0, SIO0C_B
019A A602           835 	bitb	rh0, #%02	!Sendepuffer leer?!
019C E6F9           836 	jr	z, TYWR_SIO	!nein!
                    837 
019E 3A86  FF83     838 	outb	SIO0D_B, rl0	!Datenbyte ausgeben!
01A2 E80F           839 	jr	TYWR_END
                    840 	
                    841 !Ausgabe ueber Koppelschnittstelle (PIO0) an SIO0_B des 8-Bit-Teils!
                    842 TYWR_PIO:
01A4 6602  0000*    843 	bitb	FLAG0, #%02	!Terminal gesperrt?!
01A8 EEFD           844 	jr	nz, TYWR_PIO	!ja!
                    845 	
                    846 	!Test, ob Sendepuffer SIO0_B des 8-Bit-Teils leer ist!
                    847 	! 1. bei Interruptbetrieb!
                    848 	!
                    849 	testb	XEMPTY		|Sendepuffer leer?
                    850 				(XEMPTY wird in KOPPEL_INT auf %00 gesetzt
                    851 				 wenn Int. "Sendepuffer leer" erfolgte)|
                    852 	jr	nz, TYWR_PIO	|nein|
                    853 	!
                    854 	! 2. bei Pollingbetrieb!
01AA C827           855 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
01AC DFA2           856 	calr	KP_INB		!rh0 := eingelesenes Byte von SIO0C_B!
01AE A602           857 	bitb	rh0, #%02	!Sendepuffer leer?!
01B0 E6F9           858 	jr	z, TYWR_PIO	!nein!
                    859 
                    860 	!Datenbyte an SIO0D_B des 8-Bit-Teils ausgeben!
01B2 4C05  0000*    861 	ldb	XEMPTY, #%FF	!Kennzeichnung: Sendepuffer nicht leer!
01B6 FFFF  
                    862 	
01B8 97F0           863 	pop	r0, @r15
01BA 93F0           864 	push	@r15, r0
01BC A080           865 	ldb	rh0, rl0	!rh0:=auszugebendes Zeichen!
01BE C826           866 	ldb	rl0, #SIO0D_B_8	!Adresse SIO0D_B auf 8-Bit-Teil!
01C0 DFB8           867 	calr	KP_OUTB		
                    868 
                    869 TYWR_END:
01C2 97F0           870 	pop	r0, @r15
01C4 0A08  0D0D     871 	cpb	rl0, #CR	!Z=1, wenn Zeichen CR war!
01C8 9E08           872 	ret	
01CA                873     end TYWR
                    874 
                    875 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    876 PROCEDURE TYRD_UDOS_INT
                    877 Einlesen eines Zeichens von Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    878 aus Interrupt-Eingabepuffer UDOSBFF (Status STAT16_UDOS)
                    879 Output:	rl0 - eingelesenes Zeichen
                    880 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    881 
                    882   GLOBAL
01CA                883     TYRD_UDOS_INT procedure
                    884       entry
01CA 4C04  0000*    885 	testb	COUNT_UDOS	!Zeichen in UDOSBFF vorhanden?!
01CE E6FD           886 	jr	z, TYRD_UDOS_INT !nein --> warten bis Zeichen empfangen wird!
01D0 93F2           887 	push	@r15, r2	
01D2 6100  0000*    888 	ld	r0, OUTPTR_UDOS
01D6 D03E           889 	calr	INCPTR		!Ausgabezeiger fuer UDOSBFF incr.!
01D8 6F00  0000*    890 	ld	OUTPTR_UDOS, r0
01DC 6028  0000*    891 	ldb	rl0, UDOSBFF(r2) !rl0 := Zeichen aus UDOSBFF!
01E0 6A00  0000*    892 	decb	COUNT_UDOS, #%01 !Zeichenzaehler decr.!
01E4 97F2           893 	pop	r2, @r15
01E6 9E08           894 	ret	
01E8                895     end TYRD_UDOS_INT
                    896 
                    897 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    898 PROCEDURE TYRD_UDOS_POL
                    899 Einlesen eines Zeichens von Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    900 im Polling (Status STAT16_UDOS)
                    901 Output:	rl0 - eingelesenes Zeichen
                    902 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    903 
                    904   GLOBAL
01E8                905     TYRD_UDOS_POL procedure
                    906       entry
01E8 7C01           907 	di	vi
01EA 3A04  FF93     908 	inb	rh0, PIO0D_B
01EE A605           909 	bitb	rh0, #5			!DATEN DA?!
01F0 EEFB           910 	jr	nz, TYRD_UDOS_POL	!nein!
                    911 
01F2 3A04  FF9B     912 	inb	rh0, PIO1D_B	!Statuseingabe!
01F6 0600  7E7E     913 	andb	rh0, #%7E
01FA 0A00  1010     914 	cpb	rh0, #STAT16_UDOS
01FE EEF4           915 	jr	nz, TYRD_UDOS_POL !falscher Status!
                    916 
0200 3A84  FF99     917 	inb	rl0, PIO1D_A	!Dateneingabe!
0204 7C05           918 	ei	vi
0206 9E08           919 	ret
0208                920     end TYRD_UDOS_POL
                    921 
                    922 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    923 PROCEDURE TYWR_UDOS_INT
                    924 Ausgabe eines Zeichens fuer Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    925 (ueber Koppelschnittstelle PIO0)
                    926 --- mit Interruptausloesung auf 8-Bit-Teil (INT8-Bit=1) ---
                    927 Input:	rl0 - Zeichen
                    928 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    929 
                    930   GLOBAL
0208                931     TYWR_UDOS_INT procedure
                    932       entry
0208 7C01           933 	di	vi
020A C010           934 	ldb	rh0, #STAT8_UDOS !Status!
020C DFF9           935 	calr	TYWR_KOPPEL_INT	!Zeichen+Status/INT8 an Koppelschnittstelle 
                    936 				 senden!
020E 7C05           937 	ei	vi
0210 9E08           938 	ret	
0212                939     end TYWR_UDOS_INT
                    940 
                    941 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    942 PROCEDURE TYWR_UDOS_POL
                    943 Ausgabe eines Zeichens fuer Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    944 (ueber Koppelschnittstelle PIO0)
                    945 --- ohne Interruptausloesung auf 8-Bit-Teil (INT8-Bit=0) ---
                    946 Input:	rl0 - Zeichen
                    947 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    948 
                    949   GLOBAL
0212                950     TYWR_UDOS_POL procedure
                    951       entry
0212 7C01           952 	di	vi
0214 C010           953 	ldb	rh0, #STAT8_UDOS !Status!
0216 DFEF           954 	calr	TYWR_KOPPEL_POL	!Zeichen+Status an Koppelschnittstelle senden!
0218 7C05           955 	ei	vi
021A 9E08           956 	ret	
021C                957     end TYWR_UDOS_POL
                    958 
                    959 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    960 PROCEDURE TYWR_KOPPEL_INT
                    961 allgemeine Ausgabe eines Zeichens und zugehoerigen Status an
                    962 8-Bit-/16-Bit-Koppelschnittstelle (PIO0)
                    963 --- mit Interruptausloesung auf 8-Bit-Teil (INT8-Bit=1) ---
                    964 Input:	rl0 - Zeichen
                    965 	rh0 - Status
                    966 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    967 
                    968   GLOBAL
021C                969     TYWR_KOPPEL_INT procedure
                    970       entry
021C 93F0           971 	push	@r15, r0
                    972 TKI1:
021E 3A04  FF93     973 	inb	rh0, PIO0D_B
0222 A606           974 	bitb	rh0, #%06	!ENABLE OUTPUT?!
0224 EEFC           975 	jr	nz, TKI1	!nein!
                    976 
0226 3A86  FF91     977 	outb	PIO0D_A, rl0	!Datenbyte ausgeben!
022A 97F0           978 	pop	r0, @r15
022C A200           979 	resb	rh0, #0		!Bit0=0: INT8-Bit auf 0 setzen!
022E 3A06  FF93     980 	outb	PIO0D_B, rh0
0232 A400           981 	setb	rh0, #0		!Bit0=1: INT8-Bit auf 1 setzen!
0234 3A06  FF93     982 	outb	PIO0D_B, rh0	!INT8/Status ausgeben!
0238 9E08           983 	ret	
023A                984     end TYWR_KOPPEL_INT
                    985 
                    986 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    987 PROCEDURE TYWR_KOPPEL_POL
                    988 allgemeine Ausgabe eines Zeichens und zugehoerigen Status an
                    989 8-Bit-/16-Bit-Koppelschnittstelle (PIO0)
                    990 --- ohne Interruptausloesung auf 8-Bit-Teil (INT8-Bit = 0) ---
                    991 Input:	rl0 - Zeichen
                    992 	rh0 - Status
                    993 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    994 
                    995   GLOBAL
023A                996     TYWR_KOPPEL_POL procedure
                    997       entry
023A 93F0           998 	push	@r15, r0
                    999 TKP1:
023C 3A04  FF93    1000 	inb	rh0, PIO0D_B
0240 A606          1001 	bitb	rh0, #%06	!ENABLE OUTPUT?!
0242 EEFC          1002 	jr	nz, TKP1	!nein!
                   1003 
0244 97F0          1004 	pop	r0, @r15
0246 A200          1005 	resb	rh0, #0		!Bit0=0: INT8-Bit auf 0 setzen!
0248 3A06  FF93    1006 	outb	PIO0D_B, rh0	!Status ausgeben!
024C 3A86  FF91    1007 	outb	PIO0D_A, rl0	!Datenbyte ausgeben!
0250 9E08          1008 	ret	
0252               1009     end TYWR_KOPPEL_POL
                   1010 
                   1011 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1012 PROCEDURE KP_OUTB
                   1013 Ausgabe eines Bytes an einen I/O-Port des 8-Bit-Teils
                   1014 (ueber 8-Bit-/16-Bit-Koppelschnittstelle (PIO0))
                   1015 Input:	rl0 - Portadresse
                   1016 	rh0 - auszugebendes Datenbyte
                   1017 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1018 
                   1019   GLOBAL
0252               1020     KP_OUTB procedure
                   1021       entry
0252 7C01          1022 	di	vi
0254 93F0          1023 	push	@r15, r0
                   1024 
0256 C004          1025 	ldb	rh0, #STAT8_WRITE
0258 D01F          1026 	calr	TYWR_KOPPEL_INT	!Portadresse und Write-Status ausgeben!
                   1027 
025A 97F0          1028 	pop	r0, @r15
025C 93F0          1029 	push	@r15, r0
025E A008          1030 	ldb	rl0, rh0	!auszugebendes Datenbyte!
0260 C000          1031 	ldb	rh0, #STAT8_ENDE !Ende-Status!
0262 D015          1032 	calr	TYWR_KOPPEL_POL	!Datenbyte und Ende-Status ausgeben!
                   1033 
0264 97F0          1034 	pop	r0, @r15
0266 7C05          1035 	ei	vi
0268 9E08          1036 	ret
026A               1037     end KP_OUTB
                   1038 
                   1039 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1040 PROCEDURE KP_INB
                   1041 Eingabe eines Bytes von einem I/O-Port des 8-Bit-Teils
                   1042 (ueber 8-Bit-/16-Bit-Koppelschnittstelle (PIO1))
                   1043 Input:	rl0 - Portadresse
                   1044 Output:	rh0 - eingelesenes Datenbyte
                   1045 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1046 
                   1047   GLOBAL
026A               1048     KP_INB procedure
                   1049       entry
026A 7C01          1050 	di	vi
026C C002          1051 	ldb	rh0, #STAT8_READ
026E D02A          1052 	calr	TYWR_KOPPEL_INT	!Portadresse und Read-Status ausgeben!
                   1053 
                   1054 KPINB1:
0270 3A04  FF93    1055 	inb	rh0, PIO0D_B
0274 A605          1056 	bitb	rh0, #5		!DATEN DA?!
0276 EEFC          1057 	jr	nz, KPINB1	!nein!
                   1058 
0278 3A04  FF9B    1059 	inb	rh0, PIO1D_B	!Status-Eingabe!
027C 0600  7E7E    1060 	andb	rh0, #%7E
0280 0A00  0000    1061 	cpb	rh0, #STAT16_ENDE
0284 EEF5          1062 	jr	nz, KPINB1
                   1063 
0286 3A04  FF99    1064 	inb	rh0, PIO1D_A	!eingelesenes Datenbyte!
028A 7C05          1065 	ei	vi
028C 9E08          1066 	ret
028E               1067     end KP_INB
                   1068 
                   1069 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1070 PROCEDURE TYRDWR
                   1071 Einlesen eines Zeichens aus Interrupt-Eingabepuffer (PTYBFF) und
                   1072 Ausgabe auf Terminal
                   1073 Output:	rl0 - eingelesenes Zeichen
                   1074 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1075 
                   1076   INTERNAL
028E               1077     TYRDWR procedure
                   1078       entry
028E D093          1079 	calr	TYRD
0290 D085          1080 	calr	TYWR
0292 9E08          1081 	ret
0294               1082     end TYRDWR
                   1083 
                   1084 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1085 PROCEDURE RD_LINE_BFF
                   1086 Zeile aus Interrupt-Eingabepuffer PTYBFF lesen, in Zwischenpuffer abspeichern
                   1087 und auf Terminal ausgeben
                   1088 Input:	r1 - max. Zeilenlaenge
                   1089 	r2 - Anfangsadresse Zwischenpuffer
                   1090 Output: r1 - Anzahl der uebertragenen Zeichen
                   1091 	r2 - zeigt auf Zeilenende
                   1092 	Z=1, wenn max. Zeilenlaenge erreicht wurde
                   1093 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1094 
                   1095   GLOBAL
0294               1096     RD_LINE_BFF procedure
                   1097       entry
0294 6F01  0000*   1098 	ld	MAXLEN, r1
                   1099 RDL_NEU:
0298 8D18          1100 	clr	r1
                   1101 RDL_LOOP:
029A D007          1102 	calr	TYRDWR		!ZEICHEN  LESEN UND AUSGEBEN!
029C 6603  0000*   1103 	bitb	FLAG1, #%03	!NUR GROSSBUCHSTABEN ERLAUBT ?!
02A0 EE07          1104 	jr	nz, RDL_TST	!nein!
02A2 0A08  6161    1105 	cpb	rl0, #'a'
02A6 E704          1106 	jr	c, RDL_TST
02A8 0A08  7B7B    1107 	cpb	rl0, #'{'
02AC EF01          1108 	jr	nc, RDL_TST
02AE A285          1109 	resb	rl0, #%05	!KLEINBUCHST. IN GROSSBUCHST. WANDELN !
                   1110  
                   1111 RDL_TST:
02B0 7228  0100    1112 	ldb	r2(r1), rl0	!Zeichen in Zwischenpuffer abspeichern!
02B4 4A08  0000*   1113 	cpb	rl0, CHRDEL
02B8 E60C          1114 	jr	z, _CL
02BA 4A08  0000*   1115 	cpb	rl0, LINDEL
02BE E60F          1116 	jr	z, _CR
02C0 0A08  0D0D    1117 	cpb	rl0, #CR
02C4 E612          1118 	jr	z, RDL_END
02C6 A910          1119 	inc	r1, #%01
02C8 4B01  0000*   1120 	cp	r1, MAXLEN	!MAXIMALE ZEILENLAENGE ERREICHT ?!
02CC E7E6          1121 	JR	C,RDL_LOOP	!SPRUNG WENN NICHT!
02CE 8D41          1122 	setflg	z
02D0 9E08          1123 	ret	
                   1124 _CL:
02D2 DFDF          1125 	calr	CLRCHR
02D4 EDE2          1126 	jr	pl, RDL_LOOP
02D6 6008  0000*   1127 	ldb	rl0, PROMT	!PROMT-Zeichen wurde durch CHRDEL geloescht
                   1128 				 --> PROMT-Zeichen neu ausgeben!
02DA D0AA          1129 	calr	TYWR
02DC E8DD          1130 	jr	RDL_NEU		!ZEILE NEU EINGEBEN!
                   1131 _CR:
02DE 8D14          1132 	test	r1		!EINGEGEBEN ZEICHENKETTE LOESCHEN!
02E0 E6DC          1133 	jr	z, RDL_LOOP
02E2 C808          1134 	ldb	rl0, #BS
02E4 D0AF          1135 	calr	TYWR
02E6 DFE9          1136 	calr	CLRCHR
02E8 E8FA          1137 	jr	_CR
                   1138 RDL_END:
02EA C80A          1139 	ldb	rl0, #LF
02EC D0B3          1140 	calr	TYWR
02EE 7422  0100    1141 	lda	r2, r2(r1)	!R2 AUF Zeilenende STELLEN!
02F2 8D43          1142 	resflg	z
02F4 9E08          1143 	ret	
02F6               1144     end RD_LINE_BFF
                   1145 
                   1146 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1147 PROCEDURE RD_LINE_INBFF
                   1148 Einlesen einer Kommandozeile bis CR aus Interrupt-Eingabepuffer (PTYBFF) in
                   1149 Eingabepuffer (INBFF) und Ausgabe auf Terminal
                   1150 Output: rl0 - 1. Zeichen der Eingabezeile ungleich Space
                   1151 	INPTR zeigt auf dieses Zeichen
                   1152 	Z=1, wenn dieses Zeichen = CR
                   1153 Fehler, wenn Zeile laenger als 128 Zeichen
                   1154 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1155 
                   1156   GLOBAL
02F6               1157     RD_LINE_INBFF procedure
                   1158       entry
02F6 2102  0000*   1159 	ld	r2, #INBFF
02FA 2101  0080    1160 	ld	r1, #%80	!MAXLEN LADEN!
02FE 4D05  0000*   1161 	ld	INPTR, #0	!EINGABEZEIGER LOESCHEN!
0302 0000  
0304 D039          1162 	calr	RD_LINE_BFF	!Zeile aus PTYBFF in INBFF speichern und
                   1163 				 auf Terminal ausgeben!
0306 5E06  0000*   1164 	jp	z, ERROR	!Pufferende erreicht!
                   1165 
030A DF67          1166 	calr	GET_SIGNW	!rl0:=1.Zeichen aus INBFF ungleich Space!
030C 6B00  0000*   1167 	dec	INPTR, #%01	!INPTR zeigt auf dieses Zeichen!
0310 0A08  0D0D    1168 	cpb	rl0, #CR	!Z=1, wenn Zeichen = CR!
0314 9E08          1169 	ret	
0316               1170     end RD_LINE_INBFF
                   1171 
                   1172 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1173 PROCEDURE CLRCHR
                   1174 Loeschen eines Zeichens
                   1175 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1176 
                   1177   INTERNAL
0316               1178     CLRCHR procedure
                   1179       entry
0316 C820          1180 	ldb	rl0, #' '
0318 D0C9          1181 	calr	TYWR
031A C808          1182 	ldb	rl0, #BS
031C D0CB          1183 	calr	TYWR
031E AB10          1184 	dec	r1, #%01
0320 9E08          1185 	ret	
0322               1186     end CLRCHR
                   1187 
                   1188 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1189 PROCEDURE WR_CRLF
                   1190 Ausgabe CR LF auf Terminal
                   1191 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1192 
                   1193   GLOBAL
0322               1194     WR_CRLF procedure
                   1195       entry
0322 C80D          1196 	ldb	rl0, #CR
0324 D0CF          1197 	calr	TYWR
0326 C80A          1198 	ldb	rl0, #LF
0328 D0D1          1199 	calr	TYWR
032A DFFF          1200 	calr	WR_NULL
032C 9E08          1201 	ret
032E               1202     end WR_CRLF
                   1203 
                   1204 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1205 PROCEDURE WR_NULL
                   1206 Ausgabe einer bestimmten Anzahl Nullen auf Terminal (entsprechend NULLCT)
                   1207 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1208 
                   1209   INTERNAL
032E               1210     WR_NULL procedure
                   1211       entry
032E 4D04  0000*   1212 	test	NULLCT
0332 9E06          1213 	ret	z
0334 6101  0000*   1214 	ld	r1, NULLCT
0338 8D08          1215 	clr	r0
                   1216 WR_NULL1:
033A D0DA          1217 	calr	TYWR
033C AB10          1218 	dec	r1, #1
033E EEFD          1219 	jr	nz, WR_NULL1
0340 9E08          1220 	ret	
0342               1221     end WR_NULL
                   1222 
                   1223 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1224 PROCEDURE WR_MSG
                   1225 Zeichenketten-Ausgabe auf Terminal
                   1226 Ausgabe wird bei CR beendet
                   1227 Input:	r2 - Adresse der Zeichenkette
                   1228 	     (Zeichenkette beginnt mit Angabe der Laenge (WORD) gefolgt
                   1229 	     von der Zeichenkette selbst)
                   1230 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1231 
                   1232   GLOBAL
0342               1233     WR_MSG procedure
                   1234       entry
0342 2120          1235 	ld	r0, @r2
0344 0B00  0000    1236 	cp	r0, #%0		!LAENGE = 0? !
0348 9E06          1237 	ret	z
034A 6F00  0000*   1238 	ld	OUTPTR, r0
034E A921          1239 	inc	r2, #%02	!ADRESSE DES 1. CHAR.!
0350 2104  0000*   1240 	ld	r4, #OUTBFF	!OUTBFF_ADRESSE LADEN!
0354 BA21  0040    1241 	ldirb	@r4, @r2, r0	!MESSAGE TRANSFERIEREN!
0358 DFF6          1242 	calr	WR_OUTBFF
035A 9E08          1243 	ret
035C               1244     end WR_MSG
                   1245 
                   1246 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1247 PROCEDURE WR_OUTBFF_CR
                   1248 Ausgabe des Inhaltes des Ausgabepuffers (OUTBFF) mit CR auf Terminal;
                   1249 Loeschen des Ausgabepuffers
                   1250 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1251 
                   1252   GLOBAL
035C               1253     WR_OUTBFF_CR procedure
                   1254       entry
035C 6103  0000*   1255 	ld	r3, OUTPTR
0360 4C35  0000*   1256 	ldb	OUTBFF(r3), #%0D
0364 0D0D  
0366 6900  0000*   1257 	inc	OUTPTR, #1
036A DFFF          1258 	calr	WR_OUTBFF
036C 9E08          1259 	ret
036E               1260     end WR_OUTBFF_CR
                   1261 
                   1262 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1263 PROCEDURE WR_OUTBFF
                   1264 Ausgabe des Inhaltes des Ausgabepuffers (OUTBFF) auf Terminal;
                   1265 Loeschen des Ausgabepuffers
                   1266 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1267 
                   1268   GLOBAL
036E               1269     WR_OUTBFF procedure
                   1270       entry
036E 8D38          1271 	clr	r3		!ZEICHENZAEHLER LOESCHEN!
                   1272 TX_1:
0370 6038  0000*   1273 	ldb	rl0, OUTBFF(r3)
0374 A930          1274 	inc	r3, #1
0376 D0F8          1275 	calr	TYWR
0378 E604          1276 	jr	z, TX_2		!SPRUNG WENN CR AUSGEGEBEN WURDE!
037A 4B03  0000*   1277 	cp	r3, OUTPTR	!ALLE ZEICHEN AUSGEBEN ? !
037E E7F8          1278 	jr	c, TX_1		!SPRUNG WENN PUFFER NICHT LEER!
0380 E806          1279 	jr	BF_EMPTY
                   1280 TX_2:
0382 C80A          1281 	ldb	rl0, #LF	!LINE FEED NACH MSG SENDEN!
0384 D0FF          1282 	calr	TYWR
0386 D02D          1283 	calr	WR_NULL		!NULLCT Nullen senden!
0388 6604  0000*   1284 	bitb	FLAG1, #%04	!AUSGABE BEI CR ABBRECHEN ? !
038C EEF1          1285 	jr	nz, TX_1
                   1286 BF_EMPTY:
038E 4D05  0000*   1287 	ld	OUTPTR, #0	! OUTPTR RUECKSETZTEN !
0392 0000  
0394 2100  0040    1288 	ld	r0, #%0040
0398 4D05  0000*   1289 	ld	OUTBFF, #'  '
039C 2020  
039E 2102  0000*   1290 	ld	r2, #OUTBFF	!OUTBFF LOESCHEN !
03A2 2104  0002*   1291 	ld	r4, #OUTBFF + 2
03A6 BB21  0040    1292 	ldir	@r4, @r2, r0
03AA 9E08          1293 	ret	
03AC               1294     end WR_OUTBFF
                   1295 
                   1296 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1297 PROCEDURE HTOB
                   1298 Konvertierung Hexaziffer (ASCII) in Binaerwert
                   1299 Input:	rl0 - Hexaziffer (ASCII)
                   1300 Output:	rl0 - Binaerwert
                   1301 	C=1 --> keine Hexaziffer (Fehler)
                   1302 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1303 
                   1304   GLOBAL
03AC               1305     HTOB procedure
                   1306       entry
03AC 0A08  3030    1307 	cpb	rl0, #'0'
03B0 9E07          1308 	ret	c		!FEHLER := KEINE ZAHL!
03B2 0A08  3A3A    1309 	cpb	rl0, #'9' + 1
03B6 E708          1310 	jr	c, HTOB1	!SPRUNG WENN ZAHL!
03B8 0A08  4141    1311 	cpb	rl0, #'A'
03BC 9E07          1312 	ret	c		!FEHLER := KEIN BUCHSTABE!
03BE 0A08  4747    1313 	cpb	rl0, #'F' + 1
03C2 EF06          1314 	jr	nc, HTOB2	!FEHLER := KEIN BUCHSTABE A...F!
03C4 0208  0707    1315 	subb	rl0, #%07
                   1316 HTOB1:
03C8 0608  0F0F    1317 	andb	rl0, #%0F	!FEHLERFREI!
03CC 8D83          1318 	resflg	c
03CE 9E08          1319 	ret	
                   1320 HTOB2:
03D0 8D81          1321 	setflg	c		!FEHLER := KEINE HEXADEZIMALZAHL!
03D2 9E08          1322 	ret	
03D4               1323     end HTOB
                   1324 
                   1325 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1326 PROCEDURE BTOH16
                   1327 Konvertierung Binaer in Hexaziffern (ASCII) und Eintragung in
                   1328 Ausgabepuffer (OUTBFF)
                   1329 Input:	r5 - 16-Bit-Wert (--> 4 Hexaziffern)
                   1330 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1331 
                   1332   GLOBAL
03D4               1333     BTOH16 procedure
                   1334       entry
03D4 A050          1335 	ldb	rh0, rh5	!HIGH ADRESSE LADEN!
03D6 DFFD          1336 	calr	BTH
03D8 DFFF          1337 	calr	BTOH8
03DA 9E08          1338 	ret
03DC               1339     end BTOH16
                   1340 
                   1341 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1342 PROCEDURE BTOH8
                   1343 Konvertierung Binaer in Hexaziffern (ASCII) und Eintragung in
                   1344 Ausgabepuffer (OUTBFF)
                   1345 Input:	 rl5 - 8-Bit-Wert (--> 2 Hexaziffern)
                   1346 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1347 
                   1348   GLOBAL
03DC               1349     BTOH8 procedure
                   1350       entry
03DC A0D0          1351 	ldb	rh0, rl5	!LOW ADRESSE ODER 8-BIT WERT LADEN!
                   1352 BTH:
03DE BE08          1353 	rldb	rl0, rh0
03E0 DFFD          1354 	calr	BTOH4		!BINAER TO HEX KONVERTIERUNG!
03E2 BE08          1355 	rldb	rl0, rh0
03E4 DFFF          1356 	calr	BTOH4
03E6 9E08          1357 	ret
03E8               1358     end BTOH8
                   1359 
                   1360 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1361 PROCEDURE BTOH4
                   1362 Konvertierung Binaer in Hexaziffer (ASCII) und Eintragung in
                   1363 Ausgabepuffer (OUTBFF)
                   1364 Input:	rl0 (Bit0-3) - 4-Bit-Wert (--> 1 Hexaziffer)
                   1365 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1366 
                   1367   INTERNAL
03E8               1368     BTOH4 procedure
                   1369       entry
03E8 93F1          1370 	push	@r15, r1
03EA 0608  0F0F    1371 	andb	rl0, #%0F
03EE 6009  0000*   1372 	ldb	rl1, KONV
03F2 8089          1373 	addb	rl1, rl0
03F4 6E09  0000*   1374 	ldb	KONV, rl1
03F8 0A08  0A0A    1375 	cpb	rl0, #%0A
03FC E702          1376 	jr	c, BTOH41
03FE 0008  0707    1377 	addb	rl0, #%07
                   1378 BTOH41:
0402 0008  3030    1379 	addb	rl0, #%30
0406 93F6          1380 	push	@r15, r6
0408 6106  0000*   1381 	ld	r6, OUTPTR
040C 6E68  0000*   1382 	ldb	OUTBFF(r6), rl0
0410 6900  0000*   1383 	inc	OUTPTR, #1
0414 97F6          1384 	pop	r6, @r15
0416 97F1          1385 	pop	r1, @r15
0418 9E08          1386 	ret	
041A               1387     end BTOH4
                   1388 
                   1389 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1390 PROCEDURE GET_CHR
                   1391 aus Eingabepuffer INBFF das Zeichen in rl0 bereitstellen, auf das INPTR zeigt
                   1392 Output:	rl0 - Zeichen
                   1393 	INPTR zeigt auf darauffolgendes Zeichen
                   1394 	Z=1 --> Zeichen=CR
                   1395 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1396 
                   1397   GLOBAL
041A               1398     GET_CHR procedure
                   1399       entry
041A 93F2          1400 	push	@r15, r2
041C 6102  0000*   1401 	ld	r2, INPTR
0420 6028  0000*   1402 	ldb	rl0, INBFF(r2)
0424 6900  0000*   1403 	inc	INPTR, #1	!INPTR := INPTR + 1!
0428 0A08  0D0D    1404 	cpb	rl0, #CR
042C 97F2          1405 	pop	r2, @r15
042E 9E08          1406 	ret	
0430               1407     end GET_CHR
                   1408 
                   1409 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1410 PROCEDURE GET_SIGN
                   1411 aus Eingabepuffer INBFF ab Position INPTR (einschl.) Space suchen und naechstes
                   1412 Zeichen ungleich Space in rl0 bereitstellen
                   1413 Output: rl0 - Zeichen
                   1414 	INPTR zeigt auf darauffolgendes Zeichen
                   1415 	Z=1 --> CR gelesen
                   1416 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1417 
                   1418   GLOBAL
0430               1419     GET_SIGN procedure
                   1420       entry
0430 D00C          1421 	calr	GET_CHR
0432 9E06          1422 	ret	z		!RUECKSPRUNG WENN ENDEKENNUNG (CR)!
0434 0A08  2020    1423 	cpb	rl0, #' '
0438 EEFB          1424 	jr	nz, GET_SIGN	!1. SPACE NACH DEM KOMMANDO SUCHEN!
043A DFFF          1425 	calr	GET_SIGNW
043C 9E08          1426 	ret
043E               1427     end GET_SIGN
                   1428 
                   1429 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1430 PROCEDURE GET_SIGNW
                   1431 aus Eingabepuffer INBFF ab Position INPTR (einschl.) erstes Zeichen ungleich
                   1432 Space in rl0 bereitstellen
                   1433 Output: rl0 - Zeichen
                   1434 	INPTR zeigt auf darauffolgendes Zeichen
                   1435 	Z=1 --> CR gelesen
                   1436 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1437 
                   1438   GLOBAL
043E               1439     GET_SIGNW procedure
                   1440       entry
043E D013          1441 	calr	GET_CHR		!1. ZEICHEN DER PARAMETERFOLGE LESEN!
0440 9E06          1442 	ret	z		!Zeichen=CR!
0442 0A08  2020    1443 	cpb	rl0, #' '
0446 E6FB          1444 	jr	z, GET_SIGNW
0448 9E08          1445 	ret			!Z=0!
044A               1446     end GET_SIGNW
                   1447 
                   1448 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1449 PROCEDURE GET_SGNR
                   1450 Einlesen (aus Eingabepuffer INBFF) und Konvertierung der Segmentnummer
                   1451 Input:	rl0 - 1. Zeichen der eingegebenen Adresse
                   1452 	INPTR zeigt auf darauffolgendes Zeichen
                   1453 Output:	r2 - Segmentnummer (Bit0-7=0 / Bit8-14=segnr / Bit15=1)
                   1454 	     (falls kein Segmentnummer angegeben, dann r2=PC_SEG)
                   1455 	rl0 - 1. Zeichen der Offsetadresse
                   1456 	INPTR zeigt auf darauffolgendes Zeichen
                   1457 Fehler, wenn unzulaessige Segmentnummer angegeben
                   1458 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1459 
                   1460   GLOBAL
044A               1461     GET_SGNR procedure
                   1462       entry
044A 6102  0000*   1463 	ld	r2, PC_SEG	!implizite segnr!
044E A52F          1464 	set	r2, #%0F	!Setzen Bit15!
0450 6200  0000*   1465 	resb	FLAG1, #%0	!Flag=0 --> keine Segmentnummer angegeben ???!
0454 0A08  0D0D    1466 	cpb	rl0, #CR
0458 9E06          1467 	ret	z		!Ende der Eingabezeile!
045A 0A08  3C3C    1468 	cpb	rl0, #'<'	!#SEGMENT IDENTIFIER ANF. !
045E 9E0E          1469 	ret	nz		!keine Segmentnummer angegeben!
0460 8D38          1470 	clr	r3
                   1471 EKSN_N:
0462 D025          1472 	calr	GET_CHR		!rl0:=naechstes Zeichen aus INBFF!
0464 5E06  0000*   1473 	jp	z, ERROR	!Zeichen=CR!
0468 D05F          1474 	calr	HTOB		!Konvertierung rl0 hexa (ASCII)-->binaer!
046A E702          1475 	jr	c, EKSN_NHZ	!keine Hexaziffer!
046C BEB8          1476 	rldb	rl0, rl3	!Binaerwert in rl3 schieben!
046E E8F9          1477 	jr	EKSN_N		!naechstes Zeichen!
                   1478 
                   1479 EKSN_NHZ:
0470 0A08  3E3E    1480 	cpb	rl0, #'>'	!#SEGMENT IDENTIFIER ENDE!
0474 5E0E  0000*   1481 	jp	nz, ERROR	!segnr enthaelt unzulaessiges Zeichen!
0478 D01E          1482 	calr	GET_SIGNW	!rl0:=Zeichen nach segnr ungleich Space!
047A A0B2          1483 	ldb	rh2, rl3
047C 8CA8          1484 	clrb	rl2
047E A52F          1485 	set	r2, #%0F	!r2 := segnr!
0480 6400  0000*   1486 	setb	FLAG1, #%0	!Flag=1 --> Segmentnummer angegeben ???!
0484 9E08          1487 	ret	
0486               1488     end GET_SGNR
                   1489 
                   1490 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1491 PROCEDURE GET_HEXZ
                   1492 Einlesen (aus Eingabepuffer INBFF) und Konvertierung einer Hexazahl
                   1493 Input:	rl0 - 1. Ziffer der eingegebenen Hexazahl
                   1494 	INPTR zeigt auf darauffolgendes Zeichen
                   1495 Output:	r3  - Hexazahl (binaer) - wurden mehr als 4 Ziffern angegeben, so
                   1496                                   werden die letzten 4 Ziffern ausgewertet
                   1497 	rl0 - naechstes Zeichen aus Eingabepuffer ungleich Space nach
                   1498               ausgewerteter Hexazahl
                   1499 	INPTR zeigt auf darauffolgendes Zeichen
                   1500 	C=1 --> keine Hexazahl angegeben
                   1501  	Z=1 --> CR gelesen
                   1502 Fehler, wenn unzulaessige Hexazahl angegeben
                   1503 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1504 
                   1505   GLOBAL
0486               1506     GET_HEXZ procedure
                   1507       entry
0486 8D38          1508 	clr	r3
0488 0A08  0D0D    1509 	cpb	rl0, #CR
048C 8D81          1510 	setflg	c
048E 9E06          1511 	ret	z
                   1512 RD_HX:
0490 D073          1513 	calr	HTOB		!Konvertierung rl0 in Binaerwert!
0492 5E07  0000*   1514 	jp	c, ERROR	!unzulaessige Hexaziffer!
0496 BEB8          1515 	rldb	rl0, rl3
0498 BE38          1516 	rldb	rl0, rh3
049A D041          1517 	calr	GET_CHR		!rl0 := naechste Ziffer!
049C 9E06          1518 	ret	z		!CR gelesen (C=0 aus GET_CHR)!
049E 0A08  2020    1519 	cpb	rl0, #' '
04A2 EEF6          1520 	jr	nz, RD_HX	!naechste Ziffer!
                   1521 
04A4 D034          1522 	calr	GET_SIGNW	!rl0:= naechstes Zeichen ungleich Space!
04A6 8D83          1523 	resflg	c
04A8 9E08          1524 	ret			!Z=1, wenn CR gelesen; sonst Z=0 
                   1525 				 (aus GET_SIGNW)!
04AA               1526     end GET_HEXZ
                   1527 
                   1528 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1529 PROCEDURE GET_ADR
                   1530 Einlesen (aus Eingabepuffer INBFF) und Konvertierung einer Adresse
                   1531 (eingegebene Adresse muss folgenden Aufbau haben: '<segnr>offset', wobei
                   1532 die Segmentnummer fehlen kann)
                   1533 Input:	rl0 - 1. Zeichen der Adresse
                   1534 	INPTR zeigt auf darauffolgendes Zeichen
                   1535 Output:	rr2 - Adresse (binaer)
                   1536 	rl0 - naechstes Zeichen ungleich Space aus Eingabepuffer nach
                   1537 	      ausgewerteter Adresse
                   1538 	INPTR zeigt auf darauffolgendes Zeichen
                   1539 	C=1 --> keine Adresse angegeben
                   1540 	Z=1 --> CR gelesen
                   1541 Fehler, wenn ungueltige Hexaziffer angegeben
                   1542 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1543 
                   1544   GLOBAL
04AA               1545     GET_ADR procedure
                   1546       entry
04AA D031          1547 	calr	GET_SGNR	!r2 := Segmentnummer!
04AC D014          1548 	calr	GET_HEXZ	!r3 := Offset!
04AE 9E08          1549 	ret
04B0               1550     end GET_ADR
                   1551 
                   1552 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1553 PROCEDURE GET_PAR
                   1554 Einlesen (aus Eingabepuffer INBFF) und Konvertierung der Parameterfolge:
                   1555 '<segnr1>offset1 <segnr2>offset2 word', wobei <segnr> fehlen kann
                   1556 Output:	c=1 wenn Parameterfolge unvollst. oder fehlerhaft
                   1557 	rr6 - 1. Adresse (binaer)
                   1558 	rr4 - 2. Adresse (binaer)
                   1559 	r3  - word (binaer)
                   1560 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1561 
                   1562   GLOBAL
04B0               1563     GET_PAR procedure
                   1564       entry
04B0 D041          1565 	calr	GET_SIGN	!1. ASCII-ZEICHEN IN RL0!
04B2 D005          1566 	calr	GET_ADR		!rr2 := 1. Adresse!
04B4 E606          1567 	jr	z, RD_P2	!CR wurde gelesen!
04B6 9426          1568 	ldl	rr6, rr2	!rr6 := 1. Adresse!
04B8 D008          1569 	calr	GET_ADR		!rr2 := 2. Adresse!
04BA E603          1570 	jr	z, RD_P2	!CR wurde gelesen!
04BC 9424          1571 	ldl	rr4, rr2	!rr4 := 2. Adresse!
04BE D01D          1572 	calr	GET_HEXZ		!r3 := word!
04C0 9E0F          1573 	ret	nc		!kein Fehler!
                   1574 
                   1575 RD_P2:
04C2 8D81          1576 	setflg	c		!C=1, d.h. Fehler!
04C4 9E08          1577 	ret	
04C6               1578     end GET_PAR
                   1579 
                   1580 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1581 PROCEDURE RD_DATA
                   1582 Dateneingabe (PROMT-Zeichen (':') ausgeben, eingegebene Zeile aus PTYBFF 
                   1583              in INBFF speichern, auf Terminal ausgeben und 1. Datenwert der 
                   1584              Zeile auswerten)
                   1585 Output:	rr2  enthaelt Datenwert
                   1586 	Z=1, wenn keine Dateneingabe erfolgte bzw. 'Q' oder '-' eingegeben
                   1587 	C=1, wenn 'Q' oder '-' eingegeben (rl0 enthaelt dann 'Q' oder '-')
                   1588 	Z=0, wenn Dateneingabe erfolgte (rr2 enthaelt dann Datenwert) mit:
                   1589 	     P/V=1, wenn CR nach Datenwert,
                   1590 	     C=0,   wenn Space nach Datenwert
                   1591 	INPTR zeigt auf 2 Zeichen nach der letzten Ziffer des Datenwertes
                   1592 Fehler, wenn ungueltige Hexazahl eingegeben wurde
                   1593 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1594 
                   1595   GLOBAL
04C6               1596     RD_DATA procedure
                   1597       entry
04C6 C83A          1598 	ldb	rl0, #':'
04C8 D1A1          1599 	calr	TYWR		!Ausgabe ':' auf Terminal!
04CA D0EB          1600 	calr	RD_LINE_INBFF	!Zeile aus PTYBFF in INBFF speichern und
                   1601 				 auf Terminal ausgeben!
04CC DFFF          1602 	calr	GET_DATA
04CE 9E08          1603 	ret
04D0               1604     end RD_DATA
                   1605 
                   1606 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1607 PROCEDURE GET_DATA
                   1608 Dateneingabe (Einlesen des naechsten Datenwertes aus Eingabepuffer INBFF)
                   1609 Input:	INPTR zeigt auf das erste auszuwertende Zeichen des Datenwertes
                   1610 	bzw. auf Space davor
                   1611 Output:	rr2  enthaelt Datenwert
                   1612 	Z=1, wenn keine Dateneingabe erfolgte bzw. 'Q' oder '-' eingegeben
                   1613 	C=1, wenn 'Q' oder '-' eingegeben (rl0 enthaelt dann 'Q' oder '-')
                   1614 	Z=0, wenn Dateneingabe erfolgte (rr2 enthaelt dann Datenwert) mit:
                   1615 	     P/V=1, wenn CR nach Datenwert,
                   1616 	     C=0,   wenn Space nach Datenwert
                   1617 	INPTR zeigt auf 2 Zeichen nach der letzten Ziffer des Datenwertes
                   1618 Fehler, wenn ungueltige Hexazahl eingegeben wurde
                   1619 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1620 
                   1621   GLOBAL
04D0               1622     GET_DATA procedure
                   1623       entry
04D0 8D28          1624 	clr	r2
04D2 8D38          1625 	clr	r3
04D4 D04C          1626 	calr	GET_SIGNW	!rl0:=1. Zeichen des Datenwertes!
04D6 9E06          1627 	ret	z		!Z=1, kein Datenwert (CR)!
                   1628 
04D8 0A08  5151    1629 	cpb	rl0, #'Q'	!QUIT ? !
04DC E603          1630 	jr	z, K_Q
04DE 0A08  2D2D    1631 	cpb	rl0, #'-'
04E2 EE02          1632 	jr	nz, K_LOOP
                   1633 K_Q:
04E4 8D81          1634 	setflg	c
04E6 9E08          1635 	ret			!Z=1, C=1: 'Q' oder '-' eingegeben!
                   1636 
                   1637 K_LOOP:
04E8 D09F          1638 	calr	HTOB		!Konv. rl0 (Hexa-ASCII) --> rl0 (binaer)!
04EA 5E07  0000*   1639 	jp	c, ERROR	!keine Hexaziffer!
                   1640 
04EE BEB8          1641 	rldb	rl0, rl3
04F0 BE38          1642 	rldb	rl0, rh3
04F2 BEA8          1643 	rldb	rl0, rl2
04F4 BE28          1644 	rldb	rl0, rh2	!Hexaziffer (binaer) in rr2 schieben!
04F6 D06F          1645 	calr	GET_CHR		!rl0:=naechstes Zeichen aus INBFF!
04F8 EE02          1646 	jr	nz, K_1		!kein CR!
                   1647 
04FA 8D11          1648 	setflg	p, v
04FC E804          1649 	jr	K_END		!Z=0, P/V=1, wenn CR nach Datenwert!
                   1650 K_1:
04FE 0A08  2020    1651 	cpb	rl0, #' '
0502 EEF2          1652 	jr	nz, K_LOOP	!naechste Ziffer des Datenwertes!
                   1653 
0504 8D83          1654 	resflg	c		!Z=0, C=1, wenn Space nach Datenwert!
                   1655 K_END:
0506 8D43          1656 	resflg	z
0508 9E08          1657 	ret	
050A               1658     end GET_DATA
                   1659 
                   1660 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1661 PROCEDURE WR_R5_RDDATA
                   1662 Eintragung des ASCII-konvertierten Inhaltes von r5 in Ausgabepuffer (OUTBFF);
                   1663 Ausgabe des Ausgabepuffers auf Terminal; Ausgabe ':'; Eingabe des Datenwertes
                   1664 Input:	r5 - Adresse
                   1665 Output:	siehe Prozedur RD_DATA
                   1666 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1667 
                   1668   GLOBAL
050A               1669     WR_R5_RDDATA procedure
                   1670       entry
050A D09C          1671 	calr	BTOH16		!Eintragung r5 (ASCII) in OUTBFF!
050C 6900  0000*   1672 	inc	OUTPTR, #1	!1 Leerzeichen!
0510 DFFF          1673 	calr	WR_OBF_RDDATA
0512 9E08          1674 	ret
0514               1675     end WR_R5_RDDATA
                   1676 
                   1677 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1678 PROCEDURE WR_OBF_RDDATA
                   1679 Ausgabe des Ausgabepuffers auf Terminal; Ausgabe ':'; Eingabe des Datenwertes
                   1680 Output:	siehe Prozedur RD_DATA
                   1681 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1682 
                   1683   GLOBAL
0514               1684     WR_OBF_RDDATA procedure
                   1685       entry
0514 D0D4          1686 	calr	WR_OUTBFF	!Ausgabe Inhalt OUTBFF!
0516 D029          1687 	calr	RD_DATA		!AUSGABE ':' + EINGABE NEUER INHALT!
0518 9E08          1688 	ret
051A               1689     end WR_OBF_RDDATA
                   1690 
                   1691 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1692 PROCEDURE PUT_CHR
                   1693 Eintragung eines Zeichens in Ausgabepuffer (OUTBFF)
                   1694 Input: rl1 - einzutragendes Zeichen
                   1695 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1696 
                   1697   GLOBAL
051A               1698     PUT_CHR procedure
                   1699       entry
051A 6102  0000*   1700 	ld	r2, OUTPTR
051E 6E29  0000*   1701 	ldb	OUTBFF(r2), rl1
0522 6900  0000*   1702 	inc	OUTPTR, #1
0526 9E08          1703 	ret	
0528               1704     end PUT_CHR
                   1705 
                   1706 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1707 PROCEDURE PUT_3C
                   1708 Eintragung des Zeichens '<' in Ausgabepuffer (OUTBFF)
                   1709 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1710 
                   1711   GLOBAL
0528               1712     PUT_3C procedure
                   1713       entry
0528 2101  3C20    1714 	ld	r1, #'< '
052C DFFF          1715 	calr	PUT_1CHR
052E 9E08          1716 	ret
0530               1717     end PUT_3C
                   1718 
                   1719 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1720 PROCEDURE PUT_1CHR
                   1721 Eintragung eines Zeichens in Ausgabepuffer (OUTBFF)
                   1722 Input: r1 - Zeichenkette aus 'Zeichen, Space'
                   1723 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1724 
                   1725   INTERNAL
0530               1726     PUT_1CHR procedure
                   1727       entry
0530 DFFD          1728 	calr	PUT_2CHR	!2 ZEICHEN IN DEN OUTPUT_PUFFER LADEN!
0532 6B00  0000*   1729 	dec	OUTPTR, #1	!PUFFERLAENGE DEKREMENTIEREN!
0536 9E08          1730 	ret	
0538               1731     end PUT_1CHR
                   1732 
                   1733 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1734 PROCEDURE PUT_2CHR
                   1735 2 Zeichen in Ausgabepuffer (OUTBFF) eintragen
                   1736 Input:	rh1 - 1. Zeichen
                   1737 	rl1 - 2. Zeichen
                   1738 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1739 
                   1740   GLOBAL
0538               1741     PUT_2CHR procedure
                   1742       entry
0538 93F4          1743 	push	@r15, r4
053A 6104  0000*   1744 	ld	r4, OUTPTR
053E 6E41  0000*   1745 	ldb	OUTBFF(r4), rh1
0542 A940          1746 	inc	r4, #1
0544 6E49  0000*   1747 	ldb	OUTBFF(r4), rl1
0548 6901  0000*   1748 	inc	OUTPTR, #%02
054C 97F4          1749 	pop	r4, @r15
054E 9E08          1750 	ret	
0550               1751     end PUT_2CHR
                   1752 
                   1753 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1754 PROCEDURE PUT_SEGNR
                   1755 Konvertierung der Segmentnummer in HEXA-ASCII-Zahl (xx);
                   1756 Eintragung von '<xx>' in Ausgabepuffer OUTBFF
                   1757 Input: rl5 - Segmentnummer (binaer)
                   1758 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1759 
                   1760   GLOBAL
0550               1761     PUT_SEGNR PROCEDURE
                   1762       ENTRY
0550 D015          1763 	calr	PUT_3C		!Zeichen '<' in OUTBFF eintragen!
0552 DFFF          1764 	calr	PUT_SGNR
0554 9E08          1765 	ret
0556               1766     end PUT_SEGNR		!Weiterlauf bei PUT_SGNR!
                   1767 
                   1768 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1769 PROCEDURE PUT_SGNR
                   1770 Konvertierung der Segmentnummer in HEXA-ASCII-Zahl (xx);
                   1771 Eintragung von 'xx>' in Ausgabepuffer OUTBFF
                   1772 Input: rl5 - Segmentnummer (binaer)
                   1773 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1774 
                   1775   GLOBAL
0556               1776     PUT_SGNR PROCEDURE
                   1777       ENTRY
0556 A2D7          1778 	resb	rl5, #%07
0558 D0BF          1779 	calr	BTOH8		!Segmentnummer in OUTBFF eintragen!
055A 2101  3E20    1780 	ld	r1, #'> '
055E D018          1781 	calr	PUT_1CHR	!Zeichen '>' in OUTBFF eintragen!
0560 9E08          1782 	ret
0562               1783     end PUT_SGNR
                   1784 
                   1785 end p_term
                   1786 

   0 errors
Assembly complete
