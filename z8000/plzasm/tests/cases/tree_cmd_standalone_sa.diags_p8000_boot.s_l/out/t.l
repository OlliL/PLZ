

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 	P8000-PROM (MONITOR)	Modul: p_boot
                      6 
                      7 	Bearbeiter:	J. Zabel
                      8 	Datum:		15.04.1987
                      9 	Version:	2.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul p_boot
                     16 ------------------------------
                     17 Dieser Modul umfasst die Monitorroutine zum manuellen Start des WEGA-Systems
                     18 (O) sowie die NMI-Routine zum automatischen Start des WEGA-Systems.
                     19 
                     20 Prozeduren
                     21 ----------
                     22 AUTOBOOT
                     23 OS_BOOT
                     24 DSK_BOOT
                     25 FLP_BOOT
                     26 UDOS_BOOT
                     27 RM_BOOT
                     28 ==============================================================================!
                     29 
                     30 
                     31 p_boot module
                     32 
                     33 $SECTION PROM
                     34 
                     35 !anfang prom.include!
                     36 !******************************************************************************
                     37 allgemeine Vereinbarungen (Stand: 12.12.1986)
                     38 ******************************************************************************!
                     39 
                     40 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     41 externe Prozeduren und Marken
                     42 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     43 
                     44   EXTERNAL
                     45 INIT_CTC0_0		procedure		!Modul p_init!
                     46 INIT_CTC0_1		procedure		!Modul p_init!
                     47 INIT_SIO0_A		procedure		!Modul p_init!
                     48 INIT_SIO0_B		procedure		!Modul p_init!
                     49 CMDLOP			procedure		!Modul p_init!
                     50 ERROR			procedure		!Modul p_init!
                     51 NMI_INT			procedure		!Modul p_init!
                     52 
                     53 PTY_INT			procedure		!Modul p_term!
                     54 PTY_ERR			procedure		!Modul p_term!
                     55 KOPPEL_INT		procedure		!Modul p_term!
                     56 INCPTR			procedure		!Modul p_term!
                     57 TYRD			procedure		!Modul p_term!
                     58 TYWR			procedure		!Modul p_term!
                     59 TYRD_UDOS_INT		procedure		!Modul p_term!
                     60 TYRD_UDOS_POL		procedure		!Modul p_term!
                     61 TYWR_UDOS_INT		procedure		!Modul p_term!
                     62 TYWR_UDOS_POL		procedure		!Modul p_term!
                     63 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     64 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     65 KP_OUTB			procedure		!Modul p_term!
                     66 KP_INB			procedure		!Modul p_term!
                     67 RD_LINE_BFF		procedure		!Modul p_term!
                     68 RD_LINE_INBFF		procedure		!Modul p_term!
                     69 WR_CRLF			procedure		!Modul p_term!
                     70 WR_MSG			procedure		!Modul p_term!
                     71 WR_OUTBFF_CR		procedure		!Modul p_term!
                     72 WR_OUTBFF		procedure		!Modul p_term!
                     73 HTOB			procedure		!Modul p_term!
                     74 BTOH16			procedure		!Modul p_term!
                     75 BTOH8			procedure		!Modul p_term!
                     76 GET_CHR			procedure		!Modul p_term!
                     77 GET_SIGN		procedure		!Modul p_term!
                     78 GET_SIGNW		procedure		!Modul p_term!
                     79 GET_SGNR		procedure		!Modul p_term!
                     80 GET_HEXZ		procedure		!Modul p_term!
                     81 GET_ADR			procedure		!Modul p_term!
                     82 GET_PAR			procedure		!Modul p_term!
                     83 RD_DATA			procedure		!Modul p_term!
                     84 GET_DATA		procedure		!Modul p_term!
                     85 WR_R5_RDDATA		procedure		!Modul p_term!
                     86 WR_OBF_RDDATA		procedure		!Modul p_term!
                     87 PUT_CHR			procedure		!Modul p_term!
                     88 PUT_3C			procedure		!Modul p_term!
                     89 PUT_2CHR		procedure		!Modul p_term!
                     90 PUT_SEGNR		procedure		!Modul p_term!
                     91 PUT_SGNR		procedure		!Modul p_term!
                     92 
                     93 DISPLAY			procedure		!Modul p_comm!
                     94 COMPARE			procedure		!Modul p_comm!
                     95 FILL			procedure		!Modul p_comm!
                     96 MOVE			procedure		!Modul p_comm!
                     97 PORT_READ		procedure		!Modul p_comm!
                     98 PORT_WRITE		procedure		!Modul p_comm!
                     99 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    100 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    101 HARD_DISK_READ		procedure		!Modul p_comm!
                    102 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    103 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    104 FLOPPY_READ		procedure		!Modul p_comm!
                    105 FLOPPY_WRITE		procedure		!Modul p_comm!
                    106 
                    107 REGISTER		procedure		!Modul p_brk!
                    108 SAVREG			procedure		!Modul p_brk!
                    109 BREAK			procedure		!Modul p_brk!
                    110 GO			procedure		!Modul p_brk!
                    111 GO_NXT			procedure		!Modul p_brk!
                    112 NEXT			procedure		!Modul p_brk!
                    113 RETI_CTC0_3		procedure		!Modul p_brk!
                    114 
                    115 TEST_			procedure		!Modul p_test!
                    116 
                    117 GET			procedure		!Modul p_gesa!
                    118 SAVE			procedure		!Modul p_gesa!
                    119 QUIT8			procedure		!Modul p_gesa!
                    120 QUIT8_RESET		procedure		!Modul p_gesa!
                    121 FLOPPY			procedure		!Modul p.gesa!
                    122 RM_GET			procedure		!Modul p_gesa!
                    123 RM_SAVE			procedure		!Modul p_gesa!
                    124 RM_QUIT			procedure		!Modul p_gesa!
                    125 
                    126 OS_BOOT			procedure		!Modul p_boot!
                    127 AUTOBOOT		procedure		!Modul p_boot!
                    128 
                    129 DISK			procedure		!Modul p_disk!
                    130 
                    131 QUIT			procedure		!Modul p_ldsd!
                    132 LOAD			procedure		!Modul p_ldsd!
                    133 MCZ_INT			procedure		!Modul p_ldsd!
                    134 MCZ_ERR			procedure		!Modul p_ldsd!
                    135 TYWR_MCZ		procedure		!Modul p_ldsd!
                    136 WOCF_MCZ		procedure		!Modul p_ldsd!
                    137 SEND			procedure		!Modul p_ldsd!
                    138 
                    139 MON16_1H		word			!Modul p.crc!
                    140 N_MON16_1H		word			!Modul p.crc!
                    141 MON16_1L		word			!Modul p.crc!
                    142 N_MON16_1L		word			!Modul p.crc!
                    143 MON16_2H		word			!Modul p.crc!
                    144 N_MON16_2H		word			!Modul p.crc!
                    145 MON16_2L		word			!Modul p.crc!
                    146 N_MON16_2L		word			!Modul p.crc!
                    147 
                    148 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    149 Werte aus dem Arbeitsspeicher (Modul p_ram)
                    150 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    151 
                    152   EXTERNAL
                    153 RAM_ANF		ARRAY [%10 WORD]
                    154 NSP_OFF		WORD
                    155 		ARRAY [%3F WORD]	!Stackbereich!
                    156 STACK		WORD
                    157 		ARRAY [4 WORD]
                    158 _numterm	WORD 			!Anzahl der Terminals!
                    159 PTYPORT		BYTE			!Terminalkanal:
                    160 					 00 - SIO0_B (16-Bit-Teil)
                    161 					 01 - SIO0_B (8-Bit-Teil) ueber 
                    162 					      Koppelschnittstelle!
                    163 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                    164 					 betrieb ueber Koppelschnittstelle:
                    165 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                    166 									leer
                    167 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                    168 								  nicht leer!
                    169 		BYTE
                    170 KONV		BYTE			!Hilfsbyte zur Konvertierung!
                    171 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
                    172 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
                    173 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    174 					 gesteuerte Eingabe vom Terminal-
                    175 					 kanal!
                    176 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer ZLOAD/ZSEND!
                    177 MAXLEN		WORD			!maximale Zeilenlaenge!
                    178 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
                    179 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                    180 		                         (Pufferlaenge)!
                    181 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
                    182 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                    183 					 (naechster freier Platz)!
                    184 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                    185 					 (naechstes auszulesende Zeichen)!
                    186 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
                    187 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
                    188 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
                    189 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
                    190 B_ADR_O		WORD			!Offset der BREAK-Adresse!
                    191 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
                    192 W23B4		WORD
                    193 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
                    194 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                    195 					 schreibenden PORT-Datenwert!	
                    196 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
                    197 		WORD			!unbenutzt!
                    198 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
                    199 SVSTK		LONG
                    200 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
                    201 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
                    202 FCW_		WORD			!FCW im Registerrettungsbereich!
                    203 RF_CTR		WORD			!Merker: Refresh Control Register!
                    204 N4_		WORD			!Normalstack R14!
                    205 N5_		WORD			!Normalstack R15!
                    206 PS_		WORD			!Program-Status-Area Segment!
                    207 PO_	 	WORD			!Program-Status-Area Offset!
                    208 		WORD			!unbenutzt!
                    209 !Flags!
                    210 FLAG0	BYTE
                    211 FLAG1	BYTE
                    212 !Variablen (initialisiert bei Systemstart)!
                    213 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
                    214 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
                    215 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
                    216 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
                    217 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
                    218 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
                    219 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
                    220 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
                    221 PROMT	WORD		!Promt-Zeichen (%2000)!
                    222 !---------------------------------------------------!
                    223 !Program Status Area (initialisiert bei Systemstart)!
                    224 PSAREA
                    225 !		                    ID    FCW   PCSEG PCOFF!
                    226 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    227 		               RESERVED!
                    228 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    229 		               UNIMLEMENTED INSTRUCTIONS!
                    230 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    231 		               PRIVILEGED INSTRUCTIONS!
                    232 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    233 		               SYSTEM_CALL INSTRUCTIONS!
                    234 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    235 		               SEGMENT TRAP!
                    236 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    237 		               NONMASKABLE INTERRUPT
                    238 		               (AUTOBOOT vor erster Terminaleingabe;
                    239 		                NMI_INT nach erster Terminaleingabe)!
                    240 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 VI_ERR] 
                    241 		               NONVECTORED INTERRUPT!
                    242 ! VECTORED INTERRUPT!
                    243 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    244 		               VECTORED INTERRUPT (ID, FCW)!
                    245 ! VI - Sprung-Tabelle (128 Eintraege) !
                    246 !		                    SEG   OFFSET!
                    247 !CTC0!
                    248 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    249 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    250 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    251 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    252 		               fuer GO bzw. NEXT!
                    253 !PIO1!
                    254 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    255 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    256 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    257 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    258 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    259 !SIO0!
                    260 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    261 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    262 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    263 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    264 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    265 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    266 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    267 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    268 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    269 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    270 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    271 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    272 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    273 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    274 !---------------------------------------------------!
                    275  
                    276 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    277 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    278 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    279 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    280 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    281 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    282 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    283 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    284 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    285 ERR_CNT		WORD	!Fehlerzaehler!
                    286 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    287 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
                    288 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    289 		                 (%0000-->nein / %FFFF-->ja)!
                    290 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    291 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    292 REM_MMU1	WORD
                    293 REM_MMU2	WORD
                    294 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    295 		ARRAY [%36 WORD] !unbenutzt!
                    296 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    297 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    298 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    299 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    300 					 (naechster freier Platz)!
                    301 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    302 			 		 naechstes auszulesende Zeichen)!
                    303 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    304 					 gesteuerte Eingabe bei Dateitransfer
                    305 					 von/zu UDOS bzw. Blocktransfer!
                    306 
                    307 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    308 System Calls
                    309 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    310 
                    311   CONSTANT
                    312 SC_SEGV			:= %01		!Modul p.term!
                    313 SC_NSEGV		:= %02		!Modul p.term!
                    314 SC_TYRD			:= %04		!Modul p.term!
                    315 SC_TYWR			:= %06		!Modul p.term!
                    316 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    317 SC_WR_CRLF		:= %0A		!Modul p.term!
                    318 SC_WR_MSG		:= %0C		!Modul p.term!
                    319 SC_BTOH16		:= %0E		!Modul p.term!
                    320 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    321 SC_BTOH8		:= %12		!Modul p.term!
                    322 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    323 SC_PUT_CHR		:= %16		!Modul p.term!
                    324 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    325 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    326 SC_CMDLOP		:= %1C		!Modul p.init!
                    327 SC_DISK			:= %1E		!Modul p.disk!
                    328 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    329 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    330 SC_FLOPPY		:= %24		!Modul p.gesa!
                    331 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    332 
                    333 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    334 spezielle ASCII-Zeichen
                    335 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    336 
                    337   CONSTANT
                    338 SOH	:= %01
                    339 STX	:= %02
                    340 ETX	:= %03
                    341 EOT	:= %04
                    342 ACK	:= %06
                    343 BEL	:= %07
                    344 BS	:= %08
                    345 LF	:= %0A
                    346 CR	:= %0D
                    347 NAK	:= %15
                    348 CAN	:= %18
                    349 ESC	:= %1B
                    350 
                    351 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    352 Hardwareadressen
                    353 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    354 
                    355   CONSTANT
                    356 
                    357 !8-Bit-Teil!
                    358 
                    359 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    360 SIO0C_B_8	:= %27
                    361 
                    362 !16-Bit-Teil!
                    363 
                    364 SIO0	:= %FF81	!Kanal A (XB1/TTY4): LOAD/SEND/QUIT;
                    365 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    366 SIO0D_A	:= SIO0 + 0
                    367 SIO0D_B	:= SIO0 + 2
                    368 SIO0C_A	:= SIO0 + 4
                    369 SIO0C_B	:= SIO0 + 6
                    370 
                    371 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    372 			 Kanal B (XB4/TTY7): unbenutzt!
                    373 SIO1D_A	:= SIO1 + 0
                    374 SIO1D_B	:= SIO1 + 2
                    375 SIO1C_A	:= SIO1 + 4
                    376 SIO1C_B	:= SIO1 + 6
                    377 
                    378 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    379 			 fuer Terminal und Kommandos "GE", "S", 
                    380 			 "Q", "QRES", "O U" und Floppytreiber
                    381 			 Kanal A: Datenausgabe
                    382 			 Kanal B: Statusausgabe/Steuerport!
                    383 PIO0D_A	:= PIO0 + 0
                    384 PIO0D_B	:= PIO0 + 2
                    385 PIO0C_A	:= PIO0 + 4
                    386 PIO0C_B	:= PIO0 + 6
                    387 
                    388 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    389 			 fuer Terminal und Kommandos "GE", "S",
                    390 			 "Q", "QRES", "O U" und Floppytreiber
                    391                          Kanal A: Dateneingabe
                    392 			 Kanal B: Statuseingabe/Steuerport!
                    393 PIO1D_A	:= PIO1 + 0
                    394 PIO1D_B	:= PIO1 + 2
                    395 PIO1C_A	:= PIO1 + 4
                    396 PIO1C_B	:= PIO1 + 6
                    397 
                    398 PIO2	:= %FFA1	!(XB5): Winchester
                    399                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    400 PIO2D_A	:= PIO2 + 0
                    401 PIO2D_B	:= PIO2 + 2
                    402 PIO2C_A	:= PIO2 + 4
                    403 PIO2C_B	:= PIO2 + 6
                    404 
                    405 CTC0	:= %FFA9
                    406 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    407 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    408 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    409 CTC0_3	:= CTC0 + 6	! Next !
                    410 
                    411 CTC1	:= %FFB1
                    412 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    413 CTC1_1	:= CTC1 + 2
                    414 CTC1_2	:= CTC1 + 4
                    415 CTC1_3	:= CTC1 + 6
                    416 
                    417 S_BNK	:= %FFC1	!SWITCH-BANK:
                    418 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    419 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    420 				=1 - Monitor PROM+RAM ausschalten
                    421 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    422 			 Bit 2: Seg. Usr.
                    423 			 Bit 3: =0 - Clear Parity
                    424 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    425 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    426 
                    427 SBREAK	:= %FFC9	!System Break Register!
                    428 NBREAK	:= %FFD1	!Normal Break Register!
                    429 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U800-Systems!
                    430 
                    431 ALL_MMU	  := %F0
                    432 STACK_MMU := %F6
                    433 DATA_MMU  := %FA
                    434 CODE_MMU  := %FC
                    435 
                    436 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    437 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    438 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    439 (INT8-Bit jeweils = 0)
                    440 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    441 
                    442   CONSTANT
                    443 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    444 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    445 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    446 
                    447 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    448 			 bzw. eines Blocktransfers von/zu UDOS!
                    449 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    450 
                    451 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    452 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    453 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    454 (INT16-Bit jeweils = 0)
                    455 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    456 
                    457   CONSTANT
                    458 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    459 
                    460 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    461 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    462 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    463 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    464 
                    465 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    466 			 bzw. eines Blocktransfers von/zu UDOS!
                    467 !ende prom.include!
                    468 
                    469 !******************************************************************************
                    470 modulspezifische Vereinbarungen
                    471 ******************************************************************************!
                    472 
                    473   INTERNAL
