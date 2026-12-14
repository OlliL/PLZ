

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4   P8000-Firmware		       (C) ZFT/KEAW Abt. Basissoftware - 1987
                      5   U8000-Softwaremonitor (MON16)        Modul: p_gesa
                      6 
                      7   Bearbeiter:	J. Zabel
                      8   Datum:	16.11.1987
                      9   Version:	3.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_gesa
                     16 ------------------------------
                     17 Dieser Modul umfasst Programme  fuer die Arbeit mit der
                     18 8-Bit-/16-Bit-Koppelschnittstelle (PIO-Schnittstelle) - 
                     19 (Monitorroutinen GE, S, Q, QRES und den Floppytreiber fuer blockorientierte
                     20  Disketten)
                     21 
                     22 Weiterhin umfasst dieser Modul Monitorroutinen fuer die Dateiarbeit mit
                     23 einem lokalen System - (RGE, RS, RQ).
                     24 Dazu ist ein entsprechender serieller Kanal (SI) des lokalen Systems mit dem
                     25 Systemterminalein-/-ausgang des P8000 zu verbinden. Auf dem lokalen System
                     26 muss ein entsprechendes "remote"-Programm laufen.
                     27 
                     28 I-------I                           I----------------I             I----------I
                     29 I P8000 I(T) ------------------ (SI)I lokales System I(T) -------- I Terminal I
                     30 I-------I                           I----------------I             I----------I
                     31 
                     32 (T) - Terminalein-/-ausgang
                     33 
                     34 Prozeduren
                     35 ----------
                     36 GET
                     37 SAVE
                     38 QUIT8
                     39 QUIT8_RESET
                     40 
                     41 FLOPPY
                     42 
                     43 RM_GET
                     44 RM_SAVE
                     45 RM_QUIT
                     46 ==============================================================================!
                     47 
                     48 
                     49 p_gesa module
                     50 
                     51 $SECTION PROM
                     52 
                     53 !anfang mon16.include!
                     54 !******************************************************************************
                     55 allgemeine Vereinbarungen (Stand: 16.11.1987)
                     56 ******************************************************************************!
                     57 
                     58 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     59 externe Prozeduren und Marken
                     60 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     61 
                     62   EXTERNAL
                     63 !INIT_CTC0_0		procedure		 Modul p_init!
                     64 INIT_CTC0_1		procedure		!Modul p_init!
                     65 !INIT_SIO0_A		procedure		 Modul p_init!
                     66 INIT_SIO0_B		procedure		!Modul p_init!
                     67 CMDLOP			procedure		!Modul p_init!
                     68 ERROR			procedure		!Modul p_init!
                     69 NMI_INT			procedure		!Modul p_init!
                     70 
                     71 PTY_INT			procedure		!Modul p_term!
                     72 PTY_ERR			procedure		!Modul p_term!
                     73 KOPPEL_INT		procedure		!Modul p_term!
                     74 INCPTR			procedure		!Modul p_term!
                     75 TYRD			procedure		!Modul p_term!
                     76 TYWR			procedure		!Modul p_term!
                     77 TYRD_UDOS_INT		procedure		!Modul p_term!
                     78 TYRD_UDOS_POL		procedure		!Modul p_term!
                     79 TYWR_UDOS_INT		procedure		!Modul p_term!
                     80 TYWR_UDOS_POL		procedure		!Modul p_term!
                     81 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     82 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     83 KP_OUTB			procedure		!Modul p_term!
                     84 KP_INB			procedure		!Modul p_term!
                     85 RD_LINE_BFF		procedure		!Modul p_term!
                     86 RD_LINE_INBFF		procedure		!Modul p_term!
                     87 WR_CRLF			procedure		!Modul p_term!
                     88 WR_MSG			procedure		!Modul p_term!
                     89 WR_OUTBFF_CR		procedure		!Modul p_term!
                     90 WR_OUTBFF		procedure		!Modul p_term!
                     91 HTOB			procedure		!Modul p_term!
                     92 BTOH16			procedure		!Modul p_term!
                     93 BTOH8			procedure		!Modul p_term!
                     94 GET_CHR			procedure		!Modul p_term!
                     95 GET_SIGN		procedure		!Modul p_term!
                     96 GET_SIGNW		procedure		!Modul p_term!
                     97 GET_SGNR		procedure		!Modul p_term!
                     98 GET_HEXZ		procedure		!Modul p_term!
                     99 GET_ADR			procedure		!Modul p_term!
                    100 GET_PAR			procedure		!Modul p_term!
                    101 RD_DATA			procedure		!Modul p_term!
                    102 GET_DATA		procedure		!Modul p_term!
                    103 WR_R5_RDDATA		procedure		!Modul p_term!
                    104 WR_OBF_RDDATA		procedure		!Modul p_term!
                    105 PUT_CHR			procedure		!Modul p_term!
                    106 PUT_3C			procedure		!Modul p_term!
                    107 PUT_2CHR		procedure		!Modul p_term!
                    108 PUT_SEGNR		procedure		!Modul p_term!
                    109 PUT_SGNR		procedure		!Modul p_term!
                    110 
                    111 DISPLAY			procedure		!Modul p_comm!
                    112 COMPARE			procedure		!Modul p_comm!
                    113 FILL			procedure		!Modul p_comm!
                    114 MOVE			procedure		!Modul p_comm!
                    115 PORT_READ		procedure		!Modul p_comm!
                    116 PORT_WRITE		procedure		!Modul p_comm!
                    117 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    118 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    119 HARD_DISK_READ		procedure		!Modul p_comm!
                    120 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    121 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    122 FLOPPY_READ		procedure		!Modul p_comm!
                    123 FLOPPY_WRITE		procedure		!Modul p_comm!
                    124 
                    125 REGISTER		procedure		!Modul p_brk!
                    126 SAVREG			procedure		!Modul p_brk!
                    127 BREAK			procedure		!Modul p_brk!
                    128 GO			procedure		!Modul p_brk!
                    129 GO_NXT			procedure		!Modul p_brk!
                    130 NEXT			procedure		!Modul p_brk!
                    131 RETI_CTC0_3		procedure		!Modul p_brk!
                    132 
                    133 TEST_			procedure		!Modul p_test!
                    134 
                    135 GET			procedure		!Modul p_gesa!
                    136 SAVE			procedure		!Modul p_gesa!
                    137 QUIT8			procedure		!Modul p_gesa!
                    138 QUIT8_RESET		procedure		!Modul p_gesa!
                    139 FLOPPY			procedure		!Modul p.gesa!
                    140 RM_GET			procedure		!Modul p_gesa!
                    141 RM_SAVE			procedure		!Modul p_gesa!
                    142 RM_QUIT			procedure		!Modul p_gesa!
                    143 
                    144 OS_BOOT			procedure		!Modul p_boot!
                    145 AUTOBOOT		procedure		!Modul p_boot!
                    146 
                    147 DISK			procedure		!Modul p_disk!
                    148 
                    149 !
                    150 QUIT			procedure		Modul p_ldsd
                    151 LOAD			procedure		Modul p_ldsd
                    152 MCZ_INT			procedure		Modul p_ldsd
                    153 MCZ_ERR			procedure		Modul p_ldsd
                    154 TYWR_MCZ		procedure		Modul p_ldsd
                    155 WOCF_MCZ		procedure		Modul p_ldsd
                    156 SEND			procedure		Modul p_ldsd
                    157 !
                    158 
                    159 MON16_1H		word			!Modul p.crc!
                    160 N_MON16_1H		word			!Modul p.crc!
                    161 MON16_1L		word			!Modul p.crc!
                    162 N_MON16_1L		word			!Modul p.crc!
                    163 MON16_2H		word			!Modul p.crc!
                    164 N_MON16_2H		word			!Modul p.crc!
                    165 MON16_2L		word			!Modul p.crc!
                    166 N_MON16_2L		word			!Modul p.crc!
                    167 
                    168 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    169 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    170 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    171 
                    172   EXTERNAL
                    173 RAM_ANF		ARRAY [%10 WORD]
                    174 NSP_OFF		WORD
                    175 		ARRAY [%3F WORD]	!Stackbereich!
                    176 STACK		WORD
                    177 		ARRAY [4 WORD]
                    178 _numterm	WORD 			!Anzahl der Terminals!
                    179 PTYPORT		BYTE			!Terminalkanal:
                    180 					 00 - SIO0_B (16-Bit-Teil)
                    181 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    182 					      Koppelschnittstelle!
                    183 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    184 					 betrieb ueber Koppelschnittstelle:
                    185 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    186 									leer
                    187 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    188 								  nicht leer!
                    189 		BYTE
                    190 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    191 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    192 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    193 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    194 					 gesteuerte Eingabe vom Terminal-
                    195 					 kanal!
                    196 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
                    197 MAXLEN		WORD			!maximale Zeilenlaenge!
                    198 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    199 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    200 		                         (Pufferlaenge)!
                    201 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    202 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    203 					 (naechster freier Platz)!
                    204 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    205 					 (naechstes auszulesende Zeichen)!
                    206 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    207 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    208 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    209 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    210 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    211 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    212 W23B4		WORD
                    213 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    214 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    215 					 schreibenden PORT-Datenwert!	
                    216 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    217 		WORD			!unbenutzt!
                    218 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    219 SVSTK		LONG
                    220 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    221 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    222 FCW_		WORD			!FCW im Registerrettungsbereich!
                    223 RF_CTR		WORD			!Merker: Refresh Control Register!
                    224 N4_		WORD			!Normalstack R14!
                    225 N5_		WORD			!Normalstack R15!
                    226 PS_		WORD			!Program-Status-Area Segment!
                    227 PO_	 	WORD			!Program-Status-Area Offset!
                    228 		WORD			!unbenutzt!
                    229 !Flags!
                    230 FLAG0	BYTE
                    231 FLAG1	BYTE
                    232 !Variablen (initialisiert bei Systemstart)!
                    233 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    234 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    235 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    236 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    237 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    238 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    239 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    240 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    241 PROMT	WORD		!Promt-Zeichen (%2000)!
                    242 !---------------------------------------------------!
                    243 !Program Status Area (initialisiert bei Systemstart)!
                    244 PSAREA
                    245 !		                    ID    FCW   PCSEG PCOFF!
                    246 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    247 		               RESERVED!
                    248 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    249 		               UNIMLEMENTED INSTRUCTIONS!
                    250 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    251 		               PRIVILEGED INSTRUCTIONS!
                    252 PSA_SC		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    253 		               SYSTEM_CALL INSTRUCTIONS!
                    254 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    255 		               SEGMENT TRAP!
                    256 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    257 		               NONMASKABLE INTERRUPT
                    258 		               (AUTOBOOT vor erster Terminaleingabe;
                    259 		                NMI_INT nach erster Terminaleingabe)!
                    260 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    261 		               NONVECTORED INTERRUPT!
                    262 ! VECTORED INTERRUPT!
                    263 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    264 		               VECTORED INTERRUPT (ID, FCW)!
                    265 ! VI - Sprung-Tabelle (128 Eintraege) !
                    266 !		                    SEG   OFFSET!
                    267 !CTC0!
                    268 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    269 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    270 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    271 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    272 		               fuer GO bzw. NEXT!
                    273 !PIO1!
                    274 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    275 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    276 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    277 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    278 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    279 !SIO0!
                    280 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    281 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    282 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    283 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    284 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    285 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    286 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    287 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    288 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_INT)
                    289 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    290 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_ERR)
                    291 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    292 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    293 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    294 !---------------------------------------------------!
                    295  
                    296 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    297 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    298 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    299 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    300 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    301 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    302 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    303 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    304 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    305 ERR_CNT		WORD	!Fehlerzaehler!
                    306 ERR_WDC		WORD	!Fehlerzaehler fuer WDC-Test!
                    307 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    308 REM_PARNMI	WORD	!Merker: Paritaets-NMI aufgetreten
                    309 		                 (%0000-->nein / %FFFF-->ja)!
                    310 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    311 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    312 REM_MMU1	WORD
                    313 REM_MMU2	WORD
                    314 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    315 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    316 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    317 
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
                    346 !
                    347 SC_WOCF_MCZ		:= %18		Modul p.ldsd
                    348 SC_TYWR_MCZ		:= %1A		Modul p.ldsd
                    349 !
                    350 SC_CMDLOP		:= %1C		!Modul p.init!
                    351 SC_DISK			:= %1E		!Modul p.disk!
                    352 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    353 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    354 SC_FLOPPY		:= %24		!Modul p.gesa!
                    355 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    356 
                    357 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    358 spezielle ASCII-Zeichen
                    359 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    360 
                    361   CONSTANT
                    362 SOH	:= %01
                    363 STX	:= %02
                    364 ETX	:= %03
                    365 EOT	:= %04
                    366 ACK	:= %06
                    367 BEL	:= %07
                    368 BS	:= %08
                    369 LF	:= %0A
                    370 CR	:= %0D
                    371 NAK	:= %15
                    372 CAN	:= %18
                    373 ESC	:= %1B
                    374 
                    375 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    376 Hardwareadressen
                    377 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    378 
                    379   CONSTANT
                    380 
                    381 !8-Bit-Teil!
                    382 
                    383 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    384 SIO0C_B_8	:= %27
                    385 
                    386 !16-Bit-Teil!
                    387 
                    388 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    389 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    390 SIO0D_A	:= SIO0 + 0
                    391 SIO0D_B	:= SIO0 + 2
                    392 SIO0C_A	:= SIO0 + 4
                    393 SIO0C_B	:= SIO0 + 6
                    394 
                    395 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    396 			 Kanal B (XB4/TTY7): unbenutzt!
                    397 SIO1D_A	:= SIO1 + 0
                    398 SIO1D_B	:= SIO1 + 2
                    399 SIO1C_A	:= SIO1 + 4
                    400 SIO1C_B	:= SIO1 + 6
                    401 
                    402 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    403 			 fuer Terminal und Kommandos "GE", "S", 
                    404 			 "Q", "QRES", "O U" und Floppytreiber
                    405 			 Kanal A: Datenausgabe
                    406 			 Kanal B: Statusausgabe/Steuerport!
                    407 PIO0D_A	:= PIO0 + 0
                    408 PIO0D_B	:= PIO0 + 2
                    409 PIO0C_A	:= PIO0 + 4
                    410 PIO0C_B	:= PIO0 + 6
                    411 
                    412 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    413 			 fuer Terminal und Kommandos "GE", "S",
                    414 			 "Q", "QRES", "O U" und Floppytreiber
                    415                          Kanal A: Dateneingabe
                    416 			 Kanal B: Statuseingabe/Steuerport!
                    417 PIO1D_A	:= PIO1 + 0
                    418 PIO1D_B	:= PIO1 + 2
                    419 PIO1C_A	:= PIO1 + 4
                    420 PIO1C_B	:= PIO1 + 6
                    421 
                    422 PIO2	:= %FFA1	!(XB5): Winchester
                    423                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    424 PIO2D_A	:= PIO2 + 0
                    425 PIO2D_B	:= PIO2 + 2
                    426 PIO2C_A	:= PIO2 + 4
                    427 PIO2C_B	:= PIO2 + 6
                    428 
                    429 CTC0	:= %FFA9
                    430 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    431 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    432 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    433 CTC0_3	:= CTC0 + 6	! Next !
                    434 
                    435 CTC1	:= %FFB1
                    436 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    437 CTC1_1	:= CTC1 + 2
                    438 CTC1_2	:= CTC1 + 4
                    439 CTC1_3	:= CTC1 + 6
                    440 
                    441 S_BNK	:= %FFC1	!SWITCH-BANK:
                    442 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    443 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    444 				=1 - Monitor PROM+RAM ausschalten
                    445 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    446 			 Bit 2: Seg. Usr.
                    447 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    448                                      Paritaetsfehler loeschen
                    449                                 =1 - Paritaetspruefung eingeschaltet
                    450 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    451 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    452 
                    453 SBREAK	:= %FFC9	!System Break Register!
                    454 NBREAK	:= %FFD1	!Normal Break Register!
                    455 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
                    456 
                    457 ALL_MMU	  := %F0
                    458 STACK_MMU := %F6
                    459 DATA_MMU  := %FA
                    460 CODE_MMU  := %FC
                    461 
                    462 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    463 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    464 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    465 (INT8-Bit jeweils = 0)
                    466 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    467 
                    468   CONSTANT
                    469 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    470 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    471 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    472 
                    473 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    474 			 bzw. eines Blocktransfers von/zu UDOS!
                    475 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    476 
                    477 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    478 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    479 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    480 (INT16-Bit jeweils = 0)
                    481 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    482 
                    483   CONSTANT
                    484 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    485 
                    486 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    487 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    488 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    489 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    490 
                    491 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    492 			 bzw. eines Blocktransfers von/zu UDOS!
                    493 !ende mon16.include!
                    494 
                    495 !******************************************************************************
                    496 modulspezifische Vereinbarungen
                    497 ******************************************************************************!
                    498 
                    499   CONSTANT
                    500 FILETYP		:= %05	!binary file/mit Uebertragung des Dateidescriptors!
                    501 BLOCKLEN	:= %40	!Laenge eines Blockes bei SAVE!
                    502 
                    503   INTERNAL
