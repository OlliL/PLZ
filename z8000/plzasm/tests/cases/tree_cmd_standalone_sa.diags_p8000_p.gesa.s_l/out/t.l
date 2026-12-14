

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
                     62   CONSTANT
                     63 PTYPORT			:= %40AC
                     64 
                     65   EXTERNAL
                     66 !INIT_CTC0_0		procedure		 Modul p_init!
                     67 INIT_CTC0_1		procedure		!Modul p_init!
                     68 !INIT_SIO0_A		procedure		 Modul p_init!
                     69 INIT_SIO0_B		procedure		!Modul p_init!
                     70 CMDLOP			procedure		!Modul p_init!
                     71 ERROR			procedure		!Modul p_init!
                     72 NMI_INT			procedure		!Modul p_init!
                     73 
                     74 PTY_INT			procedure		!Modul p_term!
                     75 PTY_ERR			procedure		!Modul p_term!
                     76 KOPPEL_INT		procedure		!Modul p_term!
                     77 INCPTR			procedure		!Modul p_term!
                     78 TYRD			procedure		!Modul p_term!
                     79 TYWR			procedure		!Modul p_term!
                     80 TYRD_UDOS_INT		procedure		!Modul p_term!
                     81 TYRD_UDOS_POL		procedure		!Modul p_term!
                     82 TYWR_UDOS_INT		procedure		!Modul p_term!
                     83 TYWR_UDOS_POL		procedure		!Modul p_term!
                     84 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     85 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     86 KP_OUTB			procedure		!Modul p_term!
                     87 KP_INB			procedure		!Modul p_term!
                     88 RD_LINE_BFF		procedure		!Modul p_term!
                     89 RD_LINE_INBFF		procedure		!Modul p_term!
                     90 WR_CRLF			procedure		!Modul p_term!
                     91 WR_MSG			procedure		!Modul p_term!
                     92 WR_OUTBFF_CR		procedure		!Modul p_term!
                     93 WR_OUTBFF		procedure		!Modul p_term!
                     94 HTOB			procedure		!Modul p_term!
                     95 BTOH16			procedure		!Modul p_term!
                     96 BTOH8			procedure		!Modul p_term!
                     97 GET_CHR			procedure		!Modul p_term!
                     98 GET_SIGN		procedure		!Modul p_term!
                     99 GET_SIGNW		procedure		!Modul p_term!
                    100 GET_SGNR		procedure		!Modul p_term!
                    101 GET_HEXZ		procedure		!Modul p_term!
                    102 GET_ADR			procedure		!Modul p_term!
                    103 GET_PAR			procedure		!Modul p_term!
                    104 RD_DATA			procedure		!Modul p_term!
                    105 GET_DATA		procedure		!Modul p_term!
                    106 WR_R5_RDDATA		procedure		!Modul p_term!
                    107 WR_OBF_RDDATA		procedure		!Modul p_term!
                    108 PUT_CHR			procedure		!Modul p_term!
                    109 PUT_3C			procedure		!Modul p_term!
                    110 PUT_2CHR		procedure		!Modul p_term!
                    111 PUT_SEGNR		procedure		!Modul p_term!
                    112 PUT_SGNR		procedure		!Modul p_term!
                    113 
                    114 DISPLAY			procedure		!Modul p_comm!
                    115 COMPARE			procedure		!Modul p_comm!
                    116 FILL			procedure		!Modul p_comm!
                    117 MOVE			procedure		!Modul p_comm!
                    118 PORT_READ		procedure		!Modul p_comm!
                    119 PORT_WRITE		procedure		!Modul p_comm!
                    120 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    121 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    122 HARD_DISK_READ		procedure		!Modul p_comm!
                    123 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    124 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    125 FLOPPY_READ		procedure		!Modul p_comm!
                    126 FLOPPY_WRITE		procedure		!Modul p_comm!
                    127 
                    128 REGISTER		procedure		!Modul p_brk!
                    129 SAVREG			procedure		!Modul p_brk!
                    130 BREAK			procedure		!Modul p_brk!
                    131 GO			procedure		!Modul p_brk!
                    132 GO_NXT			procedure		!Modul p_brk!
                    133 NEXT			procedure		!Modul p_brk!
                    134 RETI_CTC0_3		procedure		!Modul p_brk!
                    135 
                    136 TEST_			procedure		!Modul p_test!
                    137 
                    138 GET			procedure		!Modul p_gesa!
                    139 SAVE			procedure		!Modul p_gesa!
                    140 QUIT8			procedure		!Modul p_gesa!
                    141 QUIT8_RESET		procedure		!Modul p_gesa!
                    142 FLOPPY			procedure		!Modul p.gesa!
                    143 RM_GET			procedure		!Modul p_gesa!
                    144 RM_SAVE			procedure		!Modul p_gesa!
                    145 RM_QUIT			procedure		!Modul p_gesa!
                    146 
                    147 OS_BOOT			procedure		!Modul p_boot!
                    148 AUTOBOOT		procedure		!Modul p_boot!
                    149 
                    150 DISK			procedure		!Modul p_disk!
                    151 
                    152 !
                    153 QUIT			procedure		Modul p_ldsd
                    154 LOAD			procedure		Modul p_ldsd
                    155 MCZ_INT			procedure		Modul p_ldsd
                    156 MCZ_ERR			procedure		Modul p_ldsd
                    157 TYWR_MCZ		procedure		Modul p_ldsd
                    158 WOCF_MCZ		procedure		Modul p_ldsd
                    159 SEND			procedure		Modul p_ldsd
                    160 !
                    161 
                    162 MON16_1H		word			!Modul p.crc!
                    163 N_MON16_1H		word			!Modul p.crc!
                    164 MON16_1L		word			!Modul p.crc!
                    165 N_MON16_1L		word			!Modul p.crc!
                    166 MON16_2H		word			!Modul p.crc!
                    167 N_MON16_2H		word			!Modul p.crc!
                    168 MON16_2L		word			!Modul p.crc!
                    169 N_MON16_2L		word			!Modul p.crc!
                    170 
                    171 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    172 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    173 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    174 
                    175   EXTERNAL
                    176 RAM_ANF		ARRAY [%10 WORD]
                    177 NSP_OFF		WORD
                    178 		ARRAY [%3F WORD]	!Stackbereich!
                    179 STACK		WORD
                    180 		ARRAY [4 WORD]
                    181 _numterm	WORD 			!Anzahl der Terminals!
                    182 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    183 					 betrieb ueber Koppelschnittstelle:
                    184 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    185 									leer
                    186 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    187 								  nicht leer!
                    188 		BYTE
                    189 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    190 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    191 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    192 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    193 					 gesteuerte Eingabe vom Terminal-
                    194 					 kanal!
                    195 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
                    196 MAXLEN		WORD			!maximale Zeilenlaenge!
                    197 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    198 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    199 		                         (Pufferlaenge)!
                    200 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    201 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    202 					 (naechster freier Platz)!
                    203 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    204 					 (naechstes auszulesende Zeichen)!
                    205 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    206 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    207 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    208 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    209 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    210 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    211 W23B4		WORD
                    212 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    213 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    214 					 schreibenden PORT-Datenwert!	
                    215 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    216 		WORD			!unbenutzt!
                    217 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    218 SVSTK		LONG
                    219 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    220 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    221 FCW_		WORD			!FCW im Registerrettungsbereich!
                    222 RF_CTR		WORD			!Merker: Refresh Control Register!
                    223 N4_		WORD			!Normalstack R14!
                    224 N5_		WORD			!Normalstack R15!
                    225 PS_		WORD			!Program-Status-Area Segment!
                    226 PO_	 	WORD			!Program-Status-Area Offset!
                    227 		WORD			!unbenutzt!
                    228 !Flags!
                    229 FLAG0	BYTE
                    230 FLAG1	BYTE
                    231 !Variablen (initialisiert bei Systemstart)!
                    232 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    233 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    234 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    235 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    236 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    237 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    238 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    239 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    240 PROMT	WORD		!Promt-Zeichen (%2000)!
                    241 !---------------------------------------------------!
                    242 !Program Status Area (initialisiert bei Systemstart)!
                    243 PSAREA
                    244 !		                    ID    FCW   PCSEG PCOFF!
                    245 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    246 		               RESERVED!
                    247 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    248 		               UNIMLEMENTED INSTRUCTIONS!
                    249 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    250 		               PRIVILEGED INSTRUCTIONS!
                    251 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    252 		               SYSTEM_CALL INSTRUCTIONS!
                    253 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR]
                    254 		               SEGMENT TRAP!
                    255 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT]
                    256 		               NONMASKABLE INTERRUPT
                    257 		               (AUTOBOOT vor erster Terminaleingabe;
                    258 		                NMI_INT nach erster Terminaleingabe)!
                    259 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    260 		               NONVECTORED INTERRUPT!
                    261 ! VECTORED INTERRUPT!
                    262 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    263 		               VECTORED INTERRUPT (ID, FCW)!
                    264 ! VI - Sprung-Tabelle (128 Eintraege) !
                    265 !		                    SEG   OFFSET!
                    266 !CTC0!
                    267 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    268 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    269 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    270 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    271 		               fuer GO bzw. NEXT!
                    272 !PIO1!
                    273 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    274 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    275 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    276 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    277 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    278 !SIO0!
                    279 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    280 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    281 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    282 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    283 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    284 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    285 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    286 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    287 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_INT)
                    288 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    289 		ARRAY [2 WORD] !:= [%8000 VI_ERR]   (vorher MCZ_ERR)
                    290 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    291 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    292 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    293 !---------------------------------------------------!
                    294  
                    295 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    296 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    297 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    298 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    299 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    300 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    301 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    302 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    303 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    304 ERR_CNT		WORD	!Fehlerzaehler!
                    305 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    306 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    307 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    308 REM_MMU1	WORD
                    309 REM_MMU2	WORD
                    310 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    311 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    312 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    313 
                    314 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    315 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    316 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    317 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    318 					 (naechster freier Platz)!
                    319 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    320 			 		 naechstes auszulesende Zeichen)!
                    321 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    322 					 gesteuerte Eingabe bei Dateitransfer
                    323 					 von/zu UDOS bzw. Blocktransfer!
                    324 
                    325 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    326 System Calls
                    327 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    328 
                    329   CONSTANT
                    330 SC_SEGV			:= %01		!Modul p.term!
                    331 SC_NSEGV		:= %02		!Modul p.term!
                    332 SC_TYRD			:= %04		!Modul p.term!
                    333 SC_TYWR			:= %06		!Modul p.term!
                    334 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    335 SC_WR_CRLF		:= %0A		!Modul p.term!
                    336 SC_WR_MSG		:= %0C		!Modul p.term!
                    337 SC_BTOH16		:= %0E		!Modul p.term!
                    338 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    339 SC_BTOH8		:= %12		!Modul p.term!
                    340 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    341 SC_PUT_CHR		:= %16		!Modul p.term!
                    342 !
                    343 SC_WOCF_MCZ		:= %18		Modul p.ldsd
                    344 SC_TYWR_MCZ		:= %1A		Modul p.ldsd
                    345 !
                    346 SC_CMDLOP		:= %1C		!Modul p.init!
                    347 SC_DISK			:= %1E		!Modul p.disk!
                    348 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    349 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    350 SC_FLOPPY		:= %24		!Modul p.gesa!
                    351 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    352 
                    353 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    354 spezielle ASCII-Zeichen
                    355 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    356 
                    357   CONSTANT
                    358 SOH	:= %01
                    359 STX	:= %02
                    360 ETX	:= %03
                    361 EOT	:= %04
                    362 ACK	:= %06
                    363 BEL	:= %07
                    364 BS	:= %08
                    365 LF	:= %0A
                    366 CR	:= %0D
                    367 NAK	:= %15
                    368 CAN	:= %18
                    369 ESC	:= %1B
                    370 
                    371 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    372 Hardwareadressen
                    373 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    374 
                    375   CONSTANT
                    376 
                    377 !8-Bit-Teil!
                    378 
                    379 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    380 SIO0C_B_8	:= %27
                    381 
                    382 !16-Bit-Teil!
                    383 
                    384 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    385 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    386 SIO0D_A	:= SIO0 + 0
                    387 SIO0D_B	:= SIO0 + 2
                    388 SIO0C_A	:= SIO0 + 4
                    389 SIO0C_B	:= SIO0 + 6
                    390 
                    391 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    392 			 Kanal B (XB4/TTY7): unbenutzt!
                    393 SIO1D_A	:= SIO1 + 0
                    394 SIO1D_B	:= SIO1 + 2
                    395 SIO1C_A	:= SIO1 + 4
                    396 SIO1C_B	:= SIO1 + 6
                    397 
                    398 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    399 			 fuer Terminal und Kommandos "GE", "S", 
                    400 			 "Q", "QRES", "O U" und Floppytreiber
                    401 			 Kanal A: Datenausgabe
                    402 			 Kanal B: Statusausgabe/Steuerport!
                    403 PIO0D_A	:= PIO0 + 0
                    404 PIO0D_B	:= PIO0 + 2
                    405 PIO0C_A	:= PIO0 + 4
                    406 PIO0C_B	:= PIO0 + 6
                    407 
                    408 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    409 			 fuer Terminal und Kommandos "GE", "S",
                    410 			 "Q", "QRES", "O U" und Floppytreiber
                    411                          Kanal A: Dateneingabe
                    412 			 Kanal B: Statuseingabe/Steuerport!
                    413 PIO1D_A	:= PIO1 + 0
                    414 PIO1D_B	:= PIO1 + 2
                    415 PIO1C_A	:= PIO1 + 4
                    416 PIO1C_B	:= PIO1 + 6
                    417 
                    418 PIO2	:= %FFA1	!(XB5): Winchester
                    419                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    420 PIO2D_A	:= PIO2 + 0
                    421 PIO2D_B	:= PIO2 + 2
                    422 PIO2C_A	:= PIO2 + 4
                    423 PIO2C_B	:= PIO2 + 6
                    424 
                    425 CTC0	:= %FFA9
                    426 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    427 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    428 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    429 CTC0_3	:= CTC0 + 6	! Next !
                    430 
                    431 CTC1	:= %FFB1
                    432 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    433 CTC1_1	:= CTC1 + 2
                    434 CTC1_2	:= CTC1 + 4
                    435 CTC1_3	:= CTC1 + 6
                    436 
                    437 S_BNK	:= %FFC1	!SWITCH-BANK:
                    438 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    439 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    440 				=1 - Monitor PROM+RAM ausschalten
                    441 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    442 			 Bit 2: Seg. Usr.
                    443 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    444                                      Paritaetsfehler loeschen
                    445                                 =1 - Paritaetspruefung eingeschaltet
                    446 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    447 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    448 
                    449 SBREAK	:= %FFC9	!System Break Register!
                    450 NBREAK	:= %FFD1	!Normal Break Register!
                    451 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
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
                    489 !ende mon16.include!
                    490 
                    491 !******************************************************************************
                    492 modulspezifische Vereinbarungen
                    493 ******************************************************************************!
                    494 
                    495   CONSTANT
                    496 FILETYP		:= %05	!binary file/mit Uebertragung des Dateidescriptors!
                    497 BLOCKLEN	:= %40	!Laenge eines Blockes bei SAVE!
                    498 
                    499   INTERNAL