0000 0000  0000     474 _serial 	LONG := %00000000
                    475   
                    476   INTERNAL
0004 0017           477 T_DSK_BOOT
                    478 	WORD := %0017
0006 42  4F  4F     479 	ARRAY [* BYTE] := 'BOOTING FROM HARD DISK%0D'
0009 54  49  4E  
000C 47  20  46  
000F 52  4F  4D  
0012 20  48  41  
0015 52  44  20  
0018 44  49  53  
001B 4B  0D  
001E 0014           480 T_FLP_BOOT
                    481 	WORD := %0014
0020 42  4F  4F     482 	ARRAY [* BYTE] := 'BOOTING FROM FLOPPY%0D'
0023 54  49  4E  
0026 47  20  46  
0029 52  4F  4D  
002C 20  46  4C  
002F 4F  50  50  
0032 59  0D  
0034 0019           483 T_UDOS_BOOT
                    484 	WORD := %0019
0036 42  4F  4F     485 	ARRAY [* BYTE] := 'BOOTING FROM UDOS FLOPPY%0D'
0039 54  49  4E  
003C 47  20  46  
003F 52  4F  4D  
0042 20  55  44  
0045 4F  53  20  
0048 46  4C  4F  
004B 50  50  59  
004E 0D  
0050 000F           486 T_RM_BOOT
                    487 	WORD := %000F