0000 0017           504 TXT_ILA
                    505 	WORD	:= 23
0002 49  4E  43     506 	ARRAY [* BYTE] := 'INCORRECT LOAD ADDRESS%0D'
0005 4F  52  52  
0008 45  43  54  
000B 20  4C  4F  
000E 41  44  20  
0011 41  44  44  
0014 52  45  53  
0017 53  0D  
001A 0006           507 TXT_ABO
                    508 	WORD	:= 6
001C 41  42  4F     509 	ARRAY [* BYTE] := 'ABORT%0D'
001F 52  54  0D  
0022 000C           510 TXT_EPNT
                    511 	WORD	:= 12
0024 45  4E  54     512 	ARRAY [* BYTE] := 'ENTRY POINT '
0027 52  59  20  
002A 50  4F  49  
002D 4E  54  20  
                    513 
                    514 
                    515 !******************************************************************************
                    516 Prozeduren
                    517 ******************************************************************************!
                    518 
                    519 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    520 PROCEDURE GET
                    521 GET-Routine "8-Bit-Teil" (Monitorkommando)
                    522 Laden einer UDOS-Procedure-Datei (von 8-Bit-Teil) in RAM
                    523 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    524 
                    525 Kommandoeingabe: GE filename [<segnr>]
                    526 		    (Dateiname Segmentnummer(implizit PC_SEG))
                    527 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    528 
                    529   GLOBAL
0030                530     GET procedure
                    531       entry
0030 4C01  0000*    532 	cpb	PTYPORT, #%02	!8-Bit-Teil aktiv und UDOS verfuegbar?!
0034 0202  
0036 5E0E  0000*    533 	jp	nz, ERROR	!nein --> Kommando nicht ausfuehrbar!
                    534 
003A 4D08  0000*    535 	clr	COUNT_UDOS
003E 4D08  0000*    536 	clr	INPTR_UDOS
0042 4D08  0000*    537 	clr	OUTPTR_UDOS
                    538 
                    539 !Auswertung der eingegebenen Parameter!
0046 5F00  0000*    540 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
004A 5E06  0000*    541 	jp 	z, ERROR	!kein Dateinamen angegeben!
004E 6102  0000*    542 	ld	r2, INPTR
0052 AB20           543 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
0054 7622  0000*    544 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
0058 6F02  0000*    545 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                    546 
005C 53F0  0000*    547 	push	@r15, PC_SEG
0060 5F00  0000*    548 	call	GET_SIGN	!rl0 := 1. Zeichen der Segmentangabe ('<')!
0064 5F00  0000*    549 	call	GET_SGNR	!r2 := Segmentnummer (implizit PC_SEG)!
0068 6F02  0000*    550 	ld	PC_SEG, r2	!Segmentnummer merken!
                    551 
                    552 !Startmeldung an 8-Bit-Teil senden (Datenbyte: "S")!
006C C853           553 	ldb	rl0, #'S'	!Datenbyte: 8-Bit-Teil soll Datei senden!
006E 7F22           554 	sc	#SC_TYWR_UDOS_INT
0070 7F20           555 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    556 !Ausgabe Filetyp an 8-Bit-Teil! 
0072 C805           557 	ldb	rl0, #FILETYP
0074 7F22           558 	sc	#SC_TYWR_UDOS_INT
0076 7F20           559 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    560 !Ausgabe Dateinamen an 8-Bit-Teil!
0078 C10A           561 	ldb	rh1, #10	!retries!
                    562 GET_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                    563 					   Dateinamen!
007A C900           564 	ldb	rl1, #0		!Checksumme init!
007C 6108  0000*    565 	ld	r8, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
0080 C802           566 	ldb	rl0, #STX	!Start of Text!
0082 7F22           567 	sc	#SC_TYWR_UDOS_INT
                    568 GET_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0084 2088           569 	ldb	rl0 ,@r8	!Zeichen von filename!
0086 A980           570 	inc	r8, #1
0088 0A08  2020     571 	cpb	rl0, #' '	!ende filename ?!
008C E606           572 	jr	z, GET_OP1	!ja!
008E 0A08  0D0D     573 	cpb	rl0, #CR	!ende filename ?!
0092 E603           574 	jr	z, GET_OP1	!ja!
0094 8889           575 	xorb	rl1, rl0	!Checksumme berechnen!
0096 7F22           576 	sc	#SC_TYWR_UDOS_INT
0098 E8F5           577 	jr	GET_OPEN2
                    578 GET_OP1:			
009A C803           579 	ldb	rl0, #ETX	!end of text!
009C 7F22           580 	sc	#SC_TYWR_UDOS_INT
009E AC98           581 	exb	rl0, rl1
00A0 7F22           582 	sc	#SC_TYWR_UDOS_INT	!Checksumme ausgeben!
00A2 7F20           583 	sc	#SC_TYRD_UDOS_INT	!Warten auf Quittung!
00A4 A2B7           584 	resb	rl3, #7
00A6 0A0B  0606     585 	cpb	rl3, #ACK
00AA E607           586 	jr	z, GET_DESCR	!filename richtig uebertragen
                    587 			 	 file vorhanden!
00AC 0A0B  1818     588 	cpb	rl3, #CAN	!Abbrechen ?!
00B0 5E06  01C0'    589 	jp	z, GET_ERROR	!ja!
00B4 F11E           590 	dbjnz	rh1, GET_OPEN1	!naechster Versuch!
00B6 5E08  01C0'    591 	jp	GET_ERROR	!Abbruch!
                    592 
                    593 !UDOS-Dateidescriptor (Laenge %80 Byte) empfangen und in INBFF abspeichern!
                    594 GET_DESCR:
00BA 2109  0000*    595 	ld	r9, #INBFF	!Speicheranfangsadresse fuer Dateidescriptor!
00BE 210B  0080     596 	ld	r11, #%80	!Laenge des Dateidescriptors!
                    597 GET_DESCR1:			!Schleife: Lesen eines Blockes!
00C2 C10A           598 	ldb	rh1, #10	!retries!
                    599 GET_DESCR2:			!Schleife: Wdhl. des Lesens eines Blockes!
00C4 C900           600 	ldb	rl1, #0		!Checksumme init!
00C6 A198           601 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
00C8 A1BA           602 	ld	r10, r11	!Wiederholung eines Blockes retten!
00CA 7F20           603 	sc	#SC_TYRD_UDOS_INT	!1. Zeichen eines Blockes!
00CC A2B7           604 	resb	rl3, #7
00CE 0A0B  0404     605 	cpb	rl3, #EOT	!Ende der Uebertragung?!
00D2 EE02           606 	jr	nz, GET_DES1	!nein!
00D4 7F20           607 	sc	#SC_TYRD_UDOS_INT	!noch 1 Zeichen im Puffer!
00D6 E87A           608 	jr	GET_END		!EOT empfangen --> ENDE!
                    609 GET_DES1:
00D8 0A0B  1818     610 	cpb	rl3, #CAN
00DC E671           611 	jr	z, GET_ERROR	!Abbruch von 8-Bit-Teil!
00DE 0A0B  0202     612 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
00E2 EE0C           613 	jr	nz, GET_DESCR4	!warten auf ETX und Uebertragung wiederholen!
00E4 7F20           614 	sc	#SC_TYRD_UDOS_INT
00E6 A0B2           615 	ldb	rh2, rl3
00E8 7F20           616 	sc	#SC_TYRD_UDOS_INT
00EA A0BA           617 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    618 GET_DESCR3:			!Scheife: Eingabe aller Daten eines Blockes!
00EC 7F20           619 	sc	#SC_TYRD_UDOS_INT	!Daten lesen!
00EE 8DB4           620 	test	r11
00F0 E603           621 	jr	z,GET_DES2	!Descriptor bereits vollst. eingelsen -->
                    622 				 ggf. restl. Daten des Blockes ignorieren!
00F2 2E9B           623 	ldb	@r9, rl3	!Datenbyte in Puffer abspeichern!
00F4 A990           624 	inc	r9, #1
00F6 ABB0           625 	dec	r11, #1		!Zaehler decr!
                    626 GET_DES2:
00F8 88B9           627 	xorb	rl1, rl3	!Checksumme berechnen!
00FA F288           628 	djnz	r2, GET_DESCR3	!naechstes Datenbyte einlesen!
                    629 GET_DESCR4:			!Schleife: Warten auf ETX!
00FC 7F20           630 	sc	#SC_TYRD_UDOS_INT
00FE A2B7           631 	resb	rl3, #7
0100 0A0B  0303     632 	cpb	rl3, #ETX
0104 EEFB           633 	jr	nz, GET_DESCR4
                    634  
0106 7F20           635 	sc	#SC_TYRD_UDOS_INT	!Checksumme!
0108 8A9B           636 	cpb	rl3, rl1	!uebertragene = berechnete ?!
010A EE05           637 	jr	nz, GET_DES3	!Fehler!
                    638  
010C 8DB4           639 	test	r11
010E E60A           640 	jr	z, GET_DESCR5	!Descriptor vollstaendig eingelesen!
0110 C806           641 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0112 7F22           642 	sc	#SC_TYWR_UDOS_INT
0114 E8D6           643 	jr	GET_DESCR1	!naechsten Block einlesen!
                    644 GET_DES3:
0116 AA10           645 	decb	rh1, #1
0118 E653           646 	jr	z, GET_ERROR	!Abbruch!
                    647  
011A A189           648 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
011C A1AB           649 	ld	r11, r10	!setzen!
011E C815           650 	ldb	rl0, #NAK	!n mal wiederholen!
0120 7F22           651 	sc	#SC_TYWR_UDOS_INT
0122 E8D0           652 	jr	GET_DESCR2	!Wiederholung der Blockuebertragung!
                    653 
                    654 GET_DESCR5:			!Test auf zulaessige Anfangsadresse!
0124 2101  0028     655 	ld	r1, #%28	!relative Adresse der Anfangsadresse im
                    656 				 Dateidescriptor!
0128 6115  0000*    657 	ld	r5, INBFF(r1)
012C ACD5           658 	exb	rh5, rl5	!r5 := Anfangsadresse fuer Dateidaten!
012E 6100  0000*    659 	ld	r0, PC_SEG
0132 A30F           660 	res	r0, #15
0134 8D04           661 	test	r0
0136 EE06           662 	jr	nz, GET_DES4	!Segmentnummer ungleich 0!
0138 0B05  8000     663 	cp	r5, #%8000	!kleinste zulaessige Dateianfangsadresse 
                    664 				 im Segment 0!
013C EF03           665 	jr	nc, GET_DES4	!zulaessig!
013E 2102  0000'    666 	ld	r2, #TXT_ILA
0142 E840           667 	jr	GET_ERROR1	!unzulaessige Anfangsadresse!
                    668 GET_DES4:
0144 C806           669 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0146 7F22           670 	sc	#SC_TYWR_UDOS_INT
                    671 
                    672 !Einlesen aller Bloecke mit den Daten der Datei! 
                    673 GET_DATEI:
0148 A159           674 	ld	r9, r5		!r9 := Anfangsadresse fuer Dateidaten!
                    675 GET_DATEI1:			!Schleife: Lesen eines Blockes!
014A C10A           676 	ldb	rh1, #10	!retries!
                    677 GET_DATEI2:			!Schleife: Wdhl. des Lesens eines Blockes!
014C C900           678 	ldb	 rl1, #0	!Checksumme init!
014E A198           679 	ld	r8, r9		!Buffer Pointer retten!
0150 7F20           680 	sc	#SC_TYRD_UDOS_INT
0152 A2B7           681 	resb	rl3, #7
0154 0A0B  0404     682 	cpb	rl3, #EOT	!Ende der Uebertragung?!
0158 EE02           683 	jr	nz, GET_DAT1	!nein!
015A 7F20           684 	sc	#SC_TYRD_UDOS_INT	!noch 1 Zeichen im Puffer!
015C E826           685 	jr	GET_EPNT	!file geladen!
                    686 GET_DAT1:
015E 0A0B  1818     687 	cpb	rl3, #CAN
0162 E62E           688 	jr	z, GET_ERROR	!Abbruch von 8-Bit-Teil!
0164 0A0B  0202     689 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
0168 EE0F           690 	jr	nz, GET_DATEI4	!warten auf ETX und Uebertragung wiederholen!
016A 7F20           691 	sc	#SC_TYRD_UDOS_INT
016C A0B2           692 	ldb	rh2, rl3
016E 7F20           693 	sc	#SC_TYRD_UDOS_INT
0170 A0BA           694 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    695 GET_DATEI3:			!Scheife: Eingabe aller Daten eines Blockes!
0172 7F20           696 	sc	#SC_TYRD_UDOS_INT	!Daten lesen!
0174 93F8           697 	push	@r15, r8
0176 6108  0000*    698 	ld	r8, PC_SEG
017A 7F01           699 	sc	#SC_SEGV
017C 2E8B           700 	ldb	@r8, rl3	!Datenbyte in Speicher schreiben (segmentiert)!
017E 7F02           701 	sc	#SC_NSEGV
0180 97F8           702 	pop	r8, @r15
0182 A990           703 	inc	r9, #1
0184 88B9           704 	xorb	rl1, rl3	!Checksumme berechnen!
0186 F28B           705 	djnz	r2, GET_DATEI3
                    706 GET_DATEI4:			!Schleife: Warten auf ETX!
0188 7F20           707 	sc	#SC_TYRD_UDOS_INT
018A A2B7           708 	resb	rl3, #7
018C 0A0B  0303     709 	cpb	rl3, #ETX
0190 EEFB           710 	jr	nz, GET_DATEI4
                    711  
0192 7F20           712 	sc	#SC_TYRD_UDOS_INT	!Checksumme!
0194 8A9B           713 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0196 EE03           714 	jr	nz, GET_DAT3	!Fehler!
                    715  
0198 C806           716 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
019A 7F22           717 	sc	#SC_TYWR_UDOS_INT
019C E8D6           718 	jr	GET_DATEI1	!und naechsten Block einlesen!
                    719 GET_DAT3:
019E AA10           720 	decb	rh1, #1
01A0 E60F           721 	jr	z, GET_ERROR	!Abbruch!
                    722  
01A2 A189           723 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
01A4 C815           724 	ldb	rl0, #NAK	!n mal wiederholen!
01A6 7F22           725 	sc	#SC_TYWR_UDOS_INT
01A8 E8D1           726 	jr	GET_DATEI2	!Wiederholung der Blockuebertragung!
                    727 
                    728 !Ausgabe des ENTRY POINT!
                    729 GET_EPNT:
01AA 2102  0022'    730 	ld	r2, #TXT_EPNT
01AE 7F0C           731 	sc	#SC_WR_MSG	!Textausgabe!
01B0 2101  0014     732 	ld	r1, #%14	!relat. Adr. des Entry Point im Descriptor!
01B4 6115  0000*    733 	ld	r5, INBFF(r1)	
01B8 ACD5           734 	exb	rh5, rl5	!r5 := ENTRY POINT!
01BA 7F0E           735 	sc	#SC_BTOH16
01BC 7F10           736 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Entry Point!
01BE E806           737 	jr	GET_END
                    738 
                    739 !Uebertragungsfehler! 
                    740 GET_ERROR:
01C0 2102  001A'    741 	ld	r2, #TXT_ABO
                    742 GET_ERROR1:
01C4 7F0C           743 	sc	#SC_WR_MSG	!Textausgabe!
01C6 C818           744 	ldb	rl0, #CAN	!Abbruch senden!
01C8 7F22           745 	sc	#SC_TYWR_UDOS_INT
01CA 7F20           746 	sc	#SC_TYRD_UDOS_INT
                    747 
                    748 !Ende!
                    749 GET_END:
01CC 57F0  0000*    750 	pop	PC_SEG, @r15
01D0 9E08           751 	ret
01D2                752     end GET
                    753 
                    754 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    755 PROCEDURE SAVE
                    756 SAVE-Routine "8-Bit-Teil" (Monitorkommando)
                    757 Abspeichern eines Speicherinhaltes als UDOS-Procedure-Datei (8-Bit-Teil)
                    758 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    759 
                    760 Kommandoeingabe: S filename [<segnr>]offset1 offset2 [E=Entry_point]
                    761 							[RL=Record_length]
                    762 		   (Dateiname Anfangsadresse Endadresse Eintrittspunkt
                    763 							     Recordlaenge)
                    764 		   (Segmentnummer implizit PC_SEG,
                    765 		    Eintrittspunkt implizit Anfangsadresse,
                    766 		    Recordlaenge implizit %100)
                    767 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    768 
                    769   GLOBAL
01D2                770     SAVE procedure
                    771       entry
01D2 4C01  0000*    772 	cpb	PTYPORT, #%02	!8-Bit-Teil aktiv und UDOS verfuegbar?!
01D6 0202  
01D8 5E0E  0000*    773 	jp	nz, ERROR	!nein --> Kommando nicht ausfuehrbar!
                    774 
01DC 4D08  0000*    775 	clr	COUNT_UDOS
01E0 4D08  0000*    776 	clr	INPTR_UDOS
01E4 4D08  0000*    777 	clr	OUTPTR_UDOS
                    778 
                    779 !Auswertung der eingegebenen Parameter!
                    780 ! PC_SEG := Anfangsadresse (Segmentnummer)
                    781   r9     := Anfangsadresse (Offset)
                    782   r11    := Bytezahl
                    783   r10    := Entry Point
                    784   r13    := Record Length!
01E8 5F00  0000*    785 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
01EC 5E06  0000*    786 	jp 	z, ERROR	!kein Dateinamen angegeben!
01F0 6102  0000*    787 	ld	r2, INPTR
01F4 AB20           788 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
01F6 7622  0000*    789 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
01FA 6F02  0000*    790 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                    791 
01FE 5F00  0000*    792 	call	GET_SIGN	!rl0 := 1. Zeichen der Anfangsadresse!
0202 5E06  0000*    793 	jp	z, ERROR	!keine Anfangsadresse angegeben!
0206 5F00  0000*    794 	call	GET_ADR		!rr2 := angegebene Anfangsadresse / 
                    795 				 rl0 := 1. Zeichen der Endadresse!
020A 9428           796 	ldl	rr8, rr2	!rr8 := angegebene Anfangsadresse!
020C 5E06  0000*    797 	jp	z, ERROR	!keine Offsetadresse oder kein weiterer
                    798 				 Parameter angegeben!
                    799 
0210 5F00  0000*    800 	call	GET_ADR		!r3 := angegebene Endadresse /
                    801 			   	 rl0 := 1. Zeichen des naechsten Parameters!
0214 8C01           802 	ldctlb	rh0, FLAGS	!Stand Z-Flag retten!
0216 8393           803 	sub	r3,r9
0218 5E07  0000*    804 	jp	c, ERROR	!Endadresse < Anfangsadresse!
021C A930           805 	inc	r3	
021E A13B           806 	ld	r11, r3		!r11:=Bytezahl!
0220 A19A           807 	ld	r10, r9		!impliziter Wert fuer Entry Point = Anf.-Adr.!
0222 210D  0100     808 	ld	r13, #%100	!impliziter Wert fuer Record length!
0226 A606           809 	bitb	rh0, #6		!Z-Flag testen!
0228 EE28           810 	jr	nz, SAVE_PAR2	!kein weiterer Parameter angegeben!
                    811 
022A 0A08  4545     812 	cpb	rl0, #'E'
022E EE0E           813 	jr	nz, SAVE_PAR1	!keine Entry Point-Angabe!
0230 5F00  0000*    814 	call	GET_CHR
0234 0A08  3D3D     815 	cpb	rl0, #'='
0238 5E0E  0000*    816 	jp	nz, ERROR	!falsche Entry Point-Angabe!
023C 5F00  0000*    817 	call	GET_SIGNW	!rl0:=1. Zeichen der Entry Point-Adresse!
0240 5E06  0000*    818 	jp	z, ERROR	!keine Entry Point-Adresse angegeben (CR)!
0244 5F00  0000*    819 	call	GET_HEXZ	!r3 := angegebener Entry Point,
                    820 				 rl0 := 1. Zeichen der Record Length-Angabe!
0248 A13A           821 	ld	r10, r3         !r10 := angegebener Entry Point!
024A E617           822 	jr	z, SAVE_PAR2	!keine Recordlaenge angegeben!
                    823 SAVE_PAR1:
024C 0A08  5252     824 	cpb	rl0, #'R'
0250 5E0E  0000*    825 	jp	nz, ERROR	!keine Record Length-Angabe!
0254 5F00  0000*    826 	call	GET_CHR
0258 0A08  4C4C     827 	cpb	rl0, #'L'
025C 5E0E  0000*    828 	jp	nz, ERROR	!falsche Record Length-Angabe!
0260 5F00  0000*    829 	call	GET_CHR
0264 0A08  3D3D     830 	cpb	rl0, #'='
0268 5E0E  0000*    831 	jp	nz, ERROR	!falsche Record Length-Angabe!
026C 5F00  0000*    832 	call	GET_SIGNW	!rl0:=1. Zeichen der Recordlaengenzahl!
0270 5E06  0000*    833 	jp	z, ERROR	!keine Recordlaengenzahl angegeben (CR)!
0274 5F00  0000*    834 	call	GET_HEXZ	!r3 := angegebener Recordlaenge!
0278 A13D           835 	ld	r13, r3         !r13 := angegebene Recordlaenge!
                    836 SAVE_PAR2:
027A 53F0  0000*    837 	push	@r15, PC_SEG
027E 6F08  0000*    838 	ld	PC_SEG, r8	!Segmentnummer merken!
                    839 
                    840 !Startmeldung an 8-Bit-Teil senden (Datenbyte: "L")!
0282 C84C           841 	ldb	rl0, #'L'	!Datenbyte: 8-Bit-Teil soll Datei empfangen!
0284 7F22           842 	sc	#SC_TYWR_UDOS_INT
0286 7F20           843 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    844 !Ausgabe Filetyp an 8-Bit-Teil! 
0288 C805           845 	ldb	rl0, #FILETYP
028A 7F22           846 	sc	#SC_TYWR_UDOS_INT
028C 7F20           847 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    848 !Ausgabe Dateinamen an 8-Bit-Teil!
028E C10A           849 	ldb	rh1, #10	!retries!
                    850 SAVE_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                    851 					   Dateinamen!
0290 C900           852 	ldb	rl1, #0		!Checksumme init!
0292 610C  0000*    853 	ld	r12, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
0296 C802           854 	ldb	rl0, #STX	!Start of Text!
0298 7F22           855 	sc	#SC_TYWR_UDOS_INT
                    856 SAVE_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
029A 20C8           857 	ldb	rl0 ,@r12	!Zeichen von filename!
029C A9C0           858 	inc	r12, #1
029E 0A08  2020     859 	cpb	rl0, #' '	!ende filename ?!
02A2 E606           860 	jr	z, SAVE_OP1	!ja!
02A4 0A08  0D0D     861 	cpb	rl0, #CR	!ende filename ?!
02A8 E603           862 	jr	z, SAVE_OP1	!ja!
02AA 8889           863 	xorb	rl1, rl0	!Checksumme berechnen!
02AC 7F22           864 	sc	#SC_TYWR_UDOS_INT
02AE E8F5           865 	jr	SAVE_OPEN2
                    866 SAVE_OP1:			
02B0 C803           867 	ldb	rl0, #ETX	!end of text!
02B2 7F22           868 	sc	#SC_TYWR_UDOS_INT
02B4 AC98           869 	exb	rl0, rl1
02B6 7F22           870 	sc	#SC_TYWR_UDOS_INT	!Checksumme ausgeben!
02B8 7F20           871 	sc	#SC_TYRD_UDOS_INT	!Warten auf Quittung!
02BA A2B7           872 	resb	rl3, #7
02BC 0A0B  0606     873 	cpb	rl3, #ACK
02C0 E607           874 	jr	z, SAVE_DESCR	!filename richtig uebertragen!
02C2 0A0B  1818     875 	cpb	rl3, #CAN	!Abbrechen ?!
02C6 5E06  042E'    876 	jp	z, SAVE_ERROR	!ja!
02CA F11E           877 	dbjnz	rh1, SAVE_OPEN1	!naechster Versuch!
02CC 5E08  042E'    878 	jp	SAVE_ERROR	!Abbruch!
                    879 
                    880 !UDOS-Dateidescriptor in OUTBFF aufbauen!
                    881 SAVE_DESCR:
02D0 2104  0000*    882 	ld	r4, #OUTBFF	!OUTBFF loeschen!
02D4 2102  0002*    883 	ld	r2, #OUTBFF+2
02D8 2101  003F     884 	ld	r1, #%3F
02DC 0D45  0000     885 	ld	@r4, #0
02E0 BB41  0120     886 	ldir	@r2, @r4, r1
02E4 2101  0000     887 	ld	r1, #0		!Magic-Nr. im Descriptor abspeichern
                    888 				 (wird von remote-Programm benoetigt)!
02E8 4C15  0000*    889 	ldb	OUTBFF(r1), #%D6
02EC D6D6  
02EE A910           890 	inc	r1, #1
02F0 4C15  0000*    891 	ldb	OUTBFF(r1), #%07
02F4 0707  
02F6 2101  000C     892 	ld	r1, #%0C	!Dateityp im Descriptor abspeichern!
02FA 4C15  0000*    893 	ldb	OUTBFF(r1), #%80
02FE 8080  
0300 2101  000F     894 	ld	r1, #%0F	!Recordlaenge im Descriptor abspeichern!
0304 A1D5           895 	ld	r5, r13
0306 6E1D  0000*    896 	ldb	OUTBFF(r1), rl5
030A A910           897 	inc	r1, #1
030C 6E15  0000*    898 	ldb	OUTBFF(r1), rh5
0310 2101  0014     899 	ld	r1, #%14	!Entry Point im Descriptor abspeichern!
0314 A1A5           900 	ld	r5, r10
0316 6E1D  0000*    901 	ldb	OUTBFF(r1), rl5
031A A910           902 	inc	r1, #1
031C 6E15  0000*    903 	ldb	OUTBFF(r1), rh5
0320 2101  0028     904 	ld	r1, #%28	!Anfangsadresse im Descriptor abspeichern!
0324 A195           905 	ld	r5, r9
0326 6E1D  0000*    906 	ldb	OUTBFF(r1), rl5
032A A910           907 	inc	r1, #1
032C 6E15  0000*    908 	ldb	OUTBFF(r1), rh5
0330 2101  002A     909 	ld	r1, #%2A	!Laenge im Descriptor abspeichern!
0334 A1B5           910 	ld	r5, r11
0336 6E1D  0000*    911 	ldb	OUTBFF(r1), rl5
033A A910           912 	inc	r1, #1
033C 6E15  0000*    913 	ldb	OUTBFF(r1), rh5
0340 2101  007A     914 	ld	r1, #%7A	!LOW_ADDRESS im Descriptor abspeichern!
0344 A195           915 	ld	r5, r9
0346 6E1D  0000*    916 	ldb	OUTBFF(r1), rl5
034A A910           917 	inc	r1, #1
034C 6E15  0000*    918 	ldb	OUTBFF(r1), rh5
0350 2101  007C     919 	ld	r1, #%7C	!HIGH_ADDRESS im Descriptor abspeichern!
0354 A195           920 	ld	r5, r9
0356 81B5           921 	add	r5, r11
0358 AB50           922 	dec	r5, #1
035A 6E1D  0000*    923 	ldb	OUTBFF(r1), rl5
035E A910           924 	inc	r1, #1
0360 6E15  0000*    925 	ldb	OUTBFF(r1), rh5
0364 2101  007E     926 	ld	r1, #%7E	!STACK_SIZE im Descriptor abspeichern!
0368 4C15  0000*    927 	ldb	OUTBFF(r1), #%80
036C 8080  
036E A910           928 	inc	r1, #1
0370 4C15  0000*    929 	ldb	OUTBFF(r1), #%00
0374 0000  
                    930 
                    931 !UDOS-Dateidescriptor (Laenge %80 Byte) aus OUTBFF senden!
0376 210C  0000*    932 	ld	r12, #OUTBFF	!Speicheranfangsadresse fuer Dateidescriptor!
037A 210D  0080     933 	ld	r13, #%80	!Laenge des Dateidescriptors!
                    934 SAVE_DESCR1:			!Schleife: Schreiben eines Blockes!
037E C10A           935 	ldb	rh1, #10	!retries!
                    936 SAVE_DESCR2:			!Schleife: Wdhl. des Schreibens eines Blockes!
0380 C900           937 	ldb	rl1, #0		!Checksumme init!
0382 A1C8           938 	ld	r8, r12		!Stand r12/r13 fuer den Fall einer!
0384 A1DA           939 	ld	r10, r13	!Wiederholung eines Blockes retten!
0386 C802           940 	ldb	rl0, #STX	!STX senden!
0388 7F22           941 	sc	#SC_TYWR_UDOS_INT	!Start of text!
038A 2102  0040     942 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
038E 832D           943 	sub	r13, r2		!r13 := restliche Datenanzahl!
0390 EF03           944 	jr	nc, SAVE_DES1	!Datenanzahl >= BLOCKLEN
                    945 				 --> Blocklaenge (r2) := BLOCKLEN!
0392 A1A2           946 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                    947 				 --> Blocklaenge (r2) := Datenanzahl!
0394 210D  0000     948 	ld	r13, #0		!restl. Datenanzahl := 0!
                    949 SAVE_DES1:
0398 A028           950 	ldb	rl0, rh2	!Blocklaenge senden!
039A 7F22           951 	sc	#SC_TYWR_UDOS_INT
039C A0A8           952 	ldb	rl0, rl2
039E 7F22           953 	sc	#SC_TYWR_UDOS_INT
                    954 SAVE_DESCR3:			!Scheife: Ausgabe aller Daten eines Blockes!
03A0 20C8           955 	ldb	rl0, @r12
03A2 8889           956 	xorb	rl1, rl0	!Checksumme berechnen!
03A4 7F22           957 	sc	#SC_TYWR_UDOS_INT	!Datenbyte senden!
03A6 A9C0           958 	inc	r12, #1
03A8 F285           959 	djnz	r2, SAVE_DESCR3	!naechstes Datenbyte senden!
03AA C803           960 	ldb	rl0, #ETX	!ETX senden!
03AC 7F22           961 	sc	#SC_TYWR_UDOS_INT
03AE A098           962 	ldb	rl0, rl1	!Checksumme senden!
03B0 7F22           963 	sc	#SC_TYWR_UDOS_INT
03B2 7F20           964 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
03B4 0A0B  0606     965 	cpb	rl3, #ACK
03B8 EE03           966 	jr	nz, SAVE_DES3
03BA 8DD4           967 	test	r13
03BC E609           968 	jr	z, SAVE_DATEI	!Descriptor vollst. ausgegeben!
03BE E8DF           969 	jr	SAVE_DESCR1	!naechsten Block senden!
                    970 SAVE_DES3:
03C0 0A0B  1818     971 	cpb	rl3, #CAN
03C4 E634           972 	jr	z, SAVE_ERROR	!Abbruch!
03C6 AA10           973 	decb	rh1, #1
03C8 E632           974 	jr	z, SAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
03CA A18C           975 	ld	r12, r8		!r12/r13 auf Wert vor der Blockuebertragung!
03CC A1AD           976 	ld	r13, r10	!setzen!
03CE E8D8           977 	jr	SAVE_DESCR2	!Wiederholung der Blockuebertragung!
                    978 
                    979 !alle Bloecke mit den Daten der Datei senden!
                    980 SAVE_DATEI:
                    981 	!r9 enthaelt Speicheranfangsadresse fuer Dateidaten!
                    982 	!r11 enthaelt Bytezahl!
                    983 SAVE_DATEI1:			!Schleife: Schreiben eines Blockes!
03D0 C10A           984 	ldb	rh1, #10	!retries!
                    985 SAVE_DATEI2:			!Schleife: Wdhl. des Schreibens eines Blockes!
03D2 C900           986 	ldb	rl1, #0		!Checksumme init!
03D4 A198           987 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
03D6 A1BA           988 	ld	r10, r11	!Wiederholung eines Blockes retten!
03D8 C802           989 	ldb	rl0, #STX	!STX senden!
03DA 7F22           990 	sc	#SC_TYWR_UDOS_INT	!Start of text!
03DC 2102  0040     991 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
03E0 832B           992 	sub	r11, r2		!r11 := restliche Datenanzahl!
03E2 EF03           993 	jr	nc, SAVE_DAT1	!Datenanzahl >= BLOCKLEN
                    994 				 --> Blocklaenge (r2) := BLOCKLEN!
03E4 A1A2           995 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                    996 				 --> Blocklaenge (r2) := Datenanzahl!
03E6 210B  0000     997 	ld	r11, #0		!restl. Datenanzahl := 0!
                    998 SAVE_DAT1:
03EA A028           999 	ldb	rl0, rh2	!Blocklaenge senden!
03EC 7F22          1000 	sc	#SC_TYWR_UDOS_INT
03EE A0A8          1001 	ldb	rl0, rl2
03F0 7F22          1002 	sc	#SC_TYWR_UDOS_INT
                   1003 SAVE_DATEI3:			!Scheife: Ausgabe aller Daten eines Blockes!
03F2 93F8          1004 	push	@r15, r8
03F4 6108  0000*   1005 	ld	r8, PC_SEG
03F8 7F01          1006 	sc	#SC_SEGV
03FA 2088          1007 	ldb	rl0, @r8	!Datenbyte aus Speicher lesen (segmentiert)!
03FC 7F02          1008 	sc	#SC_NSEGV
03FE 97F8          1009 	pop	r8, @r15
0400 8889          1010 	xorb	rl1, rl0	!Checksumme berechnen!
0402 7F22          1011 	sc	#SC_TYWR_UDOS_INT	!Datenbyte senden!
0404 A990          1012 	inc	r9, #1
0406 F28B          1013 	djnz	r2, SAVE_DATEI3	!naechstes Datenbyte senden!
0408 C803          1014 	ldb	rl0, #ETX	!ETX senden!
040A 7F22          1015 	sc	#SC_TYWR_UDOS_INT
040C A098          1016 	ldb	rl0, rl1	!Checksumme senden!
040E 7F22          1017 	sc	#SC_TYWR_UDOS_INT
0410 7F20          1018 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
0412 0A0B  0606    1019 	cpb	rl3, #ACK
0416 EE03          1020 	jr	nz, SAVE_DAT3
0418 8DB4          1021 	test	r11
041A E60C          1022 	jr	z, SAVE_END	!Datei vollst. ausgegeben!
041C E8D9          1023 	jr	SAVE_DATEI1	!naechsten Block senden!
                   1024 SAVE_DAT3:
041E 0A0B  1818    1025 	cpb	rl3, #CAN
0422 E605          1026 	jr	z, SAVE_ERROR	!Abbruch!
0424 AA10          1027 	decb	rh1, #1
0426 E603          1028 	jr	z, SAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
0428 A189          1029 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
042A A1AB          1030 	ld	r11, r10	!setzen!
042C E8D2          1031 	jr	SAVE_DATEI2	!Wiederholung der Blockuebertragung!
                   1032 
                   1033 !Uebertragungsfehler! 
                   1034 SAVE_ERROR:
042E 2102  001A'   1035 	ld	r2, #TXT_ABO
0432 7F0C          1036 	sc	#SC_WR_MSG	!Textausgabe!
                   1037 
                   1038 !Ende!
                   1039 SAVE_END:
0434 C818          1040 	ldb	rl0, #CAN	!Abbruch senden!
0436 7F22          1041 	sc	#SC_TYWR_UDOS_INT
0438 7F20          1042 	sc	#SC_TYRD_UDOS_INT
043A 57F0  0000*   1043 	pop	PC_SEG, @r15
043E 9E08          1044 	ret
0440               1045     end SAVE
                   1046 
                   1047 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1048 PROCEDURE QUIT8
                   1049 QUIT-Routine "8-Bit-Teil" (Monitorkommando)
                   1050 Rueckkehr in 8-Bit-Teil, wenn U8000-Softwaremonitor von dort gestartet wurde -
                   1051 U8000-Softwaremonitor bleibt aktiv (local Mode) (kein RESET des 16-Bit-Teils)
                   1052 (Rueckkehr in das System, von dem aus der U8000-Softwaremonitor gestartet wurde
                   1053 (Betriebssystem UDOS bzw. U880-Softwaremonitor))
                   1054 
                   1055 Kommandoeingabe: Q
                   1056 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1057 
                   1058   GLOBAL
0440               1059     QUIT8 procedure
                   1060       entry
0440 4C04  0000*   1061 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0444 5E06  0000*   1062 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                   1063 
0448 C851          1064 	ldb	rl0, #'Q'	!Datenbyte: QUIT ohne RESET U8000!
044A C01E          1065 	ldb	rh0, #STAT8_QUIT !Status: Rueckkehr in 8-Bit-Teil!
044C 5F00  0000*   1066 	call	TYWR_KOPPEL_INT	!Datenbyte+Status an Koppelschnittstelle
                   1067 				 ausgeben!
0450 7F20          1068 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
0452 9E08          1069 	ret
0454               1070     end QUIT8
                   1071 
                   1072 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1073 PROCEDURE QUIT8_RESET
                   1074 QUIT-Routine "8-Bit-Teil" (Monitorkommando)
                   1075 Rueckkehr in 8-Bit-Teil, wenn U8000-Softwaremonitor von dort gestartet wurde -
                   1076 RESET des 16-Bit-Teils
                   1077 (Rueckkehr in das System, von dem aus der U8000-Softwaremonitor gestartet wurde
                   1078 (Betriebssystem UDOS bzw. U880-Softwaremonitor))
                   1079 
                   1080 Kommandoeingabe: QRES
                   1081 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1082 
                   1083   GLOBAL
0454               1084     QUIT8_RESET procedure
                   1085       entry
0454 4C04  0000*   1086 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0458 5E06  0000*   1087 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                   1088 
045C C852          1089 	ldb	rl0, #'R'	!Datenbyte: QUIT mit RESET U8000!
045E C01E          1090 	ldb	rh0, #STAT8_QUIT !Status: Rueckkehr in 8-Bit-Teil!
0460 5F00  0000*   1091 	call	TYWR_KOPPEL_INT	!Datenbyte+Status an Koppelschnittstelle
                   1092 				 ausgeben!
0464 7F20          1093 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
0466 9E08          1094 	ret			!danach erfolgt RESET U8000!
0468               1095     end QUIT8_RESET
                   1096 
                   1097 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1098 PROCEDURE FLOPPY
                   1099 Treiber zur Arbeit mit einer blockorientierten Diskette auf 8-Bit-Teil -
                   1100 Lesen/Schreiben eines Blockes bzw. Formatieren einer blockorientierten Diskette
                   1101 (ueber 8-Bit/16-Bit Koppelschnittstelle)
                   1102 
                   1103 Input:	r7  - Requestcode (1=Read / 2=Write / 3=Format)
                   1104 	r6  - Bit 0-3: Drivenummer (0-3)
                   1105 	      Bit 4-7: Floppytyp (0-F)
                   1106 	rr4 - Blocknummer (r4=0)
                   1107 	rr8 - Pufferadresse
                   1108 	r10 - Laenge in Byte (<= %200)
                   1109 Output: r2  - Return Code
                   1110 	      0 - kein Fehler
                   1111 	      1 - Fehler (8-Bit-Teil nicht aktiv bzw.
                   1112 		          8-Bit-Teil aktiv, aber UDOS nicht verfuegbar)
                   1113 	      2 - Fehler (falscher Requestcode)
                   1114 	      sonst - Fehler vom 8-Bit-Teil gesendet
                   1115 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1116 
                   1117   GLOBAL
0468               1118     FLOPPY procedure
                   1119       entry
0468 4C01  0000*   1120 	cpb	PTYPORT, #%02	!8-Bit-Teil aktiv und UDOS verfuegbar?!
046C 0202  
046E 2102  0001    1121 	ld	r2, #1		!Fehler 0001: 8-Bit-Teil nicht aktiv bzw.
                   1122 				 8-Bit-Teil aktiv, aber UDOS nicht verfuegbar!
0472 9E0E          1123 	ret	nz	
                   1124 
0474 4D08  0000*   1125 	clr	COUNT_UDOS
0478 4D08  0000*   1126 	clr	INPTR_UDOS
047C 4D08  0000*   1127 	clr	OUTPTR_UDOS
                   1128 
                   1129 !Auswertung des angegebenen Requests!
0480 0B07  0001    1130 	cp	r7, #1
0484 E615          1131 	jr	z, BLOCK_READ
0486 0B07  0002    1132 	cp	r7, #2
048A E637          1133 	jr	z, BLOCK_WRITE
048C 0B07  0003    1134 	cp	r7, #3
0490 E603          1135 	jr	z, BLOCK_FORMAT
0492 2102  0002    1136 	ld	r2, #2		!Fehler 0002: falscher Requestcode!
0496 9E08          1137 	ret
                   1138 
                   1139 !Formatieren einer blockorientierten Diskette!
                   1140 BLOCK_FORMAT:
                   1141 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'F')!
0498 C846          1142 	ldb	rl0, #'F'
049A 7F22          1143 	sc	#SC_TYWR_UDOS_INT
                   1144 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
049C A0E8          1145 	ldb	rl0, rl6
049E 7F22          1146 	sc	#SC_TYWR_UDOS_INT
                   1147 	!Warten auf Fertigstellung!
04A0 7F20          1148 	sc	#SC_TYRD_UDOS_INT
04A2 0A0B  0606    1149 	cpb	rl3, #ACK
04A6 2102  0000    1150 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
04AA 9E06          1151 	ret	z
04AC A0BA          1152 	ldb 	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
04AE 9E08          1153 	ret
                   1154 
                   1155 !Lesen eines Blockes von einer blockorientierten Diskette!
                   1156 BLOCK_READ:
                   1157 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'R')!
04B0 C852          1158 	ldb	rl0, #'R'
04B2 7F22          1159 	sc	#SC_TYWR_UDOS_INT
                   1160 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
04B4 A0E8          1161 	ldb	rl0, rl6
04B6 5F00  0000*   1162 	call	TYWR_UDOS_POL
                   1163 	!Ausgabe Blocknummer an 8-Bit-Teil!
04BA A058          1164 	ldb	rl0, rh5	!High-Byte!
04BC 5F00  0000*   1165 	call	TYWR_UDOS_POL
04C0 A0D8          1166 	ldb	rl0, rl5	!Low-Byte!
04C2 5F00  0000*   1167 	call	TYWR_UDOS_POL
                   1168 	!Ausgabe der Datenlaenge in Byte (max. %200)!
04C6 A1A0          1169 	ld	r0, r10
04C8 A008          1170 	ldb	rl0, rh0	!High-Byte!
04CA 5F00  0000*   1171 	call	TYWR_UDOS_POL
04CE A1A0          1172 	ld	r0, r10		!Low-Byte!
04D0 5F00  0000*   1173 	call	TYWR_UDOS_POL
                   1174 	!Warten auf Bereitmeldung von 8-Bit-Teil
                   1175 	 (erfolgt, wenn Block von Diskette gelesen wurde)!
04D4 7F20          1176 	sc	#SC_TYRD_UDOS_INT
04D6 0A0B  0606    1177 	cpb	rl3, #ACK
04DA A0BA          1178 	ldb	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
04DC C200          1179 	ldb	rh2, #0
04DE 9E0E          1180 	ret	nz
                   1181 	!Block einlesen!
                   1182 BLK_RD:
04E0 5F00  0000*   1183 	call	TYRD_UDOS_POL	!rl0:=eingelesenens Datenbyte!
04E4 7F01          1184 	sc	#SC_SEGV
04E6 2E88          1185 	ldb	@r8, rl0	!Datenbyte im Puffer abspeichern!
04E8 7F02          1186 	sc	#SC_NSEGV
04EA A990          1187 	inc	r9, #1		!Pufferadresse inc!
04EC FA87          1188 	djnz	r10, BLK_RD	!Byteanzahl dec!
                   1189 	!Fertigstellungsmeldung senden!
04EE C806          1190 	ldb	rl0, #ACK
04F0 5F00  0000*   1191 	call	TYWR_UDOS_POL
04F4 2102  0000    1192 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
04F8 9E08          1193 	ret
                   1194 
                   1195 !Schreiben eines Blockes auf eine blockorientierte Diskette!
                   1196 BLOCK_WRITE:
                   1197 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'W')!
04FA C857          1198 	ldb	rl0, #'W'
04FC 7F22          1199 	sc	#SC_TYWR_UDOS_INT
                   1200 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
04FE A0E8          1201 	ldb	rl0, rl6
0500 5F00  0000*   1202 	call	TYWR_UDOS_POL
                   1203 	!Ausgabe Blocknummer an 8-Bit-Teil!
0504 A058          1204 	ldb	rl0, rh5	!High-Byte!
0506 5F00  0000*   1205 	call	TYWR_UDOS_POL
050A A0D8          1206 	ldb	rl0, rl5	!Low-Byte!
050C 5F00  0000*   1207 	call	TYWR_UDOS_POL
                   1208 	!Ausgabe der Datenlaenge in Byte (max. %200)!
0510 A1A0          1209 	ld	r0, r10
0512 A008          1210 	ldb	rl0, rh0	!High-Byte!
0514 5F00  0000*   1211 	call	TYWR_UDOS_POL
0518 A1A0          1212 	ld	r0, r10		!Low-Byte!
051A 5F00  0000*   1213 	call	TYWR_UDOS_POL
                   1214 	!Block ausgeben!
                   1215 BLK_WR:
051E 7F01          1216 	sc	#SC_SEGV
0520 2088          1217 	ldb	rl0, @r8	!Datenbyte aus Puffer lesen!
0522 7F02          1218 	sc	#SC_NSEGV
0524 5F00  0000*   1219 	call	TYWR_UDOS_POL	!Datenbyte ausgeben!
0528 A990          1220 	inc	r9, #1		!Pufferadr. inc!
052A FA87          1221 	djnz	r10, BLK_WR	!Bytezahl dec!
                   1222 	!Warten auf Fertigstellungsmeldung von 8-Bit-Teil
                   1223      	 (erfolgt, wenn Block auf Diskette geschrieben wurde)!
052C 7F20          1224 	sc	#SC_TYRD_UDOS_INT
052E 0A0B  0606    1225 	cpb	rl3, #ACK
0532 2102  0000    1226 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
0536 9E06          1227 	ret	z
0538 A0BA          1228 	ldb 	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
053A 9E08          1229 	ret
053C               1230     end FLOPPY
                   1231 
                   1232 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1233 PROCEDURE RM_GET
                   1234 GET-Routine "Lokales System" (Monitorkommando)
                   1235 Laden einer UDOS-Procedure-Datei (von lokalem System) in RAM
                   1236 (ueber "remote"-Programm des lokalen Systems)
                   1237 
                   1238 Kommandoeingabe: RGE filename [<segnr>]
                   1239 		     (Dateiname Segmentnummer(implizit PC_SEG))
                   1240 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1241 
                   1242   GLOBAL
053C               1243     RM_GET procedure
                   1244       entry
053C 6400  0000*   1245 	setb	FLAG0, #0	!Abschalten von xoff!
                   1246 
                   1247 !Auswertung der eingegebenen Parameter!
0540 5F00  0000*   1248 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
0544 5E06  0000*   1249 	jp 	z, ERROR	!kein Dateinamen angegeben!
0548 6102  0000*   1250 	ld	r2, INPTR
054C AB20          1251 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
054E 7622  0000*   1252 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
0552 6F02  0000*   1253 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                   1254 
0556 53F0  0000*   1255 	push	@r15, PC_SEG
055A 5F00  0000*   1256 	call	GET_SIGN	!rl0 := 1. Zeichen der Segmentangabe ('<')!
055E 5F00  0000*   1257 	call	GET_SGNR	!r2 := Segmentnummer (implizit PC_SEG)!
0562 6F02  0000*   1258 	ld	PC_SEG, r2	!Segmentnummer merken!
                   1259 
                   1260 !Startmeldung (SOH, ESC, 'S') an local senden!
0566 C801          1261 	ldb	rl0, #SOH
0568 7F06          1262 	sc	#SC_TYWR
056A C81B          1263 	ldb	rl0, #ESC
056C 7F06          1264 	sc	#SC_TYWR
056E C853          1265 	ldb	rl0, #'S'
0570 7F06          1266 	sc	#SC_TYWR
0572 7F04          1267 	sc	#SC_TYRD	!acknowledge!
                   1268 !Ausgabe Filetyp an local!
0574 C805          1269 	ldb	rl0, #FILETYP
0576 7F06          1270 	sc	#SC_TYWR
0578 7F04          1271 	sc	#SC_TYRD	!acknowledge!
                   1272 !Ausgabe Dateinamen an local!
057A C10A          1273 	ldb	rh1, #10	!retries!
                   1274 RGET_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                   1275 					   Dateinamen!
057C C900          1276 	ldb	rl1, #0		!Checksumme init!
057E 6108  0000*   1277 	ld	r8, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
0582 C802          1278 	ldb	rl0, #STX	!Start of Text!
0584 7F06          1279 	sc	#SC_TYWR
                   1280 RGET_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0586 2088          1281 	ldb	rl0 ,@r8	!Zeichen von filename!
0588 A980          1282 	inc	r8, #1
058A 0A08  2020    1283 	cpb	rl0, #' '	!ende filename ?!
058E E606          1284 	jr	z, RGET_OP1	!ja!
0590 0A08  0D0D    1285 	cpb	rl0, #CR	!ende filename ?!
0594 E603          1286 	jr	z, RGET_OP1	!ja!
0596 8889          1287 	xorb	rl1, rl0	!Checksumme berechnen!
0598 7F06          1288 	sc	#SC_TYWR
059A E8F5          1289 	jr	RGET_OPEN2
                   1290 RGET_OP1:			
059C C803          1291 	ldb	rl0, #ETX	!end of text!
059E 7F06          1292 	sc	#SC_TYWR
05A0 AC98          1293 	exb	rl0, rl1
05A2 7F06          1294 	sc	#SC_TYWR	!Checksumme ausgeben!
05A4 7F04          1295 	sc	#SC_TYRD	!Warten auf Quittung!
05A6 A2B7          1296 	resb	rl3, #7
05A8 0A0B  0606    1297 	cpb	rl3, #ACK
05AC E607          1298 	jr	z, RGET_DESCR	!filename richtig uebertragen
                   1299 			 	 file vorhanden!
05AE 0A0B  1818    1300 	cpb	rl3, #CAN	!Abbrechen ?!
05B2 5E06  06C2'   1301 	jp	z, RGET_ERROR	!ja!
05B6 F11E          1302 	dbjnz	rh1, RGET_OPEN1	!naechster Versuch!
05B8 5E08  06C2'   1303 	jp	RGET_ERROR	!Abbruch!
                   1304 
                   1305 !UDOS-Dateidescriptor (Laenge %80 Byte) empfangen und in INBFF abspeichern!
                   1306 RGET_DESCR:
05BC 2109  0000*   1307 	ld	r9, #INBFF	!Speicheranfangsadresse fuer Dateidescriptor!
05C0 210B  0080    1308 	ld	r11, #%80	!Laenge des Dateidescriptors!
                   1309 RGET_DESCR1:			!Schleife: Lesen eines Blockes!
05C4 C10A          1310 	ldb	rh1, #10	!retries!
                   1311 RGET_DESCR2:			!Schleife: Wdhl. des Lesens eines Blockes!
05C6 C900          1312 	ldb	rl1, #0		!Checksumme init!
05C8 A198          1313 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
05CA A1BA          1314 	ld	r10, r11	!Wiederholung eines Blockes retten!
05CC 7F04          1315 	sc	#SC_TYRD	!1. Zeichen eines Blockes!
05CE A2B7          1316 	resb	rl3, #7
05D0 0A0B  0404    1317 	cpb	rl3, #EOT	!Ende der Uebertragung?!
05D4 EE02          1318 	jr	nz, RGET_DES1	!nein!
05D6 7F04          1319 	sc	#SC_TYRD	!noch 1 Zeichen im Puffer!
05D8 E87A          1320 	jr	RGET_END		!EOT empfangen --> ENDE!
                   1321 RGET_DES1:
05DA 0A0B  1818    1322 	cpb	rl3, #CAN
05DE E671          1323 	jr	z, RGET_ERROR	!Abbruch von 8-Bit-Teil!
05E0 0A0B  0202    1324 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
05E4 EE0C          1325 	jr	nz, RGET_DESCR4	!warten auf ETX und Uebertragung wiederholen!
05E6 7F04          1326 	sc	#SC_TYRD
05E8 A0B2          1327 	ldb	rh2, rl3
05EA 7F04          1328 	sc	#SC_TYRD
05EC A0BA          1329 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                   1330 RGET_DESCR3:			!Scheife: Eingabe aller Daten eines Blockes!
05EE 7F04          1331 	sc	#SC_TYRD	!Daten lesen!
05F0 8DB4          1332 	test	r11
05F2 E603          1333 	jr	z,RGET_DES2	!Descriptor bereits vollst. eingelsen -->
                   1334 				 ggf. restl. Daten des Blockes ignorieren!
05F4 2E9B          1335 	ldb	@r9, rl3	!Datenbyte in Puffer abspeichern!
05F6 A990          1336 	inc	r9, #1
05F8 ABB0          1337 	dec	r11, #1		!Zaehler decr!
                   1338 RGET_DES2:
05FA 88B9          1339 	xorb	rl1, rl3	!Checksumme berechnen!
05FC F288          1340 	djnz	r2, RGET_DESCR3	!naechstes Datenbyte einlesen!
                   1341 RGET_DESCR4:			!Schleife: Warten auf ETX!
05FE 7F04          1342 	sc	#SC_TYRD
0600 A2B7          1343 	resb	rl3, #7
0602 0A0B  0303    1344 	cpb	rl3, #ETX
0606 EEFB          1345 	jr	nz, RGET_DESCR4
                   1346  
0608 7F04          1347 	sc	#SC_TYRD	!Checksumme!
060A 8A9B          1348 	cpb	rl3, rl1	!uebertragene = berechnete ?!
060C EE05          1349 	jr	nz, RGET_DES3	!Fehler!
                   1350  
060E 8DB4          1351 	test	r11
0610 E60A          1352 	jr	z, RGET_DESCR5	!Descriptor vollstaendig eingelesen!
0612 C806          1353 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0614 7F06          1354 	sc	#SC_TYWR
0616 E8D6          1355 	jr	RGET_DESCR1	!naechsten Block einlesen!
                   1356 RGET_DES3:
0618 AA10          1357 	decb	rh1, #1
061A E653          1358 	jr	z, RGET_ERROR	!Abbruch!
                   1359  
061C A189          1360 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
061E A1AB          1361 	ld	r11, r10	!setzen!
0620 C815          1362 	ldb	rl0, #NAK	!n mal wiederholen!
0622 7F06          1363 	sc	#SC_TYWR
0624 E8D0          1364 	jr	RGET_DESCR2	!Wiederholung der Blockuebertragung!
                   1365 
                   1366 RGET_DESCR5:			!Test auf zulaessige Anfangsadresse!
0626 2101  0028    1367 	ld	r1, #%28	!relative Adresse der Anfangsadresse im
                   1368 				 Dateidescriptor!
062A 6115  0000*   1369 	ld	r5, INBFF(r1)
062E ACD5          1370 	exb	rh5, rl5	!r5 := Anfangsadresse fuer Dateidaten!
0630 6100  0000*   1371 	ld	r0, PC_SEG
0634 A30F          1372 	res	r0, #15
0636 8D04          1373 	test	r0
0638 EE06          1374 	jr	nz, RGET_DES4	!Segmentnummer ungleich 0!
063A 0B05  8000    1375 	cp	r5, #%8000	!kleinste zulaessige Dateianfangsadresse 
                   1376 				 im Segment 0!
063E EF03          1377 	jr	nc, RGET_DES4	!zulaessig!
0640 2102  0000'   1378 	ld	r2, #TXT_ILA
0644 E840          1379 	jr	RGET_ERROR1	!unzulaessige Anfangsadresse!
                   1380 RGET_DES4:
0646 C806          1381 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0648 7F06          1382 	sc	#SC_TYWR
                   1383 
                   1384 !Einlesen aller Bloecke mit den Daten der Datei! 
                   1385 RGET_DATEI:
064A A159          1386 	ld	r9, r5		!r9 := Anfangsadresse fuer Dateidaten!
                   1387 RGET_DATEI1:			!Schleife: Lesen eines Blockes!
064C C10A          1388 	ldb	rh1, #10	!retries!
                   1389 RGET_DATEI2:			!Schleife: Wdhl. des Lesens eines Blockes!
064E C900          1390 	ldb	 rl1, #0	!Checksumme init!
0650 A198          1391 	ld	r8, r9		!Buffer Pointer retten!
0652 7F04          1392 	sc	#SC_TYRD
0654 A2B7          1393 	resb	rl3, #7
0656 0A0B  0404    1394 	cpb	rl3, #EOT	!Ende der Uebertragung?!
065A EE02          1395 	jr	nz, RGET_DAT1	!nein!
065C 7F04          1396 	sc	#SC_TYRD	!noch 1 Zeichen im Puffer!
065E E826          1397 	jr	RGET_EPNT	!file geladen!
                   1398 RGET_DAT1:
0660 0A0B  1818    1399 	cpb	rl3, #CAN
0664 E62E          1400 	jr	z, RGET_ERROR	!Abbruch von 8-Bit-Teil!
0666 0A0B  0202    1401 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
066A EE0F          1402 	jr	nz, RGET_DATEI4	!warten auf ETX und Uebertragung wiederholen!
066C 7F04          1403 	sc	#SC_TYRD
066E A0B2          1404 	ldb	rh2, rl3
0670 7F04          1405 	sc	#SC_TYRD
0672 A0BA          1406 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                   1407 RGET_DATEI3:			!Scheife: Eingabe aller Daten eines Blockes!
0674 7F04          1408 	sc	#SC_TYRD	!Daten lesen!
0676 93F8          1409 	push	@r15, r8
0678 6108  0000*   1410 	ld	r8, PC_SEG
067C 7F01          1411 	sc	#SC_SEGV
067E 2E8B          1412 	ldb	@r8, rl3	!Datenbyte in Speicher schreiben (segmentiert)!
0680 7F02          1413 	sc	#SC_NSEGV
0682 97F8          1414 	pop	r8, @r15
0684 A990          1415 	inc	r9, #1
0686 88B9          1416 	xorb	rl1, rl3	!Checksumme berechnen!
0688 F28B          1417 	djnz	r2, RGET_DATEI3
                   1418 RGET_DATEI4:			!Schleife: Warten auf ETX!
068A 7F04          1419 	sc	#SC_TYRD
068C A2B7          1420 	resb	rl3, #7
068E 0A0B  0303    1421 	cpb	rl3, #ETX
0692 EEFB          1422 	jr	nz, RGET_DATEI4
                   1423  
0694 7F04          1424 	sc	#SC_TYRD	!Checksumme!
0696 8A9B          1425 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0698 EE03          1426 	jr	nz, RGET_DAT3	!Fehler!
                   1427  
069A C806          1428 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
069C 7F06          1429 	sc	#SC_TYWR
069E E8D6          1430 	jr	RGET_DATEI1	!und naechsten Block einlesen!
                   1431 RGET_DAT3:
06A0 AA10          1432 	decb	rh1, #1
06A2 E60F          1433 	jr	z, RGET_ERROR	!Abbruch!
                   1434  
06A4 A189          1435 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
06A6 C815          1436 	ldb	rl0, #NAK	!n mal wiederholen!
06A8 7F06          1437 	sc	#SC_TYWR
06AA E8D1          1438 	jr	RGET_DATEI2	!Wiederholung der Blockuebertragung!
                   1439 
                   1440 !Ausgabe des ENTRY POINT!
                   1441 RGET_EPNT:
06AC 2102  0022'   1442 	ld	r2, #TXT_EPNT
06B0 7F0C          1443 	sc	#SC_WR_MSG	!Textausgabe!
06B2 2101  0014    1444 	ld	r1, #%14	!relat. Adr. des Entry Point im Descriptor!
06B6 6115  0000*   1445 	ld	r5, INBFF(r1)	
06BA ACD5          1446 	exb	rh5, rl5	!r5 := ENTRY POINT!
06BC 7F0E          1447 	sc	#SC_BTOH16
06BE 7F10          1448 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Entry Point!
06C0 E806          1449 	jr	RGET_END
                   1450 
                   1451 !Uebertragungsfehler! 
                   1452 RGET_ERROR:
06C2 2102  001A'   1453 	ld	r2, #TXT_ABO
                   1454 RGET_ERROR1:
06C6 7F0C          1455 	sc	#SC_WR_MSG	!Textausgabe!
06C8 C818          1456 	ldb	rl0, #CAN	!Abbruch senden!
06CA 7F06          1457 	sc	#SC_TYWR
06CC 7F04          1458 	sc	#SC_TYRD
                   1459 
                   1460 !Ende!
                   1461 RGET_END:
06CE 6200  0000*   1462 	resb	FLAG0, #0
06D2 57F0  0000*   1463 	pop	PC_SEG, @r15
06D6 9E08          1464 	ret
06D8               1465     end RM_GET
                   1466 
                   1467 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1468 PROCEDURE RM_SAVE
                   1469 SAVE-Routine "Lokales System" (Monitorkommando)
                   1470 Abspeichern eines Speicherinhaltes als UDOS-Procedure-Datei (lokales System)
                   1471 (ueber "remote"-Programm des lokalen Systems)
                   1472 
                   1473 Kommandoeingabe: RS filename [<segnr>]offset1 offset2 [E=Entry_point]
                   1474 							[RL=Record_length]
                   1475 		    (Dateiname Anfangsadresse Endadresse Eintrittspunkt
                   1476 							     Recordlaenge)
                   1477 		    (Segmentnummer implizit PC_SEG,
                   1478 		     Eintrittspunkt implizit Anfangsadresse,
                   1479 		     Recordlaenge implizit %100)
                   1480 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1481 
                   1482   GLOBAL
06D8               1483     RM_SAVE procedure
                   1484       entry
06D8 6400  0000*   1485 	setb	FLAG0, #0	!Abschalten von xoff!
                   1486 
                   1487 !Auswertung der eingegebenen Parameter!
                   1488 ! PC_SEG := Anfangsadresse (Segmentnummer)
                   1489   r9     := Anfangsadresse (Offset)
                   1490   r11    := Bytezahl
                   1491   r10    := Entry Point
                   1492   r13    := Record Length!
06DC 5F00  0000*   1493 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
06E0 5E06  0000*   1494 	jp 	z, ERROR	!kein Dateinamen angegeben!
06E4 6102  0000*   1495 	ld	r2, INPTR
06E8 AB20          1496 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
06EA 7622  0000*   1497 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
06EE 6F02  0000*   1498 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                   1499 
06F2 5F00  0000*   1500 	call	GET_SIGN	!rl0 := 1. Zeichen der Anfangsadresse!
06F6 5E06  0000*   1501 	jp	z, ERROR	!keine Anfangsadresse angegeben!
06FA 5F00  0000*   1502 	call	GET_ADR		!rr2 := angegebene Anfangsadresse / 
                   1503 				 rl0 := 1. Zeichen der Endadresse!
06FE 9428          1504 	ldl	rr8, rr2	!rr8 := angegebene Anfangsadresse!
0700 5E06  0000*   1505 	jp	z, ERROR	!keine Offsetadresse oder kein weiterer
                   1506 				 Parameter angegeben!
                   1507 
0704 5F00  0000*   1508 	call	GET_ADR		!r3 := angegebene Endadresse /
                   1509 			   	 rl0 := 1. Zeichen des naechsten Parameters!
0708 8C01          1510 	ldctlb	rh0, FLAGS	!Stand Z-Flag retten!
070A 8393          1511 	sub	r3,r9
070C 5E07  0000*   1512 	jp	c, ERROR	!Endadresse < Anfangsadresse!
0710 A930          1513 	inc	r3	
0712 A13B          1514 	ld	r11, r3		!r11:=Bytezahl!
0714 A19A          1515 	ld	r10, r9		!impliziter Wert fuer Entry Point = Anf.-Adr.!
0716 210D  0100    1516 	ld	r13, #%100	!impliziter Wert fuer Record length!
071A A606          1517 	bitb	rh0, #6		!Z-Flag testen!
071C EE28          1518 	jr	nz, RSAVE_PAR2	!kein weiterer Parameter angegeben!
                   1519 
071E 0A08  4545    1520 	cpb	rl0, #'E'
0722 EE0E          1521 	jr	nz, RSAVE_PAR1	!keine Entry Point-Angabe!
0724 5F00  0000*   1522 	call	GET_CHR
0728 0A08  3D3D    1523 	cpb	rl0, #'='
072C 5E0E  0000*   1524 	jp	nz, ERROR	!falsche Entry Point-Angabe!
0730 5F00  0000*   1525 	call	GET_SIGNW	!rl0:=1. Zeichen der Entry Point-Adresse!
0734 5E06  0000*   1526 	jp	z, ERROR	!keine Entry Point-Adresse angegeben (CR)!
0738 5F00  0000*   1527 	call	GET_HEXZ	!r3 := angegebener Entry Point,
                   1528 				 rl0 := 1. Zeichen der Record Length-Angabe!
073C A13A          1529 	ld	r10, r3         !r10 := angegebener Entry Point!
073E E617          1530 	jr	z, RSAVE_PAR2	!keine Recordlaenge angegeben!
                   1531 RSAVE_PAR1:
0740 0A08  5252    1532 	cpb	rl0, #'R'
0744 5E0E  0000*   1533 	jp	nz, ERROR	!keine Record Length-Angabe!
0748 5F00  0000*   1534 	call	GET_CHR
074C 0A08  4C4C    1535 	cpb	rl0, #'L'
0750 5E0E  0000*   1536 	jp	nz, ERROR	!falsche Record Length-Angabe!
0754 5F00  0000*   1537 	call	GET_CHR
0758 0A08  3D3D    1538 	cpb	rl0, #'='
075C 5E0E  0000*   1539 	jp	nz, ERROR	!falsche Record Length-Angabe!
0760 5F00  0000*   1540 	call	GET_SIGNW	!rl0:=1. Zeichen der Recordlaengenzahl!
0764 5E06  0000*   1541 	jp	z, ERROR	!keine Recordlaengenzahl angegeben (CR)!
0768 5F00  0000*   1542 	call	GET_HEXZ	!r3 := angegebener Recordlaenge!
076C A13D          1543 	ld	r13, r3         !r13 := angegebene Recordlaenge!
                   1544 RSAVE_PAR2:
076E 53F0  0000*   1545 	push	@r15, PC_SEG
0772 6F08  0000*   1546 	ld	PC_SEG, r8	!Segmentnummer merken!
                   1547 
                   1548 !Startmeldung (SOH, ESC, 'L') an local senden!
0776 C801          1549 	ldb	rl0, #SOH
0778 7F06          1550 	sc	#SC_TYWR
077A C81B          1551 	ldb	rl0, #ESC
077C 7F06          1552 	sc	#SC_TYWR
077E C84C          1553 	ldb	rl0, #'L'
0780 7F06          1554 	sc	#SC_TYWR
0782 7F04          1555 	sc	#SC_TYRD	!acknowledge!
                   1556 !Ausgabe Filetyp an local! 
0784 C805          1557 	ldb	rl0, #FILETYP
0786 7F06          1558 	sc	#SC_TYWR
0788 7F04          1559 	sc	#SC_TYRD	!acknowledge!
                   1560 !Ausgabe Dateinamen an local!
078A C10A          1561 	ldb	rh1, #10	!retries!
                   1562 RSAVE_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                   1563 					   Dateinamen!
078C C900          1564 	ldb	rl1, #0		!Checksumme init!
078E 610C  0000*   1565 	ld	r12, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
0792 C802          1566 	ldb	rl0, #STX	!Start of Text!
0794 7F06          1567 	sc	#SC_TYWR
                   1568 RSAVE_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0796 20C8          1569 	ldb	rl0 ,@r12	!Zeichen von filename!
0798 A9C0          1570 	inc	r12, #1
079A 0A08  2020    1571 	cpb	rl0, #' '	!ende filename ?!
079E E606          1572 	jr	z, RSAVE_OP1	!ja!
07A0 0A08  0D0D    1573 	cpb	rl0, #CR	!ende filename ?!
07A4 E603          1574 	jr	z, RSAVE_OP1	!ja!
07A6 8889          1575 	xorb	rl1, rl0	!Checksumme berechnen!
07A8 7F06          1576 	sc	#SC_TYWR
07AA E8F5          1577 	jr	RSAVE_OPEN2
                   1578 RSAVE_OP1:			
07AC C803          1579 	ldb	rl0, #ETX	!end of text!
07AE 7F06          1580 	sc	#SC_TYWR
07B0 AC98          1581 	exb	rl0, rl1
07B2 7F06          1582 	sc	#SC_TYWR	!Checksumme ausgeben!
07B4 7F04          1583 	sc	#SC_TYRD	!Warten auf Quittung!
07B6 A2B7          1584 	resb	rl3, #7
07B8 0A0B  0606    1585 	cpb	rl3, #ACK
07BC E607          1586 	jr	z, RSAVE_DESCR	!filename richtig uebertragen!
07BE 0A0B  1818    1587 	cpb	rl3, #CAN	!Abbrechen ?!
07C2 5E06  092A'   1588 	jp	z, RSAVE_ERROR	!ja!
07C6 F11E          1589 	dbjnz	rh1, RSAVE_OPEN1	!naechster Versuch!
07C8 5E08  092A'   1590 	jp	RSAVE_ERROR	!Abbruch!
                   1591 
                   1592 !UDOS-Dateidescriptor in OUTBFF aufbauen!
                   1593 RSAVE_DESCR:
07CC 2104  0000*   1594 	ld	r4, #OUTBFF	!OUTBFF loeschen!
07D0 2102  0002*   1595 	ld	r2, #OUTBFF+2
07D4 2101  003F    1596 	ld	r1, #%3F
07D8 0D45  0000    1597 	ld	@r4, #0
07DC BB41  0120    1598 	ldir	@r2, @r4, r1
07E0 2101  0000    1599 	ld	r1, #0		!Magic-Nr. im Descriptor abspeichern
                   1600 				 (wird von remote-Programm benoetigt)!
