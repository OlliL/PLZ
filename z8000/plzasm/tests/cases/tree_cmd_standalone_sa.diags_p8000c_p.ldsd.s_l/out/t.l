

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4   P8000-Firmware		       (C) ZFT/KEAW Abt. Basissoftware - 1989
                      5   U8000-Softwaremonitor (MON16)        Modul: p_ldsd
                      6 
                      7   Bearbeiter:	J. Zabel
                      8   Datum:	04.05.1989
                      9   Version:	3.1
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_ldsd
                     16 ------------------------------
                     17 Dieser Modul umfasst die Monitorroutinen fuer die Arbeit mit dem
                     18 LOAD/SEND-System (Kopplung mit MCZ bzw. anderen Systemen, auf dem LOAD/SEND
                     19 zur Verfuegung steht (z.B. P8000-UDOS oder P8000-WEGA)) - (LOAD,SEND,QUIT).
                     20 
                     21 Als serieller Kanal (SI) wird der SIO0_PortA benutzt, d.h. dieser Kanal ist
                     22 mit dem Terminalein-/-ausgang des MCZ zu verbinden. Auf der MCZ-Systemdiskette
                     23 muessen die Kommandos "LOAD" und "SEND" verfuegbar sein oder es muss auf dem
                     24 MCZ ein entsprechendes Programm laufen, das LOAD und SEND realisiert.
                     25 
                     26 I----------I             I-------------I                 I-------------I
                     27 I          I             I             I                 I MCZ/RIO     I
                     28 I Terminal I -------- (T)I P8000/MON16 I(SI) -------- (T)I P8000/UDOS  I
                     29 I          I             I             I                 I P8000/WEGA  I
                     30 I----------I             I-------------I                 I-------------I
                     31 
                     32 (T) - Terminalein-/-ausgang
                     33 
                     34 Prozeduren
                     35 ----------
                     36 QUIT
                     37 
                     38 LOAD
                     39 MCZ_INT
                     40 MCZ_ERR
                     41 INCPTR_MCZ
                     42 TYWR_MCZ
                     43 WR_OUTBFF_CR_MCZ
                     44 WR_OUTBFF_MCZ
                     45 IN_POI_IB
                     46 EKBL
                     47 EKTB_PST
                     48 EKBY_PSB
                     49 LDB_MEM
                     50 EKLA
                     51 SAW_MCZ
                     52 WOEOI_MCZ
                     53 WOEOS_MCZ
                     54 WOCF_MCZ
                     55 WOCF_MCZ_OI
                     56 F_IB_MCZ
                     57 O_FIB_MCZ
                     58 S_RPB
                     59 S_LAB
                     60 S_SNB
                     61 
                     62 SEND
                     63 MIOB_CON
                     64 ==============================================================================!
                     65 
                     66 
                     67 p_ldsd module
                     68 
                     69 $SECTION PROM
                     70 
                     71 !anfang mon16.include!
                     72 !******************************************************************************
                     73 allgemeine Vereinbarungen (Stand: 13.04.1989)
                     74 ******************************************************************************!
                     75 
                     76 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     77 externe Prozeduren und Marken
                     78 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     79 
                     80   EXTERNAL
                     81 INIT_CTC0_0		procedure		!Modul p_init!
                     82 INIT_CTC0_1		procedure		!Modul p_init!
                     83 INIT_SIO0_A		procedure		!Modul p_init!
                     84 INIT_SIO0_B		procedure		!Modul p_init!
                     85 CMDLOP			procedure		!Modul p_init!
                     86 ERROR			procedure		!Modul p_init!
                     87 NMI_INT			procedure		!Modul p_init!
                     88 
                     89 PTY_INT			procedure		!Modul p_term!
                     90 PTY_ERR			procedure		!Modul p_term!
                     91 KOPPEL_INT		procedure		!Modul p_term!
                     92 INCPTR			procedure		!Modul p_term!
                     93 TYRD			procedure		!Modul p_term!
                     94 TYWR			procedure		!Modul p_term!
                     95 TYRD_UDOS_INT		procedure		!Modul p_term!
                     96 TYRD_UDOS_POL		procedure		!Modul p_term!
                     97 TYWR_UDOS_INT		procedure		!Modul p_term!
                     98 TYWR_UDOS_POL		procedure		!Modul p_term!
                     99 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                    100 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                    101 KP_OUTB			procedure		!Modul p_term!
                    102 KP_INB			procedure		!Modul p_term!
                    103 RD_LINE_BFF		procedure		!Modul p_term!
                    104 RD_LINE_INBFF		procedure		!Modul p_term!
                    105 WR_CRLF			procedure		!Modul p_term!
                    106 WR_MSG			procedure		!Modul p_term!
                    107 WR_OUTBFF_CR		procedure		!Modul p_term!
                    108 WR_OUTBFF		procedure		!Modul p_term!
                    109 HTOB			procedure		!Modul p_term!
                    110 BTOH16			procedure		!Modul p_term!
                    111 BTOH8			procedure		!Modul p_term!
                    112 GET_CHR			procedure		!Modul p_term!
                    113 GET_SIGN		procedure		!Modul p_term!
                    114 GET_SIGNW		procedure		!Modul p_term!
                    115 GET_SGNR		procedure		!Modul p_term!
                    116 GET_HEXZ		procedure		!Modul p_term!
                    117 GET_ADR			procedure		!Modul p_term!
                    118 GET_PAR			procedure		!Modul p_term!
                    119 RD_DATA			procedure		!Modul p_term!
                    120 GET_DATA		procedure		!Modul p_term!
                    121 WR_R5_RDDATA		procedure		!Modul p_term!
                    122 WR_OBF_RDDATA		procedure		!Modul p_term!
                    123 PUT_CHR			procedure		!Modul p_term!
                    124 PUT_3C			procedure		!Modul p_term!
                    125 PUT_2CHR		procedure		!Modul p_term!
                    126 PUT_SEGNR		procedure		!Modul p_term!
                    127 PUT_SGNR		procedure		!Modul p_term!
                    128 
                    129 DISPLAY			procedure		!Modul p_comm!
                    130 COMPARE			procedure		!Modul p_comm!
                    131 FILL			procedure		!Modul p_comm!
                    132 MOVE			procedure		!Modul p_comm!
                    133 PORT_READ		procedure		!Modul p_comm!
                    134 PORT_WRITE		procedure		!Modul p_comm!
                    135 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    136 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    137 HARD_DISK_READ		procedure		!Modul p_comm!
                    138 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    139 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    140 FLOPPY_READ		procedure		!Modul p_comm!
                    141 FLOPPY_WRITE		procedure		!Modul p_comm!
                    142 
                    143 REGISTER		procedure		!Modul p_brk!
                    144 SAVREG			procedure		!Modul p_brk!
                    145 BREAK			procedure		!Modul p_brk!
                    146 GO			procedure		!Modul p_brk!
                    147 GO_NXT			procedure		!Modul p_brk!
                    148 NEXT			procedure		!Modul p_brk!
                    149 RETI_CTC0_3		procedure		!Modul p_brk!
                    150 
                    151 TEST_			procedure		!Modul p_test!
                    152 
                    153 GET			procedure		!Modul p_gesa!
                    154 SAVE			procedure		!Modul p_gesa!
                    155 QUIT8			procedure		!Modul p_gesa!
                    156 QUIT8_RESET		procedure		!Modul p_gesa!
                    157 FLOPPY			procedure		!Modul p.gesa!
                    158 RM_GET			procedure		!Modul p_gesa!
                    159 RM_SAVE			procedure		!Modul p_gesa!
                    160 RM_QUIT			procedure		!Modul p_gesa!
                    161 
                    162 QUIT			procedure		!Modul p_ldsd!
                    163 LOAD			procedure		!Modul p_ldsd!
                    164 MCZ_INT			procedure		!Modul p_ldsd!
                    165 MCZ_ERR			procedure		!Modul p_ldsd!
                    166 TYWR_MCZ		procedure		!Modul p_ldsd!
                    167 WOCF_MCZ		procedure		!Modul p_ldsd!
                    168 SEND			procedure		!Modul p_ldsd!
                    169  
                    170 OS_BOOT			procedure		!Modul p_boot!
                    171 AUTOBOOT		procedure		!Modul p_boot!
                    172 
                    173 DISK			procedure		!Modul p_disk!
                    174 
                    175 MON16_1H		word			!Modul p.crc!
                    176 N_MON16_1H		word			!Modul p.crc!
                    177 MON16_1L		word			!Modul p.crc!
                    178 N_MON16_1L		word			!Modul p.crc!
                    179 MON16_2H		word			!Modul p.crc!
                    180 N_MON16_2H		word			!Modul p.crc!
                    181 MON16_2L		word			!Modul p.crc!
                    182 N_MON16_2L		word			!Modul p.crc!
                    183 
                    184 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    185 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    186 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    187 
                    188   EXTERNAL
                    189 RAM_ANF		ARRAY [%10 WORD]
                    190 NSP_OFF		WORD
                    191 		ARRAY [%3F WORD]	!Stackbereich!
                    192 STACK		WORD
                    193 		ARRAY [4 WORD]
                    194 _numterm	WORD 			!Anzahl der Terminals!
                    195 PTYPORT		BYTE			!Terminalkanal:
                    196 					 00 - SIO0_B (16-Bit-Teil)
                    197 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    198 					      Koppelschnittstelle!
                    199 XEMPTY		BYTE			!fuer interruptgesteuerten Terminal-
                    200 					 betrieb ueber Koppelschnittstelle:
                    201 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    202 									leer
                    203 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    204 								  nicht leer!
                    205 		BYTE
                    206 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    207 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    208 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    209 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    210 					 gesteuerte Eingabe vom Terminal-
                    211 					 kanal!
                    212 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
                    213 MAXLEN		WORD			!maximale Zeilenlaenge!
                    214 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    215 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    216 		                         (Pufferlaenge)!
                    217 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    218 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    219 					 (naechster freier Platz)!
                    220 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    221 					 (naechstes auszulesende Zeichen)!
                    222 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    223 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    224 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    225 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    226 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    227 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    228 W23B4		WORD
                    229 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    230 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    231 					 schreibenden PORT-Datenwert!	
                    232 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    233 		WORD			!unbenutzt!
                    234 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    235 SVSTK		LONG
                    236 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    237 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    238 FCW_		WORD			!FCW im Registerrettungsbereich!
                    239 RF_CTR		WORD			!Merker: Refresh Control Register!
                    240 N4_		WORD			!Normalstack R14!
                    241 N5_		WORD			!Normalstack R15!
                    242 PS_		WORD			!Program-Status-Area Segment!
                    243 PO_	 	WORD			!Program-Status-Area Offset!
                    244 		WORD			!unbenutzt!
                    245 !Flags!
                    246 FLAG0	BYTE
                    247 FLAG1	BYTE
                    248 !Variablen (initialisiert bei Systemstart)!
                    249 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    250 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    251 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    252 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    253 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    254 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    255 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    256 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    257 PROMT	WORD		!Promt-Zeichen (%2000)!
                    258 !---------------------------------------------------!
                    259 !Program Status Area (initialisiert bei Systemstart)!
                    260 PSAREA
                    261 !		                    ID    FCW   PCSEG PCOFF!
                    262 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    263 		               RESERVED!
                    264 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    265 		               UNIMLEMENTED INSTRUCTIONS!
                    266 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    267 		               PRIVILEGED INSTRUCTIONS!
                    268 PSA_SC		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    269 		               SYSTEM_CALL INSTRUCTIONS!
                    270 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    271 		               SEGMENT TRAP!
                    272 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    273 		               NONMASKABLE INTERRUPT
                    274 		               (AUTOBOOT vor erster Terminaleingabe;
                    275 		                NMI_INT nach erster Terminaleingabe)!
                    276 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    277 		               NONVECTORED INTERRUPT!
                    278 ! VECTORED INTERRUPT!
                    279 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    280 		               VECTORED INTERRUPT (ID, FCW)!
                    281 ! VI - Sprung-Tabelle (128 Eintraege) !
                    282 !		                    SEG   OFFSET!
                    283 !CTC0!
                    284 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    285 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    286 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    287 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    288 		               fuer GO bzw. NEXT!
                    289 !PIO1!
                    290 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    291 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    292 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    293 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    294 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    295 !SIO0!
                    296 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    297 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    298 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    299 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    300 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    301 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    302 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    303 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    304 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    305 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    306 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    307 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    308 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    309 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    310 !---------------------------------------------------!
                    311  
                    312 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    313 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    314 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    315 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    316 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    317 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    318 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    319 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    320 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    321 ERR_CNT		WORD	!Fehlerzaehler!
                    322 ERR_WDC		WORD	!Fehlerzaehler fuer WDC-Test!
                    323 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    324 REM_PARNMI	WORD	!Merker: Paritaets-NMI aufgetreten
                    325 		                 (%0000-->nein / %FFFF-->ja)!
                    326 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    327 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    328 REM_MMU1	WORD
                    329 REM_MMU2	WORD
                    330 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    331 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    332 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    333 
                    334 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    335 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    336 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    337 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    338 					 (naechster freier Platz)!
                    339 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    340 			 		 naechstes auszulesende Zeichen)!
                    341 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    342 					 gesteuerte Eingabe bei Dateitransfer
                    343 					 von/zu UDOS bzw. Blocktransfer!
                    344 
                    345 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    346 System Calls
                    347 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    348 
                    349   CONSTANT
                    350 SC_SEGV			:= %01		!Modul p.term!
                    351 SC_NSEGV		:= %02		!Modul p.term!
                    352 SC_TYRD			:= %04		!Modul p.term!
                    353 SC_TYWR			:= %06		!Modul p.term!
                    354 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    355 SC_WR_CRLF		:= %0A		!Modul p.term!
                    356 SC_WR_MSG		:= %0C		!Modul p.term!
                    357 SC_BTOH16		:= %0E		!Modul p.term!
                    358 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    359 SC_BTOH8		:= %12		!Modul p.term!
                    360 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    361 SC_PUT_CHR		:= %16		!Modul p.term!
                    362 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    363 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    364 SC_CMDLOP		:= %1C		!Modul p.init!
                    365 SC_DISK			:= %1E		!Modul p.disk!
                    366 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    367 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    368 SC_FLOPPY		:= %24		!Modul p.gesa!
                    369 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    370 
                    371 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    372 spezielle ASCII-Zeichen
                    373 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    374 
                    375   CONSTANT
                    376 SOH	:= %01
                    377 STX	:= %02
                    378 ETX	:= %03
                    379 EOT	:= %04
                    380 ACK	:= %06
                    381 BEL	:= %07
                    382 BS	:= %08
                    383 LF	:= %0A
                    384 CR	:= %0D
                    385 NAK	:= %15
                    386 CAN	:= %18
                    387 ESC	:= %1B
                    388 
                    389 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    390 Hardwareadressen
                    391 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    392 
                    393   CONSTANT
                    394 
                    395 !8-Bit-Teil!
                    396 
                    397 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    398 SIO0C_B_8	:= %27
                    399 
                    400 !16-Bit-Teil!
                    401 
                    402 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    403 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    404 SIO0D_A	:= SIO0 + 0
                    405 SIO0D_B	:= SIO0 + 2
                    406 SIO0C_A	:= SIO0 + 4
                    407 SIO0C_B	:= SIO0 + 6
                    408 
                    409 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    410 			 Kanal B (XB4/TTY7): unbenutzt!
                    411 SIO1D_A	:= SIO1 + 0
                    412 SIO1D_B	:= SIO1 + 2
                    413 SIO1C_A	:= SIO1 + 4
                    414 SIO1C_B	:= SIO1 + 6
                    415 
                    416 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    417 			 fuer Terminal und Kommandos "GE", "S", 
                    418 			 "Q", "QRES", "O U" und Floppytreiber
                    419 			 Kanal A: Datenausgabe
                    420 			 Kanal B: Statusausgabe/Steuerport!
                    421 PIO0D_A	:= PIO0 + 0
                    422 PIO0D_B	:= PIO0 + 2
                    423 PIO0C_A	:= PIO0 + 4
                    424 PIO0C_B	:= PIO0 + 6
                    425 
                    426 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    427 			 fuer Terminal und Kommandos "GE", "S",
                    428 			 "Q", "QRES", "O U" und Floppytreiber
                    429                          Kanal A: Dateneingabe
                    430 			 Kanal B: Statuseingabe/Steuerport!
                    431 PIO1D_A	:= PIO1 + 0
                    432 PIO1D_B	:= PIO1 + 2
                    433 PIO1C_A	:= PIO1 + 4
                    434 PIO1C_B	:= PIO1 + 6
                    435 
                    436 PIO2	:= %FFA1	!(XB5): Winchester
                    437                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    438 PIO2D_A	:= PIO2 + 0
                    439 PIO2D_B	:= PIO2 + 2
                    440 PIO2C_A	:= PIO2 + 4
                    441 PIO2C_B	:= PIO2 + 6
                    442 
                    443 CTC0	:= %FFA9
                    444 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    445 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    446 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    447 CTC0_3	:= CTC0 + 6	! Next !
                    448 
                    449 CTC1	:= %FFB1
                    450 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    451 CTC1_1	:= CTC1 + 2
                    452 CTC1_2	:= CTC1 + 4
                    453 CTC1_3	:= CTC1 + 6
                    454 
                    455 LON	:= %FFD9	!RUN16-Lampe ein!
                    456 LOFF	:= %FFB9	!RUN16-Lampe aus!
                    457   
                    458 S_BNK	:= %FFC1	!SWITCH-BANK:
                    459 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    460 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    461 				=1 - Monitor PROM+RAM ausschalten
                    462 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    463 			 Bit 2: Seg. Usr.
                    464 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    465                                      Paritaetsfehler loeschen
                    466                                 =1 - Paritaetspruefung eingeschaltet
                    467 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    468 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    469 
                    470 SBREAK	:= %FFC9	!System Break Register!
                    471 NBREAK	:= %FFD1	!Normal Break Register!
                    472 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
                    473 
                    474 ALL_MMU	  := %F0
                    475 STACK_MMU := %F6
                    476 DATA_MMU  := %FA
                    477 CODE_MMU  := %FC
                    478 
                    479 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    480 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    481 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    482 (INT8-Bit jeweils = 0)
                    483 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    484 
                    485   CONSTANT
                    486 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    487 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    488 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    489 
                    490 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    491 			 bzw. eines Blocktransfers von/zu UDOS!
                    492 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    493 
                    494 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    495 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    496 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    497 (INT16-Bit jeweils = 0)
                    498 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    499 
                    500   CONSTANT
                    501 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    502 
                    503 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    504 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    505 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    506 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    507 
                    508 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    509 			 bzw. eines Blocktransfers von/zu UDOS!
                    510 !ende mon16.include!
                    511 
                    512 
                    513 !******************************************************************************
                    514 Prozeduren
                    515 ******************************************************************************!
                    516 
                    517 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    518 PROCEDURE QUIT
                    519 QUIT-Routine "MCZ" (Monitorkommando)
                    520 Uebergang vom Monitor-Mode in Transparent-Mode, d.h. in das Betriebssystem des
                    521 MCZ (P8000-Terminal arbeitet dann als Terminal fuer dss MCZ)
                    522 
                    523 Kommandoeingabe: QUIT
                    524 - im Eingabepuffer PTYBFF (Terminal) eingehende Zeichen werden an das MCZ
                    525   gesendet
                    526 - vom MCZ eingehende Zeichen werden auf dem Terminal ausgegeben
                    527 Verlassen der Routine ueber NMI-Taste
                    528 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    529 
                    530   GLOBAL
