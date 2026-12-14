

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
                     90 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     91 externe Prozeduren und Marken
                     92 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     93 
                     94   EXTERNAL
                     95 !INIT_CTC0_0		procedure		 Modul p_init!
                     96 INIT_CTC0_1		procedure		!Modul p_init!
                     97 !INIT_SIO0_A		procedure		 Modul p_init!
                     98 INIT_SIO0_B		procedure		!Modul p_init!
                     99 CMDLOP			procedure		!Modul p_init!
                    100 ERROR			procedure		!Modul p_init!
                    101 NMI_INT			procedure		!Modul p_init!
                    102 
                    103 PTY_INT			procedure		!Modul p_term!
                    104 PTY_ERR			procedure		!Modul p_term!
                    105 KOPPEL_INT		procedure		!Modul p_term!
                    106 INCPTR			procedure		!Modul p_term!
                    107 TYRD			procedure		!Modul p_term!
                    108 TYWR			procedure		!Modul p_term!
                    109 TYRD_UDOS_INT		procedure		!Modul p_term!
                    110 TYRD_UDOS_POL		procedure		!Modul p_term!
                    111 TYWR_UDOS_INT		procedure		!Modul p_term!
                    112 TYWR_UDOS_POL		procedure		!Modul p_term!
                    113 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                    114 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                    115 KP_OUTB			procedure		!Modul p_term!
                    116 KP_INB			procedure		!Modul p_term!
                    117 RD_LINE_BFF		procedure		!Modul p_term!
                    118 RD_LINE_INBFF		procedure		!Modul p_term!
                    119 WR_CRLF			procedure		!Modul p_term!
                    120 WR_MSG			procedure		!Modul p_term!
                    121 WR_OUTBFF_CR		procedure		!Modul p_term!
                    122 WR_OUTBFF		procedure		!Modul p_term!
                    123 HTOB			procedure		!Modul p_term!
                    124 BTOH16			procedure		!Modul p_term!
                    125 BTOH8			procedure		!Modul p_term!
                    126 GET_CHR			procedure		!Modul p_term!
                    127 GET_SIGN		procedure		!Modul p_term!
                    128 GET_SIGNW		procedure		!Modul p_term!
                    129 GET_SGNR		procedure		!Modul p_term!
                    130 GET_HEXZ		procedure		!Modul p_term!
                    131 GET_ADR			procedure		!Modul p_term!
                    132 GET_PAR			procedure		!Modul p_term!
                    133 RD_DATA			procedure		!Modul p_term!
                    134 GET_DATA		procedure		!Modul p_term!
                    135 WR_R5_RDDATA		procedure		!Modul p_term!
                    136 WR_OBF_RDDATA		procedure		!Modul p_term!
                    137 PUT_CHR			procedure		!Modul p_term!
                    138 PUT_3C			procedure		!Modul p_term!
                    139 PUT_2CHR		procedure		!Modul p_term!
                    140 PUT_SEGNR		procedure		!Modul p_term!
                    141 PUT_SGNR		procedure		!Modul p_term!
                    142 
                    143 DISPLAY			procedure		!Modul p_comm!
                    144 COMPARE			procedure		!Modul p_comm!
                    145 FILL			procedure		!Modul p_comm!
                    146 MOVE			procedure		!Modul p_comm!
                    147 PORT_READ		procedure		!Modul p_comm!
                    148 PORT_WRITE		procedure		!Modul p_comm!
                    149 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    150 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    151 HARD_DISK_READ		procedure		!Modul p_comm!
                    152 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    153 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    154 FLOPPY_READ		procedure		!Modul p_comm!
                    155 FLOPPY_WRITE		procedure		!Modul p_comm!
                    156 
                    157 REGISTER		procedure		!Modul p_brk!
                    158 SAVREG			procedure		!Modul p_brk!
                    159 BREAK			procedure		!Modul p_brk!
                    160 GO			procedure		!Modul p_brk!
                    161 GO_NXT			procedure		!Modul p_brk!
                    162 NEXT			procedure		!Modul p_brk!
                    163 RETI_CTC0_3		procedure		!Modul p_brk!
                    164 
                    165 TEST_			procedure		!Modul p_test!
                    166 
                    167 GET			procedure		!Modul p_gesa!
                    168 SAVE			procedure		!Modul p_gesa!
                    169 QUIT8			procedure		!Modul p_gesa!
                    170 QUIT8_RESET		procedure		!Modul p_gesa!
                    171 FLOPPY			procedure		!Modul p.gesa!
                    172 RM_GET			procedure		!Modul p_gesa!
                    173 RM_SAVE			procedure		!Modul p_gesa!
                    174 RM_QUIT			procedure		!Modul p_gesa!
                    175 
                    176 OS_BOOT			procedure		!Modul p_boot!
                    177 AUTOBOOT		procedure		!Modul p_boot!
                    178 
                    179 DISK			procedure		!Modul p_disk!
                    180 
                    181 !
                    182 QUIT			procedure		Modul p_ldsd
                    183 LOAD			procedure		Modul p_ldsd
                    184 MCZ_INT			procedure		Modul p_ldsd
                    185 MCZ_ERR			procedure		Modul p_ldsd
                    186 TYWR_MCZ		procedure		Modul p_ldsd
                    187 WOCF_MCZ		procedure		Modul p_ldsd
                    188 SEND			procedure		Modul p_ldsd
                    189 !
                    190 
                    191 MON16_1H		word			!Modul p.crc!
                    192 N_MON16_1H		word			!Modul p.crc!
                    193 MON16_1L		word			!Modul p.crc!
                    194 N_MON16_1L		word			!Modul p.crc!
                    195 MON16_2H		word			!Modul p.crc!
                    196 N_MON16_2H		word			!Modul p.crc!
                    197 MON16_2L		word			!Modul p.crc!
                    198 N_MON16_2L		word			!Modul p.crc!
                    199 
                    200 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    201 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    202 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    203 
                    204   EXTERNAL
                    205 RAM_ANF		ARRAY [%10 WORD]
                    206 NSP_OFF		WORD
                    207 		ARRAY [%3F WORD]	!Stackbereich!
                    208 STACK		WORD
                    209 		ARRAY [4 WORD]
                    210 _numterm	WORD 			!Anzahl der Terminals!
                    211 PTYPORT		BYTE			!Terminalkanal:
                    212 					 00 - SIO0_B (16-Bit-Teil)
                    213 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    214 					      Koppelschnittstelle!
                    215 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    216 					 betrieb ueber Koppelschnittstelle:
                    217 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    218 									leer
                    219 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    220 								  nicht leer!
                    221 		BYTE
                    222 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    223 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    224 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    225 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    226 					 gesteuerte Eingabe vom Terminal-
                    227 					 kanal!
                    228 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
                    229 MAXLEN		WORD			!maximale Zeilenlaenge!
                    230 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    231 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    232 		                         (Pufferlaenge)!
                    233 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    234 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    235 					 (naechster freier Platz)!
                    236 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    237 					 (naechstes auszulesende Zeichen)!
                    238 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    239 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    240 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    241 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    242 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    243 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    244 W23B4		WORD
                    245 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    246 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    247 					 schreibenden PORT-Datenwert!	
                    248 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    249 		WORD			!unbenutzt!
                    250 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    251 SVSTK		LONG
                    252 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    253 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    254 FCW_		WORD			!FCW im Registerrettungsbereich!
                    255 RF_CTR		WORD			!Merker: Refresh Control Register!
                    256 N4_		WORD			!Normalstack R14!
                    257 N5_		WORD			!Normalstack R15!
                    258 PS_		WORD			!Program-Status-Area Segment!
                    259 PO_	 	WORD			!Program-Status-Area Offset!
                    260 		WORD			!unbenutzt!
                    261 !Flags!
                    262 FLAG0	BYTE
                    263 FLAG1	BYTE
                    264 !Variablen (initialisiert bei Systemstart)!
                    265 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    266 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    267 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    268 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    269 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    270 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    271 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    272 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    273 PROMT	WORD		!Promt-Zeichen (%2000)!
                    274 !---------------------------------------------------!
                    275 !Program Status Area (initialisiert bei Systemstart)!
                    276 PSAREA
                    277 !		                    ID    FCW   PCSEG PCOFF!
                    278 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    279 		               RESERVED!
                    280 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    281 		               UNIMLEMENTED INSTRUCTIONS!
                    282 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    283 		               PRIVILEGED INSTRUCTIONS!
                    284 PSA_SC		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    285 		               SYSTEM_CALL INSTRUCTIONS!
                    286 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    287 		               SEGMENT TRAP!
                    288 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    289 		               NONMASKABLE INTERRUPT
                    290 		               (AUTOBOOT vor erster Terminaleingabe;
                    291 		                NMI_INT nach erster Terminaleingabe)!
                    292 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    293 		               NONVECTORED INTERRUPT!
                    294 ! VECTORED INTERRUPT!
                    295 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    296 		               VECTORED INTERRUPT (ID, FCW)!
                    297 ! VI - Sprung-Tabelle (128 Eintraege) !
                    298 !		                    SEG   OFFSET!
                    299 !CTC0!
                    300 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    301 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    302 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    303 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    304 		               fuer GO bzw. NEXT!
                    305 !PIO1!
                    306 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    307 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    308 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    309 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    310 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    311 !SIO0!
                    312 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    313 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    314 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    315 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    316 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    317 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    318 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    319 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    320 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_INT)
                    321 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    322 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_ERR)
                    323 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    324 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    325 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    326 !---------------------------------------------------!
                    327  
                    328 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    329 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    330 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    331 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    332 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    333 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    334 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    335 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    336 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    337 ERR_CNT		WORD	!Fehlerzaehler!
                    338 ERR_WDC		WORD	!Fehlerzaehler fuer WDC-Test!
                    339 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    340 REM_PARNMI	WORD	!Merker: Paritaets-NMI aufgetreten
                    341 		                 (%0000-->nein / %FFFF-->ja)!
                    342 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    343 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    344 REM_MMU1	WORD
                    345 REM_MMU2	WORD
                    346 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    347 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    348 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    349 
                    350 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    351 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    352 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    353 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    354 					 (naechster freier Platz)!
                    355 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    356 			 		 naechstes auszulesende Zeichen)!
                    357 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    358 					 gesteuerte Eingabe bei Dateitransfer
                    359 					 von/zu UDOS bzw. Blocktransfer!
                    360 
                    361 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    362 System Calls
                    363 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    364 
                    365   CONSTANT
                    366 SC_SEGV			:= %01		!Modul p.term!
                    367 SC_NSEGV		:= %02		!Modul p.term!
                    368 SC_TYRD			:= %04		!Modul p.term!
                    369 SC_TYWR			:= %06		!Modul p.term!
                    370 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    371 SC_WR_CRLF		:= %0A		!Modul p.term!
                    372 SC_WR_MSG		:= %0C		!Modul p.term!
                    373 SC_BTOH16		:= %0E		!Modul p.term!
                    374 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    375 SC_BTOH8		:= %12		!Modul p.term!
                    376 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    377 SC_PUT_CHR		:= %16		!Modul p.term!
                    378 !
                    379 SC_WOCF_MCZ		:= %18		Modul p.ldsd
                    380 SC_TYWR_MCZ		:= %1A		Modul p.ldsd
                    381 !
                    382 SC_CMDLOP		:= %1C		!Modul p.init!
                    383 SC_DISK			:= %1E		!Modul p.disk!
                    384 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    385 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    386 SC_FLOPPY		:= %24		!Modul p.gesa!
                    387 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    388 
                    389 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    390 spezielle ASCII-Zeichen
                    391 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    392 
                    393   CONSTANT
                    394 SOH	:= %01
                    395 STX	:= %02
                    396 ETX	:= %03
                    397 EOT	:= %04
                    398 ACK	:= %06
                    399 BEL	:= %07
                    400 BS	:= %08
                    401 LF	:= %0A
                    402 CR	:= %0D
                    403 NAK	:= %15
                    404 CAN	:= %18
                    405 ESC	:= %1B
                    406 
                    407 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    408 Hardwareadressen
                    409 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    410 
                    411   CONSTANT
                    412 
                    413 !8-Bit-Teil!
                    414 
                    415 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    416 SIO0C_B_8	:= %27
                    417 
                    418 !16-Bit-Teil!
                    419 
                    420 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    421 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    422 SIO0D_A	:= SIO0 + 0
                    423 SIO0D_B	:= SIO0 + 2
                    424 SIO0C_A	:= SIO0 + 4
                    425 SIO0C_B	:= SIO0 + 6
                    426 
                    427 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    428 			 Kanal B (XB4/TTY7): unbenutzt!
                    429 SIO1D_A	:= SIO1 + 0
                    430 SIO1D_B	:= SIO1 + 2
                    431 SIO1C_A	:= SIO1 + 4
                    432 SIO1C_B	:= SIO1 + 6
                    433 
                    434 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    435 			 fuer Terminal und Kommandos "GE", "S", 
                    436 			 "Q", "QRES", "O U" und Floppytreiber
                    437 			 Kanal A: Datenausgabe
                    438 			 Kanal B: Statusausgabe/Steuerport!
                    439 PIO0D_A	:= PIO0 + 0
                    440 PIO0D_B	:= PIO0 + 2
                    441 PIO0C_A	:= PIO0 + 4
                    442 PIO0C_B	:= PIO0 + 6
                    443 
                    444 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    445 			 fuer Terminal und Kommandos "GE", "S",
                    446 			 "Q", "QRES", "O U" und Floppytreiber
                    447                          Kanal A: Dateneingabe
                    448 			 Kanal B: Statuseingabe/Steuerport!
                    449 PIO1D_A	:= PIO1 + 0
                    450 PIO1D_B	:= PIO1 + 2
                    451 PIO1C_A	:= PIO1 + 4
                    452 PIO1C_B	:= PIO1 + 6
                    453 
                    454 PIO2	:= %FFA1	!(XB5): Winchester
                    455                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    456 PIO2D_A	:= PIO2 + 0
                    457 PIO2D_B	:= PIO2 + 2
                    458 PIO2C_A	:= PIO2 + 4
                    459 PIO2C_B	:= PIO2 + 6
                    460 
                    461 CTC0	:= %FFA9
                    462 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    463 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    464 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    465 CTC0_3	:= CTC0 + 6	! Next !
                    466 
                    467 CTC1	:= %FFB1
                    468 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    469 CTC1_1	:= CTC1 + 2
                    470 CTC1_2	:= CTC1 + 4
                    471 CTC1_3	:= CTC1 + 6
                    472 
                    473 LON	:= %FFD9	!RUN16-Lampe ein!
                    474 LOFF	:= %FFB9	!RUN16-Lampe aus!
                    475   
                    476 S_BNK	:= %FFC1	!SWITCH-BANK:
                    477 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    478 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    479 				=1 - Monitor PROM+RAM ausschalten
                    480 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    481 			 Bit 2: Seg. Usr.
                    482 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    483                                      Paritaetsfehler loeschen
                    484                                 =1 - Paritaetspruefung eingeschaltet
                    485 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    486 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    487 
                    488 SBREAK	:= %FFC9	!System Break Register!
                    489 NBREAK	:= %FFD1	!Normal Break Register!
                    490 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
                    491 
                    492 ALL_MMU	  := %F0
                    493 STACK_MMU := %F6
                    494 DATA_MMU  := %FA
                    495 CODE_MMU  := %FC
                    496 
                    497 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    498 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    499 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    500 (INT8-Bit jeweils = 0)
                    501 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    502 
                    503   CONSTANT
                    504 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    505 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    506 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    507 
                    508 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    509 			 bzw. eines Blocktransfers von/zu UDOS!
                    510 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    511 
                    512 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    513 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    514 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    515 (INT16-Bit jeweils = 0)
                    516 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    517 
                    518   CONSTANT
                    519 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    520 
                    521 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    522 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    523 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    524 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    525 
                    526 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    527 			 bzw. eines Blocktransfers von/zu UDOS!
                    528 !ende mon16.include!
                    529 
                    530 
                    531 !******************************************************************************
                    532 Prozeduren
                    533 ******************************************************************************!
                    534 
                    535 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    536 PROCEDURE PTY_INT
                    537 VI-Routine fuer Dateneingabe vom Terminalkanal SIO0_B des 16-Bit-Teils;
                    538 Abspeicherung des Zeichens im Interrupt-Eingabepuffer PTYBFF;
                    539 Aktualisierung von INPTR_PTY und COUNT_PTY;
                    540 Test auf Sonderzeichen (^S, ^Q, ESC) bei Terminaleingaben
                    541 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    542 
                    543   GLOBAL