07E4 4C15  0000*   1601 	ldb	OUTBFF(r1), #%D6
07E8 D6D6  
07EA A910          1602 	inc	r1, #1
07EC 4C15  0000*   1603 	ldb	OUTBFF(r1), #%07
07F0 0707  
07F2 2101  000C    1604 	ld	r1, #%0C	!Dateityp im Descriptor abspeichern!
07F6 4C15  0000*   1605 	ldb	OUTBFF(r1), #%80
07FA 8080  
07FC 2101  000F    1606 	ld	r1, #%0F	!Recordlaenge im Descriptor abspeichern!
0800 A1D5          1607 	ld	r5, r13
0802 6E1D  0000*   1608 	ldb	OUTBFF(r1), rl5
0806 A910          1609 	inc	r1, #1
0808 6E15  0000*   1610 	ldb	OUTBFF(r1), rh5
080C 2101  0014    1611 	ld	r1, #%14	!Entry Point im Descriptor abspeichern!
0810 A1A5          1612 	ld	r5, r10
0812 6E1D  0000*   1613 	ldb	OUTBFF(r1), rl5
0816 A910          1614 	inc	r1, #1
0818 6E15  0000*   1615 	ldb	OUTBFF(r1), rh5
081C 2101  0028    1616 	ld	r1, #%28	!Anfangsadresse im Descriptor abspeichern!
0820 A195          1617 	ld	r5, r9
0822 6E1D  0000*   1618 	ldb	OUTBFF(r1), rl5
0826 A910          1619 	inc	r1, #1
0828 6E15  0000*   1620 	ldb	OUTBFF(r1), rh5
082C 2101  002A    1621 	ld	r1, #%2A	!Laenge im Descriptor abspeichern!
0830 A1B5          1622 	ld	r5, r11
0832 6E1D  0000*   1623 	ldb	OUTBFF(r1), rl5
0836 A910          1624 	inc	r1, #1
0838 6E15  0000*   1625 	ldb	OUTBFF(r1), rh5
083C 2101  007A    1626 	ld	r1, #%7A	!LOW_ADDRESS im Descriptor abspeichern!
0840 A195          1627 	ld	r5, r9
0842 6E1D  0000*   1628 	ldb	OUTBFF(r1), rl5
0846 A910          1629 	inc	r1, #1
0848 6E15  0000*   1630 	ldb	OUTBFF(r1), rh5
084C 2101  007C    1631 	ld	r1, #%7C	!HIGH_ADDRESS im Descriptor abspeichern!
0850 A195          1632 	ld	r5, r9
0852 81B5          1633 	add	r5, r11
0854 AB50          1634 	dec	r5, #1
0856 6E1D  0000*   1635 	ldb	OUTBFF(r1), rl5
085A A910          1636 	inc	r1, #1
085C 6E15  0000*   1637 	ldb	OUTBFF(r1), rh5
0860 2101  007E    1638 	ld	r1, #%7E	!STACK_SIZE im Descriptor abspeichern!
0864 4C15  0000*   1639 	ldb	OUTBFF(r1), #%80
0868 8080  
086A A910          1640 	inc	r1, #1
086C 4C15  0000*   1641 	ldb	OUTBFF(r1), #%00
0870 0000  
                   1642 
                   1643 !UDOS-Dateidescriptor (Laenge %80 Byte) aus OUTBFF senden!
0872 210C  0000*   1644 	ld	r12, #OUTBFF	!Speicheranfangsadresse fuer Dateidescriptor!
0876 210D  0080    1645 	ld	r13, #%80	!Laenge des Dateidescriptors!
                   1646 RSAVE_DESCR1:			!Schleife: Schreiben eines Blockes!
087A C10A          1647 	ldb	rh1, #10	!retries!
                   1648 RSAVE_DESCR2:			!Schleife: Wdhl. des Schreibens eines Blockes!
087C C900          1649 	ldb	rl1, #0		!Checksumme init!
087E A1C8          1650 	ld	r8, r12		!Stand r12/r13 fuer den Fall einer!
0880 A1DA          1651 	ld	r10, r13	!Wiederholung eines Blockes retten!
0882 C802          1652 	ldb	rl0, #STX	!STX senden!
0884 7F06          1653 	sc	#SC_TYWR	!Start of text!
0886 2102  0040    1654 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
088A 832D          1655 	sub	r13, r2		!r13 := restliche Datenanzahl!
088C EF03          1656 	jr	nc, RSAVE_DES1	!Datenanzahl >= BLOCKLEN
                   1657 				 --> Blocklaenge (r2) := BLOCKLEN!
088E A1A2          1658 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                   1659 				 --> Blocklaenge (r2) := Datenanzahl!
0890 210D  0000    1660 	ld	r13, #0		!restl. Datenanzahl := 0!
                   1661 RSAVE_DES1:
0894 A028          1662 	ldb	rl0, rh2	!Blocklaenge senden!
0896 7F06          1663 	sc	#SC_TYWR
0898 A0A8          1664 	ldb	rl0, rl2
089A 7F06          1665 	sc	#SC_TYWR
                   1666 RSAVE_DESCR3:			!Scheife: Ausgabe aller Daten eines Blockes!
089C 20C8          1667 	ldb	rl0, @r12
089E 8889          1668 	xorb	rl1, rl0	!Checksumme berechnen!
08A0 7F06          1669 	sc	#SC_TYWR	!Datenbyte senden!
08A2 A9C0          1670 	inc	r12, #1
08A4 F285          1671 	djnz	r2, RSAVE_DESCR3	!naechstes Datenbyte senden!
08A6 C803          1672 	ldb	rl0, #ETX	!ETX senden!
08A8 7F06          1673 	sc	#SC_TYWR
08AA A098          1674 	ldb	rl0, rl1	!Checksumme senden!
08AC 7F06          1675 	sc	#SC_TYWR
08AE 7F04          1676 	sc	#SC_TYRD	!acknowledge!
08B0 0A0B  0606    1677 	cpb	rl3, #ACK
08B4 EE03          1678 	jr	nz, RSAVE_DES3
08B6 8DD4          1679 	test	r13
08B8 E609          1680 	jr	z, RSAVE_DATEI	!Descriptor vollst. ausgegeben!
08BA E8DF          1681 	jr	RSAVE_DESCR1	!naechsten Block senden!
                   1682 RSAVE_DES3:
08BC 0A0B  1818    1683 	cpb	rl3, #CAN
08C0 E634          1684 	jr	z, RSAVE_ERROR	!Abbruch!
08C2 AA10          1685 	decb	rh1, #1
08C4 E632          1686 	jr	z, RSAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
08C6 A18C          1687 	ld	r12, r8		!r12/r13 auf Wert vor der Blockuebertragung!
08C8 A1AD          1688 	ld	r13, r10	!setzen!
08CA E8D8          1689 	jr	RSAVE_DESCR2	!Wiederholung der Blockuebertragung!
                   1690 
                   1691 !alle Bloecke mit den Daten der Datei senden!
                   1692 RSAVE_DATEI:
                   1693 	!r9 enthaelt Speicheranfangsadresse fuer Dateidaten!
                   1694 	!r11 enthaelt Bytezahl!
                   1695 RSAVE_DATEI1:			!Schleife: Schreiben eines Blockes!
08CC C10A          1696 	ldb	rh1, #10	!retries!
                   1697 RSAVE_DATEI2:			!Schleife: Wdhl. des Schreibens eines Blockes!
08CE C900          1698 	ldb	rl1, #0		!Checksumme init!
08D0 A198          1699 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
08D2 A1BA          1700 	ld	r10, r11	!Wiederholung eines Blockes retten!
08D4 C802          1701 	ldb	rl0, #STX	!STX senden!
08D6 7F06          1702 	sc	#SC_TYWR	!Start of text!
08D8 2102  0040    1703 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
08DC 832B          1704 	sub	r11, r2		!r11 := restliche Datenanzahl!
08DE EF03          1705 	jr	nc, RSAVE_DAT1	!Datenanzahl >= BLOCKLEN
                   1706 				 --> Blocklaenge (r2) := BLOCKLEN!
08E0 A1A2          1707 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                   1708 				 --> Blocklaenge (r2) := Datenanzahl!
08E2 210B  0000    1709 	ld	r11, #0		!restl. Datenanzahl := 0!
                   1710 RSAVE_DAT1:
08E6 A028          1711 	ldb	rl0, rh2	!Blocklaenge senden!
08E8 7F06          1712 	sc	#SC_TYWR
08EA A0A8          1713 	ldb	rl0, rl2
08EC 7F06          1714 	sc	#SC_TYWR
                   1715 RSAVE_DATEI3:			!Scheife: Ausgabe aller Daten eines Blockes!
08EE 93F8          1716 	push	@r15, r8
08F0 6108  0000*   1717 	ld	r8, PC_SEG
08F4 7F01          1718 	sc	#SC_SEGV
08F6 2088          1719 	ldb	rl0, @r8	!Datenbyte aus Speicher lesen (segmentiert)!
08F8 7F02          1720 	sc	#SC_NSEGV
08FA 97F8          1721 	pop	r8, @r15
08FC 8889          1722 	xorb	rl1, rl0	!Checksumme berechnen!
08FE 7F06          1723 	sc	#SC_TYWR	!Datenbyte senden!
0900 A990          1724 	inc	r9, #1
0902 F28B          1725 	djnz	r2, RSAVE_DATEI3	!naechstes Datenbyte senden!
0904 C803          1726 	ldb	rl0, #ETX	!ETX senden!
0906 7F06          1727 	sc	#SC_TYWR
0908 A098          1728 	ldb	rl0, rl1	!Checksumme senden!
090A 7F06          1729 	sc	#SC_TYWR
090C 7F04          1730 	sc	#SC_TYRD	!acknowledge!
090E 0A0B  0606    1731 	cpb	rl3, #ACK
0912 EE03          1732 	jr	nz, RSAVE_DAT3
0914 8DB4          1733 	test	r11
0916 E60C          1734 	jr	z, RSAVE_END	!Datei vollst. ausgegeben!
0918 E8D9          1735 	jr	RSAVE_DATEI1	!naechsten Block senden!
                   1736 RSAVE_DAT3:
091A 0A0B  1818    1737 	cpb	rl3, #CAN
091E E605          1738 	jr	z, RSAVE_ERROR	!Abbruch!
0920 AA10          1739 	decb	rh1, #1
0922 E603          1740 	jr	z, RSAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
0924 A189          1741 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
0926 A1AB          1742 	ld	r11, r10	!setzen!
0928 E8D2          1743 	jr	RSAVE_DATEI2	!Wiederholung der Blockuebertragung!
                   1744 
                   1745 !Uebertragungsfehler! 
                   1746 RSAVE_ERROR:
092A 2102  001A'   1747 	ld	r2, #TXT_ABO
092E 7F0C          1748 	sc	#SC_WR_MSG	!Textausgabe!
                   1749 
                   1750 !Ende!
                   1751 RSAVE_END:
0930 C818          1752 	ldb	rl0, #CAN	!Abbruch senden!
0932 7F06          1753 	sc	#SC_TYWR
0934 7F04          1754 	sc	#SC_TYRD
0936 6200  0000*   1755 	resb	FLAG0, #0
093A 57F0  0000*   1756 	pop	PC_SEG, @r15
093E 9E08          1757 	ret
0940               1758     end RM_SAVE
                   1759 
                   1760 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1761 PROCEDURE RM_QUIT
                   1762 QUIT-Routine "Lokales System" (Monitorkommando)
                   1763 Rueckkehr in lokales System (local Mode) -
                   1764 U8000-Softwaremonitor (16-Bit-Teil) bleibt aktiv
                   1765 
                   1766 Kommandoeingabe: RQ
                   1767 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1768 
                   1769   GLOBAL
0940               1770     RM_QUIT procedure
                   1771       entry
                   1772 !Quit-Meldung (SOH, ESC, 'Q') an local senden!
0940 C801          1773 	ldb	rl0, #SOH
0942 7F06          1774 	sc	#SC_TYWR
0944 C81B          1775 	ldb	rl0, #ESC
0946 7F06          1776 	sc	#SC_TYWR
0948 C851          1777 	ldb	rl0, #'Q'
094A 7F06          1778 	sc	#SC_TYWR
094C 7F04          1779 	sc	#SC_TYRD	!acknowledge!
094E 9E08          1780 	ret
0950               1781     end RM_QUIT
                   1782 
                   1783 end p_gesa
                   1784 

   0 errors
Assembly complete
