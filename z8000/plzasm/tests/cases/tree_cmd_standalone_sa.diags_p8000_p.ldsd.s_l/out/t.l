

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
                    268 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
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
                    322 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    323 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    324 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    325 REM_MMU1	WORD
                    326 REM_MMU2	WORD
                    327 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    328 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    329 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen datenwert!
                    330 
                    331 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    332 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    333 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    334 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    335 					 (naechster freier Platz)!
                    336 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    337 			 		 naechstes auszulesende Zeichen)!
                    338 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    339 					 gesteuerte Eingabe bei Dateitransfer
                    340 					 von/zu UDOS bzw. Blocktransfer!
                    341 
                    342 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    343 System Calls
                    344 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    345 
                    346   CONSTANT
                    347 SC_SEGV			:= %01		!Modul p.term!
                    348 SC_NSEGV		:= %02		!Modul p.term!
                    349 SC_TYRD			:= %04		!Modul p.term!
                    350 SC_TYWR			:= %06		!Modul p.term!
                    351 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    352 SC_WR_CRLF		:= %0A		!Modul p.term!
                    353 SC_WR_MSG		:= %0C		!Modul p.term!
                    354 SC_BTOH16		:= %0E		!Modul p.term!
                    355 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    356 SC_BTOH8		:= %12		!Modul p.term!
                    357 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    358 SC_PUT_CHR		:= %16		!Modul p.term!
                    359 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    360 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    361 SC_CMDLOP		:= %1C		!Modul p.init!
                    362 SC_DISK			:= %1E		!Modul p.disk!
                    363 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    364 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    365 SC_FLOPPY		:= %24		!Modul p.gesa!
                    366 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    367 
                    368 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    369 spezielle ASCII-Zeichen
                    370 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    371 
                    372   CONSTANT
                    373 SOH	:= %01
                    374 STX	:= %02
                    375 ETX	:= %03
                    376 EOT	:= %04
                    377 ACK	:= %06
                    378 BEL	:= %07
                    379 BS	:= %08
                    380 LF	:= %0A
                    381 CR	:= %0D
                    382 NAK	:= %15
                    383 CAN	:= %18
                    384 ESC	:= %1B
                    385 
                    386 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    387 Hardwareadressen
                    388 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    389 
                    390   CONSTANT
                    391 
                    392 !8-Bit-Teil!
                    393 
                    394 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    395 SIO0C_B_8	:= %27
                    396 
                    397 !16-Bit-Teil!
                    398 
                    399 SIO0	:= %FF81	!Kanal A (XB1/TTY4): unbenutzt (vorher LOAD/SEND/QUIT);
                    400 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    401 SIO0D_A	:= SIO0 + 0
                    402 SIO0D_B	:= SIO0 + 2
                    403 SIO0C_A	:= SIO0 + 4
                    404 SIO0C_B	:= SIO0 + 6
                    405 
                    406 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    407 			 Kanal B (XB4/TTY7): unbenutzt!
                    408 SIO1D_A	:= SIO1 + 0
                    409 SIO1D_B	:= SIO1 + 2
                    410 SIO1C_A	:= SIO1 + 4
                    411 SIO1C_B	:= SIO1 + 6
                    412 
                    413 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    414 			 fuer Terminal und Kommandos "GE", "S", 
                    415 			 "Q", "QRES", "O U" und Floppytreiber
                    416 			 Kanal A: Datenausgabe
                    417 			 Kanal B: Statusausgabe/Steuerport!
                    418 PIO0D_A	:= PIO0 + 0
                    419 PIO0D_B	:= PIO0 + 2
                    420 PIO0C_A	:= PIO0 + 4
                    421 PIO0C_B	:= PIO0 + 6
                    422 
                    423 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    424 			 fuer Terminal und Kommandos "GE", "S",
                    425 			 "Q", "QRES", "O U" und Floppytreiber
                    426                          Kanal A: Dateneingabe
                    427 			 Kanal B: Statuseingabe/Steuerport!
                    428 PIO1D_A	:= PIO1 + 0
                    429 PIO1D_B	:= PIO1 + 2
                    430 PIO1C_A	:= PIO1 + 4
                    431 PIO1C_B	:= PIO1 + 6
                    432 
                    433 PIO2	:= %FFA1	!(XB5): Winchester
                    434                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    435 PIO2D_A	:= PIO2 + 0
                    436 PIO2D_B	:= PIO2 + 2
                    437 PIO2C_A	:= PIO2 + 4
                    438 PIO2C_B	:= PIO2 + 6
                    439 
                    440 CTC0	:= %FFA9
                    441 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    442 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    443 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    444 CTC0_3	:= CTC0 + 6	! Next !
                    445 
                    446 CTC1	:= %FFB1
                    447 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    448 CTC1_1	:= CTC1 + 2
                    449 CTC1_2	:= CTC1 + 4
                    450 CTC1_3	:= CTC1 + 6
                    451 
                    452 LON	:= %FFD9	!RUN16-Lampe ein!
                    453 LOFF	:= %FFB9	!RUN16-Lampe aus!
                    454   
                    455 S_BNK	:= %FFC1	!SWITCH-BANK:
                    456 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    457 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    458 				=1 - Monitor PROM+RAM ausschalten
                    459 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    460 			 Bit 2: Seg. Usr.
                    461 			 Bit 3: =0 - Paritaetspruefung ausgeschaltet bzw.
                    462                                      Paritaetsfehler loeschen
                    463                                 =1 - Paritaetspruefung eingeschaltet
                    464 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    465 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    466 
                    467 SBREAK	:= %FFC9	!System Break Register!
                    468 NBREAK	:= %FFD1	!Normal Break Register!
                    469 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U880-Systems!
                    470 
                    471 ALL_MMU	  := %F0
                    472 STACK_MMU := %F6
                    473 DATA_MMU  := %FA
                    474 CODE_MMU  := %FC
                    475 
                    476 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    477 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    478 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    479 (INT8-Bit jeweils = 0)
                    480 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    481 
                    482   CONSTANT
                    483 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    484 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    485 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    486 
                    487 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    488 			 bzw. eines Blocktransfers von/zu UDOS!
                    489 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    490 
                    491 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    492 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    493 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    494 (INT16-Bit jeweils = 0)
                    495 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    496 
                    497   CONSTANT
                    498 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    499 
                    500 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    501 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    502 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    503 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    504 
                    505 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    506 			 bzw. eines Blocktransfers von/zu UDOS!
                    507 !ende mon16.include!
                    508 
                    509 
                    510 !******************************************************************************
                    511 Prozeduren
                    512 ******************************************************************************!
                    513 
                    514 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    515 PROCEDURE QUIT
                    516 QUIT-Routine "MCZ" (Monitorkommando)
                    517 Uebergang vom Monitor-Mode in Transparent-Mode, d.h. in das Betriebssystem des
                    518 MCZ (P8000-Terminal arbeitet dann als Terminal fuer dss MCZ)
                    519 
                    520 Kommandoeingabe: QUIT
                    521 - im Eingabepuffer PTYBFF (Terminal) eingehende Zeichen werden an das MCZ
                    522   gesendet
                    523 - vom MCZ eingehende Zeichen werden auf dem Terminal ausgegeben
                    524 Verlassen der Routine ueber NMI-Taste
                    525 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    526 
                    527   GLOBAL