0000 0017           500 TXT_ILA
                    501 	WORD	:= 23
0002 49  4E  43     502 	ARRAY [* BYTE] := 'INCORRECT LOAD ADDRESS%0D'
0005 4F  52  52  
0008 45  43  54  
000B 20  4C  4F  
000E 41  44  20  
0011 41  44  44  
0014 52  45  53  
0017 53  0D  
001A 0006           503 TXT_ABO
                    504 	WORD	:= 6
001C 41  42  4F     505 	ARRAY [* BYTE] := 'ABORT%0D'
001F 52  54  0D  
0022 000C           506 TXT_EPNT
                    507 	WORD	:= 12
0024 45  4E  54     508 	ARRAY [* BYTE] := 'ENTRY POINT '
0027 52  59  20  
002A 50  4F  49  
002D 4E  54  20  
                    509 
                    510 
                    511 !******************************************************************************
                    512 Prozeduren
                    513 ******************************************************************************!
                    514 
                    515 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    516 PROCEDURE GET
                    517 GET-Routine "8-Bit-Teil" (Monitorkommando)
                    518 Laden einer UDOS-Procedure-Datei (von 8-Bit-Teil) in RAM
                    519 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    520 
                    521 Kommandoeingabe: GE filename [<segnr>]
                    522 		    (Dateiname Segmentnummer(implizit PC_SEG))
                    523 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    524 
                    525   GLOBAL
0030                526     GET procedure
                    527       entry
0030 4C04  40AC     528 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0034 5E06  0000*    529 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                    530 
0038 4D08  0000*    531 	clr	COUNT_UDOS
003C 4D08  0000*    532 	clr	INPTR_UDOS
0040 4D08  0000*    533 	clr	OUTPTR_UDOS
                    534 
                    535 !Auswertung der eingegebenen Parameter!
0044 5F00  0000*    536 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
0048 5E06  0000*    537 	jp 	z, ERROR	!kein Dateinamen angegeben!
004C 6102  0000*    538 	ld	r2, INPTR
0050 AB20           539 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
0052 7622  0000*    540 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
0056 6F02  0000*    541 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                    542 
005A 53F0  0000*    543 	push	@r15, PC_SEG
005E 5F00  0000*    544 	call	GET_SIGN	!rl0 := 1. Zeichen der Segmentangabe ('<')!
0062 5F00  0000*    545 	call	GET_SGNR	!r2 := Segmentnummer (implizit PC_SEG)!
0066 6F02  0000*    546 	ld	PC_SEG, r2	!Segmentnummer merken!
                    547 
                    548 !Startmeldung an 8-Bit-Teil senden (Datenbyte: "S")!
006A C853           549 	ldb	rl0, #'S'	!Datenbyte: 8-Bit-Teil soll Datei senden!
006C 7F22           550 	sc	#SC_TYWR_UDOS_INT
006E 7F20           551 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    552 !Ausgabe Filetyp an 8-Bit-Teil! 
0070 C805           553 	ldb	rl0, #FILETYP
0072 7F22           554 	sc	#SC_TYWR_UDOS_INT
0074 7F20           555 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    556 !Ausgabe Dateinamen an 8-Bit-Teil!
0076 C10A           557 	ldb	rh1, #10	!retries!
                    558 GET_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                    559 					   Dateinamen!
0078 C900           560 	ldb	rl1, #0		!Checksumme init!
007A 6108  0000*    561 	ld	r8, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
007E C802           562 	ldb	rl0, #STX	!Start of Text!
0080 7F22           563 	sc	#SC_TYWR_UDOS_INT
                    564 GET_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0082 2088           565 	ldb	rl0 ,@r8	!Zeichen von filename!
0084 A980           566 	inc	r8, #1
0086 0A08  2020     567 	cpb	rl0, #' '	!ende filename ?!
008A E606           568 	jr	z, GET_OP1	!ja!
008C 0A08  0D0D     569 	cpb	rl0, #CR	!ende filename ?!
0090 E603           570 	jr	z, GET_OP1	!ja!
0092 8889           571 	xorb	rl1, rl0	!Checksumme berechnen!
0094 7F22           572 	sc	#SC_TYWR_UDOS_INT
0096 E8F5           573 	jr	GET_OPEN2
                    574 GET_OP1:			
0098 C803           575 	ldb	rl0, #ETX	!end of text!
009A 7F22           576 	sc	#SC_TYWR_UDOS_INT
009C AC98           577 	exb	rl0, rl1
009E 7F22           578 	sc	#SC_TYWR_UDOS_INT	!Checksumme ausgeben!
00A0 7F20           579 	sc	#SC_TYRD_UDOS_INT	!Warten auf Quittung!
00A2 A2B7           580 	resb	rl3, #7
00A4 0A0B  0606     581 	cpb	rl3, #ACK
00A8 E607           582 	jr	z, GET_DESCR	!filename richtig uebertragen
                    583 			 	 file vorhanden!
00AA 0A0B  1818     584 	cpb	rl3, #CAN	!Abbrechen ?!
00AE 5E06  01BE'    585 	jp	z, GET_ERROR	!ja!
00B2 F11E           586 	dbjnz	rh1, GET_OPEN1	!naechster Versuch!
00B4 5E08  01BE'    587 	jp	GET_ERROR	!Abbruch!
                    588 
                    589 !UDOS-Dateidescriptor (Laenge %80 Byte) empfangen und in INBFF abspeichern!
                    590 GET_DESCR:
00B8 2109  0000*    591 	ld	r9, #INBFF	!Speicheranfangsadresse fuer Dateidescriptor!
00BC 210B  0080     592 	ld	r11, #%80	!Laenge des Dateidescriptors!
                    593 GET_DESCR1:			!Schleife: Lesen eines Blockes!
00C0 C10A           594 	ldb	rh1, #10	!retries!
                    595 GET_DESCR2:			!Schleife: Wdhl. des Lesens eines Blockes!
00C2 C900           596 	ldb	rl1, #0		!Checksumme init!
00C4 A198           597 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
00C6 A1BA           598 	ld	r10, r11	!Wiederholung eines Blockes retten!
00C8 7F20           599 	sc	#SC_TYRD_UDOS_INT	!1. Zeichen eines Blockes!
00CA A2B7           600 	resb	rl3, #7
00CC 0A0B  0404     601 	cpb	rl3, #EOT	!Ende der Uebertragung?!
00D0 EE02           602 	jr	nz, GET_DES1	!nein!
00D2 7F20           603 	sc	#SC_TYRD_UDOS_INT	!noch 1 Zeichen im Puffer!
00D4 E87A           604 	jr	GET_END		!EOT empfangen --> ENDE!
                    605 GET_DES1:
00D6 0A0B  1818     606 	cpb	rl3, #CAN
00DA E671           607 	jr	z, GET_ERROR	!Abbruch von 8-Bit-Teil!
00DC 0A0B  0202     608 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
00E0 EE0C           609 	jr	nz, GET_DESCR4	!warten auf ETX und Uebertragung wiederholen!
00E2 7F20           610 	sc	#SC_TYRD_UDOS_INT
00E4 A0B2           611 	ldb	rh2, rl3
00E6 7F20           612 	sc	#SC_TYRD_UDOS_INT
00E8 A0BA           613 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    614 GET_DESCR3:			!Scheife: Eingabe aller Daten eines Blockes!
00EA 7F20           615 	sc	#SC_TYRD_UDOS_INT	!Daten lesen!
00EC 8DB4           616 	test	r11
00EE E603           617 	jr	z,GET_DES2	!Descriptor bereits vollst. eingelsen -->
                    618 				 ggf. restl. Daten des Blockes ignorieren!
00F0 2E9B           619 	ldb	@r9, rl3	!Datenbyte in Puffer abspeichern!
00F2 A990           620 	inc	r9, #1
00F4 ABB0           621 	dec	r11, #1		!Zaehler decr!
                    622 GET_DES2:
00F6 88B9           623 	xorb	rl1, rl3	!Checksumme berechnen!
00F8 F288           624 	djnz	r2, GET_DESCR3	!naechstes Datenbyte einlesen!
                    625 GET_DESCR4:			!Schleife: Warten auf ETX!
00FA 7F20           626 	sc	#SC_TYRD_UDOS_INT
00FC A2B7           627 	resb	rl3, #7
00FE 0A0B  0303     628 	cpb	rl3, #ETX
0102 EEFB           629 	jr	nz, GET_DESCR4
                    630  
0104 7F20           631 	sc	#SC_TYRD_UDOS_INT	!Checksumme!
0106 8A9B           632 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0108 EE05           633 	jr	nz, GET_DES3	!Fehler!
                    634  
010A 8DB4           635 	test	r11
010C E60A           636 	jr	z, GET_DESCR5	!Descriptor vollstaendig eingelesen!
010E C806           637 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0110 7F22           638 	sc	#SC_TYWR_UDOS_INT
0112 E8D6           639 	jr	GET_DESCR1	!naechsten Block einlesen!
                    640 GET_DES3:
0114 AA10           641 	decb	rh1, #1
0116 E653           642 	jr	z, GET_ERROR	!Abbruch!
                    643  
0118 A189           644 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
011A A1AB           645 	ld	r11, r10	!setzen!
011C C815           646 	ldb	rl0, #NAK	!n mal wiederholen!
011E 7F22           647 	sc	#SC_TYWR_UDOS_INT
0120 E8D0           648 	jr	GET_DESCR2	!Wiederholung der Blockuebertragung!
                    649 
                    650 GET_DESCR5:			!Test auf zulaessige Anfangsadresse!
0122 2101  0028     651 	ld	r1, #%28	!relative Adresse der Anfangsadresse im
                    652 				 Dateidescriptor!