0000                531     QUIT procedure
                    532       entry
0000 4D08  0000*    533 	clr	INPTR_MCZ	!Loeschen Eingabezeiger MCZBFF!
0004 4D08  0000*    534 	clr	OUTPTR_MCZ	!Loeschen Ausgabezeiger MCZBFF!
0008 6400  0000*    535 	setb	FLAG0, #%00	!kein Ruecksetzen Bit 7 bei den vom Terminal
                    536 				 bzw. vom MCZ eingehenden Zeichen (PTYINT bzw.
                    537 				 MCZINT) - (keine ASCII-Zeichen)!
                    538 Q1:
000C 4C04  0000*    539 	testb	COUNT_PTY	!Zeichen vom Terminal eingegangen?!
0010 E60C           540 	jr	z, Q2		!nein!
                    541 
0012 6100  0000*    542 	ld	r0, OUTPTR_PTY
0016 5F00  0000*    543 	call	INCPTR
001A 6F00  0000*    544 	ld	OUTPTR_PTY, r0
001E 6028  0000*    545 	ldb	rl0, PTYBFF(r2)
0022 6A00  0000*    546 	decb	COUNT_PTY, #%01
0026 DF41           547 	calr	TYWR_MCZ	!Ausgabe Zeichen an MCZ!
0028 EEF1           548 	jr	nz, Q1		!kein CR ausgegeben!
                    549 	
                    550 Q2:
002A 6100  0000*    551 	ld	r0, OUTPTR_MCZ
002E 4B00  0000*    552 	cp	r0, INPTR_MCZ	!Zeichen vom MCZ eingegangen?!
0032 E6EC           553 	JR	Z, Q1		!nein!
                    554 
0034 DF4F           555 	calr	INCPTR_MCZ
0036 6F00  0000*    556 	ld	OUTPTR_MCZ, r0	!Ausgabezeiger incr., d.h. Zeichen abgeholt!
003A 6028  0000*    557 	ldb	rl0, MCZBFF(r2)
003E 5F00  0000*    558 	call	TYWR		!Ausgabe Zeichen an Terminal!
0042 E8F3           559 	jr	Q2
0044                560     end QUIT
                    561 
                    562 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    563 PROCEDURE LOAD
                    564 LOAD-Routine "MCZ" (Monitorkommando)
                    565 Laden eines U8000-Maschinenprogramms vom MCZ in RAM
                    566 
                    567 Kommandoeingabe: LOAD filename [<segnr>]
                    568 	              (Dateiname Segmentnummer)
                    569 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    570 
                    571   GLOBAL
0044                572     LOAD procedure
                    573       entry
0044 DF29           574 	calr	IN_POI_IB	!filename uebergehen!
0046 53F0  0000*    575 	push	@r15, PC_SEG
004A 5F00  0000*    576 	call	GET_SIGN	!rl0:=1.Zeichen ungleich Space nach naechstem
                    577 				 Space im Eingaepuffer INBFF
                    578 				 (1. Zeichen der segnr)!