0000                544     PTY_INT procedure
                    545       entry
0000 93F0           546 	push	@r15, r0
0002 93F1           547 	push	@r15, r1
0004 93F2           548 	push	@r15, r2
                    549 !bei erster TerminaleingabeNMI-Entry in PSAREA aendern und PROMT setzen!
0006 4D01  0006*    550 	cp	PSA_NMI+6, #AUTOBOOT	!NMI_ENTRY in PSAREA:
000A 0000* 
                    551 					- nach RESET steht dort #AUTOBOOT, d.h.
                    552 					  bei NMI erfolgt Abarbeitung von
                    553 					  #AUTOBOOT
                    554 					- nach Eingabe des ersten Zeichens vom
                    555 					  Terminal (Abarbeitung von PTY_INT oder
                    556 					  KOPPEL_INT) bzw. nach Abarbeitung
                    557 					  von #AUTOBOOT wird #AUTOBOOT durch
                    558 					  #NMI_INT ersetzt, d.h. bei NMI erfolgt
                    559 					  jetzt Abarbeitung von #NMI_INT !
000C EE06           560 	jr	nz, PTY_RD
000E 4D05  0000*    561 	ld	PROMT, #'* '	!Promt-Zeichen eintragen (d.h. die Zelle PROMT
0012 2A20  
                    562 				 wird erst nach der 1. Zeicheneingabe geladen)!
0014 4D05  0006*    563 	ld	PSA_NMI+6, #NMI_INT	!#AUTOBOOT durch #NMI_INT ersetzen in
0018 0000* 
                    564 					 PSAREA!
                    565 !Zeichen vom SIO einlesen!
                    566 PTY_RD:
001A 3A94  FF83     567 	inb	rl1, SIO0D_B	!Zeichen vom SIO einlesen!
                    568 !Test, ob eingelesenes Zeichen vom Terminalkanal als ASCII-Zeichen oder
                    569  als beliebiges Datenbyte zu interpretieren ist!	
001E 6600  0000*    570 	bitb	FLAG0, #%00
0022 EE19           571 	jr	nz, PTY_WR	!keine ASCII-Zeichen einzulesen
                    572 				--> Zeichen in PTYBFF abspeichern!
0024 A297           573 	resb	rl1, #%07	!RES BIT7 DES ASCII-ZEICHENS!
                    574 !Test auf ^Q!
0026 4A09  0000*    575 	cpb	rl1, XONCHR	!Test auf ^Q (Terminalausgabe nicht gesperrt)!
002A EE03           576 	jr	nz, PTY1	!Zeichen nicht ^Q!
002C 6202  0000*    577 	resb	FLAG0, #%02	!Bit2/FLAG0=0: Terminalausgabe nicht gesperrt!
0030 E81B           578 	jr	PTYEND
                    579 !Test auf ^S!
                    580 PTY1:
0032 4A09  0000*    581 	cpb	rl1, XOFCHR	!Test auf ^S (Terminalausgabe gesperrt)!
0036 EE03           582 	jr	nz, PTY2	!Zeichen nicht ^S!
0038 6402  0000*    583 	setb	FLAG0, #%02	!Bit2/FLAG0=1: Terminalausgabe nicht gesperrt!
003C E815           584 	jr	PTYEND
                    585 !Test auf ESC!
                    586 PTY2:
003E 0A09  1B1B     587 	cpb	rl1, #ESC	!Test auf ESC (Abbruchtaste)!
0042 EE09           588 	jr	nz, PTY_WR	!Zeichen nicht ESC!
0044 6603  0000*    589 	bitb	FLAG0, #%03	!wenn Bit3/FLAG0 und Bit4/FLAG0 = 0, dann
                    590 				 wird ESC als normales ASCII-Zeichen in PTYBFF
                    591 				 abgespeichert und nicht als Abbruchtaste
                    592 				 behandelt!
0048 EE03           593 	jr	nz, PTY3
004A 6604  0000*    594 	bitb	FLAG0, #%04
004E E603           595 	jr	z, PTY_WR	!ESC in PTYBFF eintragen!
                    596 !ESC als Abbruchtaste behandeln!
0050 6405  0000*    597 PTY3:	setb	FLAG0, #%05	!Bit5/FLAG0=1: Abbruchtaste gedrueckt!
0054 E809           598 	jr	PTYEND
                    599 !Zeichen in PTYBFF abspeichern!
                    600 PTY_WR:
0056 6100  0000*    601 	ld	r0, INPTR_PTY
005A DF80           602 	calr	INCPTR		!r2:=r0; r0:=ro+1!
005C 6F00  0000*    603 	ld	INPTR_PTY, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    604 				 freien Platz in PTYBFF)!
0060 6E29  0000*    605 	ldb	PTYBFF(r2), rl1	!Zeichen in PTYBFF abspeichern!
0064 6800  0000*    606 	incb	COUNT_PTY, #%01	!Zeichenzaehler incr.!
                    607 !SIO ruecksetzen!
                    608 PTYEND:
0068 C938           609 	ldb	rl1, #%38	!RETI an SIO ausgeben!
006A 3A96  FF85     610 	outb	SIO0C_A, rl1
                    611 	