0000                528     QUIT procedure
                    529       entry
0000 4D08  0000*    530 	clr	INPTR_MCZ	!Loeschen Eingabezeiger MCZBFF!
0004 4D08  0000*    531 	clr	OUTPTR_MCZ	!Loeschen Ausgabezeiger MCZBFF!
0008 6400  0000*    532 	setb	FLAG0, #%00	!kein Ruecksetzen Bit 7 bei den vom Terminal
                    533 				 bzw. vom MCZ eingehenden Zeichen (PTYINT bzw.
                    534 				 MCZINT) - (keine ASCII-Zeichen)!
                    535 Q1:
000C 4C04  0000*    536 	testb	COUNT_PTY	!Zeichen vom Terminal eingegangen?!
0010 E60C           537 	jr	z, Q2		!nein!
                    538 
0012 6100  0000*    539 	ld	r0, OUTPTR_PTY
0016 5F00  0000*    540 	call	INCPTR
001A 6F00  0000*    541 	ld	OUTPTR_PTY, r0
001E 6028  0000*    542 	ldb	rl0, PTYBFF(r2)
0022 6A00  0000*    543 	decb	COUNT_PTY, #%01
0026 DF56           544 	calr	TYWR_MCZ	!Ausgabe Zeichen an MCZ!
0028 EEF1           545 	jr	nz, Q1		!kein CR ausgegeben!
                    546 	
                    547 Q2:
002A 6100  0000*    548 	ld	r0, OUTPTR_MCZ
002E 4B00  0000*    549 	cp	r0, INPTR_MCZ	!Zeichen vom MCZ eingegangen?!
0032 E6EC           550 	JR	Z, Q1		!nein!
                    551 
0034 DF64           552 	calr	INCPTR_MCZ
0036 6F00  0000*    553 	ld	OUTPTR_MCZ, r0	!Ausgabezeiger incr., d.h. Zeichen abgeholt!
003A 6028  0000*    554 	ldb	rl0, MCZBFF(r2)
003E 5F00  0000*    555 	call	TYWR		!Ausgabe Zeichen an Terminal!
0042 E8F3           556 	jr	Q2
0044                557     end QUIT
                    558 
                    559 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    560 PROCEDURE LOAD
                    561 LOAD-Routine "MCZ" (Monitorkommando)
                    562 Laden eines U8000-Maschinenprogramms vom MCZ in RAM
                    563 
                    564 Kommandoeingabe: LOAD filename [<segnr>]
                    565 	              (Dateiname Segmentnummer)
                    566 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    567 
                    568   GLOBAL
0044                569     LOAD procedure
                    570       entry
0044 DF3E           571 	calr	IN_POI_IB	!filename uebergehen!
0046 53F0  0000*    572 	push	@r15, PC_SEG
004A 5F00  0000*    573 	call	GET_SIGN	!rl0:=1.Zeichen ungleich Space nach naechstem
                    574 				 Space im Eingaepuffer INBFF
                    575 				 (1. Zeichen der segnr)!
004E 5F00  0000*    576 	call	GET_SGNR	!r2:=angegebene Segmentnummer!
0052 6F02  0000*    577 	ld	PC_SEG, r2
0056 6404  0000*    578 	setb	FLAG0, #%04	!ESC wirkt als Abbruchtaste fuer LOAD!
                    579 
005A DF01           580 	calr	SAW_MCZ		!eingegebene Kommandozeile an MCZ senden und
                    581 				 Antwort abwarten!
005C E64A           582 	jr	z, LD5		!Abbruch; Fehlerausschrift vom MCZ wurde auf
                    583 				 Terminal ausgegeben!
                    584 
                    585 !empfangen eines Datenblockes vom MCZ (in INBFF)!
                    586 LD1:
005E DEB0           587 	calr	F_IB_MCZ	!INBFF ab empfangenen Zeichen '/' (aus-
                    588                                  schliesslich) von MCZ fuellen!
0060 2102  0000*    589 	ld	r2, #INBFF
0064 2028           590 	ldb	rl0, @r2
0066 0A08  2F2F     591 	cpb	rl0, #'/'
006A EE0C           592 	jr	nz, LD2		!erstes Zeichen in INBFF ungleich '/',
                    593 				 d.h. keine Fehlermeldung!
                    594 
                    595 !Fehlernachricht von MCZ empfangen ('// error_massage CR')!
006C 2104  0000*    596 	ld	r4, #OUTBFF
0070 2101  007F     597 	ld	r1, #%007F
0074 BB21  0140     598 	ldir	@r4, @r2, r1	!OUTBFF mit Inhalt von INBFF (Fehlernachricht)
                    599 				 fuellen!
0078 4D05  0000*    600 	ld	OUTPTR, #%007F
007C 007F  
007E 5F00  0000*    601 	call	WR_OUTBFF	!Ausgabe OUTBFF auf Terminal / Loeschen OUTBFF!
0082 E837           602 	jr	LD5		!Abbruch!
                    603 
                    604 LD2:
0084 6605  0000*    605 	bitb	FLAG0, #%05
0088 EE2F           606 	jr	nz, LD4		!Abbruchtaste gedrueckt (ESC)!
                    607 
008A DF5B           608 	calr	EKBL
008C EF02           609 	jr	nc, LD2A
008E DEAE           610 	calr	S_RPB
0090 E8E6           611 	jr	LD1
                    612 
                    613 LD2A:
0092 C82E           614 	ldb	rl0, #'.'
0094 5F00  0000*    615 	call	TYWR
0098 8C34           616 	testb	rh3
009A EE15           617 	jr	nz, LD3
009C DEB1           618 	calr	S_SNB
009E 5F00  0000*    619 	call	WR_CRLF
00A2 5400  0000*    620 	ldl	rr0, INBFF
00A6 5D00  000C*    621 	ldl	OUTBFF + 12, rr0
00AA 2104  011E'    622 	ld	r4, #T_EPNT
00AE 2102  0000*    623 	ld	r2, #OUTBFF
00B2 2101  0006     624 	ld	r1, #%0006
00B6 BB41  0120     625 	ldir	@r2, @r4, r1
00BA 4D05  0000*    626 	ld	OUTPTR, #%0010
00BE 0010  
00C0 5F00  0000*    627 	call	WR_OUTBFF_CR
00C4 E816           628 	jr	LD5
                    629 
                    630 LD3:
00C6 DF3D           631 	calr	EKLA
00C8 93F4           632 	PUSH	@R15, R4
00CA 6104  0000*    633 	LD	R4, PC_SEG
00CE A34F           634 	RES	R4, #15
00D0 8D44           635 	TEST	R4
00D2 97F4           636 	POP	R4, @R15
00D4 EE06           637 	JR	NZ, LD3A
                    638  
00D6 0B04  8000     639 	cp	r4, #%8000	!kleinste LOAD-Adresse in Segment 0
                    640 				 (in Vs. 1.7: %4000)!