004E 5F00  0000*    579 	call	GET_SGNR	!r2:=angegebene Segmentnummer!
0052 6F02  0000*    580 	ld	PC_SEG, r2
0056 6404  0000*    581 	setb	FLAG0, #%04	!ESC wirkt als Abbruchtaste fuer LOAD!
                    582 
                    583 !'<segnr>' aus INBFF entfernen (wird von WEGA-Shell als
                    584  Dateiumlenkung interpretiert!
005A 2102  0000*    585 	ld	r2, #INBFF	
005E 2101  0080     586 	ld	r1, #%80	
0062 C83C           587 	ldb	rl0, #'<'
0064 BA24  0186     588 	cpirb	rl0, @r2, r1, eq
0068 EE0D           589 	jr	nz, XL2		! '<' nicht gefunden !
006A AB20           590 	dec	r2, #1		!r2 zeigt auf Anfang der Segmentangabe!
006C A910           591 	inc	r1, #1
006E 2028           592 XL1:	ldb	rl0, @r2
0070 0A08  0D0D     593 	cpb	rl0, #CR
0074 E607           594 	jr	z, XL2
0076 0C25  2020     595 	ldb	@r2, #' '
007A 0A08  3E3E     596 	cpb	rl0, #'>'
007E E602           597 	jr	z, XL2     	!Ende der Segmentangabe erreicht!
0080 A920           598 	inc	r2, #1
0082 F18B           599 	djnz	r1,XL1
                    600 XL2:
                    601 
0084 DF01           602 	calr	SAW_MCZ		!eingegebene Kommandozeile an MCZ senden und
                    603 				 Antwort abwarten!
0086 E64A           604 	jr	z, LD5		!Abbruch; Fehlerausschrift vom MCZ wurde auf
                    605 				 Terminal ausgegeben!
                    606 
                    607 !empfangen eines Datenblockes vom MCZ (in INBFF)!
                    608 LD1:
0088 DEB0           609 	calr	F_IB_MCZ	!INBFF ab empfangenen Zeichen '/' (aus-
                    610                                  schliesslich) von MCZ fuellen!
008A 2102  0000*    611 	ld	r2, #INBFF
008E 2028           612 	ldb	rl0, @r2
0090 0A08  2F2F     613 	cpb	rl0, #'/'
0094 EE0C           614 	jr	nz, LD2		!erstes Zeichen in INBFF ungleich '/',
                    615 				 d.h. keine Fehlermeldung!
                    616 
                    617 !Fehlernachricht von MCZ empfangen ('// error_massage CR')!
0096 2104  0000*    618 	ld	r4, #OUTBFF
009A 2101  007F     619 	ld	r1, #%007F
009E BB21  0140     620 	ldir	@r4, @r2, r1	!OUTBFF mit Inhalt von INBFF (Fehlernachricht)
                    621 				 fuellen!
00A2 4D05  0000*    622 	ld	OUTPTR, #%007F
00A6 007F  
00A8 5F00  0000*    623 	call	WR_OUTBFF	!Ausgabe OUTBFF auf Terminal / Loeschen OUTBFF!
00AC E837           624 	jr	LD5		!Abbruch!
                    625 
                    626 LD2:
00AE 6605  0000*    627 	bitb	FLAG0, #%05
00B2 EE2F           628 	jr	nz, LD4		!Abbruchtaste gedrueckt (ESC)!
                    629 
00B4 DF5B           630 	calr	EKBL
00B6 EF02           631 	jr	nc, LD2A
00B8 DEAE           632 	calr	S_RPB
00BA E8E6           633 	jr	LD1
                    634 
                    635 LD2A:
00BC C82E           636 	ldb	rl0, #'.'
00BE 5F00  0000*    637 	call	TYWR
00C2 8C34           638 	testb	rh3
00C4 EE15           639 	jr	nz, LD3
00C6 DEB1           640 	calr	S_SNB
00C8 5F00  0000*    641 	call	WR_CRLF
00CC 5400  0000*    642 	ldl	rr0, INBFF
00D0 5D00  000C*    643 	ldl	OUTBFF + 12, rr0
00D4 2104  0148'    644 	ld	r4, #T_EPNT
00D8 2102  0000*    645 	ld	r2, #OUTBFF
00DC 2101  0006     646 	ld	r1, #%0006
00E0 BB41  0120     647 	ldir	@r2, @r4, r1
00E4 4D05  0000*    648 	ld	OUTPTR, #%0010
00E8 0010  
00EA 5F00  0000*    649 	call	WR_OUTBFF_CR
00EE E816           650 	jr	LD5
                    651 
                    652 LD3:
00F0 DF3D           653 	calr	EKLA
00F2 93F4           654 	PUSH	@R15, R4
00F4 6104  0000*    655 	LD	R4, PC_SEG
00F8 A34F           656 	RES	R4, #15
00FA 8D44           657 	TEST	R4
00FC 97F4           658 	POP	R4, @R15
00FE EE06           659 	JR	NZ, LD3A
                    660  
0100 0B04  8000     661 	cp	r4, #%8000	!kleinste LOAD-Adresse in Segment 0
                    662 				 (in Vs. 1.7: %4000)!
0104 EF03           663 	jr	nc,  LD3A
0106 2102  0122'    664 	ld	r2, #T_ILA
010A E805           665 	jr	LD4A
                    666 
                    667 LD3A:
010C DED4           668 	calr	S_SNB
010E DF5C           669 	calr	LDB_MEM
0110 E8BB           670 	jr	LD1
                    671 
                    672 LD4:
0112 2102  013E'    673 	ld	r2, #T_ABO
                    674 LD4A:
0116 5F00  0000*    675 	call	WR_MSG		!AUSGABE : '/ABORT'!
011A DEDD           676 	calr	S_LAB
011C 57F0  0000*    677 LD5:	POP	PC_SEG, @R15
0120 9E08           678 	ret	
0122                679     end LOAD
                    680 
                    681   INTERNAL
0122 0019           682 T_ILA:	WORD := %0019
0124 2F  49  4E     683 	ARRAY [* BYTE] := '/INCORRECT LOAD ADDRESS %0D%00'
0127 43  4F  52  
012A 52  45  43  
012D 54  20  4C  
0130 4F  41  44  
0133 20  41  44  
0136 44  52  45  
0139 53  53  20  
013C 0D  00  
013E 0007           684 T_ABO:	WORD := %0007
0140 2F  41  42     685 	ARRAY [* BYTE] := '/ABORT%0D%00'
0143 4F  52  54  
0146 0D  00  
0148 45  4E  54     686 T_EPNT:	ARRAY [* BYTE] :='ENTRY POINT '
014B 52  59  20  
014E 50  4F  49  
0151 4E  54  20  
                    687 
                    688 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    689 PROCEDURE MCZ_INT
                    690 VI-Routine fuer MCZ-Eingabe
                    691 Abspeicherung des Zeichens im MCZ-Eingabepuffer MCZBFF;
                    692 Inkrementieren des Eingabezeigers INPTR_MCZ zur Kennzeichnung, dass ein Zeichen
                    693 eingegengen ist
                    694 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    695 
                    696   GLOBAL
0154                697     MCZ_INT procedure
                    698       entry
0154 93F0           699 	push	@r15, r0
0156 93F1           700 	push	@r15, r1
0158 93F2           701 	push	@r15, r2
015A 3A94  FF81     702 	INB	RL1, SIO0D_A	!rl1:=eingelesenes Zeichen!
015E 6600  0000*    703 	bitb	FLAG0, #%00
0162 EE01           704 	jr	nz, MCZ1	!keine ASCII-Zeichen einlesen!
                    705 
0164 A297           706 	resb	rl1, #%07	!Bit 7 des ASCII-Zeichens zuruecksetzen!
                    707 
                    708 MCZ1:
0166 6100  0000*    709 	ld	r0, INPTR_MCZ
016A DFEA           710 	calr	INCPTR_MCZ
016C 6F00  0000*    711 	ld	INPTR_MCZ, r0	!MCZ-Eingabezeiger incr.!
0170 6E29  0000*    712 	ldb	MCZBFF(r2), rl1	!Zeichen im MCZBFF abspeichern!
                    713 
0174 C938           714 	ldb	rl1, #%38	!RETI AN SIO SENDEN!
0176 3A96  FF85     715 	OUTB	SIO0C_A, RL1
                    716 
017A 97F2           717 	pop	r2, @r15
017C 97F1           718 	pop	r1, @r15
017E 97F0           719 	pop	r0, @r15
0180 7F01           720 	sc	#SC_SEGV
0182 7B00           721 	iret	
0184                722     end MCZ_INT
                    723 
                    724 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    725 PROCEDURE MCZ_ERR
                    726 VI-Routine fuer MCZ-Empfangsfehler
                    727 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    728 
                    729   GLOBAL
0184                730     MCZ_ERR procedure
                    731       entry
0184 93F1           732 	push	@r15, r1
0186 C930           733 	ldb	rl1, #%30
0188 3A96  FF85     734 	OUTB	SIO0C_A, RL1	!SIO_ERROR_RESET!
018C C938           735 	ldb	rl1, #%38	!RETI AN SIO SENDEN!
018E 3A96  FF85     736 	OUTB	SIO0C_A, RL1	!SIO_RETI_SENDEN!
0192 97F1           737 	pop	r1, @r15
0194 7F01           738 	sc	#SC_SEGV
0196 7B00           739 	iret	
0198                740     end MCZ_ERR
                    741 
                    742 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    743 PROCEDURE INCPTR_MCZ
                    744 Zeichenkettenzeiger inkrementieren und auf Ueberlauf testen
                    745 Input:	r0 - Zeichenkettenzeiger
                    746 Output:	r2 := alter Stand Zeichenkettenzeiger (Input-Wert)
                    747 	r0 := r0+1, wenn C=1 (d.h. r0+1 < %E8)
                    748 	r0 := 0,    wenn C=0 (d.h. r0+1 >= %E8)
                    749 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    750 
                    751   INTERNAL
0198                752     INCPTR_MCZ procedure
                    753       entry
0198 A102           754 	ld	r2, r0
019A A900           755 	inc	r0, #%01
019C 0B00  00E8     756 	cp	r0, #%00E8
01A0 9E07           757 	ret	c
01A2 8D08           758 	clr	r0
01A4 9E08           759 	ret	
01A6                760     end INCPTR_MCZ
                    761 
                    762 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    763 PROCEDURE TYWR_MCZ
                    764 Ausgabe eines Zeichens an das MCZ
                    765 Input:	rl0 - auszugebendes Zeichen
                    766 Output:	Z=1, wenn Zeichen = CR
                    767 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    768 
                    769   GLOBAL
01A6                770     TYWR_MCZ procedure
                    771       entry
01A6 3A04  FF85     772 	INB	RH0, SIO0C_A
01AA A602           773 	bitb	rh0, #%02	!TRANSMIT BUFFER EMPTY ? !
01AC E6FC           774 	jr	z, TYWR_MCZ	!NO, WAIT!
01AE 3A86  FF81     775 	OUTB	SIO0D_A, RL0	!AUSGABE DES ZEICHENS!
01B2 0A08  0D0D     776 	cpb	rl0, #CR
01B6 9E08           777 	ret	
01B8                778     end TYWR_MCZ
                    779 
                    780 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    781 PROCEDURE WR_OUTBFF_CR_MCZ
                    782 Anhaengen eines CR an Zeichenkette im Ausgabepuffer OUTBFF;
                    783 Ausgabe des Inhaltes des Ausgabepuffers OUTBFF an das MCZ
                    784 (bis CR, maximal bis OUTPTR);
                    785 Loeschen des Ausgabepuffers OUTBFF
                    786 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    787 
                    788   INTERNAL
01B8                789     WR_OUTBFF_CR_MCZ procedure
                    790       entry
01B8 6102  0000*    791 	ld	r2, OUTPTR
01BC 4C25  0000*    792 	ldb	OUTBFF(r2), #CR
01C0 0D0D  
01C2 6900  0000*    793 	inc	OUTPTR, #%01
01C6                794     end WR_OUTBFF_CR_MCZ	!Weiterlauf bei WR_OUTBFF_MCZ!
                    795 
                    796 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    797 PROCEDURE WR_OUTBFF_MCZ
                    798 Ausgabe des Inhaltes des Ausgabepuffers OUTBFF an das MCZ
                    799 (bis CR, maximal bis OUTPTR);
                    800 Loeschen des Ausgabepuffers OUTBFF
                    801 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    802 
                    803   INTERNAL
01C6                804     WR_OUTBFF_MCZ procedure
                    805       entry
01C6 8D18           806 	clr	r1
                    807 STRO1:
01C8 6018  0000*    808 	ldb	rl0, OUTBFF(r1)
01CC A910           809 	inc	r1, #%01
01CE D015           810 	calr	TYWR_MCZ	!Ausgabe rl0 an MCZ!
01D0 E603           811 	jr	z, STRO2	!CR ausgegeben --> Ende!
                    812 
01D2 4B01  0000*    813 	cp	r1, OUTPTR
01D6 E7F8           814 	jr	c, STRO1	!noch nicht alle Zeichen ausgegeben!
                    815 
                    816 STRO2:
01D8 4D08  0000*    817 	clr	OUTPTR		!Ausgabepuffer loeschen!
01DC 2101  003F     818 	ld	r1, #%003F
01E0 4D05  0000*    819 	ld	OUTBFF, #'  '
01E4 2020  
01E6 2104  0000*    820 	ld	r4, #OUTBFF
01EA 2102  0002*    821 	ld	r2, #OUTBFF + 2
01EE BB41  0120     822 	ldir	@r2, @r4, r1
01F2 9E08           823 	ret	
01F4                824     end WR_OUTBFF_MCZ
                    825 
                    826 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    827 PROCEDURE IN_POI_IB
                    828 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    829 
                    830   INTERNAL
01F4                831     IN_POI_IB procedure
                    832       entry
01F4 4D08  0000*    833 	clr	INPTR_MCZ
01F8 4D08  0000*    834 	clr	OUTPTR_MCZ
01FC 5F00  0000*    835 	call	GET_SIGN
0200                836     end IN_POI_IB		!Weiterlauf bei EKBL!
                    837 
                    838 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    839 PROCEDURE EKBL
                    840 Eingabekonvertierung eines LOAD-Blockes
                    841 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    842 
                    843   INTERNAL
0200                844     EKBL procedure
                    845       entry
0200 8D28           846 	clr	r2
0202 C303           847 	ldb	rh3, #%03
0204 DFF7           848 	calr	EKTB_PST
0206 9E07           849 	ret	c
0208 6E0B  0000*    850 	ldb	KONV, rl3
020C 8C34           851 	testb	rh3
020E 9E06           852 	ret	z
0210 93F3           853 	push	@r15, r3
0212 DFFE           854 	calr	EKTB_PST
0214 97F3           855 	pop	r3, @r15
0216 9E08           856 	ret	
0218                857     end EKBL
                    858 
                    859 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    860 PROCEDURE EKTB_PST
                    861 Eingabekonvertierung eines LOAD-Teilblockes mit Pruefsummentest
                    862 Input:	r2 - Zeiger auf aktuelles Zeichen in INBFF
                    863 	rh3 - Anzahl der einzulesenden Bytes aus INBFF (jedes Byte ist in INBFF
                    864 	      durch 2 ASCII-Zeichen kodiert (z.B. 'A','F' fuer %AF)
                    865 	(nach der angegebenen Bytezahl muss die Pruefsumme (1 Byte = 2 ASCII-
                    866 	Zeichen) in INBFF stehen
                    867 Output: rl3 - Pruefsumme 
                    868 	rh3 - letztes Byte der angeg. Anzahl (Byte vor Pruefsumme)
                    869 	C=1, wenn keine Hexaziffer in INBFF bzw. falsche Pruefsumme
                    870 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    871 
                    872   INTERNAL
0218                873     EKTB_PST procedure
                    874       entry
0218 8CB8           875 	clrb	rl3		!Pruefsumme loeschen!
                    876 EKTB1:
021A DFF5           877 	calr	EKBY_PSB	!rl0:=eingelesenes Byte aus INBFF!
                    878 				!rl3:=aktuelle Pruefsumme!
021C 9E07           879 	ret	c		!Fehler: keine Hexaziffer!
021E F303           880 	dbjnz	rh3, EKTB1	!naechstes Byte einlesen!
                    881 
0220 A083           882 	ldb	rh3, rl0	!rh3:=letztes Byte der angeg. Anzahl!
0222 93F3           883 	push	@r15, r3
0224 DFFA           884 	calr	EKBY_PSB	!rl0:=aus INBFF eingelesene Pruefsumme!
0226 97F3           885 	pop	r3, @r15	!r3:=berechnete Pruefsumme!
0228 9E07           886 	ret	c		!Fehler: keine Hexaziffer!
                    887 
022A 8AB8           888 	cpb	rl0, rl3	!Pruefsummenvergleich!
022C 9E06           889 	ret	z		!i.O.!
                    890 
022E 8D81           891 	setflg	c		!C=1, da Pruefsummenfehler!
0230 9E08           892 	ret	
0232                893     end EKTB_PST
                    894 
                    895 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    896 PROCEDURE EKBY_PSB
                    897 Eingabekonvertierung eines Bytes aus INBFF mit Pruefsummenberechnung
                    898 (in INBFF stehen die Datenbytes ASCII-kodiert, d.h. 1 Byte beansprucht
                    899 2 ASCII-Zeichen (z.B. 'A','F' fuer 'AF'))
                    900 Input:	r2 - Zeiger auf aktuelles Zeichen in INBFF
                    901 	rl3 - aktueller Stand der Pruefsumme
                    902 Output:	rl0 - eingelesenes Byte (binaer, =2 ASCII-Zeichen aus INBFF)
                    903         rl3 - neue Pruefsumme
                    904 	r2  - neuer Stand des Zeigers auf aktuelles Zeichen in INBFF
                    905 	C=1, wenn keine Hexaziffer
                    906 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    907 
                    908   INTERNAL
0232                909     EKBY_PSB procedure
                    910       entry
0232 6028  0000*    911 	ldb	rl0, INBFF(r2)	!rl0:=1. Hexaziffer (ASCII)!
0236 A920           912 	inc	r2, #%01
0238 5F00  0000*    913 	call	HTOB		!Konv. rl0 (ASCII) --> rl0 (binaer)!
023C 9E07           914 	ret	c		!keine Hexaziffer (Fehler)!
                    915 
023E 808B           916 	addb	rl3, rl0	!rl3:=neue Pruefsumme!
0240 B309  000C     917 	sla	r0, #%0C
0244 6028  0000*    918 	ldb	rl0, INBFF(r2)	!rl0:=2. Hexaziffer (ASCII)!
0248 A920           919 	inc	r2, #%01
024A 5F00  0000*    920 	call	HTOB		!Konv. rl0 (ASCII) --> rl0 (binaer)!
024E 9E07           921 	ret	c		!keine Hexaziffer (Fehler)!
                    922 
0250 808B           923 	addb	rl3, rl0	!rl3:=neuer Pruefsumme!
0252 8408           924 	orb	rl0, rh0	!rl0 := eingelesenes Byte!
0254 8D83           925 	resflg	c
0256 9E08           926 	ret	
0258                927     end EKBY_PSB
                    928 
                    929 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    930 PROCEDURE LDB_MEM
                    931 Laden des LOAD-Datenblockes in den Speicher
                    932 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    933 
                    934   INTERNAL
0258                935     LDB_MEM procedure
                    936       entry
0258 A039           937 	ldb	rl1, rh3
025A DFF2           938 	calr	EKLA
025C 2102  0008     939 	ld	r2, #%0008
                    940 LDB_M_NB:
0260 D018           941 	calr	EKBY_PSB
                    942  
0262 93F4           943 	PUSH	@R15, R4
0264 A145           944 	LD	R5, R4
0266 6104  0000*    945 	LD	R4, PC_SEG
026A 7F01           946 	SC	#SC_SEGV
026C 2E48           947 	LDB	@R4, RL0
026E 7F02           948 	SC	#SC_NSEGV
0270 97F4           949 	POP	R4, @R15
                    950  
0272 A940           951 	inc	r4, #%01
0274 F90B           952 	dbjnz	rl1, LDB_M_NB	!LADE NAECHSTES BYTE!
0276 9E08           953 	ret	
0278                954     end LDB_MEM
                    955 
                    956 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    957 PROCEDURE EKLA
                    958 Eingabekonvertierung der Ladeadresse fuer den LOAD-Datenblock
                    959 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    960 
                    961   INTERNAL
0278                962     EKLA procedure
                    963       entry
0278 8D28           964 	clr	r2
027A D025           965 	calr	EKBY_PSB
027C A084           966 	ldb	rh4, rl0
027E D027           967 	calr	EKBY_PSB
0280 A08C           968 	ldb	rl4, rl0
0282 9E08           969 	ret	
0284                970     end EKLA
                    971 
                    972 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    973 PROCEDURE SAW_MCZ
                    974 Senden einer Zeichenkette (Inhalt von INBFF) zum MCZ und warten auf Antwort
                    975 Output:	Z=0, wenn Zeichen '9' oder '0' oder '7' vom MCZ empfangen wurde
                    976 	Z=1, wenn Fehler MCZ bzw. Abbruchtaste (ESC) gedrueckt
                    977 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    978 
                    979   INTERNAL
0284                980     SAW_MCZ procedure
                    981       entry
0284 6605  0000*    982 	bitb	FLAG0, #%05
0288 E602           983 	jr	z, SAW0		!Abbruchtaste (ESC) nicht gedrueckt!
                    984 
028A 8D41           985 	setflg	z		!Z=1, Abbruchtaste gedrueckt!
028C 9E08           986 	ret	
                    987 
                    988 SAW0:
028E 2104  0000*    989 	ld	r4, #OUTBFF
0292 2102  0000*    990 	ld	r2, #INBFF
0296 2101  0040     991 	ld	r1, #%0040
029A BB21  0140     992 	ldir	@r4, @r2, r1	!Umspeicherung INBFF-->OUTBFF!
                    993 
029E 4D05  0000*    994 	ld	OUTPTR, #%0080	!Zeilenlaenge OUTBFF = %80!
02A2 0080  
02A4 D070           995 	calr	WR_OUTBFF_MCZ	!Inhalt OUTBFF an MCZ senden!
                    996 
02A6 DFE7           997 	calr	WOEOI_MCZ	!Warten auf Antwort vom MCZ (bis CR) in MCZBFF!
02A8 DFC9           998 	calr	WOCF_MCZ_OI	!rl1:=naechstes Zeichen vom MCZ
                    999  				(kein incr. des MCZ-Ausgabezeigers OUTPTR_MCZ)!
02AA 0A09  4C4C    1000 	cpb	rl1, #'L'
02AE E601          1001 	jr	z, SAW1		!ECHO VOM MCZ: 'LOAD ...' EMPFANGEN!
02B0 E802          1002 	jr	SAW2
                   1003 
                   1004 SAW1:
02B2 DFED          1005 	calr	WOEOI_MCZ	!ganze Zeile bis CR von MCZ einlesen!
02B4 DFCF          1006 	calr	WOCF_MCZ_OI	!rl1:=naechstes Zeichen!
                   1007 SAW2:
02B6 0A09  3939    1008 	cpb	rl1, #'9'
02BA E60D          1009 	jr	z, SAW4
02BC 0A09  3030    1010 	cpb	rl1, #'0'
02C0 E60A          1011 	jr	z, SAW4
02C2 0A09  3737    1012 	cpb	rl1, #'7'
02C6 E607          1013 	jr	z, SAW4
                   1014 
                   1015 SAW3:
02C8 DFE4          1016 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
02CA 5F00  0000*   1017 	call	TYWR		!Zeichen auf Terminal ausgeben!
02CE 0A08  0A0A    1018 	cpb	rl0, #LF
02D2 9E06          1019 	ret	z		!Zeichen=LF --> Ende (Z=1)!
02D4 E8F9          1020 	jr	SAW3
                   1021 
                   1022 SAW4:
02D6 8D43          1023 	resflg	z
02D8 9E08          1024 	ret	
02DA               1025     end SAW_MCZ
                   1026 
                   1027 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1028 PROCEDURE WOEOI_MCZ
                   1029 Warten auf das Ende der Information vom MCZ (CR empfangen);
                   1030 weiter siehe WEOS_MCZ
                   1031 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1032 
                   1033   INTERNAL
02DA               1034     WOEOI_MCZ procedure
                   1035       entry
02DA DFED          1036 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
02DC 0A08  0D0D    1037 	cpb	rl0, #CR
02E0 EEFC          1038 	jr	nz, WOEOI_MCZ	!Warten auf CR!
02E2               1039     end WOEOI_MCZ		!Weiterlauf bei WOEOS_MCZ!
                   1040 
                   1041 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1042 PROCEDURE WOEOS_MCZ
                   1043 Warten auf das Ende des Sendens vom MCZ
                   1044 (Warten auf ein Zeichen >='Space' oder bis Wartezeit abgelaufen)
                   1045 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1046 
                   1047   INTERNAL
02E2               1048     WOEOS_MCZ procedure
                   1049       entry
02E2 2101  0200    1050 	ld	r1, #%0200	!Festlegung der Wartezeit bis zur Bereit-
                   1051 				stellung eines Zeichens in MCZBFF!
                   1052 WOEOS1:
02E6 6100  0000*   1053 	ld	r0, OUTPTR_MCZ	!bestimmte Zeit auf ein Zeichen vom MCZ warten!
02EA 4B00  0000*   1054 	cp	r0, INPTR_MCZ
02EE EE03          1055 	jr	nz, WOEOS2	!Zeichen steht in MCZBFF bereit!
                   1056 
02F0 AB10          1057 	dec	r1, #%01	!Zeitzaehler decr.!
02F2 EEF9          1058 	jr	nz, WOEOS1
02F4 9E08          1059 	ret	 		!Wartezeit abgelaufen!
                   1060 
                   1061 WOEOS2:
02F6 DFF0          1062 	calr	WOCF_MCZ_OI	!rl1:=Zeichen (OUTPTR_MCZ nicht incr.)!
02F8 0A09  2020    1063 	cpb	rl1, #' '
02FC 9E0D          1064 	ret	pl		!Zeichen >='Space'!
                   1065 
02FE DFFF          1066 	calr	WOCF_MCZ	!Zeichen uebergehen!
0300 E8F0          1067 	jr	WOEOS_MCZ	!Warten auf naechstes Zeichen!
0302               1068     end WOEOS_MCZ
                   1069 
                   1070 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1071 PROCEDURE WOCF_MCZ
                   1072 Warten, bis ein Zeichen im MCZ-Puffer MCZBFF bereitsteht
                   1073 (MCZBFF wird durch empfangene Zeichen vom MCZ in MCZ_INT gefuellt)
                   1074 Output:	rl0 - Zeichen 
                   1075 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1076 
                   1077   GLOBAL
0302               1078     WOCF_MCZ procedure
                   1079       entry
0302 6100  0000*   1080 	ld	r0, OUTPTR_MCZ
0306 4B00  0000*   1081 	cp	r0, INPTR_MCZ
030A E6FB          1082 	jr	z, WOCF_MCZ	!kein Zeichen in MCZBFF eingegangen!
                   1083 
                   1084 !Zeichen empfangen!
030C D0BB          1085 	calr	INCPTR_MCZ
030E 6F00  0000*   1086 	ld	OUTPTR_MCZ, r0	!Ausgabezeiger aktualisieren (Zeichen wurde
                   1087 				abgeholt!
0312 6028  0000*   1088 	ldb	rl0, MCZBFF(r2)	!rl0:=Zeichen!
0316 9E08          1089 	ret	
0318               1090     end WOCF_MCZ
                   1091 
                   1092 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1093 PROCEDURE WOCF_MCZ_OI
                   1094 Warten, bis ein Zeichen im MCZ-Puffer MCZBFF bereitsteht
                   1095 (ohne Aktualisierung von OUTPTR_MCZ, d.h. Zeichen gilt nach Aufruf von
                   1096 WOCF_MCZ_OI als noch nicht abgeholt);
                   1097 (MCZBFF wird durch empfangene Zeichen vom MCZ in MCZ_INT gefuellt)
                   1098 Output:	rl1 - Zeichen 
                   1099 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1100 
                   1101   INTERNAL
0318               1102     WOCF_MCZ_OI procedure
                   1103       entry
0318 6100  0000*   1104 	ld	r0, OUTPTR_MCZ
031C 4B00  0000*   1105 	cp	r0, INPTR_MCZ
0320 E6FB          1106 	jr	z, WOCF_MCZ_OI	!kein Zeichen in MCZBFF eingegangen!
                   1107 
0322 D0C6          1108 	calr	INCPTR_MCZ	!r2:=OUTPTR_MCZ!
0324 6029  0000*   1109 	ldb	rl1, MCZBFF(r2)	!rl1:=Zeichen!
0328 9E08          1110 	ret	
032A               1111     end WOCF_MCZ_OI
                   1112 
                   1113 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1114 PROCEDURE F_IB_MCZ
                   1115 Fuellen von INBFF von MCZ nach empfangenen Zeichen '/' bis CR 
                   1116 (max. %50 Zeichen)
                   1117 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1118 
                   1119   INTERNAL
032A               1120     F_IB_MCZ procedure
                   1121       entry
032A D015          1122 	calr	WOCF_MCZ	!rl0:=Zeichen von MCZ!
032C 0A08  2F2F    1123 	cpb	rl0, #'/'
0330 EEFC          1124 	jr	nz, F_IB_MCZ	!Warten bis Zeichen = '/' eingegangen!
0332               1125     end F_IB_MCZ		!Weiterlauf bei O_FIB_MCZ!
                   1126 
                   1127 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1128 PROCEDURE O_FIB_MCZ
                   1129 Fuellen von INBFF von MCZ bis CR (max. %50 Zeichen)
                   1130 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1131 
                   1132   INTERNAL
0332               1133     O_FIB_MCZ procedure
                   1134       entry
0332 8D48          1135 	CLR	R4		!Loeschen Zeiger Eingabepuffer!
0334 CB50          1136 	ldb	rl3, #%50	!max. %50 Zeichen einlesen!
                   1137 FIB1:
0336 D01B          1138 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
0338 6E48  0000*   1139 	ldb	INBFF(r4), rl0	!Zeichen in INBFF abspeichern!
033C 0A08  0D0D    1140 	cpb	rl0, #CR
0340 EE02          1141 	jr	nz, FIB2	!Zeichen ungleich CR!
                   1142 
0342 D031          1143 	calr	WOEOS_MCZ	!Zeichen war CR --> warten auf Sendeende!
0344 9E08          1144 	ret	
                   1145 
                   1146 FIB2:
0346 0A08  2020    1147 	cpb	rl0, #%20
034A E7F5          1148 	jr	c, FIB1		!Zeichen < Space ignorieren!
                   1149 	
034C A940          1150 	inc	r4, #%01
034E FB0D          1151 	dbjnz	rl3, FIB1	!naechstes Zeichen von MCZ einlesen!
                   1152 
                   1153 !%50 Zeichen vom MCZ eingelesen / restliche Zeichen bis CR ignorieren!
                   1154 FIB3:
0350 D028          1155 	calr	WOCF_MCZ	!rl0:=Zeichen von MCZ!
0352 0A08  0D0D    1156 	cpb	rl0, #CR
0356 EEFC          1157 	jr	nz, FIB3	!Warten bis CR gelesen!
                   1158 
0358 6E08  0050*   1159 	ldb	INBFF + %50, rl0	!CR als %51-stes Zeichen in INBFF
                   1160 					abspeichern!
035C 9E08          1161 	ret	
035E               1162     end O_FIB_MCZ
                   1163  
                   1164 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1165 PROCEDURE S_RPB
                   1166 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1167 
                   1168   INTERNAL
035E               1169     S_RPB procedure
                   1170       entry
035E C837          1171 	ldb	rl0, #'7'	!SEND TO MCZ: PLEASE REPEAT SENDET INFORMATION!
0360 E803          1172 	jr	SAN_MCZ
0362               1173     end S_RPB
                   1174 
                   1175 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1176 PROCEDURE S_LAB
                   1177 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1178 
                   1179   INTERNAL
0362               1180     S_LAB procedure
                   1181       entry
0362 C839          1182 	ldb	rl0, #'9'	!SEND TO MCZ: ABORT THE LOAD-ROUTINE!
0364 E801          1183 	jr	SAN_MCZ
0366               1184     end S_LAB
                   1185 
                   1186 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1187 PROCEDURE S_SNB
                   1188 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1189 
                   1190   INTERNAL
0366               1191     S_SNB procedure
                   1192       entry
0366 C830          1193 	ldb	rl0, #'0'	!SEND TO MCZ: RECIVED INF. IS OK (SEND NEXT)!
                   1194 SAN_MCZ:
0368 6E08  0000*   1195 	ldb	OUTBFF, rl0
036C 4D05  0000*   1196 	ld	OUTPTR, #1
0370 0001  
0372 D0DE          1197 	calr	WR_OUTBFF_CR_MCZ
0374 E8B2          1198 	jr	WOEOI_MCZ
0376               1199     end S_SNB
                   1200  
                   1201 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1202 PROCEDURE SEND
                   1203 SEND-Routine "MCZ" (Monitorkommando)
                   1204 Abspeichern eines Speicherinhaltes als Datei auf dem MCZ
                   1205 
                   1206 Kommandoeingabe: SEND filename [<segnr>]offset1 offset2 [E=Entry_point]
                   1207         	      (Dateiname Anfangsadresse Endadresse Entrypoint)
                   1208 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1209 
                   1210   GLOBAL
0376               1211     SEND procedure
                   1212       entry
0376 53F0  0000*   1213 	PUSH	@R15, PC_SEG
037A 8311          1214 	SUB	R1, R1		!INITIALISIERUNG!
037C A11A          1215 	LD	R10, R1
037E A115          1216 	LD	R5, R1
0380 A116          1217 	LD	R6, R1
0382 A11B          1218 	LD	R11, R1
                   1219  
0384 6F01  0000*   1220 	LD	INPTR_MCZ, R1
0388 6F01  0000*   1221 	LD	OUTPTR_MCZ, R1
                   1222  
038C 5F00  0000*   1223 	call	GET_SIGN	!INPTR0 --> 1.ZEICHEN VON FILE_NAME!
0390 5F00  0000*   1224 	call	GET_SIGN	!INPTR0 --> '<' oder 1.ZEICHEN DER ANF.ADR.!
0394 5F00  0000*   1225 	call	GET_SGNR	!R2 := SEGMENTNR., WENN VORHANDEN!
0398 6F02  0000*   1226 	LD	PC_SEG, R2
                   1227  
039C E64F          1228 	jr	z, ZS_ERROR	!FEHLT: ANF.ADR., END-ADR. u. Entry-POINT!
039E DF80          1229 	calr	EK2B		!EINGABEKONVERTIERUNG: ANF.ADR.!
03A0 E64D          1230 	jr	z, ZS_ERROR	!FEHLT: END-ADR. u. ENTRY-POINT!
03A2 A13A          1231 	LD	R10, R3
03A4 DF83          1232 	calr	EK2B		!EINGABEKONV.: END-ADR.!
03A6 83A3          1233 	sub	r3, r10  	!endadr-anfadr!
03A8 E549          1234 	jr	mi, ZS_ERROR	!endadr<anfadr!
03AA A135          1235 	LD	R5, R3
03AC A950          1236 	inc	r5		!r5:=bytezahl!
03AE 0A08  0D0D    1237 	CPB	RL0, #%0D
03B2 E60D          1238 	JR	Z, KEPA		!KEINE ENTRY-POINT-ANGABE!
03B4 A285          1239 	RESB	RL0, #5		!KLEINBUCHSTABEN --> GROSSBUCHSTABEN!
03B6 0A08  4545    1240 	CPB	RL0, #'E'	!RL0 = 'E' oder 'e' ?!
03BA EE40          1241 	jr	nz, ZS_ERROR
03BC 5F00  0000*   1242 	call	GET_CHR		!NAECHSTES ZEICHEN TESTEN!
03C0 0A08  3D3D    1243 	CPB	RL0, #'='
03C4 EE3B          1244 	jr	nz, ZS_ERROR
03C6 5F00  0000*   1245 	call	GET_CHR
03CA DF96          1246 	calr	EK2B		!EINGABEKONV.: ENTRY-POINT!
03CC A13B          1247 	LD	R11, R3
                   1248  
                   1249 KEPA:	
                   1250 !'<segnr>' aus INBFF entfernen (wird von WEGA-Shell als
                   1251  Dateiumlenkung interpretiert!
03CE 2102  0000*   1252 	ld	r2, #INBFF	
03D2 2101  0080    1253 	ld	r1, #%80	
03D6 C83C          1254 	ldb	rl0, #'<'
03D8 BA24  0186    1255 	cpirb	rl0, @r2, r1, eq
03DC EE0D          1256 	jr	nz, XS2		! '<' nicht gefunden !
03DE AB20          1257 	dec	r2, #1		!r2 zeigt auf Anfang der Segmentangabe!
03E0 A910          1258 	inc	r1, #1
03E2 2028          1259 XS1:	ldb	rl0, @r2
03E4 0A08  0D0D    1260 	cpb	rl0, #CR
03E8 E607          1261 	jr	z, XS2
03EA 0C25  2020    1262 	ldb	@r2, #' '
03EE 0A08  3E3E    1263 	cpb	rl0, #'>'
03F2 E602          1264 	jr	z, XS2     	!Ende der Segmentangabe erreicht!
03F4 A920          1265 	inc	r2, #1
03F6 F18B          1266 	djnz	r1,XS1
                   1267 XS2:
                   1268 
03F8 2104  0000*   1269 	LD	R4, #OUTBFF
03FC 2102  0000*   1270 	LD	R2, #INBFF
0400 2101  0040    1271 	LD	R1, #%40
0404 BB21  0140    1272 	LDIR	@R4, @R2, R1
0408 4D05  0000*   1273 	LD	OUTPTR, #%80
040C 0080  
040E D125          1274 	calr	WR_OUTBFF_MCZ	!SENDE BEFEHL: 'SEND ...' ANS MCZ!
                   1275  
0410 D070          1276 SINTE:	calr	O_FIB_MCZ	!ZEICHENWEISES ECHO VOM MCZ UEBERSPRINGEN!
0412 D071          1277 	calr	O_FIB_MCZ	!FUELLEN DES INBFF MIT DEN VOM MCZ GESENDETEN 
                   1278 				 ZEICHEN!
0414 2102  0000*   1279 	LD	R2, #INBFF
0418 2028          1280 	LDB	RL0, @R2
041A 0A08  3030    1281 	CPB	RL0, #'0'
041E E613          1282 	JR	Z, SOK		!SEND-BLOCK IST OK!
0420 0A08  3737    1283 	CPB	RL0, #'7'
0424 E61B          1284 	JR	Z, SREP		!SEND-BLOCK WIEDERHOLT ANS MCZ SENDEN!
0426 0A08  3939    1285 	CPB	RL0, #'9'
042A E601          1286 	JR	Z, SABO		!SEND-ROUTINE WURDE VOM MCZ ABGEBROCHEN!
042C DF8F          1287 	calr	MIOB_CON	!MOVE INBFF IN OUTBFF AND SEND TO CONSOLE!
042E 2102  0502'   1288 SABO:	LD	R2, #TSAB	!DISPLAY: SEND ABORT!
0432 5F00  0000*   1289 	call	WR_MSG
0436 57F0  0000*   1290 GO_MON:	POP	PC_SEG, @R15
043A 9E08          1291 	RET			!RUECKSPRUNG IN DEN MONITOR!
                   1292 
                   1293 ZS_ERROR:
043C 5E08  0000*   1294 	jp	ERROR 
                   1295  
0440 5F00  0000*   1296 SENDE:	call	WR_CRLF		!SEND FEHLERFREI BEENDET!
0444 E8F8          1297 	JR	GO_MON
                   1298  
0446 A152          1299 SOK:	LD	R2, R5
0448 8D24          1300 	TEST	R2
044A E6FA          1301 	JR	Z,SENDE
                   1302  
044C C82E          1303 	LDB	RL0, #'.'
044E 5F00  0000*   1304 	call	TYWR		!'.' AN CONSOLE AUSGEBEN UND BLOCK SENDEN!
                   1305  
0452 8362          1306 	SUB	R2, R6
0454 A125          1307 	LD	R5, R2
                   1308  
0456 A1A2          1309 	LD	R2, R10
0458 8162          1310 	ADD	R2, R6
045A A12A          1311 	LD	R10, R2
                   1312  
045C A157          1313 SREP:	LD	R7, R5
045E 8D74          1314 	TEST	R7
0460 E619          1315 	JR	Z, SEB		!SENDE ENDE-BLOCK ZUM MCZ!
0462 0307  001E    1316 	SUB	R7, #%1E
0466 EF03          1317 	JR	NC, SBML	!SENDE BLOCK MIT MAX. LAENGE (=%1E DATENBYTE)!
0468 0107  001E    1318 	ADD	R7, #%1E
046C E802          1319 	JR	SADB		!SENDE ADRESS-BLOCK!
046E 2107  001E    1320 SBML:	LD	R7, #%1E
0472 A176          1321 SADB:	LD	R6, R7
0474 DFD4          1322 	calr	S_MCZ_AB	!SEND ADDRESS-BLOCK TO MCZ!
                   1323  
0476 6108  0000*   1324 	LD	R8, PC_SEG	!INITIALISIERUNG DER REGISTER ZUM INDIREKTEN LADEN!
047A A1A9          1325 	LD	R9, R10
047C CC00          1326 	LDB	RL4, #0
                   1327  
047E 7F01          1328 S_N_B:	SC	#SC_SEGV	!SEND NEXT DATEN-BYTE!
0480 208B          1329 	LDB	RL3, @R8	!LADE INDIREKT VON RR8!
0482 7F02          1330 	SC	#SC_NSEGV
                   1331  
0484 DFD0          1332 	calr	AK_S_MCZ	!SEND DATEN-BYTE!
                   1333  
0486 A990          1334 	INC	R9, #1
0488 FF06          1335 	DBJNZ	RL7, S_N_B
                   1336  
048A A0CB          1337 	LDB	RL3, RL4
048C DFD4          1338 	calr	AK_S_MCZ	!SEND PRUEFSUMME!
                   1339  
048E C80D          1340 S_CR:	LDB	RL0, #%0D
0490 D176          1341 	calr	TYWR_MCZ
0492 E8BE          1342 	JR	SINTE
                   1343  
0494 A1B2          1344 SEB:	LD	R2, R11		!SEND END-BLOCK!
0496 A12A          1345 	LD	R10, R2
0498 2106  0000    1346 	LD	R6, #0
049C DFE8          1347 	calr	S_MCZ_AB
049E E8F7          1348 	JR	S_CR
                   1349  
                   1350  
                   1351 !	UNTERPROGRAMME       !
                   1352  
                   1353 !EINGABEKONVERTIERUNG BIS 4 ASCII-HEXA-ZIFFERN IN 2 BYTE-INTEGER (R3)!
04A0 CC04          1354 EK2B:	LDB	RL4, #4		!COUNTER FUER 4 ASCII-ZEICHEN!
04A2 8333          1355 	SUB	R3, R3		!R3 := 0!
04A4 5F00  0000*   1356 EK2BL:	call	HTOB
04A8 E70D          1357 	JR	C, KAHZ		!KEINE ASCII-HEXADEZIMAL-ZIFFER!
04AA BEB8          1358 	RLDB	RL0, RL3
04AC BE38          1359 	RLDB	RL0, RH3
04AE AAC0          1360 	DECB	RL4, #1
04B0 A6C0          1361 	BITB	RL4, #0
04B2 EE04          1362 	JR	NZ, RL4UG	!RL4 = UNGERADE!
04B4 0A0C  0202    1363 	CPB	RL4, #2
04B8 5E0E  0000*   1364 	JP	NZ, GET_SIGN	!4 ZIFFERN KONV.,INPTR AUF NAECHSTES ZEICHEN
                   1365 				 UNGLEICH SPACE SETZEN UND NACH RL0 LADEN, ENDE!!!
04BC 5F00  0000*   1366 RL4UG:	call	GET_CHR
04C0 9E06          1367 	RET	Z
04C2 E8F0          1368 	JR	EK2BL
                   1369  
04C4 0A08  2020    1370 KAHZ:	CPB	RL0, #' '
04C8 EEB9          1371 	jr	nz, ZS_ERROR
04CA 5E08  0000*   1372 	jp	GET_SIGNW
                   1373  
                   1374 !SENDE ANFANGSBLOCK ZUM MCZ!
                   1375 S_MCZ_AB:
04CE CC00          1376 	LDB	RL4, #0		!PRUEFSUMME := 0!
                   1377  
04D0 C82F          1378 	LDB	RL0, #'/'
04D2 D197          1379 	calr	TYWR_MCZ
                   1380  
04D4 A1A2          1381 	LD	R2, R10
04D6 A02B          1382 	LDB	RL3, RH2	!H(BLOCK-ADRESSE) SENDEN!
04D8 DFFA          1383 	calr	AK_S_MCZ
04DA A0AB          1384 	LDB	RL3, RL2	!L(BLOCK-ADRESSE) SENDEN!
04DC DFFC          1385 	calr	AK_S_MCZ
                   1386  
04DE A162          1387 	LD	R2, R6		!BLOCK-LAENGE SENDEN!
04E0 A0AB          1388 	LDB	RL3, RL2
04E2 DFFF          1389 	calr	AK_S_MCZ
                   1390  
04E4 A0CB          1391 	LDB	RL3, RL4	!PRUEFSUMME SENDEN!
                   1392 		
                   1393 				!Weiterlauf bei AK_S_MCZ! 
                   1394 
                   1395 !SENDEN EINES IN 2 ASCII-HEXA-ZIFFERN UMKODIERTEN BYTES ZUM MCZ!
                   1396 AK_S_MCZ:
04E6 C402          1397 	LDB	RH4, #2		!SCHLEIFE FUER 2 ASCII-HEXADEZIMAL-ZIFFERN!
04E8 C800          1398 AKSML:	LDB	RL0, #0
04EA BEB8          1399 	RLDB	RL0, RL3
                   1400  
04EC 808C          1401 	ADDB	RL4, RL0	!PRUEFSUMMEN-BERECHNUNG!
04EE 0008  3030    1402 	ADDB	RL0, #'0'	!AUSGABE-KONVERTIERUNG!
04F2 0A08  3A3A    1403 	CPB	RL0, #%3A
04F6 E702          1404 	JR	C, BEZ		!BYTE EQU ZIFFER!
04F8 0008  0707    1405 	ADDB	RL0, #%7
04FC D1AC          1406 BEZ:	calr	TYWR_MCZ	!SEND CHAR TO MCZ!
04FE F40C          1407 	DBJNZ	RH4, AKSML
0500 9E08          1408 	RET
0502               1409     end SEND
                   1410  
                   1411   INTERNAL
0502 000B          1412 TSAB:	WORD := 11
0504 53  45  4E    1413 	ARRAY [* BYTE] := 'SEND ABORT%0D%00'
0507 44  20  41  
050A 42  4F  52  
050D 54  0D  00  
                   1414 
                   1415 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1416 PROCEDURE MIOB_CON
                   1417 Kopieren einer Zeichenkette von INBFF nach OUTBFF und Senden zur Console
                   1418 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1419 
                   1420   INTERNAL
0510               1421     MIOB_CON procedure
                   1422       entry
0510 2104  0000*   1423 	LD	R4, #OUTBFF
0514 2102  0000*   1424 	LD	R2, #INBFF
0518 2101  007F    1425 	LD	R1, #%7F
051C BB21  0140    1426 	LDIR	@R4, @R2, R1
0520 4D05  0000*   1427 	LD	OUTPTR, #%07F
0524 007F  
0526 5E08  0000*   1428 	jp	WR_OUTBFF
052A               1429  end MIOB_CON
                   1430  
                   1431 end p_ldsd

   0 errors
Assembly complete