006E 97F2           612 	pop	r2, @r15
0070 97F1           613 	pop	r1, @r15
0072 97F0           614 	pop	r0, @r15
0074 7F01           615 	sc	#SC_SEGV
0076 8D07           616 	nop	
0078 7B00           617 	iret	
007A                618     end PTY_INT
                    619 
                    620 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    621 PROCEDURE PTY_ERR
                    622 VI-Routine fuer Empfangsfehler von Terminalkanal SIO0_B des 16-Bit-Teils
                    623 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    624 
                    625   GLOBAL
007A                626     PTY_ERR procedure
                    627       entry
007A 93F1           628 	push	@r15, r1
007C C930           629 	ldb	rl1, #%30
007E 3A96  FF87     630 	outb	SIO0C_B, rl1	!SIO-Error-Reset!
0082 C938           631 	ldb	rl1, #%38
0084 3A96  FF85     632 	outb	SIO0C_A, rl1	!RETI an SIO senden!
0088 97F1           633 	pop	r1, @r15
008A 7F01           634 	sc	#SC_SEGV
008C 7B00           635 	iret	
008E                636     end PTY_ERR
                    637 
                    638 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    639 PROCEDURE KOPPEL_INT
                    640 VI-Routine fuer Dateneingabe von Koppelschnittstelle PIO1 von Terminalkanal
                    641 SIO0_B des 8-Bit Teils bzw. bei Datei-/Blocktransfer von/zu UDOS;
                    642 Abspeicherung des Zeichens im Interrupt-Eingabepuffer PTYBFF bzw. UDOSBFF;
                    643 Aktualisierung von INPTR_PTY/COUNT_PTY bzw. INPTR_UDOS/COUNT_UDOS;
                    644 Test auf Sonderzeichen (^S, ^Q, ESC) bei Terminaleingaben
                    645 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    646 
                    647   GLOBAL
008E                648     KOPPEL_INT procedure
                    649       entry
008E 93F0           650 	push	@r15, r0
0090 93F1           651 	push	@r15, r1
0092 93F2           652 	push	@r15, r2
                    653 
                    654 !Warten, bis Datenbyte anliegt!
                    655 KP_0:
0094 3A94  FF93     656 	inb	rl1, PIO0D_B
0098 A695           657 	bitb	rl1, #5		!DATEN DA?!
009A EEFC           658 	jr	nz, KP_0	!nein!
                    659 !Status/Datenbyte von Koppelschnittstelle einlesen!
009C 3A14  FF9B     660 	inb	rh1, PIO1D_B	!Statuseingabe!
00A0 0601  7E7E     661 	andb	rh1, #%7E	!Statusbits sind Bit1-6!
00A4 3A94  FF99     662 	inb	rl1, PIO1D_A	!Dateneingabe!
                    663 !Statusauswertung!
00A8 0A01  0404     664 	cpb	rh1, #STAT16_SIO0_B_R	!REC INT!
                    665 					!(SIO0_B_8 Empfaengerinterrupt)!
00AC E611           666 	jr	z, KOPPEL_PTY		!Datenbyte fuer PTY_BFF!
                    667 
00AE 0A01  2424     668 	cpb	rh1, #STAT16_SIO0_B_X	!TRANS INT!
00B2 EE04           669 	jr	nz, KP_1		!(SIO0_B_8 Interrupt Sendepuffer leer)!
00B4 4C05  0000*    670 	ldb	XEMPTY, #0		!Kennzeichnung: Sendepuffer leer!
00B8 0000  
00BA E844           671 	jr	KOPPEL_END
                    672 
                    673 KP_1:
00BC 0A01  4444     674 	cpb	rh1, #STAT16_SIO0_B_E	!EXT STAT INT!
00C0 E641           675 	jr	z, KOPPEL_END		!(SIO0_B_8 externer Status-Interrupt)!
                    676 
00C2 0A01  6464     677 	cpb	rh1, #STAT16_SIO0_B_S	!SPEC REC COND INT!
00C6 E63E           678 	jr	z, KOPPEL_END		!(SIO0_B_8 Int. Empfangssonderfall)!
                    679 
00C8 0A01  1010     680 	cpb	rh1, #STAT16_UDOS	!Dateitransfer bzw. Blocktransfer!
00CC E631           681 	jr	z, KOPPEL_UDOS		!Datenbyte fuer UDOS_BFF!
                    682 
00CE E83A           683 	jr	KOPPEL_END	!falscher Status --> Zeichen wird uebergangen!
                    684 
                    685 !*** Datenbyte kam vom Terminal und ist in PTY_BFF abzuspeichern ***!
                    686 KOPPEL_PTY:
                    687 !bei erster Terminaleingabe NMI-Entry in PSAREA aendern und PROMT setzen!
00D0 4D01  0006*    688 	cp	PSA_NMI+6, #AUTOBOOT	!NMI_ENTRY in PSAREA:
00D4 0000* 
                    689 					- nach RESET steht dort #AUTOBOOT, d.h.
                    690 					  bei NMI erfolgt Abarbeitung von
                    691 					  #AUTOBOOT
                    692 					- nach Eingabe des ersten Zeichens vom
                    693 					  Terminal (Abarbeitung von PTY_INT oder
                    694 					  KOPPEL_INT) bzw. nach Abarbeitung
                    695 					  von #AUTOBOOT wird #AUTOBOOT durch
                    696 					  #NMI_INT ersetzt, d.h. bei NMI erfolgt
                    697 					  jetzt Abarbeitung von #NMI_INT !
00D6 EE06           698 	jr	nz, KP_PTY_0
00D8 4D05  0000*    699 	ld	PROMT, #'* '	!Promt-Zeichen eintragen (d.h. die Zelle PROMT
00DC 2A20  
                    700 				 wird erst nach der 1. Zeicheneingabe geladen)!
00DE 4D05  0006*    701 	ld	PSA_NMI+6, #NMI_INT	!#AUTOBOOT durch #NMI_INT ersetzen in
00E2 0000* 
                    702 					 PSAREA!
                    703 !Test, ob eingelesenes Zeichen vom Terminalkanal als ASCII-Zeichen oder
                    704  als beliebiges Datenbyte zu interpretieren ist!	
                    705 KP_PTY_0:	
00E4 6600  0000*    706 	bitb	FLAG0, #%00
00E8 EE19           707 	jr	nz, KP_PTY_WR	!keine ASCII-Zeichen einzulesen
                    708 				--> Zeichen in PTYBFF abspeichern!
00EA A297           709 	resb	rl1, #%07	!RES BIT7 DES ASCII-ZEICHENS!
                    710 !Test auf ^Q!
00EC 4A09  0000*    711 	cpb	rl1, XONCHR	!Test auf ^Q (Terminalausgabe nicht gesperrt)!
00F0 EE03           712 	jr	nz, KP_PTY_1	!Zeichen nicht ^Q!
00F2 6202  0000*    713 	resb	FLAG0, #%02	!Bit2/FLAG0=0: Terminalausgabe nicht gesperrt!
00F6 E826           714 	jr	KOPPEL_END
                    715 !Test auf ^S!
                    716 KP_PTY_1:
00F8 4A09  0000*    717 	cpb	rl1, XOFCHR	!Test auf ^S (Terminalausgabe gesperrt)!
00FC EE03           718 	jr	nz, KP_PTY_2	!Zeichen nicht ^S!
00FE 6402  0000*    719 	setb	FLAG0, #%02	!Bit2/FLAG0=1: Terminalausgabe nicht gesperrt!
0102 E820           720 	jr	KOPPEL_END
                    721 !Test auf ESC!
                    722 KP_PTY_2:
0104 0A09  1B1B     723 	cpb	rl1, #ESC	!Test auf ESC (Abbruchtaste)!
0108 EE09           724 	jr	nz, KP_PTY_WR	!Zeichen nicht ESC!
010A 6603  0000*    725 	bitb	FLAG0, #%03	!wenn Bit3/FLAG0 und Bit4/FLAG0 = 0, dann
                    726 				 wird ESC als normales ASCII-Zeichen in PTYBFF
                    727 				 abgespeichert und nicht als Abbruchtaste
                    728 				 behandelt!
010E EE03           729 	jr	nz, KP_PTY_3
0110 6604  0000*    730 	bitb	FLAG0, #%04
0114 E603           731 	jr	z, KP_PTY_WR	!ESC in PTYBFF eintragen!
                    732 !ESC als Abbruchtaste behandeln!
                    733 KP_PTY_3:
0116 6405  0000*    734 	setb	FLAG0, #%05	!Bit5/FLAG0=1: Abbruchtaste gedrueckt!
011A E814           735 	jr	KOPPEL_END
                    736 !Zeichen in PTYBFF abspeichern!
                    737 KP_PTY_WR:
011C 6100  0000*    738 	ld	r0, INPTR_PTY
0120 DFE3           739 	calr	INCPTR		!r2:=r0; r0:=r0+1!
0122 6F00  0000*    740 	ld	INPTR_PTY, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    741 				 freien Platz in PTYBFF)!
0126 6E29  0000*    742 	ldb	PTYBFF(r2), rl1	!Zeichen in PTYBFF abspeichern!
012A 6800  0000*    743 	incb	COUNT_PTY, #%01	!Zeichenzaehler incr!
012E E80A           744 	jr	KOPPEL_END
                    745 
                    746 !*** Datenbyte kam vom Dateitransfer bzw. Blocktransfer von/zu UDOS
                    747 			 	       und ist in UDOS_BFF abzuspeichern ***!
                    748 KOPPEL_UDOS:
                    749 !Zeichen in UDOSBFF abspeichern!
0130 6100  0000*    750 	ld	r0, INPTR_UDOS
0134 DFED           751 	calr	INCPTR		!r2:=r0; r0:=r0+1!
0136 6F00  0000*    752 	ld	INPTR_UDOS, r0	!incr Eingabezeiger (Zeiger zum naechsten
                    753 				 freien Platz in UDOSBFF)!
013A 6E29  0000*    754 	ldb	UDOSBFF(r2), rl1 !Zeichen in UDOSBFF abspeichern!
013E 6800  0000*    755 	incb	COUNT_UDOS, #%01 !Zeichenzaehler incr!
0142 E800           756 	jr	KOPPEL_END
                    757 
                    758 KOPPEL_END:
                    759 !U880-RETI (ED4D) an PIO ausgeben!
0144 C9ED           760 	ldb	rl1, #%ED
0146 3A96  FFE1     761 	outb	RETI_P, rl1
014A C94D           762 	ldb	rl1, #%4D
014C 3A96  FFE1     763 	outb	RETI_P, rl1
                    764 	
0150 97F2           765 	pop	r2, @r15
0152 97F1           766 	pop	r1, @r15
0154 97F0           767 	pop	r0, @r15
0156 7F01           768 	sc	#SC_SEGV
0158 8D07           769 	nop	
015A 7B00           770 	iret	
                    771 	