00DA EF03           641 	jr	nc,  LD3A
00DC 2102  00F8'    642 	ld	r2, #T_ILA
00E0 E805           643 	jr	LD4A
                    644 
                    645 LD3A:
00E2 DED4           646 	calr	S_SNB
00E4 DF5C           647 	calr	LDB_MEM
00E6 E8BB           648 	jr	LD1
                    649 
                    650 LD4:
00E8 2102  0114'    651 	ld	r2, #T_ABO
                    652 LD4A:
00EC 5F00  0000*    653 	call	WR_MSG		!AUSGABE : '/ABORT'!
00F0 DEDD           654 	calr	S_LAB
00F2 57F0  0000*    655 LD5:	POP	PC_SEG, @R15
00F6 9E08           656 	ret	
00F8                657     end LOAD
                    658 
                    659   INTERNAL
00F8 0019           660 T_ILA:	WORD := %0019
00FA 2F  49  4E     661 	ARRAY [* BYTE] := '/INCORRECT LOAD ADDRESS %0D%00'
00FD 43  4F  52  
0100 52  45  43  
0103 54  20  4C  
0106 4F  41  44  
0109 20  41  44  
010C 44  52  45  
010F 53  53  20  
0112 0D  00  
0114 0007           662 T_ABO:	WORD := %0007
0116 2F  41  42     663 	ARRAY [* BYTE] := '/ABORT%0D%00'
0119 4F  52  54  
011C 0D  00  
011E 45  4E  54     664 T_EPNT:	ARRAY [* BYTE] :='ENTRY POINT '
0121 52  59  20  
0124 50  4F  49  
0127 4E  54  20  
                    665 
                    666 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    667 PROCEDURE MCZ_INT
                    668 VI-Routine fuer MCZ-Eingabe
                    669 Abspeicherung des Zeichens im MCZ-Eingabepuffer MCZBFF;
                    670 Inkrementieren des Eingabezeigers INPTR_MCZ zur Kennzeichnung, dass ein Zeichen
                    671 eingegengen ist
                    672 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    673 
                    674   GLOBAL
012A                675     MCZ_INT procedure
                    676       entry
012A 93F0           677 	push	@r15, r0
012C 93F1           678 	push	@r15, r1
012E 93F2           679 	push	@r15, r2
0130 3A94  FF81     680 	INB	RL1, SIO0D_A	!rl1:=eingelesenes Zeichen!
0134 6600  0000*    681 	bitb	FLAG0, #%00
0138 EE01           682 	jr	nz, MCZ1	!keine ASCII-Zeichen einlesen!
                    683 
013A A297           684 	resb	rl1, #%07	!Bit 7 des ASCII-Zeichens zuruecksetzen!
                    685 
                    686 MCZ1:
013C 6100  0000*    687 	ld	r0, INPTR_MCZ
0140 DFEA           688 	calr	INCPTR_MCZ
0142 6F00  0000*    689 	ld	INPTR_MCZ, r0	!MCZ-Eingabezeiger incr.!
0146 6E29  0000*    690 	ldb	MCZBFF(r2), rl1	!Zeichen im MCZBFF abspeichern!
                    691 
014A C938           692 	ldb	rl1, #%38	!RETI AN SIO SENDEN!
014C 3A96  FF85     693 	OUTB	SIO0C_A, RL1
                    694 
0150 97F2           695 	pop	r2, @r15
0152 97F1           696 	pop	r1, @r15
0154 97F0           697 	pop	r0, @r15
0156 7F01           698 	sc	#SC_SEGV
0158 7B00           699 	iret	
015A                700     end MCZ_INT
                    701 
                    702 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    703 PROCEDURE MCZ_ERR
                    704 VI-Routine fuer MCZ-Empfangsfehler
                    705 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    706 
                    707   GLOBAL
015A                708     MCZ_ERR procedure
                    709       entry
015A 93F1           710 	push	@r15, r1
015C C930           711 	ldb	rl1, #%30
015E 3A96  FF85     712 	OUTB	SIO0C_A, RL1	!SIO_ERROR_RESET!
0162 C938           713 	ldb	rl1, #%38	!RETI AN SIO SENDEN!
0164 3A96  FF85     714 	OUTB	SIO0C_A, RL1	!SIO_RETI_SENDEN!
0168 97F1           715 	pop	r1, @r15
016A 7F01           716 	sc	#SC_SEGV
016C 7B00           717 	iret	
016E                718     end MCZ_ERR
                    719 
                    720 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    721 PROCEDURE INCPTR_MCZ
                    722 Zeichenkettenzeiger inkrementieren und auf Ueberlauf testen
                    723 Input:	r0 - Zeichenkettenzeiger
                    724 Output:	r2 := alter Stand Zeichenkettenzeiger (Input-Wert)
                    725 	r0 := r0+1, wenn C=1 (d.h. r0+1 < %E8)
                    726 	r0 := 0,    wenn C=0 (d.h. r0+1 >= %E8)
                    727 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    728 
                    729   INTERNAL
016E                730     INCPTR_MCZ procedure
                    731       entry
016E A102           732 	ld	r2, r0
0170 A900           733 	inc	r0, #%01
0172 0B00  00E8     734 	cp	r0, #%00E8
0176 9E07           735 	ret	c
0178 8D08           736 	clr	r0
017A 9E08           737 	ret	
017C                738     end INCPTR_MCZ
                    739 
                    740 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    741 PROCEDURE TYWR_MCZ
                    742 Ausgabe eines Zeichens an das MCZ
                    743 Input:	rl0 - auszugebendes Zeichen
                    744 Output:	Z=1, wenn Zeichen = CR
                    745 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    746 
                    747   GLOBAL
017C                748     TYWR_MCZ procedure
                    749       entry
017C 3A04  FF85     750 	INB	RH0, SIO0C_A
0180 A602           751 	bitb	rh0, #%02	!TRANSMIT BUFFER EMPTY ? !
0182 E6FC           752 	jr	z, TYWR_MCZ	!NO, WAIT!
0184 3A86  FF81     753 	OUTB	SIO0D_A, RL0	!AUSGABE DES ZEICHENS!
0188 0A08  0D0D     754 	cpb	rl0, #CR
018C 9E08           755 	ret	
018E                756     end TYWR_MCZ
                    757 
                    758 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    759 PROCEDURE WR_OUTBFF_CR_MCZ
                    760 Anhaengen eines CR an Zeichenkette im Ausgabepuffer OUTBFF;
                    761 Ausgabe des Inhaltes des Ausgabepuffers OUTBFF an das MCZ
                    762 (bis CR, maximal bis OUTPTR);
                    763 Loeschen des Ausgabepuffers OUTBFF
                    764 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    765 
                    766   INTERNAL
018E                767     WR_OUTBFF_CR_MCZ procedure
                    768       entry
018E 6102  0000*    769 	ld	r2, OUTPTR
0192 4C25  0000*    770 	ldb	OUTBFF(r2), #CR
0196 0D0D  
0198 6900  0000*    771 	inc	OUTPTR, #%01
019C                772     end WR_OUTBFF_CR_MCZ	!Weiterlauf bei WR_OUTBFF_MCZ!
                    773 
                    774 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    775 PROCEDURE WR_OUTBFF_MCZ
                    776 Ausgabe des Inhaltes des Ausgabepuffers OUTBFF an das MCZ
                    777 (bis CR, maximal bis OUTPTR);
                    778 Loeschen des Ausgabepuffers OUTBFF
                    779 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    780 
                    781   INTERNAL