0126 6115  0000*    653 	ld	r5, INBFF(r1)
012A ACD5           654 	exb	rh5, rl5	!r5 := Anfangsadresse fuer Dateidaten!
012C 6100  0000*    655 	ld	r0, PC_SEG
0130 A30F           656 	res	r0, #15
0132 8D04           657 	test	r0
0134 EE06           658 	jr	nz, GET_DES4	!Segmentnummer ungleich 0!
0136 0B05  8000     659 	cp	r5, #%8000	!kleinste zulaessige Dateianfangsadresse 
                    660 				 im Segment 0!
013A EF03           661 	jr	nc, GET_DES4	!zulaessig!
013C 2102  0000'    662 	ld	r2, #TXT_ILA
0140 E840           663 	jr	GET_ERROR1	!unzulaessige Anfangsadresse!
                    664 GET_DES4:
0142 C806           665 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0144 7F22           666 	sc	#SC_TYWR_UDOS_INT
                    667 
                    668 !Einlesen aller Bloecke mit den Daten der Datei! 
                    669 GET_DATEI:
0146 A159           670 	ld	r9, r5		!r9 := Anfangsadresse fuer Dateidaten!
                    671 GET_DATEI1:			!Schleife: Lesen eines Blockes!
0148 C10A           672 	ldb	rh1, #10	!retries!
                    673 GET_DATEI2:			!Schleife: Wdhl. des Lesens eines Blockes!
014A C900           674 	ldb	 rl1, #0	!Checksumme init!
014C A198           675 	ld	r8, r9		!Buffer Pointer retten!
014E 7F20           676 	sc	#SC_TYRD_UDOS_INT
0150 A2B7           677 	resb	rl3, #7
0152 0A0B  0404     678 	cpb	rl3, #EOT	!Ende der Uebertragung?!
0156 EE02           679 	jr	nz, GET_DAT1	!nein!
0158 7F20           680 	sc	#SC_TYRD_UDOS_INT	!noch 1 Zeichen im Puffer!
015A E826           681 	jr	GET_EPNT	!file geladen!
                    682 GET_DAT1:
015C 0A0B  1818     683 	cpb	rl3, #CAN
0160 E62E           684 	jr	z, GET_ERROR	!Abbruch von 8-Bit-Teil!
0162 0A0B  0202     685 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
0166 EE0F           686 	jr	nz, GET_DATEI4	!warten auf ETX und Uebertragung wiederholen!
0168 7F20           687 	sc	#SC_TYRD_UDOS_INT
016A A0B2           688 	ldb	rh2, rl3
016C 7F20           689 	sc	#SC_TYRD_UDOS_INT
016E A0BA           690 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    691 GET_DATEI3:			!Scheife: Eingabe aller Daten eines Blockes!
0170 7F20           692 	sc	#SC_TYRD_UDOS_INT	!Daten lesen!
0172 93F8           693 	push	@r15, r8
0174 6108  0000*    694 	ld	r8, PC_SEG
0178 7F01           695 	sc	#SC_SEGV
017A 2E8B           696 	ldb	@r8, rl3	!Datenbyte in Speicher schreiben (segmentiert)!
017C 7F02           697 	sc	#SC_NSEGV
017E 97F8           698 	pop	r8, @r15
0180 A990           699 	inc	r9, #1
0182 88B9           700 	xorb	rl1, rl3	!Checksumme berechnen!
0184 F28B           701 	djnz	r2, GET_DATEI3
                    702 GET_DATEI4:			!Schleife: Warten auf ETX!
0186 7F20           703 	sc	#SC_TYRD_UDOS_INT
0188 A2B7           704 	resb	rl3, #7
018A 0A0B  0303     705 	cpb	rl3, #ETX
018E EEFB           706 	jr	nz, GET_DATEI4
                    707  
0190 7F20           708 	sc	#SC_TYRD_UDOS_INT	!Checksumme!
0192 8A9B           709 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0194 EE03           710 	jr	nz, GET_DAT3	!Fehler!
                    711  
0196 C806           712 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0198 7F22           713 	sc	#SC_TYWR_UDOS_INT
019A E8D6           714 	jr	GET_DATEI1	!und naechsten Block einlesen!
                    715 GET_DAT3:
019C AA10           716 	decb	rh1, #1
019E E60F           717 	jr	z, GET_ERROR	!Abbruch!
                    718  
01A0 A189           719 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
01A2 C815           720 	ldb	rl0, #NAK	!n mal wiederholen!
01A4 7F22           721 	sc	#SC_TYWR_UDOS_INT
01A6 E8D1           722 	jr	GET_DATEI2	!Wiederholung der Blockuebertragung!
                    723 
                    724 !Ausgabe des ENTRY POINT!
                    725 GET_EPNT:
01A8 2102  0022'    726 	ld	r2, #TXT_EPNT
01AC 7F0C           727 	sc	#SC_WR_MSG	!Textausgabe!
01AE 2101  0014     728 	ld	r1, #%14	!relat. Adr. des Entry Point im Descriptor!
01B2 6115  0000*    729 	ld	r5, INBFF(r1)	
01B6 ACD5           730 	exb	rh5, rl5	!r5 := ENTRY POINT!
01B8 7F0E           731 	sc	#SC_BTOH16
01BA 7F10           732 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Entry Point!
01BC E806           733 	jr	GET_END
                    734 
                    735 !Uebertragungsfehler! 
                    736 GET_ERROR:
01BE 2102  001A'    737 	ld	r2, #TXT_ABO
                    738 GET_ERROR1:
01C2 7F0C           739 	sc	#SC_WR_MSG	!Textausgabe!
01C4 C818           740 	ldb	rl0, #CAN	!Abbruch senden!
01C6 7F22           741 	sc	#SC_TYWR_UDOS_INT
01C8 7F20           742 	sc	#SC_TYRD_UDOS_INT
                    743 
                    744 !Ende!
                    745 GET_END:
01CA 57F0  0000*    746 	pop	PC_SEG, @r15
01CE 9E08           747 	ret
01D0                748     end GET
                    749 
                    750 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    751 PROCEDURE SAVE
                    752 SAVE-Routine "8-Bit-Teil" (Monitorkommando)
                    753 Abspeichern eines Speicherinhaltes als UDOS-Procedure-Datei (8-Bit-Teil)
                    754 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    755 
                    756 Kommandoeingabe: S filename [<segnr>]offset1 offset2 [E=Entry_point]
                    757 							[RL=Record_length]
                    758 		   (Dateiname Anfangsadresse Endadresse Eintrittspunkt
                    759 							     Recordlaenge)
                    760 		   (Segmentnummer implizit PC_SEG,
                    761 		    Eintrittspunkt implizit Anfangsadresse,
                    762 		    Recordlaenge implizit %100)
                    763 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    764 
                    765   GLOBAL
01D0                766     SAVE procedure
                    767       entry
01D0 4C04  40AC     768 	testb	PTYPORT		!8-Bit-Teil aktiv?!
01D4 5E06  0000*    769 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                    770 
01D8 4D08  0000*    771 	clr	COUNT_UDOS
01DC 4D08  0000*    772 	clr	INPTR_UDOS
01E0 4D08  0000*    773 	clr	OUTPTR_UDOS
                    774 
                    775 !Auswertung der eingegebenen Parameter!
                    776 ! PC_SEG := Anfangsadresse (Segmentnummer)
                    777   r9     := Anfangsadresse (Offset)
                    778   r11    := Bytezahl
                    779   r10    := Entry Point
                    780   r13    := Record Length!
01E4 5F00  0000*    781 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
01E8 5E06  0000*    782 	jp 	z, ERROR	!kein Dateinamen angegeben!
01EC 6102  0000*    783 	ld	r2, INPTR
01F0 AB20           784 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
01F2 7622  0000*    785 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
01F6 6F02  0000*    786 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                    787 
01FA 5F00  0000*    788 	call	GET_SIGN	!rl0 := 1. Zeichen der Anfangsadresse!
01FE 5E06  0000*    789 	jp	z, ERROR	!keine Anfangsadresse angegeben!
0202 5F00  0000*    790 	call	GET_ADR		!rr2 := angegebene Anfangsadresse / 
                    791 				 rl0 := 1. Zeichen der Endadresse!
0206 9428           792 	ldl	rr8, rr2	!rr8 := angegebene Anfangsadresse!
0208 5E06  0000*    793 	jp	z, ERROR	!keine Offsetadresse oder kein weiterer
                    794 				 Parameter angegeben!
                    795 
020C 5F00  0000*    796 	call	GET_ADR		!r3 := angegebene Endadresse /
                    797 			   	 rl0 := 1. Zeichen des naechsten Parameters!
0210 8C01           798 	ldctlb	rh0, FLAGS	!Stand Z-Flag retten!
0212 8393           799 	sub	r3,r9
0214 5E07  0000*    800 	jp	c, ERROR	!Endadresse < Anfangsadresse!
0218 A930           801 	inc	r3	
021A A13B           802 	ld	r11, r3		!r11:=Bytezahl!
021C A19A           803 	ld	r10, r9		!impliziter Wert fuer Entry Point = Anf.-Adr.!
021E 210D  0100     804 	ld	r13, #%100	!impliziter Wert fuer Record length!
0222 A606           805 	bitb	rh0, #6		!Z-Flag testen!
0224 EE28           806 	jr	nz, SAVE_PAR2	!kein weiterer Parameter angegeben!
                    807 
0226 0A08  4545     808 	cpb	rl0, #'E'
022A EE0E           809 	jr	nz, SAVE_PAR1	!keine Entry Point-Angabe!
022C 5F00  0000*    810 	call	GET_CHR
0230 0A08  3D3D     811 	cpb	rl0, #'='
0234 5E0E  0000*    812 	jp	nz, ERROR	!falsche Entry Point-Angabe!
0238 5F00  0000*    813 	call	GET_SIGNW	!rl0:=1. Zeichen der Entry Point-Adresse!
023C 5E06  0000*    814 	jp	z, ERROR	!keine Entry Point-Adresse angegeben (CR)!
0240 5F00  0000*    815 	call	GET_HEXZ	!r3 := angegebener Entry Point,
                    816 				 rl0 := 1. Zeichen der Record Length-Angabe!
0244 A13A           817 	ld	r10, r3         !r10 := angegebener Entry Point!
0246 E617           818 	jr	z, SAVE_PAR2	!keine Recordlaenge angegeben!
                    819 SAVE_PAR1:
0248 0A08  5252     820 	cpb	rl0, #'R'
024C 5E0E  0000*    821 	jp	nz, ERROR	!keine Record Length-Angabe!
0250 5F00  0000*    822 	call	GET_CHR
0254 0A08  4C4C     823 	cpb	rl0, #'L'
0258 5E0E  0000*    824 	jp	nz, ERROR	!falsche Record Length-Angabe!
025C 5F00  0000*    825 	call	GET_CHR
0260 0A08  3D3D     826 	cpb	rl0, #'='
0264 5E0E  0000*    827 	jp	nz, ERROR	!falsche Record Length-Angabe!
0268 5F00  0000*    828 	call	GET_SIGNW	!rl0:=1. Zeichen der Recordlaengenzahl!
026C 5E06  0000*    829 	jp	z, ERROR	!keine Recordlaengenzahl angegeben (CR)!
0270 5F00  0000*    830 	call	GET_HEXZ	!r3 := angegebener Recordlaenge!
0274 A13D           831 	ld	r13, r3         !r13 := angegebene Recordlaenge!
                    832 SAVE_PAR2:
0276 53F0  0000*    833 	push	@r15, PC_SEG
027A 6F08  0000*    834 	ld	PC_SEG, r8	!Segmentnummer merken!
                    835 
                    836 !Startmeldung an 8-Bit-Teil senden (Datenbyte: "L")!
027E C84C           837 	ldb	rl0, #'L'	!Datenbyte: 8-Bit-Teil soll Datei empfangen!
0280 7F22           838 	sc	#SC_TYWR_UDOS_INT
0282 7F20           839 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    840 !Ausgabe Filetyp an 8-Bit-Teil! 
0284 C805           841 	ldb	rl0, #FILETYP
0286 7F22           842 	sc	#SC_TYWR_UDOS_INT
0288 7F20           843 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    844 !Ausgabe Dateinamen an 8-Bit-Teil!
028A C10A           845 	ldb	rh1, #10	!retries!
                    846 SAVE_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                    847 					   Dateinamen!