015C                772     end KOPPEL_INT
                    773 
                    774 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    775 PROCEDURE INCPTR
                    776 Pufferzeiger (der Puffer PTYBFF bzw. UDOSBFF) inkrementieren 
                    777 und auf Ueberlauf testen
                    778 Input:	r0 - Pufferzeiger 
                    779 Output: r2 := r0 (alter Stand des Pufferzeigers)
                    780 	r0 := r0 + 1, wenn C=1, d.h. r0+1 < 256
                    781 	r0 := 0, wenn C=0, d.h. r0+1 >= 256
                    782 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    783 
                    784   GLOBAL
015C                785     INCPTR procedure
                    786       entry
015C A102           787 	ld	r2, r0
015E A900           788 	inc	r0, #%01
0160 0B00  0100     789 	cp	r0, #%0100
0164 9E07           790 	ret	c
0166 8D08           791 	clr	r0
0168 9E08           792 	ret	
016A                793     end INCPTR
                    794 
                    795 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    796 PROCEDURE TYRD
                    797 Einlesen eines Zeichens aus Interrupt-Eingabepuffer PTYBFF
                    798 Output:	rl0 - eingelesenes Zeichen
                    799 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    800 
                    801   GLOBAL
016A                802     TYRD procedure
                    803       entry
016A 3A86  FFB9     804 	outb	LOFF, rl0	!RUN16-Lampe aus!
016E 4C04  0000*    805 TYRD1:	testb	COUNT_PTY	!Zeichen in PTYBFF vorhanden?!
0172 E6FD           806 	jr	z, TYRD1	!nein --> warten bis Zeichen empfangen wird!
0174 93F2           807 	push	@r15, r2	
0176 6100  0000*    808 	ld	r0, OUTPTR_PTY
017A D010           809 	calr	INCPTR		!Ausgabezeiger fuer PTYBFF incr.!
017C 6F00  0000*    810 	ld	OUTPTR_PTY, r0
0180 6028  0000*    811 	ldb	rl0, PTYBFF(r2)	!rl0 := Zeichen aus PTYBFF!
0184 6A00  0000*    812 	decb	COUNT_PTY, #%01 !Zeichenzaehler decr.!
0188 97F2           813 	pop	r2, @r15
018A 3A86  FFD9     814 	outb	LON, rl0	!RUN16-Lampe ein!
018E 9E08           815 	ret	
0190                816     end TYRD
                    817 
                    818 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    819 PROCEDURE TYWR
                    820 Ausgabe eines Zeichens auf Terminalkanal 
                    821 (im Pollingbetrieb - Interruptbetrieb moeglich)
                    822 (ueber Koppelschnittstelle PIO0 (an SIO0_B des 8-Bit-Teils) bzw.
                    823 ueber SIO0_B des 16-Bit-Teils)
                    824 Input:	rl0 - Zeichen
                    825 Output:	Z=1, wenn Zeichen = CR
                    826 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    827 
                    828   GLOBAL
0190                829     TYWR procedure
                    830       entry
0190 93F0           831 	push	@r15, r0
0192 4C04  0000*    832 	testb	PTYPORT
0196 EE0A           833 	jr	nz, TYWR_PIO	!Terminalbetrieb ueber Koppelschnittstelle!
                    834 
                    835 !Ausgabe ueber SIO0_B!
                    836 TYWR_SIO:
0198 6602  0000*    837 	bitb	FLAG0, #%02	!Terminal gesperrt?!
019C EEFD           838 	jr	nz, TYWR_SIO	!ja!
                    839  
019E 3A04  FF87     840 	inb	rh0, SIO0C_B
01A2 A602           841 	bitb	rh0, #%02	!Sendepuffer leer?!
01A4 E6F9           842 	jr	z, TYWR_SIO	!nein!
                    843 
01A6 3A86  FF83     844 	outb	SIO0D_B, rl0	!Datenbyte ausgeben!
01AA E80F           845 	jr	TYWR_END
                    846 	
                    847 !Ausgabe ueber Koppelschnittstelle (PIO0) an SIO0_B des 8-Bit-Teils!
                    848 TYWR_PIO:
01AC 6602  0000*    849 	bitb	FLAG0, #%02	!Terminal gesperrt?!
01B0 EEFD           850 	jr	nz, TYWR_PIO	!ja!
                    851 	
                    852 	!Test, ob Sendepuffer SIO0_B des 8-Bit-Teils leer ist!
                    853 	! 1. bei Interruptbetrieb!
                    854 	!
                    855 	testb	XEMPTY		|Sendepuffer leer?
                    856 				(XEMPTY wird in KOPPEL_INT auf %00 gesetzt
                    857 				 wenn Int. "Sendepuffer leer" erfolgte)|
                    858 	jr	nz, TYWR_PIO	|nein|
                    859 	!
                    860 	! 2. bei Pollingbetrieb!
01B2 C827           861 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
01B4 DFA2           862 	calr	KP_INB		!rh0 := eingelesenes Byte von SIO0C_B!
01B6 A602           863 	bitb	rh0, #%02	!Sendepuffer leer?!
01B8 E6F9           864 	jr	z, TYWR_PIO	!nein!
                    865 
                    866 	!Datenbyte an SIO0D_B des 8-Bit-Teils ausgeben!
01BA 4C05  0000*    867 	ldb	XEMPTY, #%FF	!Kennzeichnung: Sendepuffer nicht leer!
01BE FFFF  
                    868 	
01C0 97F0           869 	pop	r0, @r15
01C2 93F0           870 	push	@r15, r0
01C4 A080           871 	ldb	rh0, rl0	!rh0:=auszugebendes Zeichen!
01C6 C826           872 	ldb	rl0, #SIO0D_B_8	!Adresse SIO0D_B auf 8-Bit-Teil!
01C8 DFB8           873 	calr	KP_OUTB		
                    874 
                    875 TYWR_END:
01CA 97F0           876 	pop	r0, @r15
01CC 0A08  0D0D     877 	cpb	rl0, #CR	!Z=1, wenn Zeichen CR war!
01D0 9E08           878 	ret	
01D2                879     end TYWR
                    880 
                    881 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    882 PROCEDURE TYRD_UDOS_INT
                    883 Einlesen eines Zeichens von Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    884 aus Interrupt-Eingabepuffer UDOSBFF (Status STAT16_UDOS)
                    885 Output:	rl0 - eingelesenes Zeichen
                    886 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    887 
                    888   GLOBAL
01D2                889     TYRD_UDOS_INT procedure
                    890       entry
01D2 4C04  0000*    891 	testb	COUNT_UDOS	!Zeichen in UDOSBFF vorhanden?!
01D6 E6FD           892 	jr	z, TYRD_UDOS_INT !nein --> warten bis Zeichen empfangen wird!
01D8 93F2           893 	push	@r15, r2	
01DA 6100  0000*    894 	ld	r0, OUTPTR_UDOS
01DE D042           895 	calr	INCPTR		!Ausgabezeiger fuer UDOSBFF incr.!
01E0 6F00  0000*    896 	ld	OUTPTR_UDOS, r0
01E4 6028  0000*    897 	ldb	rl0, UDOSBFF(r2) !rl0 := Zeichen aus UDOSBFF!
01E8 6A00  0000*    898 	decb	COUNT_UDOS, #%01 !Zeichenzaehler decr.!
01EC 97F2           899 	pop	r2, @r15
01EE 9E08           900 	ret	
01F0                901     end TYRD_UDOS_INT
                    902 
                    903 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    904 PROCEDURE TYRD_UDOS_POL
                    905 Einlesen eines Zeichens von Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    906 im Polling (Status STAT16_UDOS)
                    907 Output:	rl0 - eingelesenes Zeichen
                    908 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    909 
                    910   GLOBAL
01F0                911     TYRD_UDOS_POL procedure
                    912       entry
01F0 7C01           913 	di	vi
01F2 3A04  FF93     914 	inb	rh0, PIO0D_B
01F6 A605           915 	bitb	rh0, #5			!DATEN DA?!
01F8 EEFB           916 	jr	nz, TYRD_UDOS_POL	!nein!
                    917 
01FA 3A04  FF9B     918 	inb	rh0, PIO1D_B	!Statuseingabe!
01FE 0600  7E7E     919 	andb	rh0, #%7E
0202 0A00  1010     920 	cpb	rh0, #STAT16_UDOS
0206 EEF4           921 	jr	nz, TYRD_UDOS_POL !falscher Status!
                    922 
0208 3A84  FF99     923 	inb	rl0, PIO1D_A	!Dateneingabe!
020C 7C05           924 	ei	vi
020E 9E08           925 	ret
0210                926     end TYRD_UDOS_POL
                    927 
                    928 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    929 PROCEDURE TYWR_UDOS_INT
                    930 Ausgabe eines Zeichens fuer Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    931 (ueber Koppelschnittstelle PIO0)
                    932 --- mit Interruptausloesung auf 8-Bit-Teil (INT8-Bit=1) ---
                    933 Input:	rl0 - Zeichen
                    934 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    935 
                    936   GLOBAL
0210                937     TYWR_UDOS_INT procedure
                    938       entry
0210 7C01           939 	di	vi
0212 C010           940 	ldb	rh0, #STAT8_UDOS !Status!
0214 DFF9           941 	calr	TYWR_KOPPEL_INT	!Zeichen+Status/INT8 an Koppelschnittstelle 
                    942 				 senden!
0216 7C05           943 	ei	vi
0218 9E08           944 	ret	
021A                945     end TYWR_UDOS_INT
                    946 
                    947 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    948 PROCEDURE TYWR_UDOS_POL
                    949 Ausgabe eines Zeichens fuer Dateitransfer von/zu UDOS bzw. Floppy-Blocktransfer
                    950 (ueber Koppelschnittstelle PIO0)
                    951 --- ohne Interruptausloesung auf 8-Bit-Teil (INT8-Bit=0) ---
                    952 Input:	rl0 - Zeichen
                    953 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    954 
                    955   GLOBAL
021A                956     TYWR_UDOS_POL procedure
                    957       entry
021A 7C01           958 	di	vi
021C C010           959 	ldb	rh0, #STAT8_UDOS !Status!
021E DFEF           960 	calr	TYWR_KOPPEL_POL	!Zeichen+Status an Koppelschnittstelle senden!
0220 7C05           961 	ei	vi
0222 9E08           962 	ret	
0224                963     end TYWR_UDOS_POL
                    964 
                    965 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    966 PROCEDURE TYWR_KOPPEL_INT
                    967 allgemeine Ausgabe eines Zeichens und zugehoerigen Status an
                    968 8-Bit-/16-Bit-Koppelschnittstelle (PIO0)
                    969 --- mit Interruptausloesung auf 8-Bit-Teil (INT8-Bit=1) ---
                    970 Input:	rl0 - Zeichen
                    971 	rh0 - Status
                    972 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    973 
                    974   GLOBAL
0224                975     TYWR_KOPPEL_INT procedure
                    976       entry
0224 93F0           977 	push	@r15, r0
                    978 TKI1:
0226 3A04  FF93     979 	inb	rh0, PIO0D_B
022A A606           980 	bitb	rh0, #%06	!ENABLE OUTPUT?!
022C EEFC           981 	jr	nz, TKI1	!nein!
                    982 