019C                782     WR_OUTBFF_MCZ procedure
                    783       entry
019C 8D18           784 	clr	r1
                    785 STRO1:
019E 6018  0000*    786 	ldb	rl0, OUTBFF(r1)
01A2 A910           787 	inc	r1, #%01
01A4 D015           788 	calr	TYWR_MCZ	!Ausgabe rl0 an MCZ!
01A6 E603           789 	jr	z, STRO2	!CR ausgegeben --> Ende!
                    790 
01A8 4B01  0000*    791 	cp	r1, OUTPTR
01AC E7F8           792 	jr	c, STRO1	!noch nicht alle Zeichen ausgegeben!
                    793 
                    794 STRO2:
01AE 4D08  0000*    795 	clr	OUTPTR		!Ausgabepuffer loeschen!
01B2 2101  003F     796 	ld	r1, #%003F
01B6 4D05  0000*    797 	ld	OUTBFF, #'  '
01BA 2020  
01BC 2104  0000*    798 	ld	r4, #OUTBFF
01C0 2102  0002*    799 	ld	r2, #OUTBFF + 2
01C4 BB41  0120     800 	ldir	@r2, @r4, r1
01C8 9E08           801 	ret	
01CA                802     end WR_OUTBFF_MCZ
                    803 
                    804 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    805 PROCEDURE IN_POI_IB
                    806 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    807 
                    808   INTERNAL
01CA                809     IN_POI_IB procedure
                    810       entry
01CA 4D08  0000*    811 	clr	INPTR_MCZ
01CE 4D08  0000*    812 	clr	OUTPTR_MCZ
01D2 5F00  0000*    813 	call	GET_SIGN
01D6                814     end IN_POI_IB		!Weiterlauf bei EKBL!
                    815 
                    816 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    817 PROCEDURE EKBL
                    818 Eingabekonvertierung eines LOAD-Blockes
                    819 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    820 
                    821   INTERNAL
01D6                822     EKBL procedure
                    823       entry