028C C900           848 	ldb	rl1, #0		!Checksumme init!
028E 610C  0000*    849 	ld	r12, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
0292 C802           850 	ldb	rl0, #STX	!Start of Text!
0294 7F22           851 	sc	#SC_TYWR_UDOS_INT
                    852 SAVE_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0296 20C8           853 	ldb	rl0 ,@r12	!Zeichen von filename!
0298 A9C0           854 	inc	r12, #1
029A 0A08  2020     855 	cpb	rl0, #' '	!ende filename ?!
029E E606           856 	jr	z, SAVE_OP1	!ja!
02A0 0A08  0D0D     857 	cpb	rl0, #CR	!ende filename ?!
02A4 E603           858 	jr	z, SAVE_OP1	!ja!
02A6 8889           859 	xorb	rl1, rl0	!Checksumme berechnen!
02A8 7F22           860 	sc	#SC_TYWR_UDOS_INT
02AA E8F5           861 	jr	SAVE_OPEN2
                    862 SAVE_OP1:			
02AC C803           863 	ldb	rl0, #ETX	!end of text!
02AE 7F22           864 	sc	#SC_TYWR_UDOS_INT
02B0 AC98           865 	exb	rl0, rl1
02B2 7F22           866 	sc	#SC_TYWR_UDOS_INT	!Checksumme ausgeben!
02B4 7F20           867 	sc	#SC_TYRD_UDOS_INT	!Warten auf Quittung!
02B6 A2B7           868 	resb	rl3, #7
02B8 0A0B  0606     869 	cpb	rl3, #ACK
02BC E607           870 	jr	z, SAVE_DESCR	!filename richtig uebertragen!
02BE 0A0B  1818     871 	cpb	rl3, #CAN	!Abbrechen ?!
02C2 5E06  042A'    872 	jp	z, SAVE_ERROR	!ja!
02C6 F11E           873 	dbjnz	rh1, SAVE_OPEN1	!naechster Versuch!
02C8 5E08  042A'    874 	jp	SAVE_ERROR	!Abbruch!
                    875 
                    876 !UDOS-Dateidescriptor in OUTBFF aufbauen!
                    877 SAVE_DESCR:
02CC 2104  0000*    878 	ld	r4, #OUTBFF	!OUTBFF loeschen!
02D0 2102  0002*    879 	ld	r2, #OUTBFF+2
02D4 2101  003F     880 	ld	r1, #%3F
02D8 0D45  0000     881 	ld	@r4, #0
02DC BB41  0120     882 	ldir	@r2, @r4, r1
02E0 2101  0000     883 	ld	r1, #0		!Magic-Nr. im Descriptor abspeichern
                    884 				 (wird von remote-Programm benoetigt)!
02E4 4C15  0000*    885 	ldb	OUTBFF(r1), #%D6
02E8 D6D6  
02EA A910           886 	inc	r1, #1
02EC 4C15  0000*    887 	ldb	OUTBFF(r1), #%07
02F0 0707  
02F2 2101  000C     888 	ld	r1, #%0C	!Dateityp im Descriptor abspeichern!
02F6 4C15  0000*    889 	ldb	OUTBFF(r1), #%80
02FA 8080  
02FC 2101  000F     890 	ld	r1, #%0F	!Recordlaenge im Descriptor abspeichern!
0300 A1D5           891 	ld	r5, r13
0302 6E1D  0000*    892 	ldb	OUTBFF(r1), rl5
0306 A910           893 	inc	r1, #1
0308 6E15  0000*    894 	ldb	OUTBFF(r1), rh5
030C 2101  0014     895 	ld	r1, #%14	!Entry Point im Descriptor abspeichern!
0310 A1A5           896 	ld	r5, r10
0312 6E1D  0000*    897 	ldb	OUTBFF(r1), rl5
0316 A910           898 	inc	r1, #1
0318 6E15  0000*    899 	ldb	OUTBFF(r1), rh5
031C 2101  0028     900 	ld	r1, #%28	!Anfangsadresse im Descriptor abspeichern!
0320 A195           901 	ld	r5, r9
0322 6E1D  0000*    902 	ldb	OUTBFF(r1), rl5
0326 A910           903 	inc	r1, #1
0328 6E15  0000*    904 	ldb	OUTBFF(r1), rh5
032C 2101  002A     905 	ld	r1, #%2A	!Laenge im Descriptor abspeichern!
0330 A1B5           906 	ld	r5, r11
0332 6E1D  0000*    907 	ldb	OUTBFF(r1), rl5
0336 A910           908 	inc	r1, #1
0338 6E15  0000*    909 	ldb	OUTBFF(r1), rh5
033C 2101  007A     910 	ld	r1, #%7A	!LOW_ADDRESS im Descriptor abspeichern!
0340 A195           911 	ld	r5, r9
0342 6E1D  0000*    912 	ldb	OUTBFF(r1), rl5
0346 A910           913 	inc	r1, #1
0348 6E15  0000*    914 	ldb	OUTBFF(r1), rh5
034C 2101  007C     915 	ld	r1, #%7C	!HIGH_ADDRESS im Descriptor abspeichern!
0350 A195           916 	ld	r5, r9
0352 81B5           917 	add	r5, r11
0354 AB50           918 	dec	r5, #1
0356 6E1D  0000*    919 	ldb	OUTBFF(r1), rl5
035A A910           920 	inc	r1, #1
035C 6E15  0000*    921 	ldb	OUTBFF(r1), rh5
0360 2101  007E     922 	ld	r1, #%7E	!STACK_SIZE im Descriptor abspeichern!
0364 4C15  0000*    923 	ldb	OUTBFF(r1), #%80
0368 8080  
036A A910           924 	inc	r1, #1
036C 4C15  0000*    925 	ldb	OUTBFF(r1), #%00
0370 0000  
                    926 
                    927 !UDOS-Dateidescriptor (Laenge %80 Byte) aus OUTBFF senden!
0372 210C  0000*    928 	ld	r12, #OUTBFF	!Speicheranfangsadresse fuer Dateidescriptor!
0376 210D  0080     929 	ld	r13, #%80	!Laenge des Dateidescriptors!
                    930 SAVE_DESCR1:			!Schleife: Schreiben eines Blockes!
037A C10A           931 	ldb	rh1, #10	!retries!
                    932 SAVE_DESCR2:			!Schleife: Wdhl. des Schreibens eines Blockes!
037C C900           933 	ldb	rl1, #0		!Checksumme init!
037E A1C8           934 	ld	r8, r12		!Stand r12/r13 fuer den Fall einer!
0380 A1DA           935 	ld	r10, r13	!Wiederholung eines Blockes retten!
0382 C802           936 	ldb	rl0, #STX	!STX senden!
0384 7F22           937 	sc	#SC_TYWR_UDOS_INT	!Start of text!
0386 2102  0040     938 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
038A 832D           939 	sub	r13, r2		!r13 := restliche Datenanzahl!
038C EF03           940 	jr	nc, SAVE_DES1	!Datenanzahl >= BLOCKLEN
                    941 				 --> Blocklaenge (r2) := BLOCKLEN!
038E A1A2           942 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                    943 				 --> Blocklaenge (r2) := Datenanzahl!
0390 210D  0000     944 	ld	r13, #0		!restl. Datenanzahl := 0!
                    945 SAVE_DES1:
0394 A028           946 	ldb	rl0, rh2	!Blocklaenge senden!
0396 7F22           947 	sc	#SC_TYWR_UDOS_INT
0398 A0A8           948 	ldb	rl0, rl2
039A 7F22           949 	sc	#SC_TYWR_UDOS_INT
                    950 SAVE_DESCR3:			!Scheife: Ausgabe aller Daten eines Blockes!
039C 20C8           951 	ldb	rl0, @r12
039E 8889           952 	xorb	rl1, rl0	!Checksumme berechnen!
03A0 7F22           953 	sc	#SC_TYWR_UDOS_INT	!Datenbyte senden!
03A2 A9C0           954 	inc	r12, #1
03A4 F285           955 	djnz	r2, SAVE_DESCR3	!naechstes Datenbyte senden!
03A6 C803           956 	ldb	rl0, #ETX	!ETX senden!
03A8 7F22           957 	sc	#SC_TYWR_UDOS_INT
03AA A098           958 	ldb	rl0, rl1	!Checksumme senden!
03AC 7F22           959 	sc	#SC_TYWR_UDOS_INT
03AE 7F20           960 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
03B0 0A0B  0606     961 	cpb	rl3, #ACK
03B4 EE03           962 	jr	nz, SAVE_DES3
03B6 8DD4           963 	test	r13
03B8 E609           964 	jr	z, SAVE_DATEI	!Descriptor vollst. ausgegeben!
03BA E8DF           965 	jr	SAVE_DESCR1	!naechsten Block senden!
                    966 SAVE_DES3:
03BC 0A0B  1818     967 	cpb	rl3, #CAN
03C0 E634           968 	jr	z, SAVE_ERROR	!Abbruch!
03C2 AA10           969 	decb	rh1, #1
03C4 E632           970 	jr	z, SAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
03C6 A18C           971 	ld	r12, r8		!r12/r13 auf Wert vor der Blockuebertragung!
03C8 A1AD           972 	ld	r13, r10	!setzen!
03CA E8D8           973 	jr	SAVE_DESCR2	!Wiederholung der Blockuebertragung!
                    974 
                    975 !alle Bloecke mit den Daten der Datei senden!
                    976 SAVE_DATEI:
                    977 	!r9 enthaelt Speicheranfangsadresse fuer Dateidaten!
                    978 	!r11 enthaelt Bytezahl!
                    979 SAVE_DATEI1:			!Schleife: Schreiben eines Blockes!
03CC C10A           980 	ldb	rh1, #10	!retries!
                    981 SAVE_DATEI2:			!Schleife: Wdhl. des Schreibens eines Blockes!
03CE C900           982 	ldb	rl1, #0		!Checksumme init!
03D0 A198           983 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
03D2 A1BA           984 	ld	r10, r11	!Wiederholung eines Blockes retten!
03D4 C802           985 	ldb	rl0, #STX	!STX senden!
03D6 7F22           986 	sc	#SC_TYWR_UDOS_INT	!Start of text!
03D8 2102  0040     987 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
03DC 832B           988 	sub	r11, r2		!r11 := restliche Datenanzahl!
03DE EF03           989 	jr	nc, SAVE_DAT1	!Datenanzahl >= BLOCKLEN
                    990 				 --> Blocklaenge (r2) := BLOCKLEN!
03E0 A1A2           991 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                    992 				 --> Blocklaenge (r2) := Datenanzahl!
03E2 210B  0000     993 	ld	r11, #0		!restl. Datenanzahl := 0!
                    994 SAVE_DAT1:
03E6 A028           995 	ldb	rl0, rh2	!Blocklaenge senden!
03E8 7F22           996 	sc	#SC_TYWR_UDOS_INT
03EA A0A8           997 	ldb	rl0, rl2
03EC 7F22           998 	sc	#SC_TYWR_UDOS_INT
                    999 SAVE_DATEI3:			!Scheife: Ausgabe aller Daten eines Blockes!
03EE 93F8          1000 	push	@r15, r8
03F0 6108  0000*   1001 	ld	r8, PC_SEG
03F4 7F01          1002 	sc	#SC_SEGV
03F6 2088          1003 	ldb	rl0, @r8	!Datenbyte aus Speicher lesen (segmentiert)!
03F8 7F02          1004 	sc	#SC_NSEGV
03FA 97F8          1005 	pop	r8, @r15
03FC 8889          1006 	xorb	rl1, rl0	!Checksumme berechnen!
03FE 7F22          1007 	sc	#SC_TYWR_UDOS_INT	!Datenbyte senden!
0400 A990          1008 	inc	r9, #1
0402 F28B          1009 	djnz	r2, SAVE_DATEI3	!naechstes Datenbyte senden!
0404 C803          1010 	ldb	rl0, #ETX	!ETX senden!
0406 7F22          1011 	sc	#SC_TYWR_UDOS_INT
0408 A098          1012 	ldb	rl0, rl1	!Checksumme senden!
040A 7F22          1013 	sc	#SC_TYWR_UDOS_INT
040C 7F20          1014 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
040E 0A0B  0606    1015 	cpb	rl3, #ACK
0412 EE03          1016 	jr	nz, SAVE_DAT3
0414 8DB4          1017 	test	r11
0416 E60C          1018 	jr	z, SAVE_END	!Datei vollst. ausgegeben!
0418 E8D9          1019 	jr	SAVE_DATEI1	!naechsten Block senden!
                   1020 SAVE_DAT3:
041A 0A0B  1818    1021 	cpb	rl3, #CAN
041E E605          1022 	jr	z, SAVE_ERROR	!Abbruch!
0420 AA10          1023 	decb	rh1, #1
0422 E603          1024 	jr	z, SAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
0424 A189          1025 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
0426 A1AB          1026 	ld	r11, r10	!setzen!
0428 E8D2          1027 	jr	SAVE_DATEI2	!Wiederholung der Blockuebertragung!
                   1028 
                   1029 !Uebertragungsfehler! 
                   1030 SAVE_ERROR:
042A 2102  001A'   1031 	ld	r2, #TXT_ABO
042E 7F0C          1032 	sc	#SC_WR_MSG	!Textausgabe!
                   1033 
                   1034 !Ende!
                   1035 SAVE_END:
0430 C818          1036 	ldb	rl0, #CAN	!Abbruch senden!
0432 7F22          1037 	sc	#SC_TYWR_UDOS_INT
0434 7F20          1038 	sc	#SC_TYRD_UDOS_INT
0436 57F0  0000*   1039 	pop	PC_SEG, @r15
043A 9E08          1040 	ret
043C               1041     end SAVE
                   1042 
                   1043 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1044 PROCEDURE QUIT8
                   1045 QUIT-Routine "8-Bit-Teil" (Monitorkommando)
                   1046 Rueckkehr in 8-Bit-Teil, wenn U8000-Softwaremonitor von dort gestartet wurde -
                   1047 U8000-Softwaremonitor bleibt aktiv (local Mode) (kein RESET des 16-Bit-Teils)
                   1048 (Rueckkehr in das System, von dem aus der U8000-Softwaremonitor gestartet wurde
                   1049 (Betriebssystem UDOS bzw. U880-Softwaremonitor))
                   1050 
                   1051 Kommandoeingabe: Q
                   1052 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1053 
                   1054   GLOBAL
043C               1055     QUIT8 procedure
                   1056       entry
043C 4C04  40AC    1057 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0440 5E06  0000*   1058 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                   1059 
0444 C851          1060 	ldb	rl0, #'Q'	!Datenbyte: QUIT ohne RESET U8000!
0446 C01E          1061 	ldb	rh0, #STAT8_QUIT !Status: Rueckkehr in 8-Bit-Teil!
0448 5F00  0000*   1062 	call	TYWR_KOPPEL_INT	!Datenbyte+Status an Koppelschnittstelle
                   1063 				 ausgeben!
044C 7F20          1064 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
044E 9E08          1065 	ret
0450               1066     end QUIT8
                   1067 
                   1068 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1069 PROCEDURE QUIT8_RESET
                   1070 QUIT-Routine "8-Bit-Teil" (Monitorkommando)
                   1071 Rueckkehr in 8-Bit-Teil, wenn U8000-Softwaremonitor von dort gestartet wurde -
                   1072 RESET des 16-Bit-Teils
                   1073 (Rueckkehr in das System, von dem aus der U8000-Softwaremonitor gestartet wurde
                   1074 (Betriebssystem UDOS bzw. U880-Softwaremonitor))
                   1075 
                   1076 Kommandoeingabe: QRES
                   1077 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1078 
                   1079   GLOBAL
0450               1080     QUIT8_RESET procedure
                   1081       entry
0450 4C04  40AC    1082 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0454 5E06  0000*   1083 	jp	z, ERROR	!nein, d.h. Kommando nicht ausfuehrbar!
                   1084 
0458 C852          1085 	ldb	rl0, #'R'	!Datenbyte: QUIT mit RESET U8000!
045A C01E          1086 	ldb	rh0, #STAT8_QUIT !Status: Rueckkehr in 8-Bit-Teil!
045C 5F00  0000*   1087 	call	TYWR_KOPPEL_INT	!Datenbyte+Status an Koppelschnittstelle
                   1088 				 ausgeben!
0460 7F20          1089 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
0462 9E08          1090 	ret			!danach erfolgt RESET U8000!
0464               1091     end QUIT8_RESET
                   1092 
                   1093 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1094 PROCEDURE FLOPPY
                   1095 Treiber zur Arbeit mit einer blockorientierten Diskette auf 8-Bit-Teil -
                   1096 Lesen/Schreiben eines Blockes bzw. Formatieren einer blockorientierten Diskette
                   1097 (ueber 8-Bit/16-Bit Koppelschnittstelle)
                   1098 
                   1099 Input:	r7  - Requestcode (1=Read / 2=Write / 3=Format)
                   1100 	r6  - Bit 0-3: Drivenummer (0-3)
                   1101 	      Bit 4-7: Floppytyp (0-F)
                   1102 	rr4 - Blocknummer (r4=0)
                   1103 	rr8 - Pufferadresse
                   1104 	r10 - Laenge in Byte (<= %200)
                   1105 Output: r2  - Return Code
                   1106 	      0 - kein Fehler
                   1107 	      1 - Fehler (8-Bit-Teil nicht aktiv bzw.
                   1108 		          8-Bit-Teil aktiv, aber UDOS nicht verfuegbar)
                   1109 	      2 - Fehler (falscher Requestcode)
                   1110 	      sonst - Fehler vom 8-Bit-Teil gesendet
                   1111 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1112 
                   1113   GLOBAL
0464               1114     FLOPPY procedure
                   1115       entry
0464 4C04  40AC    1116 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0468 2102  0001    1117 	ld	r2, #1		!Fehler 0001: 8-Bit-Teil nicht aktiv bzw.
                   1118 				 8-Bit-Teil aktiv, aber UDOS nicht verfuegbar!
046C 9E06          1119 	ret	z
                   1120 
046E 4D08  0000*   1121 	clr	COUNT_UDOS
0472 4D08  0000*   1122 	clr	INPTR_UDOS
0476 4D08  0000*   1123 	clr	OUTPTR_UDOS
                   1124 
                   1125 !Auswertung des angegebenen Requests!
047A 0B07  0001    1126 	cp	r7, #1
047E E616          1127 	jr	z, BLOCK_READ
0480 0B07  0002    1128 	cp	r7, #2
0484 E638          1129 	jr	z, BLOCK_WRITE
0486 0B07  0003    1130 	cp	r7, #3
048A E603          1131 	jr	z, BLOCK_FORMAT
048C 2102  0002    1132 	ld	r2, #2		!Fehler 0002: falscher Requestcode!
0490 9E08          1133 	ret
                   1134 
                   1135 !Formatieren einer blockorientierten Diskette!
                   1136 BLOCK_FORMAT:
                   1137 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'F')!
0492 C846          1138 	ldb	rl0, #'F'
0494 7F22          1139 	sc	#SC_TYWR_UDOS_INT
                   1140 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
0496 A0E8          1141 	ldb	rl0, rl6
0498 5F00  0000*   1142 	call	TYWR_UDOS_POL
                   1143 	!Warten auf Fertigstellung!
049C 7F20          1144 	sc	#SC_TYRD_UDOS_INT
049E 0A0B  0606    1145 	cpb	rl3, #ACK
04A2 2102  0000    1146 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
04A6 9E06          1147 	ret	z
04A8 A0BA          1148 	ldb 	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
04AA 9E08          1149 	ret
                   1150 
                   1151 !Lesen eines Blockes von einer blockorientierten Diskette!
                   1152 BLOCK_READ:
                   1153 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'R')!
04AC C852          1154 	ldb	rl0, #'R'
04AE 7F22          1155 	sc	#SC_TYWR_UDOS_INT
                   1156 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
04B0 A0E8          1157 	ldb	rl0, rl6
04B2 5F00  0000*   1158 	call	TYWR_UDOS_POL
                   1159 	!Ausgabe Blocknummer an 8-Bit-Teil!
04B6 A058          1160 	ldb	rl0, rh5	!High-Byte!
04B8 5F00  0000*   1161 	call	TYWR_UDOS_POL
04BC A0D8          1162 	ldb	rl0, rl5	!Low-Byte!
04BE 5F00  0000*   1163 	call	TYWR_UDOS_POL
                   1164 	!Ausgabe der Datenlaenge in Byte (max. %200)!
04C2 A1A0          1165 	ld	r0, r10
04C4 A008          1166 	ldb	rl0, rh0	!High-Byte!
04C6 5F00  0000*   1167 	call	TYWR_UDOS_POL
04CA A1A0          1168 	ld	r0, r10		!Low-Byte!
04CC 5F00  0000*   1169 	call	TYWR_UDOS_POL
                   1170 	!Warten auf Bereitmeldung von 8-Bit-Teil
                   1171 	 (erfolgt, wenn Block von Diskette gelesen wurde)!
04D0 7F20          1172 	sc	#SC_TYRD_UDOS_INT
04D2 0A0B  0606    1173 	cpb	rl3, #ACK
04D6 A0BA          1174 	ldb	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
04D8 C200          1175 	ldb	rh2, #0
04DA 9E0E          1176 	ret	nz
                   1177 	!Block einlesen!
                   1178 BLK_RD:
04DC 5F00  0000*   1179 	call	TYRD_UDOS_POL	!rl0:=eingelesenens Datenbyte!
04E0 7F01          1180 	sc	#SC_SEGV
04E2 2E88          1181 	ldb	@r8, rl0	!Datenbyte im Puffer abspeichern!
04E4 7F02          1182 	sc	#SC_NSEGV
04E6 A990          1183 	inc	r9, #1		!Pufferadresse inc!
04E8 FA87          1184 	djnz	r10, BLK_RD	!Byteanzahl dec!
                   1185 	!Fertigstellungsmeldung senden!
04EA C806          1186 	ldb	rl0, #ACK
04EC 5F00  0000*   1187 	call	TYWR_UDOS_POL
04F0 2102  0000    1188 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
04F4 9E08          1189 	ret
                   1190 
                   1191 !Schreiben eines Blockes auf eine blockorientierte Diskette!
                   1192 BLOCK_WRITE:
                   1193 	!Startmeldung an 8-Bit-Teil senden (Datenbyte 'W')!
04F6 C857          1194 	ldb	rl0, #'W'
04F8 7F22          1195 	sc	#SC_TYWR_UDOS_INT
                   1196 	!Ausgabe Floppytyp/Drive-Nr. an 8-Bit-Teil!
04FA A0E8          1197 	ldb	rl0, rl6
04FC 5F00  0000*   1198 	call	TYWR_UDOS_POL
                   1199 	!Ausgabe Blocknummer an 8-Bit-Teil!
0500 A058          1200 	ldb	rl0, rh5	!High-Byte!
0502 5F00  0000*   1201 	call	TYWR_UDOS_POL
0506 A0D8          1202 	ldb	rl0, rl5	!Low-Byte!
0508 5F00  0000*   1203 	call	TYWR_UDOS_POL
                   1204 	!Ausgabe der Datenlaenge in Byte (max. %200)!
050C A1A0          1205 	ld	r0, r10
050E A008          1206 	ldb	rl0, rh0	!High-Byte!
0510 5F00  0000*   1207 	call	TYWR_UDOS_POL
0514 A1A0          1208 	ld	r0, r10		!Low-Byte!
0516 5F00  0000*   1209 	call	TYWR_UDOS_POL
                   1210 	!Block ausgeben!
                   1211 BLK_WR:
051A 7F01          1212 	sc	#SC_SEGV
051C 2088          1213 	ldb	rl0, @r8	!Datenbyte aus Puffer lesen!
051E 7F02          1214 	sc	#SC_NSEGV
0520 5F00  0000*   1215 	call	TYWR_UDOS_POL	!Datenbyte ausgeben!
0524 A990          1216 	inc	r9, #1		!Pufferadr. inc!
0526 FA87          1217 	djnz	r10, BLK_WR	!Bytezahl dec!
                   1218 	!Warten auf Fertigstellungsmeldung von 8-Bit-Teil
                   1219      	 (erfolgt, wenn Block auf Diskette geschrieben wurde)!
0528 7F20          1220 	sc	#SC_TYRD_UDOS_INT
052A 0A0B  0606    1221 	cpb	rl3, #ACK
052E 2102  0000    1222 	ld	r2, #0		!Rueckkehrcode 0000: kein Fehler!
0532 9E06          1223 	ret	z
0534 A0BA          1224 	ldb 	rl2, rl3	!Fehlercode vom 8-Bit-Teil!
0536 9E08          1225 	ret
0538               1226     end FLOPPY
                   1227 
                   1228 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1229 PROCEDURE RM_GET
                   1230 GET-Routine "Lokales System" (Monitorkommando)
                   1231 Laden einer UDOS-Procedure-Datei (von lokalem System) in RAM
                   1232 (ueber "remote"-Programm des lokalen Systems)
                   1233 
                   1234 Kommandoeingabe: RGE filename [<segnr>]
                   1235 		     (Dateiname Segmentnummer(implizit PC_SEG))
                   1236 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1237 
                   1238   GLOBAL