022E 3A86  FF91     983 	outb	PIO0D_A, rl0	!Datenbyte ausgeben!
0232 97F0           984 	pop	r0, @r15
0234 A200           985 	resb	rh0, #0		!Bit0=0: INT8-Bit auf 0 setzen!
0236 3A06  FF93     986 	outb	PIO0D_B, rh0
023A A400           987 	setb	rh0, #0		!Bit0=1: INT8-Bit auf 1 setzen!
023C 3A06  FF93     988 	outb	PIO0D_B, rh0	!INT8/Status ausgeben!
0240 9E08           989 	ret	
0242                990     end TYWR_KOPPEL_INT
                    991 
                    992 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    993 PROCEDURE TYWR_KOPPEL_POL
                    994 allgemeine Ausgabe eines Zeichens und zugehoerigen Status an
                    995 8-Bit-/16-Bit-Koppelschnittstelle (PIO0)
                    996 --- ohne Interruptausloesung auf 8-Bit-Teil (INT8-Bit = 0) ---
                    997 Input:	rl0 - Zeichen
                    998 	rh0 - Status
                    999 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1000 
                   1001   GLOBAL
0242               1002     TYWR_KOPPEL_POL procedure
                   1003       entry
0242 93F0          1004 	push	@r15, r0
                   1005 TKP1:
0244 3A04  FF93    1006 	inb	rh0, PIO0D_B
0248 A606          1007 	bitb	rh0, #%06	!ENABLE OUTPUT?!
024A EEFC          1008 	jr	nz, TKP1	!nein!
                   1009 
024C 97F0          1010 	pop	r0, @r15
024E A200          1011 	resb	rh0, #0		!Bit0=0: INT8-Bit auf 0 setzen!
0250 3A06  FF93    1012 	outb	PIO0D_B, rh0	!Status ausgeben!
0254 3A86  FF91    1013 	outb	PIO0D_A, rl0	!Datenbyte ausgeben!
0258 9E08          1014 	ret	
025A               1015     end TYWR_KOPPEL_POL
                   1016 
                   1017 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1018 PROCEDURE KP_OUTB
                   1019 Ausgabe eines Bytes an einen I/O-Port des 8-Bit-Teils
                   1020 (ueber 8-Bit-/16-Bit-Koppelschnittstelle (PIO0))
                   1021 Input:	rl0 - Portadresse
                   1022 	rh0 - auszugebendes Datenbyte
                   1023 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1024 
                   1025   GLOBAL
025A               1026     KP_OUTB procedure
                   1027       entry
025A 7C01          1028 	di	vi
025C 93F0          1029 	push	@r15, r0
                   1030 
025E C004          1031 	ldb	rh0, #STAT8_WRITE
0260 D01F          1032 	calr	TYWR_KOPPEL_INT	!Portadresse und Write-Status ausgeben!
                   1033 
0262 97F0          1034 	pop	r0, @r15
0264 93F0          1035 	push	@r15, r0
0266 A008          1036 	ldb	rl0, rh0	!auszugebendes Datenbyte!
0268 C000          1037 	ldb	rh0, #STAT8_ENDE !Ende-Status!
026A D015          1038 	calr	TYWR_KOPPEL_POL	!Datenbyte und Ende-Status ausgeben!
                   1039 
026C 97F0          1040 	pop	r0, @r15
026E 7C05          1041 	ei	vi
0270 9E08          1042 	ret
0272               1043     end KP_OUTB
                   1044 
                   1045 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1046 PROCEDURE KP_INB
                   1047 Eingabe eines Bytes von einem I/O-Port des 8-Bit-Teils
                   1048 (ueber 8-Bit-/16-Bit-Koppelschnittstelle (PIO1))
                   1049 Input:	rl0 - Portadresse
                   1050 Output:	rh0 - eingelesenes Datenbyte
                   1051 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1052 
                   1053   GLOBAL
0272               1054     KP_INB procedure
                   1055       entry
0272 7C01          1056 	di	vi
0274 C002          1057 	ldb	rh0, #STAT8_READ
0276 D02A          1058 	calr	TYWR_KOPPEL_INT	!Portadresse und Read-Status ausgeben!
                   1059 
                   1060 KPINB1:
0278 3A04  FF93    1061 	inb	rh0, PIO0D_B
027C A605          1062 	bitb	rh0, #5		!DATEN DA?!
027E EEFC          1063 	jr	nz, KPINB1	!nein!
                   1064 
0280 3A04  FF9B    1065 	inb	rh0, PIO1D_B	!Status-Eingabe!
0284 0600  7E7E    1066 	andb	rh0, #%7E
0288 0A00  0000    1067 	cpb	rh0, #STAT16_ENDE
028C EEF5          1068 	jr	nz, KPINB1
                   1069 
028E 3A04  FF99    1070 	inb	rh0, PIO1D_A	!eingelesenes Datenbyte!
0292 7C05          1071 	ei	vi
0294 9E08          1072 	ret
0296               1073     end KP_INB
                   1074 
                   1075 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1076 PROCEDURE TYRDWR
                   1077 Einlesen eines Zeichens aus Interrupt-Eingabepuffer (PTYBFF) und
                   1078 Ausgabe auf Terminal
                   1079 Output:	rl0 - eingelesenes Zeichen
                   1080 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1081 
                   1082   INTERNAL
0296               1083     TYRDWR procedure
                   1084       entry
0296 D097          1085 	calr	TYRD
0298 D085          1086 	calr	TYWR
029A 9E08          1087 	ret
029C               1088     end TYRDWR
                   1089 
                   1090 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1091 PROCEDURE RD_LINE_BFF
                   1092 Zeile aus Interrupt-Eingabepuffer PTYBFF lesen, in Zwischenpuffer abspeichern
                   1093 und auf Terminal ausgeben
                   1094 Input:	r1 - max. Zeilenlaenge
                   1095 	r2 - Anfangsadresse Zwischenpuffer
                   1096 Output: r1 - Anzahl der uebertragenen Zeichen
                   1097 	r2 - zeigt auf Zeilenende
                   1098 	Z=1, wenn max. Zeilenlaenge erreicht wurde
                   1099 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1100 
                   1101   GLOBAL
029C               1102     RD_LINE_BFF procedure
                   1103       entry
029C 6F01  0000*   1104 	ld	MAXLEN, r1
                   1105 RDL_NEU:
02A0 8D18          1106 	clr	r1
                   1107 RDL_LOOP:
02A2 D007          1108 	calr	TYRDWR		!ZEICHEN  LESEN UND AUSGEBEN!
02A4 6603  0000*   1109 	bitb	FLAG1, #%03	!NUR GROSSBUCHSTABEN ERLAUBT ?!
02A8 EE07          1110 	jr	nz, RDL_TST	!nein!
02AA 0A08  6161    1111 	cpb	rl0, #'a'
02AE E704          1112 	jr	c, RDL_TST
02B0 0A08  7B7B    1113 	cpb	rl0, #'{'
02B4 EF01          1114 	jr	nc, RDL_TST
02B6 A285          1115 	resb	rl0, #%05	!KLEINBUCHST. IN GROSSBUCHST. WANDELN !
                   1116  
                   1117 RDL_TST:
02B8 7228  0100    1118 	ldb	r2(r1), rl0	!Zeichen in Zwischenpuffer abspeichern!
02BC 4A08  0000*   1119 	cpb	rl0, CHRDEL
02C0 E60C          1120 	jr	z, _CL
02C2 4A08  0000*   1121 	cpb	rl0, LINDEL
02C6 E60F          1122 	jr	z, _CR
02C8 0A08  0D0D    1123 	cpb	rl0, #CR
02CC E612          1124 	jr	z, RDL_END
02CE A910          1125 	inc	r1, #%01
02D0 4B01  0000*   1126 	cp	r1, MAXLEN	!MAXIMALE ZEILENLAENGE ERREICHT ?!
02D4 E7E6          1127 	JR	C,RDL_LOOP	!SPRUNG WENN NICHT!
02D6 8D41          1128 	setflg	z
02D8 9E08          1129 	ret	
                   1130 _CL:
02DA DFDF          1131 	calr	CLRCHR
02DC EDE2          1132 	jr	pl, RDL_LOOP
02DE 6008  0000*   1133 	ldb	rl0, PROMT	!PROMT-Zeichen wurde durch CHRDEL geloescht
                   1134 				 --> PROMT-Zeichen neu ausgeben!
02E2 D0AA          1135 	calr	TYWR
02E4 E8DD          1136 	jr	RDL_NEU		!ZEILE NEU EINGEBEN!
                   1137 _CR:
02E6 8D14          1138 	test	r1		!EINGEGEBEN ZEICHENKETTE LOESCHEN!
02E8 E6DC          1139 	jr	z, RDL_LOOP
02EA C808          1140 	ldb	rl0, #BS
02EC D0AF          1141 	calr	TYWR
02EE DFE9          1142 	calr	CLRCHR
02F0 E8FA          1143 	jr	_CR
                   1144 RDL_END:
02F2 C80A          1145 	ldb	rl0, #LF
02F4 D0B3          1146 	calr	TYWR
02F6 7422  0100    1147 	lda	r2, r2(r1)	!R2 AUF Zeilenende STELLEN!
02FA 8D43          1148 	resflg	z
02FC 9E08          1149 	ret	
02FE               1150     end RD_LINE_BFF
                   1151 
                   1152 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1153 PROCEDURE RD_LINE_INBFF
                   1154 Einlesen einer Kommandozeile bis CR aus Interrupt-Eingabepuffer (PTYBFF) in
                   1155 Eingabepuffer (INBFF) und Ausgabe auf Terminal
                   1156 Output: rl0 - 1. Zeichen der Eingabezeile ungleich Space
                   1157 	INPTR zeigt auf dieses Zeichen
                   1158 	Z=1, wenn dieses Zeichen = CR
                   1159 Fehler, wenn Zeile laenger als 128 Zeichen
                   1160 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1161 
                   1162   GLOBAL
02FE               1163     RD_LINE_INBFF procedure
                   1164       entry
02FE 2102  0000*   1165 	ld	r2, #INBFF
0302 2101  0080    1166 	ld	r1, #%80	!MAXLEN LADEN!
0306 4D05  0000*   1167 	ld	INPTR, #0	!EINGABEZEIGER LOESCHEN!
030A 0000  
030C D039          1168 	calr	RD_LINE_BFF	!Zeile aus PTYBFF in INBFF speichern und
                   1169 				 auf Terminal ausgeben!
030E 5E06  0000*   1170 	jp	z, ERROR	!Pufferende erreicht!
                   1171 
0312 DF67          1172 	calr	GET_SIGNW	!rl0:=1.Zeichen aus INBFF ungleich Space!
0314 6B00  0000*   1173 	dec	INPTR, #%01	!INPTR zeigt auf dieses Zeichen!
0318 0A08  0D0D    1174 	cpb	rl0, #CR	!Z=1, wenn Zeichen = CR!
031C 9E08          1175 	ret	
031E               1176     end RD_LINE_INBFF
                   1177 
                   1178 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1179 PROCEDURE CLRCHR
                   1180 Loeschen eines Zeichens
                   1181 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1182 
                   1183   INTERNAL