0052 42  4F  4F     488 	ARRAY [* BYTE] := 'BOOTING REMOTE%0D'
0055 54  49  4E  
0058 47  20  52  
005B 45  4D  4F  
005E 54  45  0D  
                    489  
                    490   CONSTANT
                    491 BOOT0_START	:= %8000	!Lade- und Startadresse fuer "boot0"!
                    492 BOOT0_FILETYP	:= %01		!binary file/keine Uebertragung des Datei-
                    493 				 descriptors!
                    494 
                    495   INTERNAL
0061 62  6F  6F     496 BOOT0_UDOS_FILENAME ARRAY [* BYTE] := 'boot0.ud%00'
0064 74  30  2E  
0067 75  64  00  
006A 62  6F  6F     497 BOOT0_RM_FILENAME  ARRAY [* BYTE] := 'boot0.rm%00'
006D 74  30  2E  
0070 72  6D  00  
                    498 
0074 0006           499 TXT_ABO
                    500 	WORD	:= 6
0076 41  42  4F     501 	ARRAY [* BYTE] := 'ABORT%0D'
0079 52  54  0D  
                    502 
                    503 
                    504 !******************************************************************************
                    505 Prozeduren
                    506 ******************************************************************************!
                    507 
                    508 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    509 PROCEDURE AUTOBOOT
                    510 automatisches Laden und Starten "boot0" von DISK (Block 0)
                    511 NMI-Routine (vor erster Terminaleingabe)
                    512 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    513 
                    514   GLOBAL