0538               1239     RM_GET procedure
                   1240       entry
0538 6400  0000*   1241 	setb	FLAG0, #0	!Abschalten von xoff!
                   1242 
                   1243 !Auswertung der eingegebenen Parameter!
053C 5F00  0000*   1244 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
0540 5E06  0000*   1245 	jp 	z, ERROR	!kein Dateinamen angegeben!
0544 6102  0000*   1246 	ld	r2, INPTR
0548 AB20          1247 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
054A 7622  0000*   1248 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
054E 6F02  0000*   1249 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                   1250 
0552 53F0  0000*   1251 	push	@r15, PC_SEG
0556 5F00  0000*   1252 	call	GET_SIGN	!rl0 := 1. Zeichen der Segmentangabe ('<')!
055A 5F00  0000*   1253 	call	GET_SGNR	!r2 := Segmentnummer (implizit PC_SEG)!
055E 6F02  0000*   1254 	ld	PC_SEG, r2	!Segmentnummer merken!
                   1255 
                   1256 !Startmeldung (SOH, ESC, 'S') an local senden!
0562 C801          1257 	ldb	rl0, #SOH
0564 7F06          1258 	sc	#SC_TYWR
0566 C81B          1259 	ldb	rl0, #ESC
0568 7F06          1260 	sc	#SC_TYWR
056A C853          1261 	ldb	rl0, #'S'
056C 7F06          1262 	sc	#SC_TYWR
056E 7F04          1263 	sc	#SC_TYRD	!acknowledge!
                   1264 !Ausgabe Filetyp an local!
0570 C805          1265 	ldb	rl0, #FILETYP
0572 7F06          1266 	sc	#SC_TYWR
0574 7F04          1267 	sc	#SC_TYRD	!acknowledge!
                   1268 !Ausgabe Dateinamen an local!
0576 C10A          1269 	ldb	rh1, #10	!retries!
                   1270 RGET_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                   1271 					   Dateinamen!
0578 C900          1272 	ldb	rl1, #0		!Checksumme init!
057A 6108  0000*   1273 	ld	r8, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
057E C802          1274 	ldb	rl0, #STX	!Start of Text!
0580 7F06          1275 	sc	#SC_TYWR
                   1276 RGET_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0582 2088          1277 	ldb	rl0 ,@r8	!Zeichen von filename!
0584 A980          1278 	inc	r8, #1
0586 0A08  2020    1279 	cpb	rl0, #' '	!ende filename ?!
058A E606          1280 	jr	z, RGET_OP1	!ja!
058C 0A08  0D0D    1281 	cpb	rl0, #CR	!ende filename ?!
0590 E603          1282 	jr	z, RGET_OP1	!ja!
0592 8889          1283 	xorb	rl1, rl0	!Checksumme berechnen!
0594 7F06          1284 	sc	#SC_TYWR
0596 E8F5          1285 	jr	RGET_OPEN2
                   1286 RGET_OP1:			
0598 C803          1287 	ldb	rl0, #ETX	!end of text!
059A 7F06          1288 	sc	#SC_TYWR
059C AC98          1289 	exb	rl0, rl1
059E 7F06          1290 	sc	#SC_TYWR	!Checksumme ausgeben!
05A0 7F04          1291 	sc	#SC_TYRD	!Warten auf Quittung!
05A2 A2B7          1292 	resb	rl3, #7
05A4 0A0B  0606    1293 	cpb	rl3, #ACK
05A8 E607          1294 	jr	z, RGET_DESCR	!filename richtig uebertragen
                   1295 			 	 file vorhanden!
05AA 0A0B  1818    1296 	cpb	rl3, #CAN	!Abbrechen ?!
05AE 5E06  06BE'   1297 	jp	z, RGET_ERROR	!ja!
05B2 F11E          1298 	dbjnz	rh1, RGET_OPEN1	!naechster Versuch!
05B4 5E08  06BE'   1299 	jp	RGET_ERROR	!Abbruch!
                   1300 
                   1301 !UDOS-Dateidescriptor (Laenge %80 Byte) empfangen und in INBFF abspeichern!
                   1302 RGET_DESCR:
05B8 2109  0000*   1303 	ld	r9, #INBFF	!Speicheranfangsadresse fuer Dateidescriptor!
05BC 210B  0080    1304 	ld	r11, #%80	!Laenge des Dateidescriptors!
                   1305 RGET_DESCR1:			!Schleife: Lesen eines Blockes!
05C0 C10A          1306 	ldb	rh1, #10	!retries!
                   1307 RGET_DESCR2:			!Schleife: Wdhl. des Lesens eines Blockes!
05C2 C900          1308 	ldb	rl1, #0		!Checksumme init!
05C4 A198          1309 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
05C6 A1BA          1310 	ld	r10, r11	!Wiederholung eines Blockes retten!
05C8 7F04          1311 	sc	#SC_TYRD	!1. Zeichen eines Blockes!
05CA A2B7          1312 	resb	rl3, #7
05CC 0A0B  0404    1313 	cpb	rl3, #EOT	!Ende der Uebertragung?!
05D0 EE02          1314 	jr	nz, RGET_DES1	!nein!
05D2 7F04          1315 	sc	#SC_TYRD	!noch 1 Zeichen im Puffer!
05D4 E87A          1316 	jr	RGET_END		!EOT empfangen --> ENDE!
                   1317 RGET_DES1:
05D6 0A0B  1818    1318 	cpb	rl3, #CAN
05DA E671          1319 	jr	z, RGET_ERROR	!Abbruch von 8-Bit-Teil!
05DC 0A0B  0202    1320 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
05E0 EE0C          1321 	jr	nz, RGET_DESCR4	!warten auf ETX und Uebertragung wiederholen!
05E2 7F04          1322 	sc	#SC_TYRD
05E4 A0B2          1323 	ldb	rh2, rl3
05E6 7F04          1324 	sc	#SC_TYRD
05E8 A0BA          1325 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                   1326 RGET_DESCR3:			!Scheife: Eingabe aller Daten eines Blockes!
05EA 7F04          1327 	sc	#SC_TYRD	!Daten lesen!
05EC 8DB4          1328 	test	r11
05EE E603          1329 	jr	z,RGET_DES2	!Descriptor bereits vollst. eingelsen -->
                   1330 				 ggf. restl. Daten des Blockes ignorieren!
05F0 2E9B          1331 	ldb	@r9, rl3	!Datenbyte in Puffer abspeichern!
05F2 A990          1332 	inc	r9, #1
05F4 ABB0          1333 	dec	r11, #1		!Zaehler decr!
                   1334 RGET_DES2:
05F6 88B9          1335 	xorb	rl1, rl3	!Checksumme berechnen!
05F8 F288          1336 	djnz	r2, RGET_DESCR3	!naechstes Datenbyte einlesen!
                   1337 RGET_DESCR4:			!Schleife: Warten auf ETX!
05FA 7F04          1338 	sc	#SC_TYRD
05FC A2B7          1339 	resb	rl3, #7
05FE 0A0B  0303    1340 	cpb	rl3, #ETX
0602 EEFB          1341 	jr	nz, RGET_DESCR4
                   1342  
0604 7F04          1343 	sc	#SC_TYRD	!Checksumme!
0606 8A9B          1344 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0608 EE05          1345 	jr	nz, RGET_DES3	!Fehler!
                   1346  
060A 8DB4          1347 	test	r11
060C E60A          1348 	jr	z, RGET_DESCR5	!Descriptor vollstaendig eingelesen!
060E C806          1349 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0610 7F06          1350 	sc	#SC_TYWR
0612 E8D6          1351 	jr	RGET_DESCR1	!naechsten Block einlesen!
                   1352 RGET_DES3:
0614 AA10          1353 	decb	rh1, #1
0616 E653          1354 	jr	z, RGET_ERROR	!Abbruch!
                   1355  
0618 A189          1356 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
061A A1AB          1357 	ld	r11, r10	!setzen!
061C C815          1358 	ldb	rl0, #NAK	!n mal wiederholen!
061E 7F06          1359 	sc	#SC_TYWR
0620 E8D0          1360 	jr	RGET_DESCR2	!Wiederholung der Blockuebertragung!
                   1361 
                   1362 RGET_DESCR5:			!Test auf zulaessige Anfangsadresse!
0622 2101  0028    1363 	ld	r1, #%28	!relative Adresse der Anfangsadresse im
                   1364 				 Dateidescriptor!
0626 6115  0000*   1365 	ld	r5, INBFF(r1)
062A ACD5          1366 	exb	rh5, rl5	!r5 := Anfangsadresse fuer Dateidaten!
062C 6100  0000*   1367 	ld	r0, PC_SEG
0630 A30F          1368 	res	r0, #15
0632 8D04          1369 	test	r0
0634 EE06          1370 	jr	nz, RGET_DES4	!Segmentnummer ungleich 0!
0636 0B05  8000    1371 	cp	r5, #%8000	!kleinste zulaessige Dateianfangsadresse 
                   1372 				 im Segment 0!
063A EF03          1373 	jr	nc, RGET_DES4	!zulaessig!
063C 2102  0000'   1374 	ld	r2, #TXT_ILA
0640 E840          1375 	jr	RGET_ERROR1	!unzulaessige Anfangsadresse!
                   1376 RGET_DES4:
0642 C806          1377 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0644 7F06          1378 	sc	#SC_TYWR
                   1379 
                   1380 !Einlesen aller Bloecke mit den Daten der Datei! 
                   1381 RGET_DATEI:
0646 A159          1382 	ld	r9, r5		!r9 := Anfangsadresse fuer Dateidaten!
                   1383 RGET_DATEI1:			!Schleife: Lesen eines Blockes!
0648 C10A          1384 	ldb	rh1, #10	!retries!
                   1385 RGET_DATEI2:			!Schleife: Wdhl. des Lesens eines Blockes!
064A C900          1386 	ldb	 rl1, #0	!Checksumme init!
064C A198          1387 	ld	r8, r9		!Buffer Pointer retten!
064E 7F04          1388 	sc	#SC_TYRD
0650 A2B7          1389 	resb	rl3, #7
0652 0A0B  0404    1390 	cpb	rl3, #EOT	!Ende der Uebertragung?!
0656 EE02          1391 	jr	nz, RGET_DAT1	!nein!
0658 7F04          1392 	sc	#SC_TYRD	!noch 1 Zeichen im Puffer!
065A E826          1393 	jr	RGET_EPNT	!file geladen!
                   1394 RGET_DAT1:
065C 0A0B  1818    1395 	cpb	rl3, #CAN
0660 E62E          1396 	jr	z, RGET_ERROR	!Abbruch von 8-Bit-Teil!
0662 0A0B  0202    1397 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
0666 EE0F          1398 	jr	nz, RGET_DATEI4	!warten auf ETX und Uebertragung wiederholen!
0668 7F04          1399 	sc	#SC_TYRD
066A A0B2          1400 	ldb	rh2, rl3
066C 7F04          1401 	sc	#SC_TYRD
066E A0BA          1402 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                   1403 RGET_DATEI3:			!Scheife: Eingabe aller Daten eines Blockes!
0670 7F04          1404 	sc	#SC_TYRD	!Daten lesen!
0672 93F8          1405 	push	@r15, r8
0674 6108  0000*   1406 	ld	r8, PC_SEG
0678 7F01          1407 	sc	#SC_SEGV
067A 2E8B          1408 	ldb	@r8, rl3	!Datenbyte in Speicher schreiben (segmentiert)!
067C 7F02          1409 	sc	#SC_NSEGV
067E 97F8          1410 	pop	r8, @r15
0680 A990          1411 	inc	r9, #1
0682 88B9          1412 	xorb	rl1, rl3	!Checksumme berechnen!
0684 F28B          1413 	djnz	r2, RGET_DATEI3
                   1414 RGET_DATEI4:			!Schleife: Warten auf ETX!
0686 7F04          1415 	sc	#SC_TYRD
0688 A2B7          1416 	resb	rl3, #7
068A 0A0B  0303    1417 	cpb	rl3, #ETX
068E EEFB          1418 	jr	nz, RGET_DATEI4
                   1419  
0690 7F04          1420 	sc	#SC_TYRD	!Checksumme!
0692 8A9B          1421 	cpb	rl3, rl1	!uebertragene = berechnete ?!
0694 EE03          1422 	jr	nz, RGET_DAT3	!Fehler!
                   1423  