031E               1184     CLRCHR procedure
                   1185       entry
031E C820          1186 	ldb	rl0, #' '
0320 D0C9          1187 	calr	TYWR
0322 C808          1188 	ldb	rl0, #BS
0324 D0CB          1189 	calr	TYWR
0326 AB10          1190 	dec	r1, #%01
0328 9E08          1191 	ret	
032A               1192     end CLRCHR
                   1193 
                   1194 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1195 PROCEDURE WR_CRLF
                   1196 Ausgabe CR LF auf Terminal
                   1197 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1198 
                   1199   GLOBAL
032A               1200     WR_CRLF procedure
                   1201       entry
032A C80D          1202 	ldb	rl0, #CR
032C D0CF          1203 	calr	TYWR
032E C80A          1204 	ldb	rl0, #LF
0330 D0D1          1205 	calr	TYWR
0332 DFFF          1206 	calr	WR_NULL
0334 9E08          1207 	ret
0336               1208     end WR_CRLF
                   1209 
                   1210 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1211 PROCEDURE WR_NULL
                   1212 Ausgabe einer bestimmten Anzahl Nullen auf Terminal (entsprechend NULLCT)
                   1213 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1214 
                   1215   INTERNAL
0336               1216     WR_NULL procedure
                   1217       entry
0336 4D04  0000*   1218 	test	NULLCT
033A 9E06          1219 	ret	z
033C 6101  0000*   1220 	ld	r1, NULLCT
0340 8D08          1221 	clr	r0
                   1222 WR_NULL1:
0342 D0DA          1223 	calr	TYWR
0344 AB10          1224 	dec	r1, #1
0346 EEFD          1225 	jr	nz, WR_NULL1
0348 9E08          1226 	ret	
034A               1227     end WR_NULL
                   1228 
                   1229 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1230 PROCEDURE WR_MSG
                   1231 Zeichenketten-Ausgabe auf Terminal
                   1232 Ausgabe wird bei CR beendet
                   1233 Input:	r2 - Adresse der Zeichenkette
                   1234 	     (Zeichenkette beginnt mit Angabe der Laenge (WORD) gefolgt
                   1235 	     von der Zeichenkette selbst)
                   1236 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1237 
                   1238   GLOBAL
034A               1239     WR_MSG procedure
                   1240       entry
034A 2120          1241 	ld	r0, @r2
034C 0B00  0000    1242 	cp	r0, #%0		!LAENGE = 0? !
0350 9E06          1243 	ret	z
0352 6F00  0000*   1244 	ld	OUTPTR, r0
0356 A921          1245 	inc	r2, #%02	!ADRESSE DES 1. CHAR.!
0358 2104  0000*   1246 	ld	r4, #OUTBFF	!OUTBFF_ADRESSE LADEN!
035C BA21  0040    1247 	ldirb	@r4, @r2, r0	!MESSAGE TRANSFERIEREN!
0360 DFF6          1248 	calr	WR_OUTBFF
0362 9E08          1249 	ret
0364               1250     end WR_MSG
                   1251 
                   1252 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1253 PROCEDURE WR_OUTBFF_CR
                   1254 Ausgabe des Inhaltes des Ausgabepuffers (OUTBFF) mit CR auf Terminal;
                   1255 Loeschen des Ausgabepuffers
                   1256 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1257 
                   1258   GLOBAL
0364               1259     WR_OUTBFF_CR procedure
                   1260       entry
0364 6103  0000*   1261 	ld	r3, OUTPTR
0368 4C35  0000*   1262 	ldb	OUTBFF(r3), #%0D
036C 0D0D  
036E 6900  0000*   1263 	inc	OUTPTR, #1
0372 DFFF          1264 	calr	WR_OUTBFF
0374 9E08          1265 	ret
0376               1266     end WR_OUTBFF_CR
                   1267 
                   1268 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1269 PROCEDURE WR_OUTBFF
                   1270 Ausgabe des Inhaltes des Ausgabepuffers (OUTBFF) auf Terminal;
                   1271 Loeschen des Ausgabepuffers
                   1272 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1273 
                   1274   GLOBAL
0376               1275     WR_OUTBFF procedure
                   1276       entry
0376 8D38          1277 	clr	r3		!ZEICHENZAEHLER LOESCHEN!
                   1278 TX_1:
0378 6038  0000*   1279 	ldb	rl0, OUTBFF(r3)
037C A930          1280 	inc	r3, #1
037E D0F8          1281 	calr	TYWR
0380 E604          1282 	jr	z, TX_2		!SPRUNG WENN CR AUSGEGEBEN WURDE!
0382 4B03  0000*   1283 	cp	r3, OUTPTR	!ALLE ZEICHEN AUSGEBEN ? !
0386 E7F8          1284 	jr	c, TX_1		!SPRUNG WENN PUFFER NICHT LEER!
0388 E806          1285 	jr	BF_EMPTY
                   1286 TX_2:
038A C80A          1287 	ldb	rl0, #LF	!LINE FEED NACH MSG SENDEN!
038C D0FF          1288 	calr	TYWR
038E D02D          1289 	calr	WR_NULL		!NULLCT Nullen senden!
0390 6604  0000*   1290 	bitb	FLAG1, #%04	!AUSGABE BEI CR ABBRECHEN ? !
0394 EEF1          1291 	jr	nz, TX_1
                   1292 BF_EMPTY:
0396 4D05  0000*   1293 	ld	OUTPTR, #0	! OUTPTR RUECKSETZTEN !
039A 0000  
039C 2100  0040    1294 	ld	r0, #%0040
03A0 4D05  0000*   1295 	ld	OUTBFF, #'  '
03A4 2020  
03A6 2102  0000*   1296 	ld	r2, #OUTBFF	!OUTBFF LOESCHEN !
03AA 2104  0002*   1297 	ld	r4, #OUTBFF + 2
03AE BB21  0040    1298 	ldir	@r4, @r2, r0
03B2 9E08          1299 	ret	
03B4               1300     end WR_OUTBFF
                   1301 
                   1302 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1303 PROCEDURE HTOB
                   1304 Konvertierung Hexaziffer (ASCII) in Binaerwert
                   1305 Input:	rl0 - Hexaziffer (ASCII)
                   1306 Output:	rl0 - Binaerwert
                   1307 	C=1 --> keine Hexaziffer (Fehler)
                   1308 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1309 
                   1310   GLOBAL
03B4               1311     HTOB procedure
                   1312       entry
03B4 0A08  3030    1313 	cpb	rl0, #'0'
03B8 9E07          1314 	ret	c		!FEHLER := KEINE ZAHL!
03BA 0A08  3A3A    1315 	cpb	rl0, #'9' + 1
03BE E708          1316 	jr	c, HTOB1	!SPRUNG WENN ZAHL!
03C0 0A08  4141    1317 	cpb	rl0, #'A'
03C4 9E07          1318 	ret	c		!FEHLER := KEIN BUCHSTABE!
03C6 0A08  4747    1319 	cpb	rl0, #'F' + 1
03CA EF06          1320 	jr	nc, HTOB2	!FEHLER := KEIN BUCHSTABE A...F!
03CC 0208  0707    1321 	subb	rl0, #%07
                   1322 HTOB1:
03D0 0608  0F0F    1323 	andb	rl0, #%0F	!FEHLERFREI!
03D4 8D83          1324 	resflg	c
03D6 9E08          1325 	ret	
                   1326 HTOB2:
03D8 8D81          1327 	setflg	c		!FEHLER := KEINE HEXADEZIMALZAHL!
03DA 9E08          1328 	ret	
03DC               1329     end HTOB
                   1330 
                   1331 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1332 PROCEDURE BTOH16
                   1333 Konvertierung Binaer in Hexaziffern (ASCII) und Eintragung in
                   1334 Ausgabepuffer (OUTBFF)
                   1335 Input:	r5 - 16-Bit-Wert (--> 4 Hexaziffern)
                   1336 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1337 
                   1338   GLOBAL
03DC               1339     BTOH16 procedure
                   1340       entry
03DC A050          1341 	ldb	rh0, rh5	!HIGH ADRESSE LADEN!
03DE DFFD          1342 	calr	BTH
03E0 DFFF          1343 	calr	BTOH8
03E2 9E08          1344 	ret
03E4               1345     end BTOH16
                   1346 
                   1347 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1348 PROCEDURE BTOH8
                   1349 Konvertierung Binaer in Hexaziffern (ASCII) und Eintragung in
                   1350 Ausgabepuffer (OUTBFF)
                   1351 Input:	 rl5 - 8-Bit-Wert (--> 2 Hexaziffern)
                   1352 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1353 
                   1354   GLOBAL
03E4               1355     BTOH8 procedure
                   1356       entry
03E4 A0D0          1357 	ldb	rh0, rl5	!LOW ADRESSE ODER 8-BIT WERT LADEN!
                   1358 BTH:
03E6 BE08          1359 	rldb	rl0, rh0
03E8 DFFD          1360 	calr	BTOH4		!BINAER TO HEX KONVERTIERUNG!
03EA BE08          1361 	rldb	rl0, rh0
03EC DFFF          1362 	calr	BTOH4
03EE 9E08          1363 	ret
03F0               1364     end BTOH8
                   1365 
                   1366 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1367 PROCEDURE BTOH4
                   1368 Konvertierung Binaer in Hexaziffer (ASCII) und Eintragung in
                   1369 Ausgabepuffer (OUTBFF)
                   1370 Input:	rl0 (Bit0-3) - 4-Bit-Wert (--> 1 Hexaziffer)
                   1371 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1372 
                   1373   INTERNAL
03F0               1374     BTOH4 procedure
                   1375       entry
03F0 93F1          1376 	push	@r15, r1
03F2 0608  0F0F    1377 	andb	rl0, #%0F
03F6 6009  0000*   1378 	ldb	rl1, KONV
03FA 8089          1379 	addb	rl1, rl0
03FC 6E09  0000*   1380 	ldb	KONV, rl1
0400 0A08  0A0A    1381 	cpb	rl0, #%0A
0404 E702          1382 	jr	c, BTOH41
0406 0008  0707    1383 	addb	rl0, #%07
                   1384 BTOH41:
040A 0008  3030    1385 	addb	rl0, #%30
040E 93F6          1386 	push	@r15, r6
0410 6106  0000*   1387 	ld	r6, OUTPTR
0414 6E68  0000*   1388 	ldb	OUTBFF(r6), rl0
0418 6900  0000*   1389 	inc	OUTPTR, #1
041C 97F6          1390 	pop	r6, @r15
041E 97F1          1391 	pop	r1, @r15
0420 9E08          1392 	ret	
0422               1393     end BTOH4
                   1394 
                   1395 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1396 PROCEDURE GET_CHR
                   1397 aus Eingabepuffer INBFF das Zeichen in rl0 bereitstellen, auf das INPTR zeigt
                   1398 Output:	rl0 - Zeichen
                   1399 	INPTR zeigt auf darauffolgendes Zeichen
                   1400 	Z=1 --> Zeichen=CR
                   1401 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1402 
                   1403   GLOBAL