007C                515     AUTOBOOT procedure
                    516       entry
007C 5F00  0000*    517 	call	TEST_		!Hardwareeigentest!
0080 A124           518 	ld	r4, r2		!R4=0 =AUTOMATIC BOOT  /  R4=1  MANUAL BOOT!
0082 8D24           519 	test	r2
0084 E641           520 	jr	z, DSK_BOOT	!r4=0!
                    521 	
                    522 !Hardwareeigentest war fehlerhaft --> kein WEGA-Start:
                    523  NMI-Entry in PSAREA aendern, PROMT setzen und Rueckkehr in 
                    524  Kommandoeingabeschleife!
0086 4D05  0006*    525 	ld	PSA_NMI+6, #NMI_INT	!NMI_ENTRY in PSAREA:
008A 0000* 
                    526 					- nach RESET steht dort #AUTOBOOT, d.h.
                    527 					  bei NMI erfolgt Abarbeitung von
                    528 					  #AUTOBOOT
                    529 					- nach Eingabe des ersten Zeichens vom
                    530 					  Terminal (Abarbeitung von PTY_INT oder
                    531 					  KOPPEL_INT) bzw. nach Abarbeitung
                    532 					  von #AUTOBOOT wird #AUTOBOOT durch
                    533 					  #NMI_INT ersetzt, d.h. bei NMI erfolgt
                    534 					  jetzt Abarbeitung von #NMI_INT !
                    535 	