0696 C806          1424 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0698 7F06          1425 	sc	#SC_TYWR
069A E8D6          1426 	jr	RGET_DATEI1	!und naechsten Block einlesen!
                   1427 RGET_DAT3:
069C AA10          1428 	decb	rh1, #1
069E E60F          1429 	jr	z, RGET_ERROR	!Abbruch!
                   1430  
06A0 A189          1431 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
06A2 C815          1432 	ldb	rl0, #NAK	!n mal wiederholen!
06A4 7F06          1433 	sc	#SC_TYWR
06A6 E8D1          1434 	jr	RGET_DATEI2	!Wiederholung der Blockuebertragung!
                   1435 
                   1436 !Ausgabe des ENTRY POINT!
                   1437 RGET_EPNT:
06A8 2102  0022'   1438 	ld	r2, #TXT_EPNT
06AC 7F0C          1439 	sc	#SC_WR_MSG	!Textausgabe!
06AE 2101  0014    1440 	ld	r1, #%14	!relat. Adr. des Entry Point im Descriptor!
06B2 6115  0000*   1441 	ld	r5, INBFF(r1)	
06B6 ACD5          1442 	exb	rh5, rl5	!r5 := ENTRY POINT!
06B8 7F0E          1443 	sc	#SC_BTOH16
06BA 7F10          1444 	sc	#SC_WR_OUTBFF_CR	!Ausgabe Entry Point!
06BC E806          1445 	jr	RGET_END
                   1446 
                   1447 !Uebertragungsfehler! 
                   1448 RGET_ERROR:
06BE 2102  001A'   1449 	ld	r2, #TXT_ABO
                   1450 RGET_ERROR1:
06C2 7F0C          1451 	sc	#SC_WR_MSG	!Textausgabe!
06C4 C818          1452 	ldb	rl0, #CAN	!Abbruch senden!
06C6 7F06          1453 	sc	#SC_TYWR
06C8 7F04          1454 	sc	#SC_TYRD
                   1455 
                   1456 !Ende!
                   1457 RGET_END:
06CA 6200  0000*   1458 	resb	FLAG0, #0
06CE 57F0  0000*   1459 	pop	PC_SEG, @r15
06D2 9E08          1460 	ret
06D4               1461     end RM_GET
                   1462 
                   1463 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1464 PROCEDURE RM_SAVE
                   1465 SAVE-Routine "Lokales System" (Monitorkommando)
                   1466 Abspeichern eines Speicherinhaltes als UDOS-Procedure-Datei (lokales System)
                   1467 (ueber "remote"-Programm des lokalen Systems)
                   1468 
                   1469 Kommandoeingabe: RS filename [<segnr>]offset1 offset2 [E=Entry_point]
                   1470 							[RL=Record_length]
                   1471 		    (Dateiname Anfangsadresse Endadresse Eintrittspunkt
                   1472 							     Recordlaenge)
                   1473 		    (Segmentnummer implizit PC_SEG,
                   1474 		     Eintrittspunkt implizit Anfangsadresse,
                   1475 		     Recordlaenge implizit %100)
                   1476 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1477 
                   1478   GLOBAL
06D4               1479     RM_SAVE procedure
                   1480       entry
06D4 6400  0000*   1481 	setb	FLAG0, #0	!Abschalten von xoff!
                   1482 
                   1483 !Auswertung der eingegebenen Parameter!
                   1484 ! PC_SEG := Anfangsadresse (Segmentnummer)
                   1485   r9     := Anfangsadresse (Offset)
                   1486   r11    := Bytezahl
                   1487   r10    := Entry Point
                   1488   r13    := Record Length!
06D8 5F00  0000*   1489 	call	GET_SIGN	!INPTR zeigt auf 2. Zeichen des Dateinamens!
06DC 5E06  0000*   1490 	jp 	z, ERROR	!kein Dateinamen angegeben!
06E0 6102  0000*   1491 	ld	r2, INPTR
06E4 AB20          1492 	dec	r2, #1		!r2 zeigt auf 1. Zeichen des Dateinamens!
06E6 7622  0000*   1493 	lda	r2, INBFF(r2)	!r2 := Adresse des Dateinamens!
06EA 6F02  0000*   1494 	ld	FILENAME_PTR, r2 !Adresse des Dateinamens merken!
                   1495 
06EE 5F00  0000*   1496 	call	GET_SIGN	!rl0 := 1. Zeichen der Anfangsadresse!
06F2 5E06  0000*   1497 	jp	z, ERROR	!keine Anfangsadresse angegeben!
06F6 5F00  0000*   1498 	call	GET_ADR		!rr2 := angegebene Anfangsadresse / 
                   1499 				 rl0 := 1. Zeichen der Endadresse!
06FA 9428          1500 	ldl	rr8, rr2	!rr8 := angegebene Anfangsadresse!
06FC 5E06  0000*   1501 	jp	z, ERROR	!keine Offsetadresse oder kein weiterer
                   1502 				 Parameter angegeben!
                   1503 
0700 5F00  0000*   1504 	call	GET_ADR		!r3 := angegebene Endadresse /
                   1505 			   	 rl0 := 1. Zeichen des naechsten Parameters!
0704 8C01          1506 	ldctlb	rh0, FLAGS	!Stand Z-Flag retten!
0706 8393          1507 	sub	r3,r9
0708 5E07  0000*   1508 	jp	c, ERROR	!Endadresse < Anfangsadresse!
070C A930          1509 	inc	r3	
070E A13B          1510 	ld	r11, r3		!r11:=Bytezahl!
0710 A19A          1511 	ld	r10, r9		!impliziter Wert fuer Entry Point = Anf.-Adr.!
0712 210D  0100    1512 	ld	r13, #%100	!impliziter Wert fuer Record length!
0716 A606          1513 	bitb	rh0, #6		!Z-Flag testen!
0718 EE28          1514 	jr	nz, RSAVE_PAR2	!kein weiterer Parameter angegeben!
                   1515 
071A 0A08  4545    1516 	cpb	rl0, #'E'
071E EE0E          1517 	jr	nz, RSAVE_PAR1	!keine Entry Point-Angabe!
0720 5F00  0000*   1518 	call	GET_CHR
0724 0A08  3D3D    1519 	cpb	rl0, #'='
0728 5E0E  0000*   1520 	jp	nz, ERROR	!falsche Entry Point-Angabe!
072C 5F00  0000*   1521 	call	GET_SIGNW	!rl0:=1. Zeichen der Entry Point-Adresse!
0730 5E06  0000*   1522 	jp	z, ERROR	!keine Entry Point-Adresse angegeben (CR)!
0734 5F00  0000*   1523 	call	GET_HEXZ	!r3 := angegebener Entry Point,
                   1524 				 rl0 := 1. Zeichen der Record Length-Angabe!
0738 A13A          1525 	ld	r10, r3         !r10 := angegebener Entry Point!
073A E617          1526 	jr	z, RSAVE_PAR2	!keine Recordlaenge angegeben!
                   1527 RSAVE_PAR1:
073C 0A08  5252    1528 	cpb	rl0, #'R'
0740 5E0E  0000*   1529 	jp	nz, ERROR	!keine Record Length-Angabe!
0744 5F00  0000*   1530 	call	GET_CHR
0748 0A08  4C4C    1531 	cpb	rl0, #'L'
074C 5E0E  0000*   1532 	jp	nz, ERROR	!falsche Record Length-Angabe!
0750 5F00  0000*   1533 	call	GET_CHR
0754 0A08  3D3D    1534 	cpb	rl0, #'='
0758 5E0E  0000*   1535 	jp	nz, ERROR	!falsche Record Length-Angabe!
075C 5F00  0000*   1536 	call	GET_SIGNW	!rl0:=1. Zeichen der Recordlaengenzahl!
0760 5E06  0000*   1537 	jp	z, ERROR	!keine Recordlaengenzahl angegeben (CR)!
0764 5F00  0000*   1538 	call	GET_HEXZ	!r3 := angegebener Recordlaenge!
0768 A13D          1539 	ld	r13, r3         !r13 := angegebene Recordlaenge!
                   1540 RSAVE_PAR2:
076A 53F0  0000*   1541 	push	@r15, PC_SEG
076E 6F08  0000*   1542 	ld	PC_SEG, r8	!Segmentnummer merken!
                   1543 
                   1544 !Startmeldung (SOH, ESC, 'L') an local senden!
0772 C801          1545 	ldb	rl0, #SOH
0774 7F06          1546 	sc	#SC_TYWR
0776 C81B          1547 	ldb	rl0, #ESC
0778 7F06          1548 	sc	#SC_TYWR
077A C84C          1549 	ldb	rl0, #'L'
077C 7F06          1550 	sc	#SC_TYWR
077E 7F04          1551 	sc	#SC_TYRD	!acknowledge!
                   1552 !Ausgabe Filetyp an local! 
0780 C805          1553 	ldb	rl0, #FILETYP
0782 7F06          1554 	sc	#SC_TYWR
0784 7F04          1555 	sc	#SC_TYRD	!acknowledge!
                   1556 !Ausgabe Dateinamen an local!
0786 C10A          1557 	ldb	rh1, #10	!retries!
                   1558 RSAVE_OPEN1:			!Schleife: Ausgabe des Blockes mit dem
                   1559 					   Dateinamen!
0788 C900          1560 	ldb	rl1, #0		!Checksumme init!
078A 610C  0000*   1561 	ld	r12, FILENAME_PTR !Anfangsadr. des Dateinamens in INBFF!
078E C802          1562 	ldb	rl0, #STX	!Start of Text!
0790 7F06          1563 	sc	#SC_TYWR
                   1564 RSAVE_OPEN2:			!Schleife: Ausgabe der Zeichen des Dateinamens!
0792 20C8          1565 	ldb	rl0 ,@r12	!Zeichen von filename!
0794 A9C0          1566 	inc	r12, #1
0796 0A08  2020    1567 	cpb	rl0, #' '	!ende filename ?!
079A E606          1568 	jr	z, RSAVE_OP1	!ja!
079C 0A08  0D0D    1569 	cpb	rl0, #CR	!ende filename ?!
07A0 E603          1570 	jr	z, RSAVE_OP1	!ja!
07A2 8889          1571 	xorb	rl1, rl0	!Checksumme berechnen!
07A4 7F06          1572 	sc	#SC_TYWR
07A6 E8F5          1573 	jr	RSAVE_OPEN2
                   1574 RSAVE_OP1:			
07A8 C803          1575 	ldb	rl0, #ETX	!end of text!
07AA 7F06          1576 	sc	#SC_TYWR
07AC AC98          1577 	exb	rl0, rl1
07AE 7F06          1578 	sc	#SC_TYWR	!Checksumme ausgeben!
07B0 7F04          1579 	sc	#SC_TYRD	!Warten auf Quittung!
07B2 A2B7          1580 	resb	rl3, #7
07B4 0A0B  0606    1581 	cpb	rl3, #ACK
07B8 E607          1582 	jr	z, RSAVE_DESCR	!filename richtig uebertragen!
07BA 0A0B  1818    1583 	cpb	rl3, #CAN	!Abbrechen ?!
07BE 5E06  0926'   1584 	jp	z, RSAVE_ERROR	!ja!
07C2 F11E          1585 	dbjnz	rh1, RSAVE_OPEN1	!naechster Versuch!
07C4 5E08  0926'   1586 	jp	RSAVE_ERROR	!Abbruch!
                   1587 
                   1588 !UDOS-Dateidescriptor in OUTBFF aufbauen!
                   1589 RSAVE_DESCR:
07C8 2104  0000*   1590 	ld	r4, #OUTBFF	!OUTBFF loeschen!
07CC 2102  0002*   1591 	ld	r2, #OUTBFF+2
07D0 2101  003F    1592 	ld	r1, #%3F
07D4 0D45  0000    1593 	ld	@r4, #0
07D8 BB41  0120    1594 	ldir	@r2, @r4, r1
07DC 2101  0000    1595 	ld	r1, #0		!Magic-Nr. im Descriptor abspeichern
                   1596 				 (wird von remote-Programm benoetigt)!