01D6 8D28           824 	clr	r2
01D8 C303           825 	ldb	rh3, #%03
01DA DFF7           826 	calr	EKTB_PST
01DC 9E07           827 	ret	c
01DE 6E0B  0000*    828 	ldb	KONV, rl3
01E2 8C34           829 	testb	rh3
01E4 9E06           830 	ret	z
01E6 93F3           831 	push	@r15, r3
01E8 DFFE           832 	calr	EKTB_PST
01EA 97F3           833 	pop	r3, @r15
01EC 9E08           834 	ret	
01EE                835     end EKBL
                    836 
                    837 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    838 PROCEDURE EKTB_PST
                    839 Eingabekonvertierung eines LOAD-Teilblockes mit Pruefsummentest
                    840 Input:	r2 - Zeiger auf aktuelles Zeichen in INBFF
                    841 	rh3 - Anzahl der einzulesenden Bytes aus INBFF (jedes Byte ist in INBFF
                    842 	      durch 2 ASCII-Zeichen kodiert (z.B. 'A','F' fuer %AF)
                    843 	(nach der angegebenen Bytezahl muss die Pruefsumme (1 Byte = 2 ASCII-
                    844 	Zeichen) in INBFF stehen
                    845 Output: rl3 - Pruefsumme 
                    846 	rh3 - letztes Byte der angeg. Anzahl (Byte vor Pruefsumme)
                    847 	C=1, wenn keine Hexaziffer in INBFF bzw. falsche Pruefsumme
                    848 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    849 
                    850   INTERNAL
01EE                851     EKTB_PST procedure
                    852       entry
01EE 8CB8           853 	clrb	rl3		!Pruefsumme loeschen!
                    854 EKTB1:
01F0 DFF5           855 	calr	EKBY_PSB	!rl0:=eingelesenes Byte aus INBFF!
                    856 				!rl3:=aktuelle Pruefsumme!
01F2 9E07           857 	ret	c		!Fehler: keine Hexaziffer!
01F4 F303           858 	dbjnz	rh3, EKTB1	!naechstes Byte einlesen!
                    859 
01F6 A083           860 	ldb	rh3, rl0	!rh3:=letztes Byte der angeg. Anzahl!
01F8 93F3           861 	push	@r15, r3
01FA DFFA           862 	calr	EKBY_PSB	!rl0:=aus INBFF eingelesene Pruefsumme!
01FC 97F3           863 	pop	r3, @r15	!r3:=berechnete Pruefsumme!
01FE 9E07           864 	ret	c		!Fehler: keine Hexaziffer!
                    865 
0200 8AB8           866 	cpb	rl0, rl3	!Pruefsummenvergleich!
0202 9E06           867 	ret	z		!i.O.!
                    868 
0204 8D81           869 	setflg	c		!C=1, da Pruefsummenfehler!
0206 9E08           870 	ret	
0208                871     end EKTB_PST
                    872 
                    873 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    874 PROCEDURE EKBY_PSB
                    875 Eingabekonvertierung eines Bytes aus INBFF mit Pruefsummenberechnung
                    876 (in INBFF stehen die Datenbytes ASCII-kodiert, d.h. 1 Byte beansprucht
                    877 2 ASCII-Zeichen (z.B. 'A','F' fuer 'AF'))
                    878 Input:	r2 - Zeiger auf aktuelles Zeichen in INBFF
                    879 	rl3 - aktueller Stand der Pruefsumme
                    880 Output:	rl0 - eingelesenes Byte (binaer, =2 ASCII-Zeichen aus INBFF)
                    881         rl3 - neue Pruefsumme
                    882 	r2  - neuer Stand des Zeigers auf aktuelles Zeichen in INBFF
                    883 	C=1, wenn keine Hexaziffer
                    884 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    885 
                    886   INTERNAL
0208                887     EKBY_PSB procedure
                    888       entry
0208 6028  0000*    889 	ldb	rl0, INBFF(r2)	!rl0:=1. Hexaziffer (ASCII)!
020C A920           890 	inc	r2, #%01
020E 5F00  0000*    891 	call	HTOB		!Konv. rl0 (ASCII) --> rl0 (binaer)!
0212 9E07           892 	ret	c		!keine Hexaziffer (Fehler)!
                    893 
0214 808B           894 	addb	rl3, rl0	!rl3:=neue Pruefsumme!
0216 B309  000C     895 	sla	r0, #%0C
021A 6028  0000*    896 	ldb	rl0, INBFF(r2)	!rl0:=2. Hexaziffer (ASCII)!
021E A920           897 	inc	r2, #%01
0220 5F00  0000*    898 	call	HTOB		!Konv. rl0 (ASCII) --> rl0 (binaer)!
0224 9E07           899 	ret	c		!keine Hexaziffer (Fehler)!
                    900 
0226 808B           901 	addb	rl3, rl0	!rl3:=neuer Pruefsumme!
0228 8408           902 	orb	rl0, rh0	!rl0 := eingelesenes Byte!
022A 8D83           903 	resflg	c
022C 9E08           904 	ret	
022E                905     end EKBY_PSB
                    906 
                    907 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    908 PROCEDURE LDB_MEM
                    909 Laden des LOAD-Datenblockes in den Speicher
                    910 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    911 
                    912   INTERNAL
022E                913     LDB_MEM procedure
                    914       entry
022E A039           915 	ldb	rl1, rh3
0230 DFF2           916 	calr	EKLA
0232 2102  0008     917 	ld	r2, #%0008
                    918 LDB_M_NB:
0236 D018           919 	calr	EKBY_PSB
                    920  
0238 93F4           921 	PUSH	@R15, R4
023A A145           922 	LD	R5, R4
023C 6104  0000*    923 	LD	R4, PC_SEG
0240 7F01           924 	SC	#SC_SEGV
0242 2E48           925 	LDB	@R4, RL0
0244 7F02           926 	SC	#SC_NSEGV
0246 97F4           927 	POP	R4, @R15
                    928  
0248 A940           929 	inc	r4, #%01
024A F90B           930 	dbjnz	rl1, LDB_M_NB	!LADE NAECHSTES BYTE!
024C 9E08           931 	ret	
024E                932     end LDB_MEM
                    933 
                    934 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    935 PROCEDURE EKLA
                    936 Eingabekonvertierung der Ladeadresse fuer den LOAD-Datenblock
                    937 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    938 
                    939   INTERNAL
024E                940     EKLA procedure
                    941       entry
024E 8D28           942 	clr	r2
0250 D025           943 	calr	EKBY_PSB
0252 A084           944 	ldb	rh4, rl0
0254 D027           945 	calr	EKBY_PSB
0256 A08C           946 	ldb	rl4, rl0
0258 9E08           947 	ret	
025A                948     end EKLA
                    949 
                    950 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    951 PROCEDURE SAW_MCZ
                    952 Senden einer Zeichenkette (Inhalt von INBFF) zum MCZ und warten auf Antwort
                    953 Output:	Z=0, wenn Zeichen '9' oder '0' oder '7' vom MCZ empfangen wurde
                    954 	Z=1, wenn Fehler MCZ bzw. Abbruchtaste (ESC) gedrueckt
                    955 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    956 
                    957   INTERNAL
025A                958     SAW_MCZ procedure
                    959       entry
025A 6605  0000*    960 	bitb	FLAG0, #%05
025E E602           961 	jr	z, SAW0		!Abbruchtaste (ESC) nicht gedrueckt!
                    962 
0260 8D41           963 	setflg	z		!Z=1, Abbruchtaste gedrueckt!
0262 9E08           964 	ret	
                    965 
                    966 SAW0:
0264 2104  0000*    967 	ld	r4, #OUTBFF
0268 2102  0000*    968 	ld	r2, #INBFF
026C 2101  0040     969 	ld	r1, #%0040
0270 BB21  0140     970 	ldir	@r4, @r2, r1	!Umspeicherung INBFF-->OUTBFF!
                    971 
0274 4D05  0000*    972 	ld	OUTPTR, #%0080	!Zeilenlaenge OUTBFF = %80!
0278 0080  
027A D070           973 	calr	WR_OUTBFF_MCZ	!Inhalt OUTBFF an MCZ senden!
                    974 
027C DFE7           975 	calr	WOEOI_MCZ	!Warten auf Antwort vom MCZ (bis CR) in MCZBFF!
027E DFC9           976 	calr	WOCF_MCZ_OI	!rl1:=naechstes Zeichen vom MCZ
                    977  				(kein incr. des MCZ-Ausgabezeigers OUTPTR_MCZ)!
0280 0A09  4C4C     978 	cpb	rl1, #'L'
0284 E601           979 	jr	z, SAW1		!ECHO VOM MCZ: 'LOAD ...' EMPFANGEN!
0286 E802           980 	jr	SAW2
                    981 
                    982 SAW1:
0288 DFED           983 	calr	WOEOI_MCZ	!ganze Zeile bis CR von MCZ einlesen!
028A DFCF           984 	calr	WOCF_MCZ_OI	!rl1:=naechstes Zeichen!
                    985 SAW2:
028C 0A09  3939     986 	cpb	rl1, #'9'
0290 E60D           987 	jr	z, SAW4
0292 0A09  3030     988 	cpb	rl1, #'0'
0296 E60A           989 	jr	z, SAW4
0298 0A09  3737     990 	cpb	rl1, #'7'
029C E607           991 	jr	z, SAW4
                    992 
                    993 SAW3:
029E DFE4           994 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
02A0 5F00  0000*    995 	call	TYWR		!Zeichen auf Terminal ausgeben!
02A4 0A08  0A0A     996 	cpb	rl0, #LF
02A8 9E06           997 	ret	z		!Zeichen=LF --> Ende (Z=1)!
02AA E8F9           998 	jr	SAW3
                    999 
                   1000 SAW4:
02AC 8D43          1001 	resflg	z
02AE 9E08          1002 	ret	
02B0               1003     end SAW_MCZ
                   1004 
                   1005 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1006 PROCEDURE WOEOI_MCZ
                   1007 Warten auf das Ende der Information vom MCZ (CR empfangen);
                   1008 weiter siehe WEOS_MCZ
                   1009 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1010 
                   1011   INTERNAL
02B0               1012     WOEOI_MCZ procedure
                   1013       entry
02B0 DFED          1014 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
02B2 0A08  0D0D    1015 	cpb	rl0, #CR
02B6 EEFC          1016 	jr	nz, WOEOI_MCZ	!Warten auf CR!
02B8               1017     end WOEOI_MCZ		!Weiterlauf bei WOEOS_MCZ!
                   1018 
                   1019 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1020 PROCEDURE WOEOS_MCZ
                   1021 Warten auf das Ende des Sendens vom MCZ
                   1022 (Warten auf ein Zeichen >='Space' oder bis Wartezeit abgelaufen)
                   1023 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1024 
                   1025   INTERNAL
02B8               1026     WOEOS_MCZ procedure
                   1027       entry
02B8 2101  0200    1028 	ld	r1, #%0200	!Festlegung der Wartezeit bis zur Bereit-
                   1029 				stellung eines Zeichens in MCZBFF!
                   1030 WOEOS1:
02BC 6100  0000*   1031 	ld	r0, OUTPTR_MCZ	!bestimmte Zeit auf ein Zeichen vom MCZ warten!
02C0 4B00  0000*   1032 	cp	r0, INPTR_MCZ
02C4 EE03          1033 	jr	nz, WOEOS2	!Zeichen steht in MCZBFF bereit!
                   1034 
02C6 AB10          1035 	dec	r1, #%01	!Zeitzaehler decr.!
02C8 EEF9          1036 	jr	nz, WOEOS1
02CA 9E08          1037 	ret	 		!Wartezeit abgelaufen!
                   1038 
                   1039 WOEOS2:
02CC DFF0          1040 	calr	WOCF_MCZ_OI	!rl1:=Zeichen (OUTPTR_MCZ nicht incr.)!
02CE 0A09  2020    1041 	cpb	rl1, #' '
02D2 9E0D          1042 	ret	pl		!Zeichen >='Space'!
                   1043 
02D4 DFFF          1044 	calr	WOCF_MCZ	!Zeichen uebergehen!
02D6 E8F0          1045 	jr	WOEOS_MCZ	!Warten auf naechstes Zeichen!
02D8               1046     end WOEOS_MCZ
                   1047 
                   1048 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1049 PROCEDURE WOCF_MCZ
                   1050 Warten, bis ein Zeichen im MCZ-Puffer MCZBFF bereitsteht
                   1051 (MCZBFF wird durch empfangene Zeichen vom MCZ in MCZ_INT gefuellt)
                   1052 Output:	rl0 - Zeichen 
                   1053 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1054 
                   1055   GLOBAL
02D8               1056     WOCF_MCZ procedure
                   1057       entry
02D8 6100  0000*   1058 	ld	r0, OUTPTR_MCZ
02DC 4B00  0000*   1059 	cp	r0, INPTR_MCZ
02E0 E6FB          1060 	jr	z, WOCF_MCZ	!kein Zeichen in MCZBFF eingegangen!
                   1061 
                   1062 !Zeichen empfangen!
02E2 D0BB          1063 	calr	INCPTR_MCZ
02E4 6F00  0000*   1064 	ld	OUTPTR_MCZ, r0	!Ausgabezeiger aktualisieren (Zeichen wurde
                   1065 				abgeholt!
02E8 6028  0000*   1066 	ldb	rl0, MCZBFF(r2)	!rl0:=Zeichen!
02EC 9E08          1067 	ret	
02EE               1068     end WOCF_MCZ
                   1069 
                   1070 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1071 PROCEDURE WOCF_MCZ_OI
                   1072 Warten, bis ein Zeichen im MCZ-Puffer MCZBFF bereitsteht
                   1073 (ohne Aktualisierung von OUTPTR_MCZ, d.h. Zeichen gilt nach Aufruf von
                   1074 WOCF_MCZ_OI als noch nicht abgeholt);
                   1075 (MCZBFF wird durch empfangene Zeichen vom MCZ in MCZ_INT gefuellt)
                   1076 Output:	rl1 - Zeichen 
                   1077 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1078 
                   1079   INTERNAL
02EE               1080     WOCF_MCZ_OI procedure
                   1081       entry
02EE 6100  0000*   1082 	ld	r0, OUTPTR_MCZ
02F2 4B00  0000*   1083 	cp	r0, INPTR_MCZ
02F6 E6FB          1084 	jr	z, WOCF_MCZ_OI	!kein Zeichen in MCZBFF eingegangen!
                   1085 
02F8 D0C6          1086 	calr	INCPTR_MCZ	!r2:=OUTPTR_MCZ!
02FA 6029  0000*   1087 	ldb	rl1, MCZBFF(r2)	!rl1:=Zeichen!
02FE 9E08          1088 	ret	
0300               1089     end WOCF_MCZ_OI
                   1090 
                   1091 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1092 PROCEDURE F_IB_MCZ
                   1093 Fuellen von INBFF von MCZ nach empfangenen Zeichen '/' bis CR 
                   1094 (max. %50 Zeichen)
                   1095 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1096 
                   1097   INTERNAL
0300               1098     F_IB_MCZ procedure
                   1099       entry
0300 D015          1100 	calr	WOCF_MCZ	!rl0:=Zeichen von MCZ!
0302 0A08  2F2F    1101 	cpb	rl0, #'/'
0306 EEFC          1102 	jr	nz, F_IB_MCZ	!Warten bis Zeichen = '/' eingegangen!
0308               1103     end F_IB_MCZ		!Weiterlauf bei O_FIB_MCZ!
                   1104 
                   1105 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1106 PROCEDURE O_FIB_MCZ
                   1107 Fuellen von INBFF von MCZ bis CR (max. %50 Zeichen)
                   1108 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1109 
                   1110   INTERNAL
0308               1111     O_FIB_MCZ procedure
                   1112       entry
0308 8D48          1113 	CLR	R4		!Loeschen Zeiger Eingabepuffer!
030A CB50          1114 	ldb	rl3, #%50	!max. %50 Zeichen einlesen!
                   1115 FIB1:
030C D01B          1116 	calr	WOCF_MCZ	!rl0:=Zeichen vom MCZ!
030E 6E48  0000*   1117 	ldb	INBFF(r4), rl0	!Zeichen in INBFF abspeichern!
0312 0A08  0D0D    1118 	cpb	rl0, #CR
0316 EE02          1119 	jr	nz, FIB2	!Zeichen ungleich CR!
                   1120 
0318 D031          1121 	calr	WOEOS_MCZ	!Zeichen war CR --> warten auf Sendeende!
031A 9E08          1122 	ret	
                   1123 
                   1124 FIB2:
031C 0A08  2020    1125 	cpb	rl0, #%20
0320 E7F5          1126 	jr	c, FIB1		!Zeichen < Space ignorieren!
                   1127 	
0322 A940          1128 	inc	r4, #%01
0324 FB0D          1129 	dbjnz	rl3, FIB1	!naechstes Zeichen von MCZ einlesen!
                   1130 
                   1131 !%50 Zeichen vom MCZ eingelesen / restliche Zeichen bis CR ignorieren!
                   1132 FIB3:
0326 D028          1133 	calr	WOCF_MCZ	!rl0:=Zeichen von MCZ!
0328 0A08  0D0D    1134 	cpb	rl0, #CR
032C EEFC          1135 	jr	nz, FIB3	!Warten bis CR gelesen!
                   1136 
032E 6E08  0050*   1137 	ldb	INBFF + %50, rl0	!CR als %51-stes Zeichen in INBFF
                   1138 					abspeichern!
0332 9E08          1139 	ret	
0334               1140     end O_FIB_MCZ
                   1141  
                   1142 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1143 PROCEDURE S_RPB
                   1144 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1145 
                   1146   INTERNAL
0334               1147     S_RPB procedure
                   1148       entry
0334 C837          1149 	ldb	rl0, #'7'	!SEND TO MCZ: PLEASE REPEAT SENDET INFORMATION!
0336 E803          1150 	jr	SAN_MCZ
0338               1151     end S_RPB
                   1152 
                   1153 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1154 PROCEDURE S_LAB
                   1155 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1156 
                   1157   INTERNAL
0338               1158     S_LAB procedure
                   1159       entry
0338 C839          1160 	ldb	rl0, #'9'	!SEND TO MCZ: ABORT THE LOAD-ROUTINE!
033A E801          1161 	jr	SAN_MCZ
033C               1162     end S_LAB
                   1163 
                   1164 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1165 PROCEDURE S_SNB
                   1166 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1167 
                   1168   INTERNAL
033C               1169     S_SNB procedure
                   1170       entry
033C C830          1171 	ldb	rl0, #'0'	!SEND TO MCZ: RECIVED INF. IS OK (SEND NEXT)!
                   1172 SAN_MCZ:
033E 6E08  0000*   1173 	ldb	OUTBFF, rl0
0342 4D05  0000*   1174 	ld	OUTPTR, #1
0346 0001  
0348 D0DE          1175 	calr	WR_OUTBFF_CR_MCZ
034A E8B2          1176 	jr	WOEOI_MCZ
034C               1177     end S_SNB
                   1178  
                   1179 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1180 PROCEDURE SEND
                   1181 SEND-Routine "MCZ" (Monitorkommando)
                   1182 Abspeichern eines Speicherinhaltes als Datei auf dem MCZ
                   1183 
                   1184 Kommandoeingabe: SEND filename [<segnr>]offset1 offset2 [E=Entry_point]
                   1185         	      (Dateiname Anfangsadresse Endadresse Entrypoint)
                   1186 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1187 
                   1188   GLOBAL
034C               1189     SEND procedure
                   1190       entry
034C 53F0  0000*   1191 	PUSH	@R15, PC_SEG
0350 8311          1192 	SUB	R1, R1		!INITIALISIERUNG!
0352 A11A          1193 	LD	R10, R1
0354 A115          1194 	LD	R5, R1
0356 A116          1195 	LD	R6, R1
0358 A11B          1196 	LD	R11, R1
                   1197  
035A 6F01  0000*   1198 	LD	INPTR_MCZ, R1
035E 6F01  0000*   1199 	LD	OUTPTR_MCZ, R1
                   1200  
0362 5F00  0000*   1201 	call	GET_SIGN	!INPTR0 --> 1.ZEICHEN VON FILE_NAME!
0366 5F00  0000*   1202 	call	GET_SIGN	!INPTR0 --> '<' oder 1.ZEICHEN DER ANF.ADR.!
036A 5F00  0000*   1203 	call	GET_SGNR	!R2 := SEGMENTNR., WENN VORHANDEN!
036E 6F02  0000*   1204 	LD	PC_SEG, R2
                   1205  
0372 E63A          1206 	jr	z, ZS_ERROR	!FEHLT: ANF.ADR., END-ADR. u. Entry-POINT!
0374 DF95          1207 	calr	EK2B		!EINGABEKONVERTIERUNG: ANF.ADR.!
0376 E638          1208 	jr	z, ZS_ERROR	!FEHLT: END-ADR. u. ENTRY-POINT!
0378 A13A          1209 	LD	R10, R3
037A DF98          1210 	calr	EK2B		!EINGABEKONV.: END-ADR.!
037C 0B03  0000    1211 	cp	r3, #0  	!endadr-anfadr!
0380 E633          1212 	jr	z, ZS_ERROR	!endadr<anfadr!
0382 A135          1213 	LD	R5, R3
0384 0A08  0D0D    1214 	CPB	RL0, #%0D
0388 E60D          1215 	JR	Z, KEPA		!KEINE ENTRY-POINT-ANGABE!
038A A285          1216 	RESB	RL0, #5		!KLEINBUCHSTABEN --> GROSSBUCHSTABEN!
038C 0A08  4545    1217 	CPB	RL0, #'E'	!RL0 = 'E' oder 'e' ?!
0390 EE2B          1218 	jr	nz, ZS_ERROR
0392 5F00  0000*   1219 	call	GET_CHR		!NAECHSTES ZEICHEN TESTEN!
0396 0A08  3D3D    1220 	CPB	RL0, #'='
039A EE26          1221 	jr	nz, ZS_ERROR
039C 5F00  0000*   1222 	call	GET_CHR
03A0 DFAB          1223 	calr	EK2B		!EINGABEKONV.: ENTRY-POINT!
03A2 A13B          1224 	LD	R11, R3
                   1225 
                   1226 KEPA:
03A4 2104  0000*   1227 	LD	R4, #OUTBFF
03A8 2102  0000*   1228 	LD	R2, #INBFF
03AC 2101  0040    1229 	LD	R1, #%40
03B0 BB21  0140    1230 	LDIR	@R4, @R2, R1
03B4 4D05  0000*   1231 	LD	OUTPTR, #%80
03B8 0080  
03BA D110          1232 	calr	WR_OUTBFF_MCZ	!SENDE BEFEHL: 'SEND ...' ANS MCZ!
                   1233  
03BC D05B          1234 SINTE:	calr	O_FIB_MCZ	!ZEICHENWEISES ECHO VOM MCZ UEBERSPRINGEN!
03BE D05C          1235 	calr	O_FIB_MCZ	!FUELLEN DES INBFF MIT DEN VOM MCZ GESENDETEN 
                   1236 				 ZEICHEN!
03C0 2102  0000*   1237 	LD	R2, #INBFF
03C4 2028          1238 	LDB	RL0, @R2
03C6 0A08  3030    1239 	CPB	RL0, #'0'
03CA E613          1240 	JR	Z, SOK		!SEND-BLOCK IST OK!
03CC 0A08  3737    1241 	CPB	RL0, #'7'
03D0 E61B          1242 	JR	Z, SREP		!SEND-BLOCK WIEDERHOLT ANS MCZ SENDEN!
03D2 0A08  3939    1243 	CPB	RL0, #'9'
03D6 E601          1244 	JR	Z, SABO		!SEND-ROUTINE WURDE VOM MCZ ABGEBROCHEN!
03D8 DF8F          1245 	calr	MIOB_CON	!MOVE INBFF IN OUTBFF AND SEND TO CONSOLE!
03DA 2102  04AE'   1246 SABO:	LD	R2, #TSAB	!DISPLAY: SEND ABORT!
03DE 5F00  0000*   1247 	call	WR_MSG
03E2 57F0  0000*   1248 GO_MON:	POP	PC_SEG, @R15
03E6 9E08          1249 	RET			!RUECKSPRUNG IN DEN MONITOR!
                   1250 
                   1251 ZS_ERROR:
03E8 5E08  0000*   1252 	jp	ERROR 
                   1253  
03EC 5F00  0000*   1254 SENDE:	call	WR_CRLF		!SEND FEHLERFREI BEENDET!
03F0 E8F8          1255 	JR	GO_MON
                   1256  
03F2 A152          1257 SOK:	LD	R2, R5
03F4 8D24          1258 	TEST	R2
03F6 E6FA          1259 	JR	Z,SENDE
                   1260  
03F8 C82E          1261 	LDB	RL0, #'.'
03FA 5F00  0000*   1262 	call	TYWR		!'.' AN CONSOLE AUSGEBEN UND BLOCK SENDEN!
                   1263  
03FE 8362          1264 	SUB	R2, R6
0400 A125          1265 	LD	R5, R2
                   1266  
0402 A1A2          1267 	LD	R2, R10
0404 8162          1268 	ADD	R2, R6
0406 A12A          1269 	LD	R10, R2
                   1270  
0408 A157          1271 SREP:	LD	R7, R5
040A 8D74          1272 	TEST	R7
040C E619          1273 	JR	Z, SEB		!SENDE ENDE-BLOCK ZUM MCZ!
040E 0307  001E    1274 	SUB	R7, #%1E
0412 EF03          1275 	JR	NC, SBML	!SENDE BLOCK MIT MAX. LAENGE (=%1E DATENBYTE)!
0414 0107  001E    1276 	ADD	R7, #%1E
0418 E802          1277 	JR	SADB		!SENDE ADRESS-BLOCK!
041A 2107  001E    1278 SBML:	LD	R7, #%1E
041E A176          1279 SADB:	LD	R6, R7
0420 DFD4          1280 	calr	S_MCZ_AB	!SEND ADDRESS-BLOCK TO MCZ!
                   1281  
0422 6108  0000*   1282 	LD	R8, PC_SEG	!INITIALISIERUNG DER REGISTER ZUM INDIREKTEN LADEN!
0426 A1A9          1283 	LD	R9, R10
0428 CC00          1284 	LDB	RL4, #0
                   1285  
042A 7F01          1286 S_N_B:	SC	#SC_SEGV	!SEND NEXT DATEN-BYTE!
042C 208B          1287 	LDB	RL3, @R8	!LADE INDIREKT VON RR8!
042E 7F02          1288 	SC	#SC_NSEGV
                   1289  
0430 DFD0          1290 	calr	AK_S_MCZ	!SEND DATEN-BYTE!
                   1291  
0432 A990          1292 	INC	R9, #1
0434 FF06          1293 	DBJNZ	RL7, S_N_B
                   1294  
0436 A0CB          1295 	LDB	RL3, RL4
0438 DFD4          1296 	calr	AK_S_MCZ	!SEND PRUEFSUMME!
                   1297  
043A C80D          1298 S_CR:	LDB	RL0, #%0D
043C D161          1299 	calr	TYWR_MCZ
043E E8BE          1300 	JR	SINTE
                   1301  
0440 A1B2          1302 SEB:	LD	R2, R11		!SEND END-BLOCK!
0442 A12A          1303 	LD	R10, R2
0444 2106  0000    1304 	LD	R6, #0
0448 DFE8          1305 	calr	S_MCZ_AB
044A E8F7          1306 	JR	S_CR
                   1307  
                   1308  
                   1309 !	UNTERPROGRAMME       !
                   1310  
                   1311 !EINGABEKONVERTIERUNG BIS 4 ASCII-HEXA-ZIFFERN IN 2 BYTE-INTEGER (R3)!
044C CC04          1312 EK2B:	LDB	RL4, #4		!COUNTER FUER 4 ASCII-ZEICHEN!
044E 8333          1313 	SUB	R3, R3		!R3 := 0!
0450 5F00  0000*   1314 EK2BL:	call	HTOB
0454 E70D          1315 	JR	C, KAHZ		!KEINE ASCII-HEXADEZIMAL-ZIFFER!
0456 BEB8          1316 	RLDB	RL0, RL3
0458 BE38          1317 	RLDB	RL0, RH3
045A AAC0          1318 	DECB	RL4, #1
045C A6C0          1319 	BITB	RL4, #0
045E EE04          1320 	JR	NZ, RL4UG	!RL4 = UNGERADE!
0460 0A0C  0202    1321 	CPB	RL4, #2
0464 5E0E  0000*   1322 	JP	NZ, GET_SIGN	!4 ZIFFERN KONV.,INPTR AUF NAECHSTES ZEICHEN
                   1323 				 UNGLEICH SPACE SETZEN UND NACH RL0 LADEN, ENDE!!!
0468 5F00  0000*   1324 RL4UG:	call	GET_CHR
046C 9E06          1325 	RET	Z
046E E8F0          1326 	JR	EK2BL
                   1327  
0470 0A08  2020    1328 KAHZ:	CPB	RL0, #' '
0474 EEB9          1329 	jr	nz, ZS_ERROR
0476 5E08  0000*   1330 	jp	GET_SIGNW
                   1331  
                   1332 !SENDE ANFANGSBLOCK ZUM MCZ!
                   1333 S_MCZ_AB:
047A CC00          1334 	LDB	RL4, #0		!PRUEFSUMME := 0!
                   1335  
047C C82F          1336 	LDB	RL0, #'/'
047E D182          1337 	calr	TYWR_MCZ
                   1338  
0480 A1A2          1339 	LD	R2, R10
0482 A02B          1340 	LDB	RL3, RH2	!H(BLOCK-ADRESSE) SENDEN!
0484 DFFA          1341 	calr	AK_S_MCZ
0486 A0AB          1342 	LDB	RL3, RL2	!L(BLOCK-ADRESSE) SENDEN!
0488 DFFC          1343 	calr	AK_S_MCZ
                   1344  
048A A162          1345 	LD	R2, R6		!BLOCK-LAENGE SENDEN!
048C A0AB          1346 	LDB	RL3, RL2
048E DFFF          1347 	calr	AK_S_MCZ
                   1348  
0490 A0CB          1349 	LDB	RL3, RL4	!PRUEFSUMME SENDEN!
                   1350 		
                   1351 				!Weiterlauf bei AK_S_MCZ! 
                   1352 
                   1353 !SENDEN EINES IN 2 ASCII-HEXA-ZIFFERN UMKODIERTEN BYTES ZUM MCZ!
                   1354 AK_S_MCZ:
0492 C402          1355 	LDB	RH4, #2		!SCHLEIFE FUER 2 ASCII-HEXADEZIMAL-ZIFFERN!
0494 C800          1356 AKSML:	LDB	RL0, #0
0496 BEB8          1357 	RLDB	RL0, RL3
                   1358  
0498 808C          1359 	ADDB	RL4, RL0	!PRUEFSUMMEN-BERECHNUNG!
049A 0008  3030    1360 	ADDB	RL0, #'0'	!AUSGABE-KONVERTIERUNG!
049E 0A08  3A3A    1361 	CPB	RL0, #%3A
04A2 E702          1362 	JR	C, BEZ		!BYTE EQU ZIFFER!
04A4 0008  0707    1363 	ADDB	RL0, #%7
04A8 D197          1364 BEZ:	calr	TYWR_MCZ	!SEND CHAR TO MCZ!
04AA F40C          1365 	DBJNZ	RH4, AKSML
04AC 9E08          1366 	RET
04AE               1367     end SEND
                   1368  
                   1369   INTERNAL
04AE 000B          1370 TSAB:	WORD := 11
04B0 53  45  4E    1371 	ARRAY [* BYTE] := 'SEND ABORT%0D%00'
04B3 44  20  41  
04B6 42  4F  52  
04B9 54  0D  00  
                   1372 
                   1373 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1374 PROCEDURE MIOB_CON
                   1375 Kopieren einer Zeichenkette von INBFF nach OUTBFF und Senden zur Console
                   1376 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1377 
                   1378   INTERNAL
04BC               1379     MIOB_CON procedure
                   1380       entry
04BC 2104  0000*   1381 	LD	R4, #OUTBFF
04C0 2102  0000*   1382 	LD	R2, #INBFF
04C4 2101  007F    1383 	LD	R1, #%7F
04C8 BB21  0140    1384 	LDIR	@R4, @R2, R1
04CC 4D05  0000*   1385 	LD	OUTPTR, #%07F
04D0 007F  
04D2 5E08  0000*   1386 	jp	WR_OUTBFF
04D6               1387  end MIOB_CON
                   1388  
                   1389 end p_ldsd

   0 errors
Assembly complete