008C 4D05  0000*    536 	ld	PROMT, #'* '
0090 2A20  
0092 7C05           537 	ei	vi
0094 5E08  0000*    538 	jp	CMDLOP
0098                539  end AUTOBOOT
                    540 
                    541 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    542 PROCEDURE OS_BOOT
                    543 OS_BOOT-Routine (Monitorkommando)
                    544 manuelles BOOT von HARD DISK, FLOPPY, UDOS FLOPPY bzw. REMOTE
                    545 
                    546 Kommandoeingabe: O D/F/U/R
                    547 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    548 
                    549   GLOBAL
0098                550     OS_BOOT procedure
                    551       entry
0098 5F00  0000*    552 	call	GET_SIGN	!rl0:=naechstes Zeichen ungleich Space nach
                    553 				 einem Space im Eingabepuffer INBFF!
009C 5E06  0000*    554 	jp	z, ERROR	!CR eingegeben!
                    555 	
00A0 0A08  4444     556 	cpb	rl0, #'D'	!FROM HARD DISK ? !
00A4 E60B           557 	jr	z, OS_BOOT_DSK
00A6 0A08  4646     558 	cpb	rl0, #'F'	!FROM FLOPPY ? !
00AA E60F           559 	jr	z, OS_BOOT_FLP
00AC 0A08  5555     560 	cpb	rl0, #'U'	!FROM UDOS FLOPPY ? !
00B0 E614           561 	jr	z, OS_BOOT_UDOS
00B2 0A08  5252     562 	cpb	rl0, #'R'	!FROM REMOTE ? !
00B6 E61C           563 	jr	z, OS_BOOT_REM
00B8 5E08  0000*    564 	jp	ERROR		!nicht 'D','F','U','R' als Parameter angegeben!
                    565 
                    566 OS_BOOT_DSK:
00BC 2102  0004'    567 	ld	r2, #T_DSK_BOOT
00C0 5F00  0000*    568 	call	WR_MSG
00C4 2104  0001     569 	ld	r4, #1		!MANUEL BOOT FROM DISK!
00C8 E81F           570 	jr	DSK_BOOT
                    571 
                    572 OS_BOOT_FLP:
00CA 2102  001E'    573 	ld	r2, #T_FLP_BOOT
00CE 5F00  0000*    574 	call	WR_MSG
00D2 2104  0001     575 	ld	r4, #1		!MANUEL BOOT FROM FLOPPY!
00D6 5E08  0140'    576 	jp	FLP_BOOT
                    577 
                    578 OS_BOOT_UDOS:
00DA 2102  0034'    579 	ld	r2, #T_UDOS_BOOT
00DE 5F00  0000*    580 	call	WR_MSG
00E2 5406  0000'    581 	ldl	rr6, _serial
00E6 6105  0000*    582 	ld	r5, _numterm	!Anzahl der Terminals!
00EA 2104  0001     583 	ld	r4, #1		!MANUEL BOOT FROM UDOS FLOPPY!
00EE E849           584 	jr	UDOS_BOOT
                    585 
                    586 OS_BOOT_REM:
00F0 2102  0050'    587 	ld	r2, #T_RM_BOOT
00F4 5F00  0000*    588 	call	WR_MSG
00F8 5406  0000'    589 	ldl	rr6, _serial
00FC 6105  0000*    590 	ld	r5, _numterm	!Anzahl der Terminals!
0100 2104  0001     591 	ld	r4, #1		!MANUEL BOOT FROM REMOTE!
0104 5E08  0242'    592 	jp	RM_BOOT
0108                593     end OS_BOOT
                    594 
                    595 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    596 PROCEDURE DSK_BOOT
                    597 Laden und Starten "boot0" von DISK (Block 0)
                    598 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    599 
                    600   INTERNAL
0108                601     DSK_BOOT procedure
                    602       entry
0108 2100  4000     603 	ld	r0, #%4000
010C 7D0A           604 	ldctl	FCW, r0
010E 93F4           605 	PUSH	@R15, R4	!MANUELL OR AUTO BOOT MERKEN!
0110 2107  0001     606 	LD	R7, #1		!READ_REQUEST!
0114 2106  0000     607 	LD	R6, #0		!DRIVE NR.!
0118 2108  8000     608 	ld	r8, #%8000	!Pufferadresse - Segment 0!
011C 2109  8000     609 	ld	r9, #BOOT0_START!Pufferadresse - Offset!
0120 1404  0000     610 	LDL	RR4, #0		!BLOCKNR.!
0124 0000  
0126 210A  0200     611 	LD	R10, #%200	!BLOCKLAENGE!
012A 7F1E           612 	SC	#SC_DISK	!r2 - Rueckgabeparameter!
                    613  
012C 5406  0000'    614 	LDL	RR6, _serial
0130 6105  0000*    615 	LD	R5, _numterm	!ANZAHL DER TERMINALS!
0134 97F4           616 	POP	R4, @R15
                    617  
0136 8D24           618 	TEST	r2	       	!r2=0 --> fehlerfrei!
0138 5E0E  0000*    619 	jp	nz, ERROR
                    620 	
013C 5E08  8000     621 	jp	BOOT0_START	!"boot0" starten!
0140                622     end DSK_BOOT
                    623 
                    624 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    625 PROCEDURE FLP_BOOT
                    626 Laden und Starten "boot0" von Floppy 
                    627 (blockorientierte Diskette, Block 0, Drive 0, Floppytyp 6)
                    628 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    629 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    630 
                    631   INTERNAL