07E0 4C15  0000*   1597 	ldb	OUTBFF(r1), #%D6
07E4 D6D6  
07E6 A910          1598 	inc	r1, #1
07E8 4C15  0000*   1599 	ldb	OUTBFF(r1), #%07
07EC 0707  
07EE 2101  000C    1600 	ld	r1, #%0C	!Dateityp im Descriptor abspeichern!
07F2 4C15  0000*   1601 	ldb	OUTBFF(r1), #%80
07F6 8080  
07F8 2101  000F    1602 	ld	r1, #%0F	!Recordlaenge im Descriptor abspeichern!
07FC A1D5          1603 	ld	r5, r13
07FE 6E1D  0000*   1604 	ldb	OUTBFF(r1), rl5
0802 A910          1605 	inc	r1, #1
0804 6E15  0000*   1606 	ldb	OUTBFF(r1), rh5
0808 2101  0014    1607 	ld	r1, #%14	!Entry Point im Descriptor abspeichern!
080C A1A5          1608 	ld	r5, r10
080E 6E1D  0000*   1609 	ldb	OUTBFF(r1), rl5
0812 A910          1610 	inc	r1, #1
0814 6E15  0000*   1611 	ldb	OUTBFF(r1), rh5
0818 2101  0028    1612 	ld	r1, #%28	!Anfangsadresse im Descriptor abspeichern!
081C A195          1613 	ld	r5, r9
081E 6E1D  0000*   1614 	ldb	OUTBFF(r1), rl5
0822 A910          1615 	inc	r1, #1
0824 6E15  0000*   1616 	ldb	OUTBFF(r1), rh5
0828 2101  002A    1617 	ld	r1, #%2A	!Laenge im Descriptor abspeichern!
082C A1B5          1618 	ld	r5, r11
082E 6E1D  0000*   1619 	ldb	OUTBFF(r1), rl5
0832 A910          1620 	inc	r1, #1
0834 6E15  0000*   1621 	ldb	OUTBFF(r1), rh5
0838 2101  007A    1622 	ld	r1, #%7A	!LOW_ADDRESS im Descriptor abspeichern!
083C A195          1623 	ld	r5, r9
083E 6E1D  0000*   1624 	ldb	OUTBFF(r1), rl5
0842 A910          1625 	inc	r1, #1
0844 6E15  0000*   1626 	ldb	OUTBFF(r1), rh5
0848 2101  007C    1627 	ld	r1, #%7C	!HIGH_ADDRESS im Descriptor abspeichern!
084C A195          1628 	ld	r5, r9
084E 81B5          1629 	add	r5, r11
0850 AB50          1630 	dec	r5, #1
0852 6E1D  0000*   1631 	ldb	OUTBFF(r1), rl5
0856 A910          1632 	inc	r1, #1
0858 6E15  0000*   1633 	ldb	OUTBFF(r1), rh5
085C 2101  007E    1634 	ld	r1, #%7E	!STACK_SIZE im Descriptor abspeichern!
0860 4C15  0000*   1635 	ldb	OUTBFF(r1), #%80
0864 8080  
0866 A910          1636 	inc	r1, #1
0868 4C15  0000*   1637 	ldb	OUTBFF(r1), #%00
086C 0000  
                   1638 
                   1639 !UDOS-Dateidescriptor (Laenge %80 Byte) aus OUTBFF senden!
086E 210C  0000*   1640 	ld	r12, #OUTBFF	!Speicheranfangsadresse fuer Dateidescriptor!
0872 210D  0080    1641 	ld	r13, #%80	!Laenge des Dateidescriptors!
                   1642 RSAVE_DESCR1:			!Schleife: Schreiben eines Blockes!
0876 C10A          1643 	ldb	rh1, #10	!retries!
                   1644 RSAVE_DESCR2:			!Schleife: Wdhl. des Schreibens eines Blockes!
0878 C900          1645 	ldb	rl1, #0		!Checksumme init!
087A A1C8          1646 	ld	r8, r12		!Stand r12/r13 fuer den Fall einer!
087C A1DA          1647 	ld	r10, r13	!Wiederholung eines Blockes retten!
087E C802          1648 	ldb	rl0, #STX	!STX senden!
0880 7F06          1649 	sc	#SC_TYWR	!Start of text!
0882 2102  0040    1650 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
0886 832D          1651 	sub	r13, r2		!r13 := restliche Datenanzahl!
0888 EF03          1652 	jr	nc, RSAVE_DES1	!Datenanzahl >= BLOCKLEN
                   1653 				 --> Blocklaenge (r2) := BLOCKLEN!
088A A1A2          1654 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                   1655 				 --> Blocklaenge (r2) := Datenanzahl!
088C 210D  0000    1656 	ld	r13, #0		!restl. Datenanzahl := 0!
                   1657 RSAVE_DES1:
0890 A028          1658 	ldb	rl0, rh2	!Blocklaenge senden!
0892 7F06          1659 	sc	#SC_TYWR
0894 A0A8          1660 	ldb	rl0, rl2
0896 7F06          1661 	sc	#SC_TYWR
                   1662 RSAVE_DESCR3:			!Scheife: Ausgabe aller Daten eines Blockes!
0898 20C8          1663 	ldb	rl0, @r12
089A 8889          1664 	xorb	rl1, rl0	!Checksumme berechnen!
089C 7F06          1665 	sc	#SC_TYWR	!Datenbyte senden!
089E A9C0          1666 	inc	r12, #1
08A0 F285          1667 	djnz	r2, RSAVE_DESCR3	!naechstes Datenbyte senden!
08A2 C803          1668 	ldb	rl0, #ETX	!ETX senden!
08A4 7F06          1669 	sc	#SC_TYWR
08A6 A098          1670 	ldb	rl0, rl1	!Checksumme senden!
08A8 7F06          1671 	sc	#SC_TYWR
08AA 7F04          1672 	sc	#SC_TYRD	!acknowledge!
08AC 0A0B  0606    1673 	cpb	rl3, #ACK
08B0 EE03          1674 	jr	nz, RSAVE_DES3
08B2 8DD4          1675 	test	r13
08B4 E609          1676 	jr	z, RSAVE_DATEI	!Descriptor vollst. ausgegeben!
08B6 E8DF          1677 	jr	RSAVE_DESCR1	!naechsten Block senden!
                   1678 RSAVE_DES3:
08B8 0A0B  1818    1679 	cpb	rl3, #CAN
08BC E634          1680 	jr	z, RSAVE_ERROR	!Abbruch!
08BE AA10          1681 	decb	rh1, #1
08C0 E632          1682 	jr	z, RSAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
08C2 A18C          1683 	ld	r12, r8		!r12/r13 auf Wert vor der Blockuebertragung!
08C4 A1AD          1684 	ld	r13, r10	!setzen!
08C6 E8D8          1685 	jr	RSAVE_DESCR2	!Wiederholung der Blockuebertragung!
                   1686 
                   1687 !alle Bloecke mit den Daten der Datei senden!
                   1688 RSAVE_DATEI:
                   1689 	!r9 enthaelt Speicheranfangsadresse fuer Dateidaten!
                   1690 	!r11 enthaelt Bytezahl!
                   1691 RSAVE_DATEI1:			!Schleife: Schreiben eines Blockes!
08C8 C10A          1692 	ldb	rh1, #10	!retries!
                   1693 RSAVE_DATEI2:			!Schleife: Wdhl. des Schreibens eines Blockes!
08CA C900          1694 	ldb	rl1, #0		!Checksumme init!
08CC A198          1695 	ld	r8, r9		!Stand r9/r11 fuer den Fall einer!
08CE A1BA          1696 	ld	r10, r11	!Wiederholung eines Blockes retten!
08D0 C802          1697 	ldb	rl0, #STX	!STX senden!
08D2 7F06          1698 	sc	#SC_TYWR	!Start of text!
08D4 2102  0040    1699 	ld	r2, #BLOCKLEN	!Blocklaenge berechnen!
08D8 832B          1700 	sub	r11, r2		!r11 := restliche Datenanzahl!
08DA EF03          1701 	jr	nc, RSAVE_DAT1	!Datenanzahl >= BLOCKLEN
                   1702 				 --> Blocklaenge (r2) := BLOCKLEN!
08DC A1A2          1703 	ld	r2, r10		!Datenanzahl < BLOCKLEN
                   1704 				 --> Blocklaenge (r2) := Datenanzahl!
08DE 210B  0000    1705 	ld	r11, #0		!restl. Datenanzahl := 0!
                   1706 RSAVE_DAT1:
08E2 A028          1707 	ldb	rl0, rh2	!Blocklaenge senden!
08E4 7F06          1708 	sc	#SC_TYWR
08E6 A0A8          1709 	ldb	rl0, rl2
08E8 7F06          1710 	sc	#SC_TYWR
                   1711 RSAVE_DATEI3:			!Scheife: Ausgabe aller Daten eines Blockes!
08EA 93F8          1712 	push	@r15, r8
08EC 6108  0000*   1713 	ld	r8, PC_SEG
08F0 7F01          1714 	sc	#SC_SEGV
08F2 2088          1715 	ldb	rl0, @r8	!Datenbyte aus Speicher lesen (segmentiert)!
08F4 7F02          1716 	sc	#SC_NSEGV
08F6 97F8          1717 	pop	r8, @r15
08F8 8889          1718 	xorb	rl1, rl0	!Checksumme berechnen!
08FA 7F06          1719 	sc	#SC_TYWR	!Datenbyte senden!
08FC A990          1720 	inc	r9, #1
08FE F28B          1721 	djnz	r2, RSAVE_DATEI3	!naechstes Datenbyte senden!
0900 C803          1722 	ldb	rl0, #ETX	!ETX senden!
0902 7F06          1723 	sc	#SC_TYWR
0904 A098          1724 	ldb	rl0, rl1	!Checksumme senden!
0906 7F06          1725 	sc	#SC_TYWR
0908 7F04          1726 	sc	#SC_TYRD	!acknowledge!
090A 0A0B  0606    1727 	cpb	rl3, #ACK
090E EE03          1728 	jr	nz, RSAVE_DAT3
0910 8DB4          1729 	test	r11
0912 E60C          1730 	jr	z, RSAVE_END	!Datei vollst. ausgegeben!
0914 E8D9          1731 	jr	RSAVE_DATEI1	!naechsten Block senden!
                   1732 RSAVE_DAT3:
0916 0A0B  1818    1733 	cpb	rl3, #CAN
091A E605          1734 	jr	z, RSAVE_ERROR	!Abbruch!
091C AA10          1735 	decb	rh1, #1
091E E603          1736 	jr	z, RSAVE_ERROR	!Wiederholungszaehler=0-->Abbruch!
0920 A189          1737 	ld	r9, r8		!r9/r11 auf Wert vor der Blockuebertragung!
0922 A1AB          1738 	ld	r11, r10	!setzen!
0924 E8D2          1739 	jr	RSAVE_DATEI2	!Wiederholung der Blockuebertragung!
                   1740 
                   1741 !Uebertragungsfehler! 
                   1742 RSAVE_ERROR:
0926 2102  001A'   1743 	ld	r2, #TXT_ABO
092A 7F0C          1744 	sc	#SC_WR_MSG	!Textausgabe!
                   1745 
                   1746 !Ende!
                   1747 RSAVE_END:
092C C818          1748 	ldb	rl0, #CAN	!Abbruch senden!
092E 7F06          1749 	sc	#SC_TYWR
0930 7F04          1750 	sc	#SC_TYRD
0932 6200  0000*   1751 	resb	FLAG0, #0
0936 57F0  0000*   1752 	pop	PC_SEG, @r15
093A 9E08          1753 	ret
093C               1754     end RM_SAVE
                   1755 
                   1756 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1757 PROCEDURE RM_QUIT
                   1758 QUIT-Routine "Lokales System" (Monitorkommando)
                   1759 Rueckkehr in lokales System (local Mode) -
                   1760 U8000-Softwaremonitor (16-Bit-Teil) bleibt aktiv
                   1761 
                   1762 Kommandoeingabe: RQ
                   1763 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1764 
                   1765   GLOBAL
093C               1766     RM_QUIT procedure
                   1767       entry
                   1768 !Quit-Meldung (SOH, ESC, 'Q') an local senden!
093C C801          1769 	ldb	rl0, #SOH
093E 7F06          1770 	sc	#SC_TYWR
0940 C81B          1771 	ldb	rl0, #ESC
0942 7F06          1772 	sc	#SC_TYWR
0944 C851          1773 	ldb	rl0, #'Q'
0946 7F06          1774 	sc	#SC_TYWR
0948 7F04          1775 	sc	#SC_TYRD	!acknowledge!
094A 9E08          1776 	ret
094C               1777     end RM_QUIT
                   1778 
                   1779 end p_gesa
                   1780 

   0 errors
Assembly complete