0422               1404     GET_CHR procedure
                   1405       entry
0422 93F2          1406 	push	@r15, r2
0424 6102  0000*   1407 	ld	r2, INPTR
0428 6028  0000*   1408 	ldb	rl0, INBFF(r2)
042C 6900  0000*   1409 	inc	INPTR, #1	!INPTR := INPTR + 1!
0430 0A08  0D0D    1410 	cpb	rl0, #CR
0434 97F2          1411 	pop	r2, @r15
0436 9E08          1412 	ret	
0438               1413     end GET_CHR
                   1414 
                   1415 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1416 PROCEDURE GET_SIGN
                   1417 aus Eingabepuffer INBFF ab Position INPTR (einschl.) Space suchen und naechstes
                   1418 Zeichen ungleich Space in rl0 bereitstellen
                   1419 Output: rl0 - Zeichen
                   1420 	INPTR zeigt auf darauffolgendes Zeichen
                   1421 	Z=1 --> CR gelesen
                   1422 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1423 
                   1424   GLOBAL
0438               1425     GET_SIGN procedure
                   1426       entry
0438 D00C          1427 	calr	GET_CHR
043A 9E06          1428 	ret	z		!RUECKSPRUNG WENN ENDEKENNUNG (CR)!
043C 0A08  2020    1429 	cpb	rl0, #' '
0440 EEFB          1430 	jr	nz, GET_SIGN	!1. SPACE NACH DEM KOMMANDO SUCHEN!
0442 DFFF          1431 	calr	GET_SIGNW
0444 9E08          1432 	ret
0446               1433     end GET_SIGN
                   1434 
                   1435 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1436 PROCEDURE GET_SIGNW
                   1437 aus Eingabepuffer INBFF ab Position INPTR (einschl.) erstes Zeichen ungleich
                   1438 Space in rl0 bereitstellen
                   1439 Output: rl0 - Zeichen
                   1440 	INPTR zeigt auf darauffolgendes Zeichen
                   1441 	Z=1 --> CR gelesen
                   1442 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1443 
                   1444   GLOBAL
0446               1445     GET_SIGNW procedure
                   1446       entry
0446 D013          1447 	calr	GET_CHR		!1. ZEICHEN DER PARAMETERFOLGE LESEN!
0448 9E06          1448 	ret	z		!Zeichen=CR!
044A 0A08  2020    1449 	cpb	rl0, #' '
044E E6FB          1450 	jr	z, GET_SIGNW
0450 9E08          1451 	ret			!Z=0!
0452               1452     end GET_SIGNW
                   1453 
                   1454 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1455 PROCEDURE GET_SGNR
                   1456 Einlesen (aus Eingabepuffer INBFF) und Konvertierung der Segmentnummer
                   1457 Input:	rl0 - 1. Zeichen der eingegebenen Adresse
                   1458 	INPTR zeigt auf darauffolgendes Zeichen
                   1459 Output:	r2 - Segmentnummer (Bit0-7=0 / Bit8-14=segnr / Bit15=1)
                   1460 	     (falls kein Segmentnummer angegeben, dann r2=PC_SEG)
                   1461 	rl0 - 1. Zeichen der Offsetadresse
                   1462 	INPTR zeigt auf darauffolgendes Zeichen
                   1463 Fehler, wenn unzulaessige Segmentnummer angegeben
                   1464 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1465 
                   1466   GLOBAL
0452               1467     GET_SGNR procedure
                   1468       entry
0452 6102  0000*   1469 	ld	r2, PC_SEG	!implizite segnr!
0456 A52F          1470 	set	r2, #%0F	!Setzen Bit15!
0458 6200  0000*   1471 	resb	FLAG1, #%0	!Flag=0 --> keine Segmentnummer angegeben ???!
045C 0A08  0D0D    1472 	cpb	rl0, #CR
0460 9E06          1473 	ret	z		!Ende der Eingabezeile!
0462 0A08  3C3C    1474 	cpb	rl0, #'<'	!#SEGMENT IDENTIFIER ANF. !
0466 9E0E          1475 	ret	nz		!keine Segmentnummer angegeben!
0468 8D38          1476 	clr	r3
                   1477 EKSN_N:
046A D025          1478 	calr	GET_CHR		!rl0:=naechstes Zeichen aus INBFF!
046C 5E06  0000*   1479 	jp	z, ERROR	!Zeichen=CR!
0470 D05F          1480 	calr	HTOB		!Konvertierung rl0 hexa (ASCII)-->binaer!
0472 E702          1481 	jr	c, EKSN_NHZ	!keine Hexaziffer!
0474 BEB8          1482 	rldb	rl0, rl3	!Binaerwert in rl3 schieben!
0476 E8F9          1483 	jr	EKSN_N		!naechstes Zeichen!
                   1484 
                   1485 EKSN_NHZ:
0478 0A08  3E3E    1486 	cpb	rl0, #'>'	!#SEGMENT IDENTIFIER ENDE!
047C 5E0E  0000*   1487 	jp	nz, ERROR	!segnr enthaelt unzulaessiges Zeichen!
0480 D01E          1488 	calr	GET_SIGNW	!rl0:=Zeichen nach segnr ungleich Space!
0482 A0B2          1489 	ldb	rh2, rl3
0484 8CA8          1490 	clrb	rl2
0486 A52F          1491 	set	r2, #%0F	!r2 := segnr!
0488 6400  0000*   1492 	setb	FLAG1, #%0	!Flag=1 --> Segmentnummer angegeben ???!
048C 9E08          1493 	ret	
048E               1494     end GET_SGNR
                   1495 
                   1496 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1497 PROCEDURE GET_HEXZ
                   1498 Einlesen (aus Eingabepuffer INBFF) und Konvertierung einer Hexazahl
                   1499 Input:	rl0 - 1. Ziffer der eingegebenen Hexazahl
                   1500 	INPTR zeigt auf darauffolgendes Zeichen
                   1501 Output:	r3  - Hexazahl (binaer) - wurden mehr als 4 Ziffern angegeben, so
                   1502                                   werden die letzten 4 Ziffern ausgewertet
                   1503 	rl0 - naechstes Zeichen aus Eingabepuffer ungleich Space nach
                   1504               ausgewerteter Hexazahl
                   1505 	INPTR zeigt auf darauffolgendes Zeichen
                   1506 	C=1 --> keine Hexazahl angegeben
                   1507  	Z=1 --> CR gelesen
                   1508 Fehler, wenn unzulaessige Hexazahl angegeben
                   1509 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1510 
                   1511   GLOBAL
048E               1512     GET_HEXZ procedure
                   1513       entry
048E 8D38          1514 	clr	r3
0490 0A08  0D0D    1515 	cpb	rl0, #CR
0494 8D81          1516 	setflg	c
0496 9E06          1517 	ret	z
                   1518 RD_HX:
0498 D073          1519 	calr	HTOB		!Konvertierung rl0 in Binaerwert!
049A 5E07  0000*   1520 	jp	c, ERROR	!unzulaessige Hexaziffer!
049E BEB8          1521 	rldb	rl0, rl3
04A0 BE38          1522 	rldb	rl0, rh3
04A2 D041          1523 	calr	GET_CHR		!rl0 := naechste Ziffer!
04A4 9E06          1524 	ret	z		!CR gelesen (C=0 aus GET_CHR)!
04A6 0A08  2020    1525 	cpb	rl0, #' '
04AA EEF6          1526 	jr	nz, RD_HX	!naechste Ziffer!
                   1527 
04AC D034          1528 	calr	GET_SIGNW	!rl0:= naechstes Zeichen ungleich Space!
04AE 8D83          1529 	resflg	c
04B0 9E08          1530 	ret			!Z=1, wenn CR gelesen; sonst Z=0 
                   1531 				 (aus GET_SIGNW)!
04B2               1532     end GET_HEXZ
                   1533 
                   1534 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1535 PROCEDURE GET_ADR
                   1536 Einlesen (aus Eingabepuffer INBFF) und Konvertierung einer Adresse
                   1537 (eingegebene Adresse muss folgenden Aufbau haben: '<segnr>offset', wobei
                   1538 die Segmentnummer fehlen kann)
                   1539 Input:	rl0 - 1. Zeichen der Adresse
                   1540 	INPTR zeigt auf darauffolgendes Zeichen
                   1541 Output:	rr2 - Adresse (binaer)
                   1542 	rl0 - naechstes Zeichen ungleich Space aus Eingabepuffer nach
                   1543 	      ausgewerteter Adresse
                   1544 	INPTR zeigt auf darauffolgendes Zeichen
                   1545 	C=1 --> keine Adresse angegeben
                   1546 	Z=1 --> CR gelesen
                   1547 Fehler, wenn ungueltige Hexaziffer angegeben
                   1548 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1549 
                   1550   GLOBAL
04B2               1551     GET_ADR procedure
                   1552       entry
04B2 D031          1553 	calr	GET_SGNR	!r2 := Segmentnummer!
04B4 D014          1554 	calr	GET_HEXZ	!r3 := Offset!
04B6 9E08          1555 	ret
04B8               1556     end GET_ADR
                   1557 
                   1558 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1559 PROCEDURE GET_PAR
                   1560 Einlesen (aus Eingabepuffer INBFF) und Konvertierung der Parameterfolge:
                   1561 '<segnr1>offset1 <segnr2>offset2 word', wobei <segnr> fehlen kann
                   1562 Output:	c=1 wenn Parameterfolge unvollst. oder fehlerhaft
                   1563 	rr6 - 1. Adresse (binaer)
                   1564 	rr4 - 2. Adresse (binaer)
                   1565 	r3  - word (binaer)
                   1566 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1567 
                   1568   GLOBAL
04B8               1569     GET_PAR procedure
                   1570       entry
04B8 D041          1571 	calr	GET_SIGN	!1. ASCII-ZEICHEN IN RL0!
04BA D005          1572 	calr	GET_ADR		!rr2 := 1. Adresse!
04BC E606          1573 	jr	z, RD_P2	!CR wurde gelesen!
04BE 9426          1574 	ldl	rr6, rr2	!rr6 := 1. Adresse!
04C0 D008          1575 	calr	GET_ADR		!rr2 := 2. Adresse!
04C2 E603          1576 	jr	z, RD_P2	!CR wurde gelesen!
04C4 9424          1577 	ldl	rr4, rr2	!rr4 := 2. Adresse!
04C6 D01D          1578 	calr	GET_HEXZ		!r3 := word!
04C8 9E0F          1579 	ret	nc		!kein Fehler!
                   1580 
                   1581 RD_P2:
04CA 8D81          1582 	setflg	c		!C=1, d.h. Fehler!
04CC 9E08          1583 	ret	
04CE               1584     end GET_PAR
                   1585 
                   1586 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1587 PROCEDURE RD_DATA
                   1588 Dateneingabe (PROMT-Zeichen (':') ausgeben, eingegebene Zeile aus PTYBFF 
                   1589              in INBFF speichern, auf Terminal ausgeben und 1. Datenwert der 
                   1590              Zeile auswerten)
                   1591 Output:	rr2  enthaelt Datenwert
                   1592 	Z=1, wenn keine Dateneingabe erfolgte bzw. 'Q' oder '-' eingegeben
                   1593 	C=1, wenn 'Q' oder '-' eingegeben (rl0 enthaelt dann 'Q' oder '-')
                   1594 	Z=0, wenn Dateneingabe erfolgte (rr2 enthaelt dann Datenwert) mit:
                   1595 	     P/V=1, wenn CR nach Datenwert,
                   1596 	     C=0,   wenn Space nach Datenwert
                   1597 	INPTR zeigt auf 2 Zeichen nach der letzten Ziffer des Datenwertes
                   1598 Fehler, wenn ungueltige Hexazahl eingegeben wurde
                   1599 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1600 
                   1601   GLOBAL
04CE               1602     RD_DATA procedure
                   1603       entry
04CE C83A          1604 	ldb	rl0, #':'
04D0 D1A1          1605 	calr	TYWR		!Ausgabe ':' auf Terminal!
04D2 D0EB          1606 	calr	RD_LINE_INBFF	!Zeile aus PTYBFF in INBFF speichern und
                   1607 				 auf Terminal ausgeben!
04D4 DFFF          1608 	calr	GET_DATA
04D6 9E08          1609 	ret
04D8               1610     end RD_DATA
                   1611 
                   1612 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1613 PROCEDURE GET_DATA
                   1614 Dateneingabe (Einlesen des naechsten Datenwertes aus Eingabepuffer INBFF)
                   1615 Input:	INPTR zeigt auf das erste auszuwertende Zeichen des Datenwertes
                   1616 	bzw. auf Space davor
                   1617 Output:	rr2  enthaelt Datenwert
                   1618 	Z=1, wenn keine Dateneingabe erfolgte bzw. 'Q' oder '-' eingegeben
                   1619 	C=1, wenn 'Q' oder '-' eingegeben (rl0 enthaelt dann 'Q' oder '-')
                   1620 	Z=0, wenn Dateneingabe erfolgte (rr2 enthaelt dann Datenwert) mit:
                   1621 	     P/V=1, wenn CR nach Datenwert,
                   1622 	     C=0,   wenn Space nach Datenwert
                   1623 	INPTR zeigt auf 2 Zeichen nach der letzten Ziffer des Datenwertes
                   1624 Fehler, wenn ungueltige Hexazahl eingegeben wurde
                   1625 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1626 
                   1627   GLOBAL
04D8               1628     GET_DATA procedure
                   1629       entry
04D8 8D28          1630 	clr	r2
04DA 8D38          1631 	clr	r3
04DC D04C          1632 	calr	GET_SIGNW	!rl0:=1. Zeichen des Datenwertes!
04DE 9E06          1633 	ret	z		!Z=1, kein Datenwert (CR)!
                   1634 
04E0 0A08  5151    1635 	cpb	rl0, #'Q'	!QUIT ? !
04E4 E603          1636 	jr	z, K_Q
04E6 0A08  2D2D    1637 	cpb	rl0, #'-'
04EA EE02          1638 	jr	nz, K_LOOP
                   1639 K_Q:
04EC 8D81          1640 	setflg	c
04EE 9E08          1641 	ret			!Z=1, C=1: 'Q' oder '-' eingegeben!
                   1642 
                   1643 K_LOOP:
04F0 D09F          1644 	calr	HTOB		!Konv. rl0 (Hexa-ASCII) --> rl0 (binaer)!
04F2 5E07  0000*   1645 	jp	c, ERROR	!keine Hexaziffer!
                   1646 
04F6 BEB8          1647 	rldb	rl0, rl3
04F8 BE38          1648 	rldb	rl0, rh3
04FA BEA8          1649 	rldb	rl0, rl2
04FC BE28          1650 	rldb	rl0, rh2	!Hexaziffer (binaer) in rr2 schieben!
04FE D06F          1651 	calr	GET_CHR		!rl0:=naechstes Zeichen aus INBFF!
0500 EE02          1652 	jr	nz, K_1		!kein CR!
                   1653 
0502 8D11          1654 	setflg	p, v
0504 E804          1655 	jr	K_END		!Z=0, P/V=1, wenn CR nach Datenwert!
                   1656 K_1:
0506 0A08  2020    1657 	cpb	rl0, #' '
050A EEF2          1658 	jr	nz, K_LOOP	!naechste Ziffer des Datenwertes!
                   1659 
050C 8D83          1660 	resflg	c		!Z=0, C=1, wenn Space nach Datenwert!
                   1661 K_END:
050E 8D43          1662 	resflg	z
0510 9E08          1663 	ret	
0512               1664     end GET_DATA
                   1665 
                   1666 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1667 PROCEDURE WR_R5_RDDATA
                   1668 Eintragung des ASCII-konvertierten Inhaltes von r5 in Ausgabepuffer (OUTBFF);
                   1669 Ausgabe des Ausgabepuffers auf Terminal; Ausgabe ':'; Eingabe des Datenwertes
                   1670 Input:	r5 - Adresse
                   1671 Output:	siehe Prozedur RD_DATA
                   1672 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1673 
                   1674   GLOBAL
0512               1675     WR_R5_RDDATA procedure
                   1676       entry
0512 D09C          1677 	calr	BTOH16		!Eintragung r5 (ASCII) in OUTBFF!
0514 6900  0000*   1678 	inc	OUTPTR, #1	!1 Leerzeichen!
0518 DFFF          1679 	calr	WR_OBF_RDDATA
051A 9E08          1680 	ret
051C               1681     end WR_R5_RDDATA
                   1682 
                   1683 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1684 PROCEDURE WR_OBF_RDDATA
                   1685 Ausgabe des Ausgabepuffers auf Terminal; Ausgabe ':'; Eingabe des Datenwertes
                   1686 Output:	siehe Prozedur RD_DATA
                   1687 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1688 
                   1689   GLOBAL
051C               1690     WR_OBF_RDDATA procedure
                   1691       entry
051C D0D4          1692 	calr	WR_OUTBFF	!Ausgabe Inhalt OUTBFF!
051E D029          1693 	calr	RD_DATA		!AUSGABE ':' + EINGABE NEUER INHALT!
0520 9E08          1694 	ret
0522               1695     end WR_OBF_RDDATA
                   1696 
                   1697 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1698 PROCEDURE PUT_CHR
                   1699 Eintragung eines Zeichens in Ausgabepuffer (OUTBFF)
                   1700 Input: rl1 - einzutragendes Zeichen
                   1701 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1702 
                   1703   GLOBAL
0522               1704     PUT_CHR procedure
                   1705       entry
0522 6102  0000*   1706 	ld	r2, OUTPTR
0526 6E29  0000*   1707 	ldb	OUTBFF(r2), rl1
052A 6900  0000*   1708 	inc	OUTPTR, #1
052E 9E08          1709 	ret	
0530               1710     end PUT_CHR
                   1711 
                   1712 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1713 PROCEDURE PUT_3C
                   1714 Eintragung des Zeichens '<' in Ausgabepuffer (OUTBFF)
                   1715 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1716 
                   1717   GLOBAL
0530               1718     PUT_3C procedure
                   1719       entry
0530 2101  3C20    1720 	ld	r1, #'< '
0534 DFFF          1721 	calr	PUT_1CHR
0536 9E08          1722 	ret
0538               1723     end PUT_3C
                   1724 
                   1725 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1726 PROCEDURE PUT_1CHR
                   1727 Eintragung eines Zeichens in Ausgabepuffer (OUTBFF)
                   1728 Input: r1 - Zeichenkette aus 'Zeichen, Space'
                   1729 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1730 
                   1731   INTERNAL
0538               1732     PUT_1CHR procedure
                   1733       entry
0538 DFFD          1734 	calr	PUT_2CHR	!2 ZEICHEN IN DEN OUTPUT_PUFFER LADEN!
053A 6B00  0000*   1735 	dec	OUTPTR, #1	!PUFFERLAENGE DEKREMENTIEREN!
053E 9E08          1736 	ret	
0540               1737     end PUT_1CHR
                   1738 
                   1739 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1740 PROCEDURE PUT_2CHR
                   1741 2 Zeichen in Ausgabepuffer (OUTBFF) eintragen
                   1742 Input:	rh1 - 1. Zeichen
                   1743 	rl1 - 2. Zeichen
                   1744 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1745 
                   1746   GLOBAL
0540               1747     PUT_2CHR procedure
                   1748       entry
0540 93F4          1749 	push	@r15, r4
0542 6104  0000*   1750 	ld	r4, OUTPTR
0546 6E41  0000*   1751 	ldb	OUTBFF(r4), rh1
054A A940          1752 	inc	r4, #1
054C 6E49  0000*   1753 	ldb	OUTBFF(r4), rl1
0550 6901  0000*   1754 	inc	OUTPTR, #%02
0554 97F4          1755 	pop	r4, @r15
0556 9E08          1756 	ret	
0558               1757     end PUT_2CHR
                   1758 
                   1759 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1760 PROCEDURE PUT_SEGNR
                   1761 Konvertierung der Segmentnummer in HEXA-ASCII-Zahl (xx);
                   1762 Eintragung von '<xx>' in Ausgabepuffer OUTBFF
                   1763 Input: rl5 - Segmentnummer (binaer)
                   1764 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1765 
                   1766   GLOBAL
0558               1767     PUT_SEGNR PROCEDURE
                   1768       ENTRY
0558 D015          1769 	calr	PUT_3C		!Zeichen '<' in OUTBFF eintragen!
055A DFFF          1770 	calr	PUT_SGNR
055C 9E08          1771 	ret
055E               1772     end PUT_SEGNR		!Weiterlauf bei PUT_SGNR!
                   1773 
                   1774 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1775 PROCEDURE PUT_SGNR
                   1776 Konvertierung der Segmentnummer in HEXA-ASCII-Zahl (xx);
                   1777 Eintragung von 'xx>' in Ausgabepuffer OUTBFF
                   1778 Input: rl5 - Segmentnummer (binaer)
                   1779 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1780 
                   1781   GLOBAL
055E               1782     PUT_SGNR PROCEDURE
                   1783       ENTRY
055E A2D7          1784 	resb	rl5, #%07
0560 D0BF          1785 	calr	BTOH8		!Segmentnummer in OUTBFF eintragen!
0562 2101  3E20    1786 	ld	r1, #'> '
0566 D018          1787 	calr	PUT_1CHR	!Zeichen '>' in OUTBFF eintragen!
0568 9E08          1788 	ret
056A               1789     end PUT_SGNR
                   1790 
                   1791 end p_term
                   1792 

   0 errors
Assembly complete