0140                632     FLP_BOOT procedure
                    633       entry
0140 4C01  0000*    634 	cpb	PTYPORT, #%02	!8-Bit-Teil aktiv und UDOS verfuegbar?!
0144 0202  
0146 5E0E  0000*    635 	jp	nz, ERROR	!nein --> Kommando nicht ausfuehrbar!
                    636 
014A 2100  4000     637 	ld	r0, #%4000
014E 7D0A           638 	ldctl	FCW, r0
0150 93F4           639 	PUSH	@R15, R4	!MANUELL BOOT MERKEN!
0152 2107  0001     640 	LD	R7, #1		!READ_REQUEST!
0156 2106  0060     641 	ld	r6, #%60	!Floppytyp 6/Drive 0!
015A 2108  8000     642 	ld	r8, #%8000	!Pufferadresse - Segment 0!
015E 2109  8000     643 	ld	r9, #BOOT0_START!Pufferadresse - Offset!
0162 1404  0000     644 	LDL	RR4, #0		!BLOCKNR.!
0166 0000  
0168 210A  0200     645 	LD	R10, #%200	!BLOCKLAENGE!
016C 7F24           646 	SC	#SC_FLOPPY	!r2 - Rueckgabeparameter!
                    647  
016E 5406  0000'    648 	LDL	RR6, _serial
0172 6105  0000*    649 	LD	R5, _numterm	!ANZAHL DER TERMINALS!
0176 97F4           650 	POP	R4, @R15
                    651  
0178 8D24           652 	TEST	r2	       	!r2=0 --> fehlerfrei!
017A 5E0E  0000*    653 	jp	nz, ERROR
                    654 	
017E 5E08  8000     655 	jp	BOOT0_START	!"boot0" starten!
0182                656     end FLP_BOOT
                    657 
                    658 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    659 PROCEDURE UDOS_BOOT
                    660 Laden und Starten  "boot0.ud" von UDOS-Floppy
                    661 (ueber 8-Bit-/16-Bit-Koppelschnittstelle)
                    662 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    663 
                    664 !rr4 und rr6 enthalten Parameter nicht benutzen!
                    665 
                    666   INTERNAL
0182                667     UDOS_BOOT procedure
                    668       entry
0182 4C01  0000*    669 	cpb	PTYPORT, #%02	!8-Bit-Teil aktiv und UDOS verfuegbar?!
0186 0202  
0188 5E0E  0000*    670 	jp	nz, ERROR	!nein --> Kommando nicht ausfuehrbar!
                    671 
018C 4D08  0000*    672 	clr	COUNT_UDOS
0190 4D08  0000*    673 	clr	INPTR_UDOS
0194 4D08  0000*    674 	clr	OUTPTR_UDOS
                    675 
                    676 !Startmeldung an 8-Bit-Teil senden (Datenbyte: "S")!
0198 C853           677 	ldb	rl0, #'S'	!Datenbyte: 8-Bit-Teil soll Datei senden!
019A 7F22           678 	sc	#SC_TYWR_UDOS_INT
019C 7F20           679 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    680 !Ausgabe Filetyp an 8-Bit-Teil! 
019E C801           681 	ldb	rl0, #BOOT0_FILETYP
01A0 7F22           682 	sc	#SC_TYWR_UDOS_INT
01A2 7F20           683 	sc	#SC_TYRD_UDOS_INT	!acknowledge!
                    684 !Ausgabe Dateinamen an 8-Bit-Teil!
01A4 C10A           685 	ldb	rh1, #10	!retries!
                    686 flpo0:
01A6 C900           687 	ldb	rl1, #0		!Checksumme init!
01A8 2108  0061'    688 	ld	r8, #BOOT0_UDOS_FILENAME
01AC C802           689 	ldb	rl0, #STX	!Start of Text!
01AE 7F22           690 	sc	#SC_TYWR_UDOS_INT
                    691 flpo1:
01B0 2088           692 	ldb	rl0 ,@r8	!Zeichen von filename!
01B2 A980           693 	inc	r8, #1
01B4 0A08  0000     694 	cpb	rl0, #0		!ende filename ?!
01B8 E603           695 	jr	z, flpo2	!ja!
01BA 8889           696 	xorb	rl1, rl0	!Checksumme berechnen!
01BC 7F22           697 	sc	#SC_TYWR_UDOS_INT
01BE E8F8           698 	jr	flpo1
                    699 flpo2:
01C0 C803           700 	ldb	rl0, #ETX	!end of text!
01C2 7F22           701 	sc	#SC_TYWR_UDOS_INT
01C4 AC98           702 	exb	rl0, rl1
01C6 7F22           703 	sc	#SC_TYWR_UDOS_INT	!Checksumme ausgeben!
01C8 7F20           704 	sc	#SC_TYRD_UDOS_INT	!Warten auf Quittung!
01CA A2B7           705 	resb	rl3, #7
01CC 0A0B  0606     706 	cpb	rl3, #ACK
01D0 E60B           707 	jr	z, flpread	!filename richtig uebertragen
                    708 			 	 file vorhanden!
01D2 0A0B  1818     709 	cpb	rl3, #CAN	!Abbrechen ?!
01D6 E601           710 	jr	z, flperror
01D8 F11A           711 	dbjnz	rh1, flpo0	!naechster Versuch!
                    712 !Uebertragungsfehler! 
                    713 flperror:
01DA 2102  0074'    714 	ld	r2, #TXT_ABO
01DE 7F0C           715 	sc	#SC_WR_MSG	!Textausgabe!
01E0 C818           716 	ldb	rl0, #CAN	!Abbruch senden!
01E2 7F22           717 	sc	#SC_TYWR_UDOS_INT
01E4 7F20           718 	sc	#SC_TYRD_UDOS_INT
01E6 9E08           719 	ret	
                    720 
                    721 !Einlesen aller Bloecke mit den Daten der Datei! 
                    722 flpread:
01E8 2109  8000     723 	ld	r9, #BOOT0_START	!Speicheranfangsadresse fuer "boot0"!
                    724 flpread1:			!Schleife: Lesen eines Blockes!
01EC C10A           725 	ldb	rh1, #10	!retries!
                    726 flpr0:				!Schleife: Wdhl. des Lesens eines Blockes!
01EE C900           727 	ldb	rl1, #0		!Checksumme init!
01F0 A198           728 	ld	r8, r9		!Buffer Pointer retten!
01F2 7F20           729 	sc	#SC_TYRD_UDOS_INT
01F4 A2B7           730 	resb	rl3, #7
01F6 0A0B  0404     731 	cpb	rl3, #EOT	!Ende der Uebertragung?!
01FA EE03           732 	jr	nz, flpr01	!nein!
01FC 7F20           733 	sc	#SC_TYRD_UDOS_INT	!noch 1 Zeichen im Puffer!
01FE 5E08  8000     734 	jp	BOOT0_START	!file geladen Sprung zum boot0!
                    735 flpr01:
0202 0A0B  1818     736 	cpb	rl3, #CAN
0206 E6E9           737 	jr	z, flperror	!Abbruch von 8-Bit-Teil!
0208 0A0B  0202     738 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
020C EE09           739 	jr	nz, flpr2	!warten auf ETX und Uebertragung wiederholen!
020E 7F20           740 	sc	#SC_TYRD_UDOS_INT
0210 A0B2           741 	ldb	rh2, rl3
0212 7F20           742 	sc	#SC_TYRD_UDOS_INT
0214 A0BA           743 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    744 flpr1:				!Scheife: Eingabe aller Daten eines Blockes!
0216 7F20           745 	sc	#SC_TYRD_UDOS_INT	!Daten lesen!
0218 2E9B           746 	ldb	@r9, rl3	!in Buffer!
021A A990           747 	inc	r9, #1
021C 88B9           748 	xorb	rl1, rl3	!Checksumme berechnen!
021E F285           749 	djnz	r2, flpr1
                    750 flpr2:				!Schleife: Warten auf ETX!
0220 7F20           751 	sc	#SC_TYRD_UDOS_INT
0222 A2B7           752 	resb	rl3, #7
0224 0A0B  0303     753 	cpb	rl3, #ETX
0228 EEFB           754 	jr	nz, flpr2
                    755  
022A 7F20           756 	sc	#SC_TYRD_UDOS_INT	!Checksumme!
022C 8A9B           757 	cpb	rl3, rl1	!uebertragene = berechnete ?!
022E EE03           758 	jr	nz, flpr3	!Fehler!
                    759  
0230 C806           760 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
0232 7F22           761 	sc	#SC_TYWR_UDOS_INT
0234 E8DB           762 	jr	flpread1	!und naechsten Block einlesen!
                    763 flpr3:
0236 AA10           764 	decb	rh1, #1
0238 E6D0           765 	jr	z, flperror	!Abbruch!
                    766  
023A A189           767 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
023C C815           768 	ldb	rl0, #NAK	!n mal wiederholen!
023E 7F22           769 	sc	#SC_TYWR_UDOS_INT
0240 E8D6           770 	jr	flpr0		!Wiederholung der Blockuebertragung!
0242                771     end UDOS_BOOT
                    772 
                    773 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    774 PROCEDURE RM_BOOT
                    775 Laden und Starten "boot0.rm" ueber "remote" des lokalen Systems
                    776 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    777 
                    778 !rr4 und rr6 enthalten Parameter nicht benutzen!
                    779 
                    780   INTERNAL
0242                781     RM_BOOT procedure
                    782       entry
0242 6400  0000*    783 	setb	FLAG0, #0	!Abschalten xon xoff!
                    784 
                    785 !Startmeldung (SOH, ESC, 'S') an local senden!
0246 BD01           786 	ldk	r0, #SOH	!Kommando Send file an local!
0248 7F06           787 	sc	#SC_TYWR
024A C81B           788 	ldb	rl0, #ESC
024C 7F06           789 	sc	#SC_TYWR
024E C853           790 	ldb	rl0, #'S'
0250 7F06           791 	sc	#SC_TYWR
0252 7F04           792 	sc	#SC_TYRD	!acknowledge von local!
                    793 !Ausgabe Filetyp an local! 
0254 C801           794 	ldb	rl0, #BOOT0_FILETYP
0256 7F06           795 	sc	#SC_TYWR
0258 7F04           796 	sc	#SC_TYRD	!acknowledge von local!
                    797 !Ausgabe Dateinamen an local! 
025A C10A           798 	ldb	rh1, #10	!retries!
                    799 rmo0:
025C C900           800 	ldb	rl1, #0		!Checksumme init!
025E 2108  006A'    801 	ld	r8, #BOOT0_RM_FILENAME
0262 C802           802 	ldb	rl0, #STX	!Start of Text!
0264 7F06           803 	sc	#SC_TYWR
                    804 rmo1:
0266 2088           805 	ldb	rl0, @r8	!Zeichen von filename!
0268 A980           806 	inc	r8, #1
026A 0A08  0000     807 	cpb	rl0, #0		!ende filename ?!
026E E603           808 	jr	z, rmo2		!ja!
0270 8889           809 	xorb	rl1, rl0	!Checksumme berechnen!
0272 7F06           810 	sc	#SC_TYWR
0274 E8F8           811 	jr	rmo1
                    812 rmo2:
0276 C803           813 	ldb	rl0, #ETX	!end of text!
0278 7F06           814 	sc	#SC_TYWR
027A AC98           815 	exb	rl0, rl1
027C 7F06           816 	sc	#SC_TYWR	!Checksumme ausgeben!
027E 7F04           817 	sc	#SC_TYRD	!Warten auf Quittung!
0280 A2B7           818 	resb	rl3, #7
0282 0A0B  0606     819 	cpb	rl3, #ACK
0286 E60D           820 	jr	z, rmread	!filename richtig uebertragen
                    821 			 	 file vorhanden!
0288 0A0B  1818     822 	cpb	rl3, #CAN	!Abbrechen ?!
028C E601           823 	jr	z, rmerror
028E F11A           824 	dbjnz	rh1, rmo0	!naechster Versuch!
                    825 !Uebertragungsfehler! 
                    826 rmerror:
0290 2102  0074'    827 	ld	r2, #TXT_ABO
0294 7F0C           828 	sc	#SC_WR_MSG	!Textausgabe!
0296 C818           829 	ldb	rl0, #CAN	!Abbruch senden!
0298 7F06           830 	sc	#SC_TYWR
029A 7F04           831 	sc	#SC_TYRD
029C 6200  0000*    832 	resb	FLAG0, #0
02A0 9E08           833 	ret
                    834 
                    835 !Einlesen aller Bloecke mit den Daten der Datei! 
                    836 rmread:
02A2 2109  8000     837 	ld	r9, #BOOT0_START	!Speicheranfangsadresse fuer "boot0"!
                    838 rmread1:			!Schleife: Lesen eines Blockes!
02A6 C10A           839 	ldb	rh1, #10	!retries!
                    840 rmr0:				!Schleife: Wdhl. des Lesens eines Blockes!
02A8 C900           841 	ldb	rl1, #0		!Checksumme init!
02AA A198           842 	ld	r8, r9		!Buffer Pointer retten!
02AC 7F04           843 	sc	#SC_TYRD
02AE A2B7           844 	resb	rl3, #7
02B0 0A0B  0404     845 	cpb	rl3, #EOT	!Ende der Uebertragung?!
02B4 EE05           846 	jr	nz, rmr01	!nein!
02B6 7F04           847 	sc	#SC_TYRD	!noch 1 Zeichen im Puffer!
02B8 6200  0000*    848 	resb	FLAG0, #0
02BC 5E08  8000     849 	jp	BOOT0_START	!file geladen Sprung zum boot0!
                    850 rmr01:
02C0 0A0B  1818     851 	cpb	rl3, #CAN
02C4 E6E5           852 	jr	z,rmerror	!local gibt Abbruch!
02C6 0A0B  0202     853 	cpb	rl3, #STX	!Start of text muss 1.Zeichen sein!
02CA EE09           854 	jr	nz, rmr2	!warten auf ETX und Uebertragung wiederholen!
02CC 7F04           855 	sc	#SC_TYRD
02CE A0B2           856 	ldb	rh2, rl3
02D0 7F04           857 	sc	#SC_TYRD
02D2 A0BA           858 	ldb	rl2, rl3	!r2 := Laenge des Blockes!
                    859 rmr1:				!Schleife: Eingabe aller Daten eines Blockes!
02D4 7F04           860 	sc	#SC_TYRD	!Daten lesen!
02D6 2E9B           861 	ldb	@r9, rl3	!in Buffer!
02D8 A990           862 	inc	r9, #1
02DA 88B9           863 	xorb	rl1, rl3	!Checksumme berechnen!
02DC F285           864 	djnz	r2, rmr1
                    865 rmr2:
02DE 7F04           866 	sc	#SC_TYRD	!warten auf ETX!
02E0 A2B7           867 	resb	rl3, #7
02E2 0A0B  0303     868 	cpb	rl3, #ETX
02E6 EEFB           869 	jr	nz, rmr2
                    870  
02E8 7F04           871 	sc	#SC_TYRD	!Checksumme!
02EA 8A9B           872 	cpb	rl3, rl1	!uebertragene = berechnete ?!
02EC EE03           873 	jr	nz, rmr3	!Fehler!
                    874  
02EE C806           875 	ldb	rl0, #ACK	!richtig uebertragen Qittung ok geben!
02F0 7F06           876 	sc	#SC_TYWR
02F2 E8D9           877 	jr	rmread1		!und naechsten Block einlesen!
                    878 rmr3:
02F4 AA10           879 	decb	rh1, #1
02F6 E6CC           880 	jr	z, rmerror	!Abbruch!
                    881  
02F8 A189           882 	ld	r9, r8		!Buffer Pointer auf Anfang zurueck!
02FA C815           883 	ldb	rl0, #NAK	!n mal wiederholen!
02FC 7F06           884 	sc	#SC_TYWR
02FE E8D4           885 	jr	rmr0
0300                886     end RM_BOOT
                    887 end p_boot

   0 errors
Assembly complete
