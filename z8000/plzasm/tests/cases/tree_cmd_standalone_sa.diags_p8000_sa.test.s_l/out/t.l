

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1987/88
                      5 	P8000			Modul: sa.test (p_test)
                      6 
                      7 	Bearbeiter:	J. Zabel, J.Kubisch, M.Klatte
                      8 	Datum:		1/87 12/87 11/88 7/89
                      9 	Version:	1.2
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 !==============================================================================
                     15 Inhaltsuebersicht Modul sa.test
                     16 ------------------------------
                     17 Dieser Modul umfasst die U8000-Hardwareeigentestprogramme.
                     18 
                     19 Prozeduren
                     20 ----------
                     21 _TEST_
                     22 RAM_TEST_SEG0
                     23 MMU_TEST
                     24 RAM_TEST_SEG
                     25 PRIVINSTR_TRAP
                     26 SEGMENT_TRAP
                     27 CODE_TRAP
                     28 CLR_CTL_REG
                     29 LD_SDR
                     30 RD_SDR
                     31 LD_3SDR
                     32 SEGMENT_TRAP_TEST
                     33 BY_WO_CMP
                     34 FAT_ERR
                     35 WR_TESTNR
                     36 WR_2SP
                     37 WR_2BS
                     38 MSG_ERROR
                     39 _MSG_MAXSEG
                     40 CRC_TEST
                     41 PIO_TEST1
                     42 PIO_ISR
                     43 CTC_TEST1
                     44 CTC_TEST2
                     45 CTC_TEST3
                     46 CTC_INIT
                     47 CTC_ISR
                     48 SIO_TEST1
                     49 SIO0_A_TEST2
                     50 SIO0_B_TEST2
                     51 SIO1_A_TEST2
                     52 SIO1_B_TEST2
                     53 SIO_INIT
                     54 SIO_ISR
                     55 ==============================================================================!
                     56 
                     57 
                     58 satest module
                     59 
                     60 
                     61 !anfang prom.include!
                     62 !******************************************************************************
                     63 allgemeine Vereinbarungen (Stand: 12.12.1986)
                     64 ******************************************************************************!
                     65 
                     66 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     67 externe Prozeduren und Marken
                     68 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     69 
                     70   EXTERNAL
                     71 INIT_CTC0_0		procedure		!Modul p_init!
                     72 INIT_CTC0_1		procedure		!Modul p_init!
                     73 INIT_SIO0_A		procedure		!Modul p_init!
                     74 INIT_SIO0_B		procedure		!Modul p_init!
                     75 CMDLOP			procedure		!Modul p_init!
                     76 ERROR			procedure		!Modul p_init!
                     77 NMI_INT			procedure		!Modul p_init!
                     78 
                     79 PTY_INT			procedure		!Modul p_term!
                     80 PTY_ERR			procedure		!Modul p_term!
                     81 KOPPEL_INT		procedure		!Modul p_term!
                     82 INCPTR			procedure		!Modul p_term!
                     83 TYRD			procedure		!Modul p_term!
                     84 TYWR			procedure		!Modul p_term!
                     85 TYRD_UDOS_INT		procedure		!Modul p_term!
                     86 TYRD_UDOS_POL		procedure		!Modul p_term!
                     87 TYWR_UDOS_INT		procedure		!Modul p_term!
                     88 TYWR_UDOS_POL		procedure		!Modul p_term!
                     89 TYWR_KOPPEL_INT		procedure		!Modul p_term!
                     90 TYWR_KOPPEL_POL		procedure		!Modul p_term!
                     91 KP_OUTB			procedure		!Modul p_term!
                     92 KP_INB			procedure		!Modul p_term!
                     93 RD_LINE_BFF		procedure		!Modul p_term!
                     94 RD_LINE_INBFF		procedure		!Modul p_term!
                     95 WR_CRLF			procedure		!Modul p_term!
                     96 WR_MSG			procedure		!Modul p_term!
                     97 WR_OUTBFF_CR		procedure		!Modul p_term!
                     98 WR_OUTBFF		procedure		!Modul p_term!
                     99 HTOB			procedure		!Modul p_term!
                    100 BTOH16			procedure		!Modul p_term!
                    101 BTOH8			procedure		!Modul p_term!
                    102 GET_CHR			procedure		!Modul p_term!
                    103 GET_SIGN		procedure		!Modul p_term!
                    104 GET_SIGNW		procedure		!Modul p_term!
                    105 GET_SGNR		procedure		!Modul p_term!
                    106 GET_HEXZ		procedure		!Modul p_term!
                    107 GET_ADR			procedure		!Modul p_term!
                    108 GET_PAR			procedure		!Modul p_term!
                    109 RD_DATA			procedure		!Modul p_term!
                    110 GET_DATA		procedure		!Modul p_term!
                    111 WR_R5_RDDATA		procedure		!Modul p_term!
                    112 WR_OBF_RDDATA		procedure		!Modul p_term!
                    113 PUT_CHR			procedure		!Modul p_term!
                    114 PUT_3C			procedure		!Modul p_term!
                    115 PUT_2CHR		procedure		!Modul p_term!
                    116 PUT_SEGNR		procedure		!Modul p_term!
                    117 PUT_SGNR		procedure		!Modul p_term!
                    118 
                    119 DISPLAY			procedure		!Modul p_comm!
                    120 COMPARE			procedure		!Modul p_comm!
                    121 FILL			procedure		!Modul p_comm!
                    122 MOVE			procedure		!Modul p_comm!
                    123 PORT_READ		procedure		!Modul p_comm!
                    124 PORT_WRITE		procedure		!Modul p_comm!
                    125 PORT_READ_SPECIAL	procedure		!Modul p_comm!
                    126 PORT_WRITE_SPECIAL	procedure		!Modul p_comm!
                    127 HARD_DISK_READ		procedure		!Modul p_comm!
                    128 HARD_DISK_WRITE		procedure		!Modul p_comm!
                    129 FLOPPY_FORMAT		procedure		!Modul p_comm!
                    130 FLOPPY_READ		procedure		!Modul p_comm!
                    131 FLOPPY_WRITE		procedure		!Modul p_comm!
                    132 
                    133 REGISTER		procedure		!Modul p_brk!
                    134 SAVREG			procedure		!Modul p_brk!
                    135 BREAK			procedure		!Modul p_brk!
                    136 GO			procedure		!Modul p_brk!
                    137 GO_NXT			procedure		!Modul p_brk!
                    138 NEXT			procedure		!Modul p_brk!
                    139 RETI_CTC0_3		procedure		!Modul p_brk!
                    140 
                    141 
                    142 GET			procedure		!Modul p_gesa!
                    143 SAVE			procedure		!Modul p_gesa!
                    144 QUIT8			procedure		!Modul p_gesa!
                    145 QUIT8_RESET		procedure		!Modul p_gesa!
                    146 FLOPPY			procedure		!Modul p.gesa!
                    147 RM_GET			procedure		!Modul p_gesa!
                    148 RM_SAVE			procedure		!Modul p_gesa!
                    149 RM_QUIT			procedure		!Modul p_gesa!
                    150 
                    151 OS_BOOT			procedure		!Modul p_boot!
                    152 AUTOBOOT		procedure		!Modul p_boot!
                    153 
                    154 DISK			procedure		!Modul p_disk!
                    155 wdc			procedure		!Modul wdc   !
                    156 
                    157 QUIT			procedure		!Modul p_ldsd!
                    158 LOAD			procedure		!Modul p_ldsd!
                    159 MCZ_INT			procedure		!Modul p_ldsd!
                    160 MCZ_ERR			procedure		!Modul p_ldsd!
                    161 TYWR_MCZ		procedure		!Modul p_ldsd!
                    162 WOCF_MCZ		procedure		!Modul p_ldsd!
                    163 SEND			procedure		!Modul p_ldsd!
                    164 
                    165 
                    166 ! Werte aus dem Arbeitsspeicher (Modul p_ram) !
                    167 
                    168   EXTERNAL
                    169 RAM_ANF		ARRAY [%10 WORD]
                    170 NSP_OFF		WORD
                    171 		ARRAY [%3F WORD]	!Stackbereich!
                    172 STACK		WORD
                    173 		ARRAY [4 WORD]
                    174 _numterm	WORD 			!Anzahl der Terminals!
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
                    235 !Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)!
                    236 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    237 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
                    238 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
                    239 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
                    240 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
                    241 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
                    242 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
                    243 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
                    244 ERR_CNT		WORD	!Fehlerzaehler!
                    245 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
                    246 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
                    247 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    248 		                 (%0000-->nein / %FFFF-->ja)!
                    249 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    250 			 Fehlerzeile (Prozedur MSG_ERROR)!
                    251 REM_WDC2	WORD	!Speicherplatz fuer rueckgelesenen Datenwert!
                    252 REM_WDC1	WORD	!Speicherplatz fuer Testdatenwert!
                    253 REM_MMU1	WORD
                    254 REM_MMU2	WORD
                    255 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    256 		ARRAY [%36 WORD] !unbenutzt!
                    257 !Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber!
                    258 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    259 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
                    260 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    261 					 (naechster freier Platz)!
                    262 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    263 			 		 naechstes auszulesende Zeichen)!
                    264 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    265 					 gesteuerte Eingabe bei Dateitransfer
                    266 					 von/zu UDOS bzw. Blocktransfer!
                    267 
                    268 
                    269 ! System Calls !
                    270 
                    271   CONSTANT
                    272 SC_SEGV			:= %01		!Modul p.term!
                    273 SC_NSEGV		:= %02		!Modul p.term!
                    274 SC_TYRD			:= %04		!Modul p.term!
                    275 SC_TYWR			:= %06		!Modul p.term!
                    276 SC_RD_LINE_BFF		:= %08		!Modul p.term!
                    277 SC_WR_CRLF		:= %0A		!Modul p.term!
                    278 SC_WR_MSG		:= %0C		!Modul p.term!
                    279 SC_BTOH16		:= %0E		!Modul p.term!
                    280 SC_WR_OUTBFF_CR		:= %10		!Modul p.term!
                    281 SC_BTOH8		:= %12		!Modul p.term!
                    282 SC_PUT_SEGNR		:= %14		!Modul p.term!
                    283 SC_PUT_CHR		:= %16		!Modul p.term!
                    284 SC_WOCF_MCZ		:= %18		!Modul p.ldsd!
                    285 SC_TYWR_MCZ		:= %1A		!Modul p.ldsd!
                    286 SC_CMDLOP		:= %1C		!Modul p.init!
                    287 SC_DISK			:= %1E		!Modul p.disk!
                    288 SC_TYRD_UDOS_INT	:= %20		!Modul p.term!
                    289 SC_TYWR_UDOS_INT	:= %22		!Modul p.term!
                    290 SC_FLOPPY		:= %24		!Modul p.gesa!
                    291 SC_WR_OUTBFF		:= %26		!Modul p.term!
                    292 
                    293 ! Program Status Area (initialisiert bei Systemstart) !
                    294 
                    295   CONSTANT
                    296 PTYPORT			:= %40AC
                    297 
                    298 PSAREA			:= %4400	
                    299 !		                    ID    FCW   PCSEG PCOFF!
                    300 	       !ARRAY [4 WORD]  := [%0000 %0000 %0000 %0000]
                    301 		               RESERVED!
                    302 	       !ARRAY [4 WORD]  := [%0000 %4000 %8000 VI_ERR] 
                    303 		               UNIMLEMENTED INSTRUCTIONS!
                    304 	       !ARRAY [4 WORD]  := [%0000 %4000 %8000 VI_ERR] 
                    305 		               PRIVILEGED INSTRUCTIONS!
                    306 	       !ARRAY [4 WORD]  := [%0000 %C000 %8000 SC_ENTRY]
                    307 		               SYSTEM_CALL INSTRUCTIONS!
                    308 	       !ARRAY [4 WORD]  := [%0000 %4000 %8000 MMU_ERR] 
                    309 		               SEGMENT TRAP!
                    310 PSA_NMI			:= %4428 	
                    311 	       !ARRAY [4 WORD]  := [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    312 		               NONMASKABLE INTERRUPT
                    313 		               (AUTOBOOT vor erster Terminaleingabe;
                    314 		                NMI_INT nach erster Terminaleingabe)!
                    315                !ARRAY [4 WORD]  := [%0000 %4000 %8000 VI_ERR] 
                    316 		               NONVECTORED INTERRUPT!
                    317 
                    318 ! VECTORED INTERRUPT!
                    319 
                    320                !ARRAY [2 WORD]  := [%0000 %4000] 
                    321 		               VECTORED INTERRUPT (ID, FCW)!
                    322 
                    323 ! VI - Sprung-Tabelle (128 Eintraege) !
                    324 !		                    SEG   OFFSET!
                    325 
                    326 !CTC0!
                    327 VI_CTC0_0		:= %443C
                    328 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    329 VI_CTC0_1		:= %4440
                    330 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    331 VI_CTC0_2		:= %4444
                    332 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    333 VI_CTC0_3		:= %4448	
                    334 	       !ARRAY [2 WORD]  := [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    335 		               fuer GO bzw. NEXT!
                    336 
                    337 !PIO1!
                    338 VI_PIO1_B		:= %444C
                    339 	       !ARRAY [2 WORD]  := [%8000 KOPPEL_INT]
                    340 		               VI Zeichen empfangen (von Koppelschnittstelle)!
                    341 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    342                !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    343 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    344 
                    345 !SIO0!
                    346 VI_SIO0_B		:= %445C
                    347        	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    348 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    349 	       !ARRAY [2 WORD]  := [%8000 PTY_INT]
                    350 		               VI Zeichen empfangen (fuer Terminaleingabe)!
                    351 	       !ARRAY [2 WORD]  := [%8000 PTY_ERR]
                    352 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    353 VI_SIO0_A		:= %446C
                    354        	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    355 	       !ARRAY [2 WORD]  := [%8000 VI_ERR] !
                    356 	       !ARRAY [2 WORD]  := [%8000 MCZ_INT]
                    357 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
                    358 	       !ARRAY [2 WORD]  := [%8000 MCZ_ERR]
                    359 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    360 
                    361 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
                    362 VI_TAB_REST		:= %447C
                    363                !ARRAY [224 WORD]  := [%8000 VI_ERR] !
                    364  
                    365 ! Adressvereinbarungen fuer EPROM-Test !
                    366    CONSTANT
                    367 MON16_1H		:= %3FF0
                    368 N_MON16_1H		:= %3FF2
                    369 MON16_1L		:= %3FF4
                    370 N_MON16_1L		:= %3FF6
                    371 MON16_2H		:= %3FF8
                    372 N_MON16_2H		:= %3FFA
                    373 MON16_2L		:= %3FFC
                    374 N_MON16_2L		:= %3FFE
                    375 
                    376 ! spezielle ASCII-Zeichen !
                    377 
                    378   CONSTANT
                    379 SOH	:= %01
                    380 STX	:= %02
                    381 ETX	:= %03
                    382 EOT	:= %04
                    383 ACK	:= %06
                    384 BEL	:= %07
                    385 BS	:= %08
                    386 LF	:= %0A
                    387 CR	:= %0D
                    388 NAK	:= %15
                    389 CAN	:= %18
                    390 ESC	:= %1B
                    391 
                    392 ! Hardwareadressen !
                    393 
                    394   CONSTANT
                    395 
                    396 !8-Bit-Teil!
                    397 
                    398 SIO0D_B_8	:= %26	!SIO fuer Terminal!
                    399 SIO0C_B_8	:= %27
                    400 
                    401 !16-Bit-Teil!
                    402 
                    403 SIO0	:= %FF81	!Kanal A (XB1/TTY4): LOAD/SEND/QUIT;
                    404 			 Kanal B (XB2/TTY5): Terminal, wenn 8-Bit-Teil inaktiv!
                    405 SIO0D_A	:= SIO0 + 0
                    406 SIO0D_B	:= SIO0 + 2
                    407 SIO0C_A	:= SIO0 + 4
                    408 SIO0C_B	:= SIO0 + 6
                    409 
                    410 SIO1	:= %FF89	!Kanal A (XB3/TTY6): unbenutzt
                    411 			 Kanal B (XB4/TTY7): unbenutzt!
                    412 SIO1D_A	:= SIO1 + 0
                    413 SIO1D_B	:= SIO1 + 2
                    414 SIO1C_A	:= SIO1 + 4
                    415 SIO1C_B	:= SIO1 + 6
                    416 
                    417 PIO0	:= %FF91	!Koppel-PIO zum 8-Bit-Teil 
                    418 			 fuer Terminal und Kommandos "GE", "S", 
                    419 			 "Q", "QRES", "O U" und Floppytreiber
                    420 			 Kanal A: Datenausgabe
                    421 			 Kanal B: Statusausgabe/Steuerport!
                    422 PIO0D_A	:= PIO0 + 0
                    423 PIO0D_B	:= PIO0 + 2
                    424 PIO0C_A	:= PIO0 + 4
                    425 PIO0C_B	:= PIO0 + 6
                    426 
                    427 PIO1	:= %FF99	!Koppel-PIO zum 8-Bit-Teil
                    428 			 fuer Terminal und Kommandos "GE", "S",
                    429 			 "Q", "QRES", "O U" und Floppytreiber
                    430                          Kanal A: Dateneingabe
                    431 			 Kanal B: Statuseingabe/Steuerport!
                    432 PIO1D_A	:= PIO1 + 0
                    433 PIO1D_B	:= PIO1 + 2
                    434 PIO1C_A	:= PIO1 + 4
                    435 PIO1C_B	:= PIO1 + 6
                    436 
                    437 PIO2	:= %FFA1	!(XB5): Winchester
                    438                          Kanal A: Datenein-/-ausgabe; Kanal B: Steuerport!
                    439 PIO2D_A	:= PIO2 + 0
                    440 PIO2D_B	:= PIO2 + 2
                    441 PIO2C_A	:= PIO2 + 4
                    442 PIO2C_B	:= PIO2 + 6
                    443 
                    444 CTC0	:= %FFA9
                    445 CTC0_0	:= CTC0 + 0	! Baud 0 - SIO0, Kanal A!
                    446 CTC0_1	:= CTC0 + 2	! Baud 1 - SIO0, Kanal B!
                    447 CTC0_2	:= CTC0 + 4 	! Baud 2 - SIO1, Kanal A!
                    448 CTC0_3	:= CTC0 + 6	! Next !
                    449 
                    450 CTC1	:= %FFB1
                    451 CTC1_0	:= CTC1 + 0	! Baud 3 - SIO1, Kanal B!
                    452 CTC1_1	:= CTC1 + 2
                    453 CTC1_2	:= CTC1 + 4
                    454 CTC1_3	:= CTC1 + 6
                    455 
                    456 S_BNK	:= %FFC1	!SWITCH-BANK:
                    457 			 Bit0-3 Ausgabebits; Bit4-7 Eingabebits (DIL-Schalter):
                    458 			 Bit 0: =0 - Monitor PROM+RAM einschalten
                    459 				=1 - Monitor PROM+RAM ausschalten
                    460 			 Bit 1: =0 - MMU's ausschalten; =1 - MMU's einschalten
                    461 			 Bit 2: Seg. Usr.
                    462 			 Bit 3: =0 - Clear Parity
                    463 			 Bit 5,4: Baudrate Terminal (unbenutzt)
                    464 			 Bit 7,6: Autoboot Device (unbenutzt)!
                    465 
                    466 SBREAK	:= %FFC9	!System Break Register!
                    467 NBREAK	:= %FFD1	!Normal Break Register!
                    468 RETI_P	:= %FFE1	!RETI-Port fuer Schaltkreise des U800-Systems!
                    469 
                    470 ALL_MMU	  := %F0
                    471 STACK_MMU := %F6
                    472 DATA_MMU  := %FA
                    473 CODE_MMU  := %FC
                    474 
                    475 !
                    476 Moegliche Statusausgaben an 8-Bit-Teil von 16-Bit-Teil 
                    477 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO0_B)
                    478 (INT8-Bit jeweils = 0)
                    479 !
                    480 
                    481   CONSTANT
                    482 STAT8_ENDE	:= %00	!Ende eines Write-Requests!
                    483 STAT8_READ	:= %02	!Read-Request an einen Peripheriebaustein 8-Bit-Teil!
                    484 STAT8_WRITE	:= %04	!Write-Request an einen Peripheriebaustein 8-Bit-Teil!
                    485 
                    486 STAT8_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    487 			 bzw. eines Blocktransfers von/zu UDOS!
                    488 STAT8_QUIT	:= %1E	!Rueckkehr zum 8-Bit-Teil (Datenbyte "Q" oder "R")!
                    489 
                    490 !
                    491 Moegliche Statuseingaben von 8-Bit-Teil an 16-Bit-Teil 
                    492 fuer 8-Bit-/16-Bit-Koppelschnittstelle (PIO1_B)
                    493 (INT16-Bit jeweils = 0)
                    494 !
                    495 
                    496   CONSTANT
                    497 STAT16_ENDE	:= %00	!Beantwortung eines Read-Requests!
                    498 
                    499 STAT16_SIO0_B_R	:= %04	!REC INT (SIO0_B-Empfaengerinterrupt)!
                    500 STAT16_SIO0_B_X	:= %24	!TRANS INT (SIO0_B-Interrupt Sendepuffer leer)!
                    501 STAT16_SIO0_B_E	:= %44	!EXT STAT INT (SIO0_B-Externer-Statusinterrupt)!
                    502 STAT16_SIO0_B_S	:= %64	!SPEC REC INT (SIO0_B-Interrupt Empfangssonderfall)!
                    503 
                    504 STAT16_UDOS	:= %10	!Datenbyte ist Bestandteil eines Dateitransfers
                    505 			 bzw. eines Blocktransfers von/zu UDOS!
                    506 !ende prom.include!
                    507 
                    508 ! modulspezifische Vereinbarungen !
                    509 
                    510 !++++++++++++
                    511 SIO-Kommandos
                    512 ++++++++++++!
                    513  
                    514 !Command Identifiers and Values
                    515 Includes all control bytes for asynchronous and synchronous I/O !
                    516  
                    517   CONSTANT
                    518 !WR0 Commands!
                    519 SIO_R0	:=	%00	!SIO register pointers!
                    520 SIO_R1	:=	%01
                    521 SIO_R2	:=	%02
                    522 SIO_R3	:=	%03
                    523 SIO_R4	:=	%04
                    524 SIO_R5	:=	%05
                    525 !SIO_R6	:=	%06!
                    526 !SIO_R7	:=	%07!
                    527  
                    528 !COMM0	:=	%00!	!Null Code!
                    529 !COMM1	:=	%08!	!Send Abort (SDLC)!
                    530 COMM2	:=	%10	!Reset Ext/Stat Int!
                    531 COMM3	:=	%18	!Channel Reset!
                    532 !COMM4	:=	%20!	!Enable Int On Next Rx Char!
                    533 !COMM5	:=	%28!	!Reset Tx Int Pending!
                    534 !COMM6	:=	%30!	!Error Reset!
                    535  
                    536 RFI	:=	%38	!Return from Int!
                    537 !RRCC	:=	%40!	!Reset Rx CRC Checker!
                    538 !RTCG	:=	%80!	!Reset Tx CRC Generator!
                    539 !RTUEL	:=	%C0!	!Reset Tx Under/EOM Latch!
                    540  
                    541 !WR1 Commands!
                    542 !WAIT	:=	%00!	!Wait function!
                    543 DRCVRI	:=	%00	!Disable Receive Interrupts!
                    544 !EXTIE	:=	%01!	!External interrupt enable!
                    545 XMTRIE	:=	%02	!Transmit Int Enable!
                    546 SAVECT	:=	%04	!Status affects vector!
                    547 !FIRSTC	:=	%08!	!Rx interrupt on first character!
                    548 !PAVECT	:=	%10!	!Rx interrupt on all characters!
                    549 			!(parity affects vector)!
                    550 PDAVCT	:=	%18	!Rx interrupt on all characters!
                    551 			!(parity doesn't affect vector)!
                    552 !WRONRT	:=	%20!	!Wait/ready on receive!
                    553 !RDY	:=	%40!	!Ready function!
                    554 !WRDYEN	:=	%80!	!Wait/Ready enable!
                    555  
                    556 !WR2 Commands!
                    557 !IV	:=	%00!
                    558  
                    559 !WR3 Commands!
                    560 !B5	:=	%00!	!Receive 5 bits/character!
                    561 !RENABLE :=	%01!	!Receiver enable!
                    562 !SCLINH	:=	%02!	!Sync character load inhibit!
                    563 !ADSRCH	:=	%04!	!Address search mode!
                    564 !RCRCEN	:=	%08!	!Receive CRC enable!
                    565 !HUNT	:=	%10!	!Enter hunt mode!
                    566 !AUTOEN	:=	%20!	!Auto enable!
                    567 !B7	:=	%40!	!Receive 7 bits/character!
                    568 !B6	:=	%80!	!Receive 6 bits/character!
                    569 !B8	:=	%C0!	!Receive 8 bits/character!
                    570  
                    571 !WR4 Commands!
                    572 !SYNC	:=	%00!	!Sync modes enable!
                    573 NOPRTY	:=	%00	!Disable partity!
                    574 !ODD	:=	%00!	!Odd parity!
                    575 !MONO	:=	%00!	!8 bit sync character!
                    576 !C1	:=	%00!	!x1 clock mode!
                    577 !PARITY	:=	%01!	!Enable Parity!
                    578 !EVEN	:=	%02!	!Even parity!
                    579 !S1	:=	%04!	!1 stop bit/character!
                    580 !S1HALF	:=	%08!	!1+1/2 stop bit/character!
                    581 S2	:=	%0C	!2 stop bits/character!
                    582 !BISYNC	:=	%10!	!16 bit sync character!
                    583 !SDLC	:=	%20!	!SDLC mode!
                    584 !ESYNC	:=	%30!	!External sync mode!
                    585 !C16	:=	%40!	!x16 clock mode!
                    586 C32	:=	%80	!x32 clock mode!
                    587 !C64	:=	%C0!	!x64 clock mode!
                    588  
                    589 !WR5 Commands!
                    590 !T5	:=	%00!	!Transmit 5 bits/character!
                    591 !XCRCEN	:=	%01!	!Transmit CRC enable!
                    592 !RTS	:=	%02!	!Request to send!
                    593 !SELCRC	:=	%04!	!Select CRC-16 polynomial!
                    594 XENABLE	:=	%08	!Transmitter enable!
                    595 !XBREAK	:=	%10!	!Send break!
                    596 !T7	:=	%20!	!Transmit 7 bits/character!
                    597 !T6	:=	%40!	!Transmit 6 bits/character!
                    598 T8	:=	%60	!Transmit 8 bits/character!
                    599 !DTR	:=	%80!	!Data terminal ready!
                    600 
                    601 !+++++++
                    602 Texte
                    603 +++++++!
                    604 
                    605   INTERNAL
0000 0026           606 T_TEST	WORD := %26
0002 50  38  30     607 	ARRAY [* BYTE] := 'P8000 Hardwaretest U8001 - Version 1.0'
0005 30  30  20  
0008 48  61  72  
000B 64  77  61  
000E 72  65  74  
0011 65  73  74  
0014 20  55  38  
0017 30  30  31  
001A 20  2D  20  
001D 56  65  72  
0020 73  69  6F  
0023 6E  20  31  
0026 2E  30  
0028 000A           608 T_ERR	WORD := %000A
002A 2A  2A  2A     609 	ARRAY [* BYTE] :='*** ERROR '
002D 20  45  52  
0030 52  4F  52  
0033 20  
0034 0010           610 T_FERR	WORD := %0010
0036 07             611 	BYTE := BEL
0037 2A  2A  2A     612 	ARRAY [* BYTE] := '*** FATAL ERROR'
003A 20  46  41  
003D 54  41  4C  
0040 20  45  52  
0043 52  4F  52  
0046 0009           613 T_SEG	WORD := %0009
0048 53  45  47     614 	ARRAY [* BYTE] := 'SEGMENTED'
004B 4D  45  4E  
004E 54  45  44  
0052 000D           615 T_NSEG	WORD := %000D
0054 4E  4F  4E     616 	ARRAY [* BYTE] := 'NON-SEGMENTED'
0057 2D  53  45  
005A 47  4D  45  
005D 4E  54  45  
0060 44  
0062 0008           617 T_JUM	WORD := %0008
0064 20  4A  55     618 	ARRAY [* BYTE] := ' JUMPERS'
0067 4D  50  45  
006A 52  53  
006C 0007           619 T_MAXS	WORD := %0007
006E 4D  41  58     620 	ARRAY [* BYTE] := 'MAXSEG='
0071 53  45  47  
0074 3D  
                    621 
                    622 T_CUM_ERR1:
0076 001F           623 	WORD := %001F
0078 53  65  69     624 	ARRAY [* BYTE]  := 'Seit Start von sa.diags traten '
007B 74  20  53  
007E 74  61  72  
0081 74  20  76  
0084 6F  6E  20  
0087 73  61  2E  
008A 64  69  61  
008D 67  73  20  
0090 74  72  61  
0093 74  65  6E  
0096 20  
                    625 T_CUM_ERR2:
0098 0006           626 	WORD := %0006
009A 6B  65  69     627 	ARRAY [* BYTE]  := 'keine '
009D 6E  65  20  
                    628 T_CUM_ERR3:
                    629 
00A0 000B           630 	WORD := %000B
00A2 46  65  68     631 	ARRAY [* BYTE] := 'Fehler auf.'  
00A5 6C  65  72  
00A8 20  61  75  
00AB 66  2E  
                    632 
                    633 !+++++++++
                    634 MMU-Listen
                    635 +++++++++!
                    636 
                    637  INTERNAL
                    638 MMU_LISTE1:			!MMU-Adressen!
00AE 00FC           639 	WORD	:= CODE_MMU
00B0 00FA           640 	WORD	:= DATA_MMU
00B2 00F6           641 	WORD	:= STACK_MMU
00B4 00FC           642 	WORD	:= CODE_MMU
00B6 00FA           643 	WORD	:= DATA_MMU
                    644 MMU_LISTE2:			!Adressen der SDR-Tabellen!
00B8 E000           645 	WORD	:= %E000
00BA E100           646 	WORD	:= %E100
00BC E100           647 	WORD	:= %E100
                    648 
                    649 MMU_LISTE3:			!1. Byte: Ausgabewert fuer SAR;
                    650 				 2. Byte: Ausgabewert fuer DSCR;
                    651  				 3. Byte: Datenwert, der rueckgelesen werden
                    652 					  muesste !
00BE 00  00  00     653 	ARRAY [3 BYTE] := [%00 %00 %00]
00C1 00  01  01     654 	ARRAY [3 BYTE] := [%00 %01 %01]
00C4 00  02  02     655 	ARRAY [3 BYTE] := [%00 %02 %02]
00C7 00  03  03     656 	ARRAY [3 BYTE] := [%00 %03 %03]
00CA 01  00  04     657 	ARRAY [3 BYTE] := [%01 %00 %04]
00CD 02  00  08     658 	ARRAY [3 BYTE] := [%02 %00 %08]
00D0 04  00  10     659 	ARRAY [3 BYTE] := [%04 %00 %10]
00D3 08  00  20     660 	ARRAY [3 BYTE] := [%08 %00 %20]
00D6 10  00  40     661 	ARRAY [3 BYTE] := [%10 %00 %40]
00D9 20  00  80     662 	ARRAY [3 BYTE] := [%20 %00 %80]
                    663 
                    664 ! Segmentdeskriptoren 
                    665 				     ___________Segmentbasisadresse
                    666 				     |    ______Limitfeld
                    667 				     |    | ____Attributfeld
                    668 				     |    | |				!
00DC 0000  FF00     669 MMU_LISTE4:	array [2 word] := [%0000 %FF00] ! 256 Bloecke		!
00E0 0000  0000     670 MMU_LISTE5:	array [2 word] := [%0000 %0000] !   1 Block		!
00E4 0000  FF20     671 MMU_LISTE6:	array [2 word] := [%0000 %FF20] !   1 Block  /down write!
00E8 0000  FF01     672 MMU_LISTE7:	array [2 word] := [%0000 %FF01] ! 256 Bloecke/ read only!
00EC 0100  0000     673 MMU_LISTE8:	array [2 word] := [%0100 %0000] !   1 Block		!
00F0 0101  0000     674 MMU_LISTE9:	array [2 word] := [%0101 %0000] !   1 Block		!
00F4 0000  0020     675 MMU_LISTE10:	array [2 word] := [%0000 %0020] ! 256 Bloecke/down write!
                    676 
                    677 ! SDR - Tabellen !
                    678 
                    679 !*******************************
                    680 Speicherbereich fuer Fehlerliste
                    681 *******************************!
                    682 
                    683    INTERNAL
                    684 PAR_CNT_ERR:
00F8 25  64  20     685 	ARRAY [4 BYTE] := [%25 %64 %20 %0]   !Parameter fuer _printf!
00FB 00  
                    686 CNT_ERR_LST:
00FC                687 	WORD 			!Zaehler fuer eingetragene Fehler (max. 20)!
                    688 CUM_CNT_ERR:
00FE                689 	WORD			!Kumulativer Zaehler!
                    690 PTR_ERR_LST:
0100                691 	WORD			!Zeiger auf Fehlerliste!
                    692 ERR_LST:
0102                693 	ARRAY [120 WORD]	!Speicherbereich fuer 20 Fehlermeldungen!
                    694 
                    695 
                    696 !*****************************************************
                    697 Speicherreservierungen fuer WDC-Test (Procedure: _WDC_)
                    698 ******************************************************!
                    699 
                    700 TYPE
                    701 BUFFER ARRAY [%200 BYTE]	! Sektorpuffer  !
                    702 
                    703 INTERNAL
01F2                704 TDAT BUFFER			! Testdatenfeld !
03F2                705 WDC_BUFF BUFFER			! Sektorpuffer  !
                    706 
                    707 !*********
                    708 Prozeduren
                    709 *********!
                    710 
                    711 !------------------------------------------------------------------------------
                    712 In diesem Modul wird das Register rh1 als Flagbyte verwendet. Die einzelnen
                    713 Bits haben dabei folgende Bedeutung:
                    714 Bit 0 = 0  RAM-Test nicht in Segment 0
                    715       = 1  RAM-Test in Segment 0
                    716            (gesetzt in RAM_TEST_SEG0;
                    717             getestet in BY_WO_CMP, WR_TESTNR)
                    718 Bit 1 = 0  Byte-Vergleich
                    719       = 1  Word-Vergleich
                    720            (gesetzt in RAM_TEST_SEG, MMU_TEST;
                    721             getestet in BY_WO_CMP)
                    722 Bit 2 = 0  ERR_CNT wird in MSG_ERROR inkrementiert
                    723       = 1  ERR_CNT wird in MSG_ERROR nicht inkrementiert
                    724            (getestet und rueckgesetzt in MSG_ERROR)
                    725 Bit 6 = 0  MSG_ERROR wurde seit dem letzten Loeschen des Bits nicht
                    726            schon einmal durchlaufen
                    727       = 1  MSG_ERROR wurde bereits vorher einmal durchlaufen
                    728            (gesetzt und getestet in MSG_ERROR)
                    729 Bit 7 = 0  MSG_ERROR wurde seit dem letzten Loeschen des Bits nicht
                    730            zweimal durchlaufen
                    731       = 1  MSG_ERROR wurde zweimal durchlaufen
                    732            (gesetzt in MSG_ERR;
                    733             getestet in RAM_TEST_SEG, MMU_TEST, SEGMENT_TRAP_TEST)
                    734 ------------------------------------------------------------------------------!
                    735 
                    736 !+++++++++++++++++++++++++++
                    737 PROCEDURE PLACE_
                    738 platzreservierung fuer %8000
                    739 +++++++++++++++++++++++++++!
                    740 
                    741    INTERNAL
0000                742      PLACE_   procedure
                    743 	entry
0000 0000           744 		 wval	%0000
0002                745 	end	PLACE_
                    746 
                    747 !++++++++++++++++++++++++++++
                    748 PROCEDURE TEST_
                    749 TEST-Routine (Monitorkommando)
                    750 ++++++++++++++++++++++++++++!
                    751 
                    752   GLOBAL
0002                753      _EPROM_ procedure
                    754       entry
0002 ABFD           755 	dec	r15,#14		!Retten der Saferegister r8-r14!
0004 1CF9  0806     756 	ldm	@r15,r8,#7
                    757 
0008 8888           758 	xorb	rl0, rl0
000A 3A86  FFC1     759 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    760 
000E D90F           761 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    762 				 mit 2x Backspace beginnt!
0010 4D05  0000*    763 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0014 0000  
                    764 	
                    765 !-------------------------
                    766 Testschritt 40  (EPROM)
                    767 Test der EPROM-Pruefsummen
                    768 -------------------------!
                    769 
                    770 !Fuer jeden EPROM wird zuerst getestet, ob die im Modul p_crc abgelegte
                    771 Pruefsumme fehlerfrei ist (durch Vergleich mit ihrem ebenfalls in p_crc
                    772 abgelegten negierten Wert) - danach wird die Pruefsumme des EPROM's berechnet
                    773 und mit dem in p_crc abgelegten Wert verglichen
                    774 --- Fehler 40 bei fehlerhafter Pruefsumme ---!
                    775 
0016 2108  0040     776 	ld	r8, #%40	!Fehler 40: falsche EPROM-Pruefsumme!
001A 4D05  0000*    777 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 40:
001E 0000  
                    778 				 keine Parameter!
0020 8811           779 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0022 D932           780 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    781 
0024 2102  0000     782 	ld	r2, #%0000	!Anfangsadresse fuer Pruefsummenbildung!
0028 2103  1000     783 	ld	r3, #%1000	!Bytezahl!
002C 6104  3FF0     784 	ld	r4, MON16_1H	!erwartete Pruefsumme (aus Modul p_crc)!
0030 6105  3FF2     785 	ld	r5, N_MON16_1H	!erwartete negierte Pruefsumme (aus p_crc)!
0034 D8B7           786 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_1H; 
                    787 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    788 
0036 2102  0001     789 	ld	r2, #%0001	!Anfangsadresse fuer Pruefsummenbildung!
003A 2103  1000     790 	ld	r3, #%1000	!Bytezahl!
003E 6104  3FF4     791 	ld	r4, MON16_1L	!erwartete Pruefsumme (aus Modul p_crc)!
0042 6105  3FF6     792 	ld	r5, N_MON16_1L	!erwartete negierte Pruefsumme (aus p_crc)!
0046 D8C0           793 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_1L; 
                    794 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    795 
0048 2102  2000     796 	ld	r2, #%2000	!Anfangsadresse fuer Pruefsummenbildung!
004C 2103  0FF8     797 	ld	r3, #%1000-8	!Bytezahl (letzten 8 Byte nicht in CRC-Bildung
                    798 				 einbeziehen, da dort die geraden Werte der
                    799 				 EPROM-Pruefsummen abgespeichert sind)!
0050 6104  3FF8     800 	ld	r4, MON16_2H	!erwartete Pruefsumme (aus Modul p_crc)!
0054 6105  3FFA     801 	ld	r5, N_MON16_2H	!erwartete negierte Pruefsumme (aus p_crc)!
0058 D8C9           802 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_2H; 
                    803 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    804 
005A 2102  2001     805 	ld	r2, #%2001	!Anfangsadresse fuer Pruefsummenbildung!
005E 2103  0FF8     806 	ld	r3, #%1000-8	!Bytezahl (letzten 8 Byte nicht in CRC-Bildung
                    807 				 einbeziehen, da dort die ungeraden Werte der
                    808 				 EPROM-Pruefsummen abgespeichert sind)!
0062 6104  3FFC     809 	ld	r4, MON16_2L	!erwartete Pruefsumme (aus Modul p_crc)!
0066 6105  3FFE     810 	ld	r5, N_MON16_2L	!erwartete negierte Pruefsumme (aus p_crc)!
006A D8D2           811 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_2L; 
                    812 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    813 
006C D935           814 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    815 				 nummer zu ueberschreiben!
006E D93F           816 	calr	WR_2SP		!2x Space ausgeben!
0070 D937           817 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    818 
0072 1CF1  0806     819 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0076 A9FD           820 	inc	r15,#14
0078 9E08           821 	ret
007A                822    end	_EPROM_
                    823 !---------------------------------------------------
                    824 Testschritt 46  (SRAM)
                    825 Test des statischen RAM auf fehlerhafte Datenleitung
                    826 ---------------------------------------------------!
                    827 
                    828 !Die Adresse %4000 (1. Adr. des statischen RAM) wird nacheinander mit den Werten
                    829 0001,0002,0004,0008,0010,0020,0040,0080,0100,0200,0400,0800,1000,2000,4000,
                    830 8000,0001 (jeweils ein Bit gesetzt) beschrieben und wieder rueckgelesen.
                    831 --- Fehler 46, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                    832 
                    833   GLOBAL
007A                834      _STAT_RAM_   procedure
                    835    entry
007A ABFD           836 	dec	r15,#14		!Retten der Saferegister r8-r14!
007C 1CF9  0806     837 	ldm	@r15,r8,#7
                    838 	
0080 8888           839 	xorb	rl0, rl0
0082 3A86  FFC1     840 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    841 
0086 D94B           842 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    843 				 mit 2x Backspace beginnt!
0088 4D05  0000*    844 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
008C 0000  
                    845 	
008E 2108  0046     846 	ld	r8, #%46	!Fehler 46: fehlerhafte Datenleitung!
0092 4D05  0000*    847 	ld	ERRPAR_ID, #%0029 !Fehlerparameter fuer Fehler 46,47,48:
0096 0029  
                    848 				 				r7, r5, r4!
0098 8811           849 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
009A A411           850 	setb	rh1, #%01	!Word-Vergleich in BY_WO_CMP!
009C D96F           851 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    852 
009E 2107  4000     853 	ld	r7, #%4000	!r7=Fehlerpar. (Testadresse)!
00A2 2105  0001     854 	ld	r5, #%0001	!r5=Fehlerpar. (Testdatenwert)!
00A6 C811           855 	ldb	rl0, #%11	!rl0:=Anzahl der Testdatenwerte!
00A8 2176           856 TSRAM1:	ld	r6, @r7		!urspruengl. Wert auf Testadresse retten!
00AA 2F75           857 	ld	@r7, r5		!Testdatenwert auf Testadr. eintragen!
00AC 2174           858 	ld	r4, @r7		!r4=Fehlerpar. (rueckgel. Datenwert)!
00AE 2F76           859 	ld	@r7, r6		!urspruengl. Wert wieder eintragen!
00B0 D997           860 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 46!
00B2 A617           861 	bitb	rh1, #7		!Fehler aufgetreten?!
00B4 EE02           862 	jr	nz, TSRAM2	!ja --> naechster Testschritt!
00B6 B350           863 	rl	r5, #1		!nein --> neuer Testdatenwert!
00B8 F809           864 	dbjnz	rl0, TSRAM1
                    865 	
                    866 !-----------------------------------------------
                    867 Testschritt 47/48  (SRAM)
                    868 Test auf fehlerhafte '%AAAA'- bzw. '%5555'-Daten
                    869 -----------------------------------------------!
                    870 
                    871 !Der statische RAM wird mit dem Datenwert %AAAA bzw. %5555 
                    872 beschrieben und wieder rueckgelesen.
                    873 --- Fehler 47, wenn ein %AAAA-Wert fehlerhaft rueckgelesen wurde ---
                    874 --- Fehler 48, wenn ein %5555-Wert fehlerhaft rueckgelesen wurde ---!
                    875 
                    876 TSRAM2:
00BA 2108  0047     877 	ld	r8, #%47	!Fehler 47: fehlerhafte '%AAAA'-Daten!
00BE 2105  AAAA     878 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert)!
                    879 TSRAM3:
00C2 8811           880 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
00C4 A411           881 	setb	rh1, #%01	!Word-Vergleich in BY_WO_CMP!
00C6 D984           882 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
00C8 2107  4000     883 	ld	r7, #%4000	!r7=Fehlerpar. (Testadresse)!
00CC 2100  0400     884 	ld	r0, #%400	!r0:=Word-Anzahl statischer RAM!
00D0 2176           885 TSRAM4:	ld	r6, @r7		!urspruengl. Wert auf Testadresse retten!
00D2 2F75           886 	ld	@r7, r5		!Testdatenwert auf Testadr. eintragen!
00D4 2174           887 	ld	r4, @r7		!r4=Fehlerpar. (rueckgel. Datenwert)!
00D6 2F76           888 	ld	@r7, r6		!urspruengl. Wert wieder eintragen!
00D8 D9AB           889 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 47 bzw. 48!
00DA A617           890 	bitb	rh1, #7		!Fehler aufgetreten?!
00DC EE02           891 	jr	nz, TSRAM5	!ja --> naechster Testschritt!
00DE A971           892 	inc	r7, #2		!nein --> naechste Testadresse!
00E0 F089           893 	djnz	r0, TSRAM4
                    894 TSRAM5:
00E2 0B05  5555     895 	cp	r5, #%5555	!Testschritt 48 abgearbeitet?!
00E6 E605           896 	jr	z,TSRAM6	!ja, Test beenden!
                    897 
                    898 
00E8 2108  0048     899 	ld	r8, #%48	!Fehler 48: fehlerhafte '%5555'-Daten!
00EC 2105  5555     900 	ld	r5, #%5555	!r5=Fehlerpar. (Testdatenwert)!
00F0 E8E8           901 	jr	TSRAM3
                    902 
                    903 TSRAM6:
                    904 
00F2 D978           905 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    906 				 nummer zu ueberschreiben!
00F4 D982           907 	calr	WR_2SP		!2x Space ausgeben!
00F6 D97A           908 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    909 
00F8 1CF1  0806     910 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
00FC A9FD           911 	inc	r15,#14
00FE 9E08           912 	ret
0100                913    end   _STAT_RAM_
                    914 !----------------------------------------
                    915 Testschritt 50  (PIO2)
                    916 Test auf fehlerhafte Daten 'AA' oder '55'
                    917 ----------------------------------------!
                    918 
                    919 !An die Datenkanaele A und B des PIO2 werden die Daten 'AA' bzw. '55'
                    920 ausgegeben und rueckgelesen
                    921 --- Fehler 50, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                    922 
                    923 !An diesem PIO ist der Winchestercontroller angeschlossen. Deshalb sind
                    924 beim PIO-Test bestimmete Restriktionen einzuhalten, die sonst nicht
                    925 noetig waeren!
                    926 
                    927 GLOBAL
0100                928   _PIO_  procedure
                    929    entry
0100 ABFD           930 	dec	r15,#14		!Retten der Saferegister r8-r14!
0102 1CF9  0806     931 	ldm	@r15,r8,#7
                    932 	
0106 8888           933 	xorb	rl0, rl0
0108 3A86  FFC1     934 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    935 
010C D98E           936 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    937 				 mit 2x Backspace beginnt!
010E 4D05  0000*    938 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0112 0000  
                    939 	
0114 2108  0050     940 	ld	r8, #%50         !Fehler 50: fehlerhafte '%AA' bzw. '%55'-Daten!
0118 4D05  0000*    941 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 50:
011C 0085  
                    942 				 				r6, rl5, rl4!
011E 8811           943 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                    944 				 Byte-Vergleich in BY_WO_CMP!
0120 D9B1           945 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    946 
                    947 				!Restriktion!
0122 C820           948 	ldb	rl0, #%20	!Bit5=1; BIT6=0!
0124 3A86  FFA3     949 	outb	PIO2D_B, rl0
0128 C80F           950 	ldb	rl0, #%0F	!Ausgabemode fuer Kanal B!
012A 3A86  FFA7     951 	outb	PIO2C_B, rl0
                    952 
012E 2106  FFA1     953 	ld	r6, #PIO2D_A	!r6=Fehlerpar. (PIO-Adresse)!
0132 2107  FFA5     954 	ld	r7, #PIO2C_A
0136 D90C           955 	calr	PIO_TEST1
0138 2106  FFA3     956 	ld	r6, #PIO2D_B	!r6=Fehlerpar. (PIO-Adresse)!
013C 2107  FFA7     957 	ld	r7, #PIO2C_B
0140 D911           958 	calr	PIO_TEST1
                    959 
                    960 
0142 D9A0           961 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    962 				 nummer zu ueberschreiben!
0144 D9AA           963 	calr	WR_2SP		!2x Space ausgeben!
0146 D9A2           964 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    965 
0148 1CF1  0806     966 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
014C A9FD           967 	inc	r15,#14
014E 9E08           968 	ret
0150                969    end	_PIO_
                    970 
                    971 
                    972 !---------------------------------------------------------
                    973 Testschritt 52/53 (WDC)
                    974 Test auf fehlerhafte Daten 'AAAA' oder '5555' fuer WDC-RAM
                    975 ---------------------------------------------------------!
                    976 
                    977 !Der WDC-RAM wird auf der Adresse %2E00 mit den Datenwerten %AAAA bzw.
                    978 %5555 beschrieben und wieder rueckgelesen
                    979 --- Fehler 52, wenn beim Schreiben ein Fehler vom WDC gemeldet wurde ---
                    980 --- Fehler 53, wenn beim Ruecklesen ein Fehler vom WDC gemeldet wurde bzw.
                    981                wenn der rueckgesene Wert nicht mit dem geschriebenen Wert
                    982                uebereinstimmt ---!
                    983 
                    984 GLOBAL
0150                985   _WDC_  procedure
                    986    entry
0150 ABFD           987 	dec	r15,#14		!Retten der Saferegister r8-r14!
0152 1CF9  0806     988 	ldm	@r15,r8,#7
0156 8888           989 	xorb	rl0, rl0
0158 3A86  FFC1     990 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
015C D9B6           991 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    992 				 mit 2x Backspace beginnt!
015E 4D05  0000*    993 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0162 0000  
0164 2105  AAAA     994 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert)!
                    995 TWDC1:	
0168 2108  0052     996 	ld	r8, #%52	!Fehler 52: Schreiben in WDC-RAM fehlerhaft!
016C 4D05  0000*    997 	ld	ERRPAR_ID, #%48	!Fehlerpar. fuer Fehler 52: rl6, r5!
0170 0048  
0172 8811           998 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0174 D9DB           999 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1000 
0176 93F5          1001 	push	@r15, r5
0178 93F8          1002 	push	@r15, r8
017A 93F1          1003 	push	@r15, r1
017C 6F05  0000*   1004 	ld	REM_WDC1, r5	!Testdatenwert abspeichern!
0180 2107  0004    1005 	ld	r7, #4		!Requestcode fuer WDC: Write WDC-RAM!
0184 CE00          1006 	ldb	rl6, #%00	!Low-Teil WDC-RAM-Adresse (%2E00)!
0186 CD2E          1007 	ldb	rl5, #%2E	!High-Teil WDC-RAM-Adresse (%2E00)!
0188 2108  0000    1008 	ld	r8, #%00	!Pufferadresse (Segment)!
018C 2109  0000*   1009 	ld	r9, #REM_WDC1	!Pufferadresse (Offset)!
0190 210A  0002    1010 	ld	r10, #2		!Laenge (2 Byte)!
0194 7F1E          1011 	sc	#SC_DISK
0196 97F1          1012 	pop	r1, @r15
0198 97F8          1013 	pop	r8, @r15
019A 97F5          1014 	pop	r5, @r15
019C 8D24          1015 	test	r2		!Returncode!
019E E604          1016 	jr	z, TWDC2	!kein Fehler aufgetreten!
                   1017 
01A0 A0AE          1018 	ldb	rl6, rl2	!rl6=Fehlerpar. := Returncode!
01A2 93F5          1019 	push	@r15, r5
01A4 D9C8          1020 	calr	MSG_ERROR	!Fehler 52!
01A6 97F5          1021 	pop	r5, @r15
                   1022 
                   1023 TWDC2:
01A8 2108  0053    1024 	ld	r8, #%53	!Fehler 53: Lesen aus WDC-RAM fehlerhaft!
01AC 4D05  0000*   1025 	ld	ERRPAR_ID, #%4A	!Fehlerpar. fuer Fehler 53: rl6, r5, r4!
01B0 004A  
01B2 8811          1026 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
01B4 A411          1027 	setb	rh1, #01	!Word-Vergleich in BY_WO_CMP!
01B6 D9FC          1028 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1029 
01B8 93F5          1030 	push	@r15, r5
01BA 93F8          1031 	push	@r15, r8
01BC 93F1          1032 	push	@r15, r1
01BE 4D05  0000*   1033 	ld	REM_WDC2, #0	!Platz fuer rueckgelesenen Datenwert loeschen!
01C2 0000  
01C4 2107  0003    1034 	ld	r7, #3		!Requestcode fuer WDC: Read WDC-RAM!
01C8 CE00          1035 	ldb	rl6, #%00	!Low-Teil WDC-RAM-Adresse (%2E00)!
01CA CD2E          1036 	ldb	rl5, #%2E	!High-Teil WDC-RAM-Adresse (%2E00)!
01CC 2108  0000    1037 	ld	r8, #%00	!Pufferadresse (Segment)!
01D0 2109  0000*   1038 	ld	r9, #REM_WDC2	!Pufferadresse (Offset)!
01D4 210A  0002    1039 	ld	r10, #2		!Laenge (2 Byte)!
01D8 7F1E          1040 	sc	#SC_DISK
01DA 97F1          1041 	pop	r1, @r15
01DC 97F8          1042 	pop	r8, @r15
01DE 97F5          1043 	pop	r5, @r15
01E0 A0AE          1044 	ldb	rl6, rl2	!rl6=Fehlerpar. := Returncode!
01E2 6104  0000*   1045 	ld	r4, REM_WDC2	!r4=Fehlerpar. := rueckgelesener Datenwert!
01E6 8D24          1046 	test	r2		!Returncode!
01E8 E604          1047 	jr	z, TWDC3	!kein Fehler aufgetreten!
                   1048 
01EA 93F5          1049 	push	@r15, r5
01EC D9EC          1050 	calr	MSG_ERROR	!Fehler 53!
01EE 97F5          1051 	pop	r5, @r15
01F0 E864          1052 	jr	TWDC_END
                   1053 TWDC3:	
01F2 93F5          1054 	push	@r15, r5
01F4 DA39          1055 	calr	BY_WO_CMP	!Vergleich r4/r5, ggf. Fehler 53!
01F6 97F5          1056 	pop	r5, @r15
                   1057 TWDC4:
01F8 0B05  5555    1058 	cp	r5, #%5555
01FC E603          1059 	jr	z, TWDC5	!naechster Testschritt!
01FE 2105  5555    1060 	ld	r5, #%5555	!Test mit Datenwert %5555!
0202 E8B2          1061 	jr	TWDC1
                   1062 
                   1063 !-------------------------------------------
                   1064 Testschritt 54 (WDC)
                   1065 Test auf richtige Kommandoauswertung des WDC
                   1066 -------------------------------------------!
                   1067 
                   1068 !An den WDC wird ein ungueltiger Kommandokode ausgegeben; als Returnkode
                   1069 muesste daruafhin %01 zurueckgegeben werden
                   1070 --- Fehler 54, wenn der Returncode ungleich %01 ist ---!
                   1071 
                   1072 TWDC5:
0204 2108  0054    1073 	ld	r8, #%54	!Fehler 54: falsche Kommandoauswertung des WDC!
0208 4D05  0000*   1074 	ld	ERRPAR_ID, #%40	!Fehlerpar. fuer Fehler 54: rl6!
020C 0040  
020E 8811          1075 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0210 DA29          1076 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1077 	
0212 93F8          1078 	push	@r15, r8
0214 93F1          1079 	push	@r15, r1
0216 2107  0005    1080 	ld	r7, #5		!Requestcode fuer WDC: ungueltiger Code!
021A 7F1E          1081 	sc	#SC_DISK
021C 97F1          1082 	pop	r1, @r15
021E 97F8          1083 	pop	r8, @r15
0220 0B02  0001    1084 	cp	r2, #%01	!Returncode =  %01?!
0224 E603          1085 	jr	z, TWDC6	!ja, d.h. kein Fehler!
                   1086 
0226 CEC1          1087 	ldb	rl6, #%C1	!WDC-Fehlerkode %C1 ausgeben!
0228 DA0A          1088 	calr	MSG_ERROR	!Fehler 54!
022A E847          1089 	jr	TWDC_END
                   1090 
                   1091 TWDC6:
                   1092 
                   1093 ! Testdaten auf Zylinder 0, Kopf 1, Sektor 1 schreiben. 
                   1094   Meldet der WDC kein Status 0 (r2>0), dann wird der
                   1095   Fehlercode %58 mit Statusbyte rl2 ausgegeben !
                   1096 
                   1097 ! Testdatenbereich TDAT initialisieren !
022C 2107  01F2'   1098 	ld	r7,#TDAT
0230 A176          1099 	ld	r6,r7
0232 A960          1100 	inc	r6,#1
0234 2105  0200    1101 	ld	r5, #sizeof BUFFER
0238 0C75  5555    1102 	ldb	@r7,#%55	! Erstes Byte laden !
023C BA71  0560    1103 	ldirb	@r6,@r7,r5	! Bereich fuellen   !
                   1104 
0240 4D05  0000*   1105 	ld	ERRPAR_ID,#%40	! Fehlerparameter (rl6) !
0244 0040  
                   1106 
0246 C702          1107 	ldb	rh7,#2		! WDC-Kommandocode !
0248 2103  01F2'   1108 	ld	r3,#TDAT	! Programmbereich der auf HD geschrieben wird!
024C D8BA          1109 	calr	DO_WDC
                   1110 
024E 8D24          1111 	test	r2		! Returncode = 0 ? !
0250 E605          1112 	jr	z,TWDC10
                   1113 
0252 2108  0058    1114 	ld	r8,#%58		! Fehlercode !
0256 A0AE          1115 	ldb	rl6,rl2		! rl6=Fehlerpar. := Returncode !
0258 DA22          1116 	calr	MSG_ERROR	! Fehlerausgabe !
025A E82F          1117 	jr	TWDC_END
                   1118 
                   1119 TWDC10:
                   1120 ! Zylinder 0, Kopf 1, Sektor 1 in Datenpuffer lesen.
                   1121   Meldet der WDC kein Status 0 (r2>0), dann wird der
                   1122   Fehlercode %59 mit Statusbyte rl2 ausgegeben !
                   1123 
025C C701          1124 	ldb	rh7,#1		! WDC-Kommandocode !
025E 2103  03F2'   1125 	ld	r3,#WDC_BUFF	! Zieladresse !
0262 D8C5          1126 	calr	DO_WDC		! WDC action !
                   1127 
0264 8D24          1128 	test	r2
0266 E605          1129 	jr	z,TWDC20
                   1130 
0268 2108  0059    1131 	ld	r8,#%59		! Code fuer Schreibfehler HD !
026C A0AE          1132 	ldb	rl6,rl2		! Parameter = Statusbyte !
026E DA2D          1133 	calr	MSG_ERROR
0270 E824          1134 	jr	TWDC_END
                   1135 
                   1136 TWDC20:
                   1137 ! Datenpuffer mit Solldaten vergleichen. Sind die Daten des
                   1138   gelesenen Sektors nicht mit den Daten beim Schreiben ueberein,
                   1139   wird der Fehlercode %51 gemeldet.
                   1140   Parameter sind:   Sollbyte    Istbyte     Lfd.-Nr.          !
                   1141 
0272 4D05  0000*   1142 	ld	ERRPAR_ID,#%58	! Ausgabe rl6,rl7,r5 !
0276 0058  
                   1143 
0278 2109  03F2'   1144 	ld	r9,#WDC_BUFF	! Istdatenbereich !
027C 210A  01F2'   1145 	ld	r10,#TDAT	! Solldatenbereich !
0280 2104  0200    1146 	ld	r4,#sizeof BUFFER	! Datenlaenge !
0284 A145          1147 	ld	r5,r4
0286 BAA6  049E    1148 	cpsirb	@r9,@r10,r4,NE	! Vergleich bis ungleichheit !
028A EE09          1149 	jr	nz,TWDC30	! JP wenn keine Fehler !
                   1150 
028C 2108  0051    1151 	ld	r8,#%51		! Fehler beim schreiben/lesen eines Sektors !
0290 AB90          1152 	dec	r9,#1		! Adresse zurueckstellen !
0292 209F          1153 	ldb	rl7,@r9		! Ist-Byte laden !
0294 ABA0          1154 	dec	r10,#1		! Adsresse zurueckstellen !
0296 20AE          1155 	ldb	rl6,@r10	! Soll-Byte laden !
0298 8345          1156 	sub	r5,r4		! Lfd.-Nr. := %200 - counter r4 !
029A DA43          1157 	calr	MSG_ERROR
029C E80E          1158 	jr	TWDC_END
                   1159 
                   1160 TWDC30:
                   1161 ! Zylinder 0, Kopf 1, Sektor 1 loeschen. !
                   1162 
029E 2107  03F2'   1163 	ld	r7,#WDC_BUFF
02A2 A176          1164 	ld	r6,r7
02A4 A960          1165 	inc	r6,#1
02A6 2105  0200    1166 	ld	r5, #sizeof BUFFER
02AA 0C75  0000    1167 	ldb	@r7,#0		! Erstes Byte laden !
02AE BA71  0560    1168 	ldirb	@r6,@r7,r5	! Sektorpuffer loeschen !
                   1169 
02B2 C702          1170 	ldb	rh7,#2		! WDC-Kommandocode (write) !
02B4 2103  03F2'   1171 	ld	r3,#WDC_BUFF
02B8 D8F0          1172 	calr	DO_WDC		! Sektor loeschen !
                   1173 
                   1174 
                   1175 TWDC_END:
02BA C820          1176 	ldb	rl0, #%20	!Bit5=1; BIT6=0!
02BC 3A86  FFA3    1177 	outb	PIO2D_B, rl0	! RESET an WDC !
                   1178 
02C0 DA5F          1179 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1180 				 nummer zu ueberschreiben!
02C2 DA69          1181 	calr	WR_2SP		!2x Space ausgeben!
02C4 DA61          1182 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1183 
02C6 1CF1  0806    1184 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
02CA A9FD          1185 	inc	r15,#14
02CC 9E08          1186 	ret
02CE               1187    end	_WDC_
                   1188 
                   1189 
                   1190 !--------------------------------------------------------------------
                   1191 Testschritt 55  (CTC0/CTC1)
                   1192 Test auf fehlerhafte Daten 'AA' oder '55' fuer Zeitkonstantenregister
                   1193 --------------------------------------------------------------------!
                   1194 
                   1195 !An die Zeitkonstantenregister der einzelnen CTC-Kanaele die Daten 
                   1196 'AA' bzw. '55' ausgegeben und rueckgelesen
                   1197 --- Fehler 55, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   1198 
                   1199 GLOBAL
02CE               1200   _CTC_  procedure
                   1201    entry
02CE ABFD          1202 	dec	r15,#14		!Retten der Saferegister r8-r14!
02D0 1CF9  0806    1203 	ldm	@r15,r8,#7
                   1204 	
02D4 8888          1205 	xorb	rl0, rl0
02D6 3A86  FFC1    1206 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1207 
02DA DA75          1208 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1209 				 mit 2x Backspace beginnt!
02DC 4D05  0000*   1210 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
02E0 0000  
                   1211 	
02E2 2108  0055    1212 	ld	r8, #%55         !Fehler 55: fehlerhafte '%AA' bzw. '%55'-Daten!
02E6 4D05  0000*   1213 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 55:
02EA 0085  
                   1214 				 				r6, rl5, rl4!
02EC 8811          1215 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                   1216 				 Byte-Vergleich in BY_WO_CMP!
02EE DA98          1217 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1218 
02F0 2100  FFFF    1219 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1220 				 nummer zu garantieren im Falle, dass die
                   1221 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1222 				 erfolgt und nicht ueber Koppelschnittstelle!
02F4 F081          1223 WARTE1:	djnz	r0, WARTE1
                   1224 
02F6 2106  FFA9    1225 	ld	r6, #CTC0_0	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
02FA D9D9          1226 	calr	CTC_TEST1
02FC 2106  FFAB    1227 	ld	r6, #CTC0_1	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0300 D9DC          1228 	calr	CTC_TEST1
0302 2106  FFAD    1229 	ld	r6, #CTC0_2	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0306 D9DF          1230 	calr	CTC_TEST1
0308 2106  FFAF    1231 	ld	r6, #CTC0_3	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
030C D9E2          1232 	calr	CTC_TEST1
030E 2106  FFB1    1233 	ld	r6, #CTC1_0	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0312 D9E5          1234 	calr	CTC_TEST1
0314 2106  FFB3    1235 	ld	r6, #CTC1_1	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0318 D9E8          1236 	calr	CTC_TEST1
031A 2106  FFB5    1237 	ld	r6, #CTC1_2	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
031E D9EB          1238 	calr	CTC_TEST1
0320 2106  FFB7    1239 	ld	r6, #CTC1_3	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0324 D9EE          1240 	calr	CTC_TEST1
                   1241 
                   1242 !--------------------------
                   1243 Testschritt 56  (CTC0/CTC1)
                   1244 Test, ob CTC-Kanaele zaehlen
                   1245 ---------------------------!
                   1246 
                   1247 !Die CTC-Kanaele werden im Zeitgebermode programmiert, es wird eine
                   1248 Zeitkonstante ausgegeben und diese nach einer bestimmten Wartezeit rueckgelesen
                   1249 --- Fehler 56, wenn sich die Zeitkonstante nicht gaendert hat, d.h. wenn
                   1250     der Kanal nicht zaehlt ---!
                   1251 
0326 2108  0056    1252 	ld	r8, #%56         !Fehler 56: CTC-Kanal zaehlt nicht!
032A 4D05  0000*   1253 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 56: r6!
032E 0080  
0330 8811          1254 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0332 DABA          1255 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1256 
0334 2100  FFFF    1257 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1258 				 nummer zu garantieren im Falle, dass die
                   1259 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1260 				 erfolgt und nicht ueber Koppelschnittstelle!
0338 F081          1261 WARTE2:	djnz	r0, WARTE2
                   1262 
033A 2106  FFA9    1263 	ld	r6, #CTC0_0	!r6=Fehlerpar. (CTC-Kanaladresse)!
033E D9ED          1264 	calr	CTC_TEST2
0340 2106  FFAB    1265 	ld	r6, #CTC0_1	!r6=Fehlerpar. (CTC-Kanaladresse)!
0344 D9F0          1266 	calr	CTC_TEST2
0346 2106  FFAD    1267 	ld	r6, #CTC0_2	!r6=Fehlerpar. (CTC-Kanaladresse)!
034A D9F3          1268 	calr	CTC_TEST2
034C 2106  FFAF    1269 	ld	r6, #CTC0_3	!r6=Fehlerpar. (CTC-Kanaladresse)!
0350 D9F6          1270 	calr	CTC_TEST2
0352 2106  FFB1    1271 	ld	r6, #CTC1_0	!r6=Fehlerpar. (CTC-Kanaladresse)!
0356 D9F9          1272 	calr	CTC_TEST2
0358 2106  FFB3    1273 	ld	r6, #CTC1_1	!r6=Fehlerpar. (CTC-Kanaladresse)!
035C D9FC          1274 	calr	CTC_TEST2
035E 2106  FFB5    1275 	ld	r6, #CTC1_2	!r6=Fehlerpar. (CTC-Kanaladresse)!
0362 D9FF          1276 	calr	CTC_TEST2
0364 2106  FFB7    1277 	ld	r6, #CTC1_3	!r6=Fehlerpar. (CTC-Kanaladresse)!
0368 DA02          1278 	calr	CTC_TEST2
                   1279 
                   1280 !--------------------------
                   1281 Testschritt 57  (CTC0/CTC1)
                   1282 Test des Interruptsystems
                   1283 --------------------------!
                   1284 
                   1285 !Die CTC-Kanaele werden auf ihre Interruptfaehigkeit getestet, indem sie
                   1286 als Zeitgeber programmiert werden (mit Interrupt) und eine Zeitkonstante
                   1287 ausgegeben wird
                   1288 --- Fehler 57, wenn kein Interrupt erfolgt ---!
                   1289 
036A 2108  0057    1290 	ld	r8, #%57         !Fehler 57: CTC-Kanal interruptet nicht!
036E 4D05  0000*   1291 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 57: r6!
0372 0080  
0374 8811          1292 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0376 DADC          1293 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1294 
0378 2100  FFFF    1295 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1296 				 nummer zu garantieren im Falle, dass die
                   1297 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1298 				 erfolgt und nicht ueber Koppelschnittstelle!
037C F081          1299 WARTE3:	djnz	r0, WARTE3
                   1300 
037E 53F0  447E    1301 	push	@r15, VI_TAB_REST+2	!urspruengl. Wert retten!
0382 53F0  4482    1302 	push	@r15, VI_TAB_REST+6	!urspruengl. Wert retten!
0386 53F0  4486    1303 	push	@r15, VI_TAB_REST+10	!urspruengl. Wert retten!
038A 53F0  448A    1304 	push	@r15, VI_TAB_REST+14	!urspruengl. Wert retten!
                   1305 
038E 4D05  447E    1306 	ld	VI_TAB_REST+2, #CTC_ISR	!Adresse ISR in PSAREA eintr.!
0392 0FB8' 
0394 4D05  4482    1307 	ld	VI_TAB_REST+6, #CTC_ISR	!Adresse ISR in PSAREA eintr.!
0398 0FB8' 
039A 4D05  4486    1308 	ld	VI_TAB_REST+10, #CTC_ISR !Adresse ISR in PSAREA eintr.!
039E 0FB8' 
03A0 4D05  448A    1309 	ld	VI_TAB_REST+14, #CTC_ISR !Adresse ISR in PSAREA eintr.!
03A4 0FB8' 
                   1310 
03A6 C820          1311 	ldb	rl0, #%20	!Interruptvektor (VI_TAB_REST)!
03A8 3A86  FFA9    1312 	outb	CTC0_0, rl0
03AC 3A86  FFB1    1313 	outb	CTC1_0, rl0
                   1314 
03B0 2106  FFA9    1315 	ld	r6, #CTC0_0
03B4 DA1C          1316 	calr	CTC_TEST3
03B6 2106  FFAB    1317 	ld	r6, #CTC0_1
03BA DA1F          1318 	calr	CTC_TEST3
03BC 2106  FFAD    1319 	ld	r6, #CTC0_2
03C0 DA22          1320 	calr	CTC_TEST3
03C2 2106  FFAF    1321 	ld	r6, #CTC0_3
03C6 DA25          1322 	calr	CTC_TEST3
03C8 2106  FFB1    1323 	ld	r6, #CTC1_0
03CC DA28          1324 	calr	CTC_TEST3
03CE 2106  FFB3    1325 	ld	r6, #CTC1_1
03D2 DA2B          1326 	calr	CTC_TEST3
03D4 2106  FFB5    1327 	ld	r6, #CTC1_2
03D8 DA2E          1328 	calr	CTC_TEST3
03DA 2106  FFB7    1329 	ld	r6, #CTC1_3
03DE DA31          1330 	calr	CTC_TEST3
                   1331 
03E0 57F0  448A    1332 	pop	VI_TAB_REST+14, @r15	!urspruengl. Wert zurueckspeichern!
03E4 57F0  4486    1333 	pop	VI_TAB_REST+10, @r15	!urspruengl. Wert zurueckspeichern!
03E8 57F0  4482    1334 	pop	VI_TAB_REST+6, @r15	!urspruengl. Wert zurueckspeichern!
03EC 57F0  447E    1335 	pop	VI_TAB_REST+2, @r15	!urspruengl. Wert zurueckspeichern!
                   1336 
                   1337 
03F0 DAF7          1338 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1339 				 nummer zu ueberschreiben!
03F2 DB01          1340 	calr	WR_2SP		!2x Space ausgeben!
03F4 DAF9          1341 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1342 
03F6 1CF1  0806    1343 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
03FA A9FD          1344 	inc	r15,#14
03FC 9E08          1345 	ret	
03FE               1346    end	_CTC_
                   1347 
                   1348 !---------------------------------------------------------------
                   1349 Testschritt 60  (SIO0/SIO1)
                   1350 Test auf fehlerhafte Daten 'AA' oder '55' fuer Interruptregister
                   1351 ---------------------------------------------------------------!
                   1352 
                   1353 !An die Interruptregister der SIO's werden die Daten 'AA' bzw. '55'
                   1354 ausgegeben und rueckgelesen
                   1355 --- Fehler 60, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   1356 
                   1357 GLOBAL
03FE               1358   _SIO_	  procedure
                   1359    entry
03FE ABFD          1360 	dec	r15,#14		!Retten der Saferegister r8-r14!
0400 1CF9  0806    1361 	ldm	@r15,r8,#7
                   1362 	
0404 8888          1363 	xorb	rl0, rl0
0406 3A86  FFC1    1364 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1365 
040A DB0D          1366 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1367 				 mit 2x Backspace beginnt!
040C 4D05  0000*   1368 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0410 0000  
                   1369 	
0412 2108  0060    1370 	ld	r8, #%60         !Fehler 60: fehlerhafte '%AA' bzw. '%55'-Daten!
0416 4D05  0000*   1371 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 60:
041A 0085  
                   1372 				 				r6, rl5, rl4!
041C 8811          1373 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                   1374 				 Byte-Vergleich in BY_WO_CMP!
041E DB30          1375 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1376 
0420 2100  FFFF    1377 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1378 				 nummer zu garantieren im Falle, dass die
                   1379 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1380 				 erfolgt und nicht ueber Koppelschnittstelle!
0424 F081          1381 WARTE4:	djnz	r0, WARTE4
                   1382 
0426 2106  FF83    1383 	ld	r6, #SIO0D_B	!r6=Fehlerpar. (SIO-Adresse)!
042A 2107  FF87    1384 	ld	r7, #SIO0C_B
042E DA2A          1385 	calr	SIO_TEST1
0430 2106  FF8B    1386 	ld	r6, #SIO1D_B	!r6=Fehlerpar. (SIO-Adresse)!
0434 2107  FF8F    1387 	ld	r7, #SIO1C_B
0438 DA2F          1388 	calr	SIO_TEST1
                   1389 
                   1390 !--------------------------
                   1391 Testschritt 61  (SIO0/SIO1)
                   1392 Test des Interruptsystems
                   1393 --------------------------!
                   1394 
                   1395 !Die SIO-Ports werden auf ihre Interruptfaehigkeit getestet, indem sie
                   1396 auf Senderinterrupt programmiert werden und ein Byte ausgegeben wird
                   1397 --- Fehler 61, wenn kein Interrupt erfolgt ---!
                   1398 
043A 2108  0061    1399 	ld	r8, #%61         !Fehler 61: SIO-Port interruptet nicht!
043E 4D05  0000*   1400 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 61: r6!
0442 0080  
0444 8811          1401 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0446 DB44          1402 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1403 
0448 2100  FFFF    1404 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1405 				 nummer zu garantieren im Falle, dass die
                   1406 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1407 				 erfolgt und nicht ueber Koppelschnittstelle!
044C F081          1408 WARTE5:	djnz	r0, WARTE5
                   1409 
044E 53F0  447E    1410 	push	@r15, VI_TAB_REST+2	!urspruengl. Wert retten!
0452 53F0  448E    1411 	push	@r15, VI_TAB_REST+18	!urspruengl. Wert retten!
                   1412 
0456 4D05  447E    1413 	ld	VI_TAB_REST+2, #SIO_ISR	!Adresse ISR in PSAREA eintr.!
045A 10C2' 
045C 4D05  448E    1414 	ld	VI_TAB_REST+18, #SIO_ISR !Adresse ISR in PSAREA eintr.!
0460 10C2' 
                   1415 
0462 DA31          1416 	calr	SIO0_A_TEST2
0464 DA27          1417 	calr	SIO0_B_TEST2
0466 DA1D          1418 	calr	SIO1_A_TEST2
0468 DA13          1419 	calr	SIO1_B_TEST2
                   1420 
046A 57F0  448E    1421 	pop	VI_TAB_REST+18 @r15	!urspruengl. Wert zurueckspeichern!
046E 57F0  447E    1422 	pop	VI_TAB_REST+2, @r15	!urspruengl. Wert zurueckspeichern!
                   1423 
                   1424 
0472 DB38          1425 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1426 				 nummer zu ueberschreiben!
0474 DB42          1427 	calr	WR_2SP		!2x Space ausgeben!
0476 DB3A          1428 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1429 
0478 1CF1  0806    1430 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
047C A9FD          1431 	inc	r15,#14
                   1432 	
047E 9E08          1433 	ret
0480               1434    end   _SIO_
                   1435 !---------------------------------------------
                   1436 Testschritt 70  (0000 'P')
                   1437 Test auf externen Speicher (hoechstes Segment)
                   1438 ---------------------------------------------!
                   1439 
                   1440 !Beginnend bei Segment 0 wird jeweils bei den Offsetadressen %8000 und %FFFE
                   1441 getestet, ob RAM vorhanden ist (auf der Adresse wird die Segmentnummer des
                   1442 betrachteten Segments eingetragen und rueckgelesen). Wenn auf beiden Adressen
                   1443 kein RAM vorhanden ist, ist die vorherige Segmentadresse die hoechste.
                   1444 --- Fehler 70, wenn kein Segment vorhanden ist ---!
                   1445 
                   1446 GLOBAL  
0480               1447   _DYN_RAM_  procedure
                   1448    entry
0480 ABFD          1449 	dec	r15,#14		!Retten der Saferegister r8-r14!
0482 1CF9  0806    1450 	ldm	@r15,r8,#7
                   1451 	
0486 8888          1452 	xorb	rl0, rl0
0488 3A86  FFC1    1453 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1454 
048C DB4E          1455 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1456 				 mit 2x Backspace beginnt!
048E 4D05  0000*   1457 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0492 0000  
                   1458 	
0494 2108  0070    1459 	ld	r8, #%70	!Fehler 70: NO EXTERNAL MEMORY!
0498 4D05  0000*   1460 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 70:
049C 0000  
                   1461 				 			keine Parameter!
049E 8811          1462 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
04A0 DB71          1463 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1464 
04A2 8966          1465 	xor	r6, r6		!r6 (rh6) := Segmentnummer (=0)!
04A4 6F06  0000*   1466 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer initialisieren (:=0)!
                   1467 
04A8 CDA5          1468         ldb	rl5, #%A5	
                   1469 C_SEG:
04AA C802          1470 	ldb	rl0, #%02	!Schleifenzaehler (2 Adressen testen)!
04AC A065          1471 	ldb	rh5, rh6	!rh5:=Segmentnummer des zu testenden Segments!
04AE 2107  8000    1472 	ld	r7, #%8000	!1. betrachtete Offsetadresse des Segments!
                   1473 C_SEGL:
04B2 7F01          1474 	sc	#SC_SEGV
04B4 2F65          1475 	ld	@r6, r5		!r5 (rh5=akt.Segnr./rl5=%A5) in RAM eintragen!
04B6 2164          1476 	ld	r4, @r6		!ruecklesen!
04B8 7F02          1477 	sc	#SC_NSEGV
04BA 8B45          1478 	cp	r5, r4		!ruecklesbar!
04BC E609          1479 	jr	z, INC_SEG	!Sprung wenn Segment vorhanden!
04BE 2107  FFFE    1480 	ld	r7, #%FFFE	!2. betrachtete Offsetadresse des Segments!	
04C2 F809          1481 	dbjnz	rl0, C_SEGL
                   1482 
04C4 AA60          1483 	decb	rh6, #%01	!betrachtetes Segment nicht vorhanden;
                   1484 				 rh6:=hoechstes vorhandenes Segment!
04C6 0A06  0000    1485 	cpb	rh6, #0
04CA E906          1486 	jr	ge, _SEG_IO	!mindestens Segment 0 vorhanden!
04CC 5E08  0DAE'   1487 	jp	FAT_ERR		!Fehler: kein Segment vorhanden!
                   1488 
                   1489 INC_SEG:
04D0 6F06  0000*   1490 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer retten!
04D4 A860          1491 	incb	rh6, #1		!Segmentadresse erhoehen!
04D6 E8E9          1492 	jr 	C_SEG		!naechstes Segment testen!
                   1493 
                   1494 !------------------------
                   1495 Testschritt 71 (0001 'O')
                   1496 Test Segmentadressen
                   1497 ------------------------!
                   1498 
                   1499 !Beginnend beim hoechsten Segment wird bis zum Segment 0 auf den Offset-
                   1500 adressen %8000 und %FFFE die im vorherigen Testschritt auf diesen Adressen
                   1501 eingetragenen Segmentnummern rueckgelesen und mit der Segmentnummer des
                   1502 betrachteten Segments verglichen.
                   1503 --- Fehler 71, wenn der Vergleich auf beiden Adressen eines Segments
                   1504                  					negativ ausfaellt ---!
                   1505 
                   1506 _SEG_IO:
04D8 2108  0071    1507 	ld	r8, #%71	!Fehler 71: SEG. ADDR. FAULT!
04DC 4D05  0000*   1508 	ld	ERRPAR_ID, #%00E1 !Fehlerparameter fuer Fehler 71:
04E0 00E1  
                   1509 				   <rh6>, r7, rl4 !
04E2 DB92          1510 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1511 T_SEGR:
04E4 C802          1512 	ldb	rl0, #%02	!Schleifenzaehler (2 Adressen testen)!
04E6 2107  8000    1513 	ld	r7, #%8000	!1. betrachtete Offsetadresse des Segments!
                   1514 SEGR_LOOP:
04EA 7F01          1515 	sc	#SC_SEGV
04EC 206C          1516 	ldb	rl4, @r6	!ruecklesen der im vorherigen Testschritt in
                   1517 				 RAM eingetragene Segmentnummer!
04EE 7F02          1518 	sc	#SC_NSEGV
04F0 8AC6          1519 	cpb	rh6, rl4	!ruecklesbar ? !
04F2 E605          1520 	jr	z, DEC_SEG	!Segment i.O.!
04F4 2107  FFFE    1521 	ld	r7, #%FFFE	!2. betrachtete Offsetadresse des Segments!
04F8 F808          1522 	dbjnz	rl0, SEGR_LOOP
04FA 5E08  0DAE'   1523 	jp	FAT_ERR		!Fehler: falsche Segmentadresse!
                   1524 
                   1525 DEC_SEG:
04FE AA60          1526 	decb	rh6, #%01	!Segmentnummer decrementieren!
0500 0A06  0000    1527 	cpb	rh6, #%00
0504 E9EF          1528 	jr	ge, T_SEGR	!naechstes Segment testen!
                   1529 
                   1530 !------------------------------------------------------------------
                   1531 Testschritte  72, 73, 74, 75, 76 (0100, 0101, 0102, 0103, 0104 'W')
                   1532 RAM-Test (ausser Segment 0)
                   1533 ------------------------------------------------------------------!
                   1534 
                   1535 !
                   1536 --- Fehler 72, 73, 74, 75 - siehe RAM_TEST_SEG ---
                   1537 --- Fehler 76 wenn kein fehlerfreies Segment groesser 0 vorhanden ist ---
                   1538 !
                   1539 
0506 4D05  0000*   1540 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
050A 0000  
050C 4D05  0000*   1541 	ld	REM_ERR_CNT, #0	!Merker: Stand Fehlerzaehler loeschen!
0510 0000  
0512 8811          1542 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0514 6106  0000*   1543 	ld	r6, MAX_SEGNR	!r6:=hoechste Segmentnummer!
0518 7D92          1544 	ldctl	r9, FCW		!r9:=Stand FCW!
                   1545 
                   1546 RAM_CHK:
051A DD21          1547 	calr	RAM_TEST_SEG	!RAM-Test im Segment r6!
                   1548 
051C 6102  0000*   1549 	ld	r2, ERR_CNT	!r2:=Stand Fehlerzaehler nach Aufruf von
                   1550 				     RAM_TEST_SEG!
0520 4B02  0000*   1551 	cp	r2, REM_ERR_CNT	!Vergleich mit Stand Fehlerzaehler vor
                   1552 				 Aufruf von RAM_TEST_SEG!
0524 E612          1553 	jr	z, T_LOOP	!kein Fehler aufgetreten --> Segment r6 i.O.!
                   1554 
                   1555 				!Segment r6 nicht i.O.!
0526 6F02  0000*   1556 	ld	REM_ERR_CNT, r2	!neuen Stand Fehlerzaehler merken!
052A 4B06  0000*   1557 	cp	r6, MAX_SEGNR	!war fehlerhaftes Segment das hoechste?!
052E EE0D          1558 	jr	nz, T_LOOP	!nein --> naechstes Segment testen!
                   1559 
                   1560 				!ja!
0530 2108  0076    1561 	ld	r8, #%76	!Fehler 76: No Good Segments Above Zero!
0534 4D05  0000*   1562 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 76:
0538 0000  
                   1563 				   keine Parameter!
053A DBBE          1564 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1565 
053C AA60          1566 	decb	rh6, #%01	!hoechste SEGMENTNR. DEKREMENTIEREN!
053E 8C64          1567 	testb	rh6
0540 5E06  0DAE'   1568 	jp	z, FAT_ERR	!hoechste Segmentnummer war 1 und Segment 1 ist
                   1569 				 fehlerhaft --> Fehler 76!
0544 6F06  0000*   1570 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer neu laden, da
                   1571 				 bisheriges hoechstes Segment fehlerhaft ist!
0548 A860          1572 	incb	rh6, #%01
                   1573 
                   1574 T_LOOP:				!naechtes Segment testen!
054A AA60          1575 	decb	rh6, #%01	!SEGMENTNR. DEKREMENTIEREN!
054C 0A06  0000    1576 	cpb	rh6, #%00
0550 EAE4          1577 	jr	gt, RAM_CHK	!alle Segmente > 0 testen!
                   1578 
                   1579 !------------------------------------------------------
                   1580 Testschritt 72, 73, 74, 75 (0100, 0101, 0102, 0103 'E')
                   1581 RAM-Test Segment 0
                   1582 ------------------------------------------------------!
                   1583 
                   1584 !
                   1585 --- Fehler 72,73,74,75 - siehe RAM_TEST_SEG ---
                   1586 !
0552 8966          1587 	xor	r6, r6		!Segmentnummer 0!
0554 2103  FFC1    1588 	ld	r3, #S_BNK	!Adresse S_BNK fuer Monitor PROM+RAM
                   1589 				 ein- und ausschalten!
                   1590 
0558 A16A          1591 	ld	r10, r6		!Quell-Segment=0!
055A 610C  0000*   1592 	ld	r12, MAX_SEGNR	!Ziel-Segment=hoechstes Segment!
055E A16B          1593 	ld	r11, r6		!Quell-Offset=0!
0560 A16D          1594 	ld	r13, r6		!Ziel-Offset=0!
0562 2109  8000    1595 	ld	r9, #%8000	!Transferlaenge=ganzes Segment!
0566 7F01          1596 	sc	#SC_SEGV
0568 BBA1  09C0    1597 	ldir	@r12, @r10, r9 	!Transfer des Monitors in hoechstes Segment!
                   1598 
056C 210D  0592'   1599 	ld	r13, #RAM_TEST_SEG0 !Adresse fuer Programmfortsetzung laden
                   1600 				     (RAM_TEST_SEG0 im hoechsten Segment)!
0570 210B  0576'   1601 	ld	r11, #CONTINUE	!Folgeadresse nach RAM_TEST_SEG0 laden!
                   1602 				
0574 1EC8          1603 	jp	@r12		!Sprung in hoechstes Segment zu RAM_TEST_SEG0!
                   1604 
                   1605 CONTINUE:
0576 7D92          1606 	ldctl	r9,FCW
0578 A39F          1607 	res	r9,#%0F
057A 7D9A          1608 	ldctl	FCW,r9		!Nichtsegmentierten Mode einstellen!
                   1609 	
057C 4103  0000*   1610 	add	r3,ERR_CNT	!Fehler aus RAM_TEST_SEG0 addieren!
0580 6F03  0000*   1611 	ld	ERR_CNT,r3	
                   1612 
                   1613 
0584 DBC1          1614 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1615 				 nummer zu ueberschreiben!
0586 DBCB          1616 	calr	WR_2SP		!2x Space ausgeben!
0588 DBC3          1617 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1618 
058A 1CF1  0806    1619 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
058E A9FD          1620 	inc	r15,#14
0590 9E08          1621 	ret
0592               1622    end   _DYN_RAM_
                   1623 
                   1624 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1625 PROCEDURE RAM_TEST_SEG0
                   1626 RAM-Test im Segment 0 ausfuehren
                   1627 Input:	r6 - Segmentnummer des zu testenden Segments (= %0000)
                   1628 Output:	r3 - Stand Fehlerzaehler (ERR_CNT)
                   1629 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1630 
                   1631   INTERNAL
0592               1632     RAM_TEST_SEG0 procedure
                   1633       entry
0592 7D92          1634 	ldctl	r9, FCW		!r9:=Stand FCW!
0594 A39F          1635 	res	r9, #%0F
0596 7D9A          1636 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
                   1637 
0598 93FC          1638 	push	@r15,r12	!r12 retten!
                   1639 
                   1640 !Terminalinterrupts sperren!
059A 4C04  40AC    1641 	testb	PTYPORT		!8-Bit-Teil aktiv?!
059E E608          1642 	jr	z, RATE01	!nein!
                   1643 
                   1644 				!Terminal 8-Bit-Teil:
                   1645 				 Empfaenger- und Senderinterrupts sperren!
05A0 C827          1646 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
05A2 C001          1647 	ldb	rh0, #SIO_R1
05A4 5F00  0000*   1648 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05A8 C000          1649 	ldb	rh0, #DRCVRI	!Empfaengerinterrupt aus!
05AA 5F00  0000*   1650 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05AE E806          1651 	jr	RATE02
                   1652 RATE01:				!Terminal 16-Bit-Teil:
                   1653 				 Empfaengerinterrupts sperren!
05B0 2102  FF87    1654 	ld	r2, #SIO0C_B	
05B4 C401          1655 	ldb	rh4, #SIO_R1
05B6 3E24          1656 	outb	@r2, rh4
05B8 CC00          1657 	ldb	rl4, #DRCVRI	!Empfaengerinterrupt aus!
05BA 3E2C          1658 	outb	@r2, rl4
                   1659 	
                   1660 RATE02:
05BC 3A24  FFC1    1661 	inb	rh2, S_BNK
05C0 A420          1662 	setb	rh2, #%00
05C2 3A26  FFC1    1663 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
                   1664 
05C6 A410          1665 	setb	rh1, #%00	!Test in Segment 0!
05C8 DD78          1666 	calr	RAM_TEST_SEG	!Ramtest des Segment 0!
                   1667 
05CA 3A24  FFC1    1668 	inb	rh2, S_BNK
05CE A220          1669 	resb	rh2, #%00
05D0 3A26  FFC1    1670 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
                   1671 
                   1672 !Terminalinterrupts wieder zulassen!
05D4 4C04  40AC    1673 	testb	PTYPORT		!8-Bit-Teil aktiv?!
05D8 E608          1674 	jr	z, RATE03	!nein!
                   1675 
                   1676 				!Terminal 8-Bit-Teil:
                   1677 				 Empfaenger- und Senderinterrupts zulassen!
05DA C827          1678 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
05DC C001          1679 	ldb	rh0, #SIO_R1
05DE 5F00  0000*   1680 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05E2 C01E          1681 	ldb	rh0, #PDAVCT+SAVECT+XMTRIE
05E4 5F00  0000*   1682 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05E8 E806          1683 	jr	RATE04
                   1684 RATE03:				!Terminal 16-Bit-Teil:
                   1685 				 Empfaengerinterrupts zulassen!
05EA 2102  FF87    1686 	ld	r2, #SIO0C_B	
05EE C401          1687 	ldb	rh4, #SIO_R1
05F0 3E24          1688 	outb	@r2, rh4
05F2 CC1C          1689 	ldb	rl4, #PDAVCT+SAVECT
05F4 3E2C          1690 	outb	@r2, rl4
                   1691 
                   1692 RATE04:
05F6 6103  0000*   1693 	ld	r3, ERR_CNT	!r3:=Anzahl der Fehler bei RAM_TEST_SEG0
                   1694 				 (RAM-Zelle ERR_CNT liegt hier im hoechsten
                   1695 				 Segment)!
05FA 97FC          1696 	pop	r12,@r15	!r12 wiederherstellen!
                   1697 
05FC A59F          1698 	set	r9, #%0F
05FE 7D9A          1699 	ldctl	FCW, r9		!segmentierten Mode einstellen!
                   1700 
0600 A1B2          1701 	ld	r2,r11		!Folgeadresse nach RAM_TEST_SEG0!
0602 8966          1702 	xor	r6,r6
0604 A16B          1703 	ld	r11,r6		!Zieloffset!
0606 A16D          1704 	ld	r13,r6		!Quelloffset!
0608 2109  8000    1705 	ld	r9,#%8000	!Anzahl!
060C BBC1  09A0    1706 	ldir	@r10,@r12,r9	!Rueckspeichern Segment 0!
0610 A12B          1707 	ld	r11,r2
                   1708 
0612 1EA8          1709 	jp	@r10		!Ruecksprung ins Segment 0 zu CONTINUE!
0614               1710     end RAM_TEST_SEG0
                   1711 
                   1712 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1713 PROCEDURE MMU_TEST
                   1714 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1715 
                   1716   GLOBAL
0614               1717     _MMU_ procedure
                   1718       entry
0614 ABFD          1719 	dec	r15,#14		!Retten der Saferegister r8-r14!
0616 1CF9  0806    1720 	ldm	@r15,r8,#7
                   1721 	
061A 8888          1722 	xorb	rl0, rl0
061C 3A86  FFC1    1723 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1724 
0620 DC18          1725 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1726 				 mit 2x Backspace beginnt!
0622 4D05  0000*   1727 	ld	ERR_CNT,#%0000	!Fehlerzaehler loeschen!
0626 0000  
                   1728 
0628 8811          1729 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
                   1730 
                   1731 !MMU-ID in Mode-Register eintragen!
062A CA02          1732 	ldb	rl2,#%02
062C 3AA7  00F0    1733 	soutb	ALL_MMU, rl2	!Fuer alle 3 MMU: ID=02!
0630 3AA7  11F0    1734 	SOUTB	ALL_MMU + %1100, RL2	!Reset Violation-Type-Register!
                   1735 
                   1736 !Adresse fuer Segment-Trap und Priv.-Instr.-Trap aus PSAREA retten!
0634 7D95          1737 	ldctl	r9, PSAP	!=PSAPOFF!
0636 6194  0026    1738 	ld	r4, %26(r9)	!Offsetadresse fuer Segment-Trap!
063A 6F04  0000*   1739 	ld	REM_SEGMENT_TRAP, r4
063E 6194  0016    1740 	ld	r4, %16(r9)	!Offsetadresse fuer Priv.-Instr.-Trap!
0642 6F04  0000*   1741 	ld	REM_PRIVINSTR_TRAP, r4
                   1742 !Adresse fuer Segment-Trap und Priv. Instr. Trap in PSAREA neu setzen!
0646 4D95  0022    1743 	ld	%22(r9), #%4000	!FCW=nonsegmented!
064A 4000  
064C 4D95  0024    1744 	ld	%24(r9), #%0000	!Segmentadresse=0!
0650 0000  
0652 4D95  0026    1745 	ld	%26(r9), #SEGMENT_TRAP	!Offsetadresse!
0656 0B98' 
0658 4D95  0012    1746 	ld	%12(r9), #%4000	!FCW=nonsegmented!
065C 4000  
065E 4D95  0014    1747 	ld	%14(r9), #%0000	!Segmentadresse=0!
0662 0000  
0664 4D95  0016    1748 	ld	%16(r9), #PRIVINSTR_TRAP !Offsetadresse!
0668 0B90' 
                   1749 
                   1750 !SDR-Tabellen fuer Test laden! 
066A 210A  E100    1751 	ld	r10, #%E100	!%E100 ... %E100+%FF mit %00 laden!
066E 210B  E101    1752 	ld	r11, #%E100 + 1
0672 8955          1753 	xor	r5, r5
0674 2100  00FF    1754 	ld	r0, #255
0678 2EAD          1755 	ldb	@r10, rl5
067A BAA1  00B0    1756 	ldirb	@r11, @r10, r0
                   1757  
067E 210A  E000    1758 	ld	r10, #%E000	!%E000 ... %E000+%FF mit %00 BIS %FF laden!
                   1759 LD_INC:
0682 2EAD          1760 	ldb	@r10, rl5
0684 A9A0          1761 	inc	r10, #1
0686 A950          1762 	inc	r5, #1
0688 A650          1763 	bitb	rh5, #0
068A E6FB          1764 	jr	z, LD_INC
                   1765  
068C 210A  E200    1766 	ld	r10, #%E200	!%E200 ... %E200+%FF mit %AA laden!
0690 210B  E201    1767 	ld	r11, #%E200 + 1
0694 2105  AAAA    1768 	ld	r5, #%AAAA
0698 2100  00FF    1769 	ld	r0, #255
069C 2EAD          1770 	ldb	@r10, rl5
069E BAA1  00B0    1771 	ldirb	@r11, @r10, r0
                   1772  
06A2 210A  E300    1773 	ld	r10, #%E300	!%E300 ... %E300+%FF mit %55 laden!	
06A6 210B  E301    1774 	ld	r11, #%E300 + 1
06AA 2105  5555    1775 	ld	r5, #%5555
06AE 2100  00FF    1776 	ld	r0, #%00FF
06B2 2EAD          1777 	ldb	@r10, rl5
06B4 BAA1  00B0    1778 	ldirb	@r11, @r10, r0
                   1779 
                   1780 !Schleife L14E2 (Testschritt 80, 81, 82, 83) wird 3x durchlaufen mit 
                   1781 r2=0,2,4 (r2-Zeiger auf 1. MMU-Adresse in MMU_LISTE1 fuer den entsprechenden
                   1782 Durchlauf!
06B8 8922          1783 	xor	r2, r2		!r2=0 (1. Schleifendurchlauf)
                   1784 				 Reihenfolge der MMU's:
                   1785 				 1. CODE-, 2. DATA-, 3. STACK-MMU!
                   1786 				!r2=2 (2. Schleifendurchlauf)
                   1787 				 Reihenfolge der MMU's:
                   1788 				 1. DATA-, 2. STACK-, 3. CODE-MMU!
                   1789 				!r2=4 (3. Schleifendurchlauf)
                   1790 				 Reihenfolge der MMU's:
                   1791 				 1. STACK-, 2. CODE-, 3. DATA-MMU!
                   1792 L14E2:
                   1793 
                   1794 !---------------------------------------------------------
                   1795 Testschritt 80 (0300)
                   1796 Test auf individuelle Adressierbarkeit der einzelnen MMU's
                   1797 ---------------------------------------------------------! 
                   1798 !
                   1799 --- Fehler 80, wenn MMU's nicht einzeln addressierbar ---
                   1800 !
                   1801 
06BA 2108  0080    1802 	ld	r8, #%80	!Fehler 80: MMU's Not Individually Adressable!
06BE DC80          1803 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1804 
06C0 8933          1805 	xor	r3, r3	
                   1806 
                   1807 !64 SDR der 3 MMU's fuellen!
06C2 6126  00AE'   1808 	ld	r6, MMU_LISTE1(r2) !Adresse der 1. MMU des entsprechenden
                   1809 				    Durchlaufes: CODE-MMU (1. Durchlauf)
                   1810 			                    bzw. DATA-MMU (2. Durchlauf)
                   1811 				            bzw. STACK-MMU (3. Durchlauf) !
06C6 210B  E000    1812 	ld	r11, #%E000	!Anfangsadresse der SDR-Tabelle im Speicher!
06CA DD53          1813 	calr	LD_SDR		!64 SDR der 1. MMU  des Durchlaufes fuellen mit
                   1814  			       Inhalt des Speicherbereiches %E000 ... %E000+%FF!
                   1815 
06CC A8A1          1816 	incb	rl2, #%02
06CE 6126  00AE'   1817 	ld	r6, MMU_LISTE1(r2) !Adresse der 2. MMU des entsprechenden
                   1818 				    Durchlaufes: DATA-MMU (1. Durchlauf)
                   1819 					    bzw. STACK-MMU (2. Durchlauf)
                   1820 					    bzw. CODE-MMU (3. Durchlauf) !
06D2 210B  E100    1821 	ld	r11, #%E100	!Anfangsadresse der SDR-Tabelle im Speicher!
06D6 DD59          1822 	calr	LD_SDR		!64 SDR der 2. MMU des Durchlaufes fuellen mit
                   1823 			       Inhalt des Speicherbereiches %E100 ... %E100+%FF!
                   1824 
06D8 A8A1          1825 	incb	rl2, #%02
06DA 6126  00AE'   1826 	ld	r6, MMU_LISTE1(r2) !Adresse der 3. MMU des entsprechenden
                   1827 				    Durchlaufes: STACK-MMU (1.Durchlauf)
                   1828 					    bzw. CODE-MMU (2. Durchlauf)
                   1829 					    bzw. DATA-MMU (3. Durchlauf)!
06DE DD5D          1830 	calr	LD_SDR		!64 SDR der 3. MMU des Durchlaufes fuellen mit
                   1831 			       Inhalt des Speicherbereiches %E100 ... %E100+%FF!
                   1832 
06E0 AAA3          1833 	decb	rl2, #%04	!Zeiger in MMU_LISTE1 wieder auf 1. MMU des
                   1834 				 entsprechenden Durchlaufes stellen!
                   1835 
                   1836 !Vergleich: geschriebener mit rueckgelesener SDR-Tabelle fuer die
                   1837 3 MMU's des entsprechenden Durchlaufes
                   1838 (r3=0: 1. MMU / r3=2: 2. MMU / r3=4: 3. MMU des Durchlaufes)!
                   1839 L150E:
06E2 A139          1840 	ld	r9, r3
06E4 8129          1841 	add	r9, r2
06E6 6196  00AE'   1842 	ld	r6, MMU_LISTE1(r9) !Adresse der 1. bzw. 2. bzw. 3. MMU
                   1843 				    entsprechend r3!
06EA 613B  00B8'   1844 	ld	r11, MMU_LISTE2(r3) !Anfangsadresse der zugehoerigen SDR-
                   1845 				     Tabelle im Speicher!
06EE DD54          1846 	calr	RD_SDR		!Vergleich: geschriebene und rueckgelesene
                   1847 				 SDR-Tabelle; ggf. Fehler 80!
06F0 A8B1          1848 	incb	rl3, #2		! Pointer auf naechste Adresse stellen !
06F2 0A0B  0606    1849 	cpb	rl3, #6
06F6 EEF5          1850 	jr	nz, L150E	!naechste MMU!
                   1851 
                   1852 !----------------------------------
                   1853 Testschritt 81 (0301)
                   1854 Test der SAR- bzw. DSCR-Indizierung
                   1855 ----------------------------------!
                   1856 !
                   1857 --- Fehler 81, wenn die SAR- oder DSCR-Indizierung fehlerhaft ist ---
                   1858 !
                   1859 
06F8 2108  0081    1860 	ld	r8, #%81	!Fehler 81: SAR Or DSCR Indexing Fault!
06FC 0601  0101    1861 	andb	rh1, #%01	!Flagbyte Bit 1-7 loeschen!
0700 DCA1          1862 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1863 
0702 2100  001E    1864 	ld	r0, #%001E	!Anzahl der Bytes der MMU_LISTE3!
                   1865 				!(10 x 3 Bytes)!
0706 6126  00AE'   1866 	ld	r6, MMU_LISTE1(R2) !Adresse der 1. MMU des entsprechenden
                   1867 				    Durchlaufes: CODE-MMU (1. Durchlauf)
                   1868 					    bzw. DATA-MMU (2. Durchlauf)
                   1869 					    bzw. STACK-MMU (3. Durchlauf) !
070A 2103  00BE'   1870 	ld	r3, #MMU_LISTE3
                   1871 !Schleife L1538 wird 10 mal durchlaufen, wobei bei jedem Durchlauf 3 Bytes
                   1872  der MMU_LISTE3 benutzt werden (1.Byte: write SAR; 2.Byte: write DSCR; 
                   1873  3.Byte: Datenwert, der rueckgelesen werden muesste)!
                   1874 L1538:
070E A16A          1875 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0710 010A  0100    1876 	add	r10, #%0100	!Write Segment-Adress-Register (SAR)!
0714 203F          1877 	ldb	rl7, @r3
0716 B2F1  0002    1878 	sllb	rl7, #%02	!Shift 2 nach links!
071A 3A33  00A8    1879 	soutib	@r10, @r3, r0	!Beschreiben SAR mit akt. Byte der MMU_LISTE3!
                   1880 				!incr r3 / decr r0!
                   1881 
071E A16A          1882 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0720 010A  2000    1883 	add	r10, #%2000	!Write Descriptor-Selector-Counter-Reg. (DSCR)!
0724 003F          1884 	addb	rl7, @r3	!rl7=Fehlerpar. (SDR FELD#)!
0726 3A33  00A8    1885 	soutib	@r10, @r3, r0	!Beschreiben DSCR mit akt. Byte der MMU_LISTE3!
                   1886 				!incr r3 / decr r0!
                   1887 
072A A16A          1888 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
072C 010A  0F00    1889 	add	r10, #%0F00	!Read Descriptor and increment SAR!
0730 203D          1890 	ldb	rl5, @r3	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1891 				 rueckgelesen werden muesste))!
0732 2109  0000*   1892 	ld	r9, #REM_MMU_SINOUT !Speicherplatz fuer rueckgelesenen Wert!
0736 3AA1  0098    1893 	sinib	@r9, @r10, r0	!Ruecklesen!
                   1894 				!incr r9 / decr r0!
073A AB90          1895 	dec	r9, #%01
073C 209C          1896 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
073E DCDE          1897 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 81!
0740 A617          1898 	bitb	rh1, #%07
0742 EE06          1899 	jr	nz, L1578	!Fehler aufgetreten, naechster Testschritt!
0744 A930          1900 	inc	r3, #%01	!r3 auf naechstes Byte in MMU_LISTE3 stellen!
0746 8C84          1901 	testb	rl0		!MMU_LISTE3 abgearbeitet?!
0748 EEE2          1902 	jr	nz, L1538	!nein!
                   1903 
                   1904 !--------------------
                   1905 Testschritt 82 (0302)
                   1906 Test der SDR-Daten
                   1907 --------------------!
                   1908 !
                   1909 --- Fehler 82, wenn SDR-Daten 'AA' oder '55' fehlerhaft sind ---
                   1910 !
                   1911 
074A 2108  0082    1912 	ld	r8, #%82	!Fehler 82: SDR 'As' Or '5s' Data Fault!
074E DCC8          1913 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1914 
                   1915 L1578:
0750 210B  E200    1916 	ld	r11, #%E200	!Anfangsadresse der SDR-Tabelle im Speicher!
0754 DD98          1917 	calr	LD_SDR		!64 SDR der 1. MMU des Durchlaufes fuellen
                   1918 			 mit 'AA' (Inhalt Speicherbereich %E200 ... %E200+%FF)!
0756 DD88          1919 	calr	RD_SDR		!Vergleich geschriebene mit rueckgelesene
                   1920 				 SDR-Tabelle; ggf. Fehler 82!
0758 210B  E300    1921 	ld	r11, #%E300	!Anfangsadresse der SDR-Tabelle im Speicher!
075C DD9C          1922 	calr	LD_SDR		!64 SDR der 1. MMU des Durchlaufes fuellen
                   1923 			 mit '55' (Inhalt Speicherbereich %E300 ... %E300+%FF)!
075E DD8C          1924 	calr	RD_SDR		!Vergleich geschriebene mit rueckgelesene
                   1925 				 SDR-Tabelle; ggf. Fehler 82!
                   1926 
                   1927 !----------------------------------
                   1928 Testschritt 83 (0303)
                   1929 Test der MMU-Control-Register-Daten
                   1930 ----------------------------------!
                   1931 !
                   1932 --- Fehler 83, wenn MMU-Control-Register-Daten 'AA' oder '55' 
                   1933                  fehlerhaft sind ---
                   1934 !
                   1935 
0760 2108  0083    1936 	ld	r8, #%83	!Fehler 83: MMU Control Register 'As' Or '5s'
                   1937 					      Fault!
0764 8811          1938 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0766 4D05  0000*   1939 	ld	ERRPAR_ID, #%0025 !Fehlerparameter fuer Fehler 83:
076A 0025  
                   1940 							   r7, rl5, rl4!
076C DCD7          1941 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1942 
076E 2109  0000*   1943 	ld	r9, #REM_MMU_SINOUT !Speicherplatz fuer Testdaten!
0772 0D95  AAAA    1944 	ld	@r9, #%AAAA	!Test mit Daten 'AA'!
0776 C802          1945 	ldb	rl0, #%02	!2 Durchlaeufe fuer Schleife L15A4
                   1946 				 (fuer Daten 'AA' bzw. '55')!
                   1947 L15A4:
                   1948 !Beschreiben der Control-Register aller MMU's!
0778 209D          1949 	ldb	rl5, @r9	!rl5=Fehlerpar. (Testdatenwert)!
077A 3AD7  00F0    1950 	soutb	ALL_MMU + %0000, rl5	!Write Mode-Register!
077E 3AD7  01F0    1951 	soutb	ALL_MMU + %0100, rl5	!Write Segment-Adress-Register (SAR)!
0782 3AD7  20F0    1952 	soutb	ALL_MMU + %2000, rl5	!Write Descriptor-Selector-Counter-
                   1953 					 Register (DSCR)!
                   1954 !Ruecklesen der Control-Register der 1. MMU des Durchlaufes und Vergleich!
0786 A16A          1955 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0788 010A  0000    1956 	add	r10, #%0000	!Read Mode-Register!
078C 3AA1  0B98    1957 	sinib	@r9, @r10, r11	!Ruecklesen Mode-Register!
0790 AB90          1958 	dec	r9, #%01
0792 209C          1959 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
0794 A167          1960 	ld	r7, r6		!r7=Fehlerpar. (MMU CMD#)
                   1961 				 rl7 - MMU-Adresse
                   1962 				 rh7 - Kommando %00: R/W Mode-Register!
0796 DD0A          1963 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1964 
0798 A16A          1965 	ld	r10, r6
079A 010A  0100    1966 	add	r10, #%0100	!Read Segment-Adress-Register (SAR)!
079E 3AA1  0B98    1967 	sinib	@r9, @r10, r11	!Ruecklesen SAR!
07A2 AB90          1968 	dec	r9, #%01
07A4 209C          1969 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07A6 060D  3F3F    1970 	andb	rl5, #%3F	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1971 				 rueckgelesen werden muesste))!
07AA A870          1972 	incb	rh7, #%01	!r7=Fehlerpar. (MMU CMD#)
                   1973 				 rl7 - MMU-Adresse
                   1974 				 rh7 - Kommando %01: R/W SAR!
07AC DD15          1975 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1976 
07AE A16A          1977 	ld	r10, r6
07B0 010A  2000    1978 	add	r10, #%2000	!Read Descriptor-Selector-Counter-Register!
07B4 3AA1  0B98    1979 	sinib	@r9, @r10, r11	!Ruecklesen DSCR!
07B8 AB90          1980 	dec	r9, #%01
07BA 209C          1981 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07BC 060D  0303    1982 	andb	rl5, #%03	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1983 				 rueckgelesen werden muesste))!
07C0 C720          1984 	ldb	rh7, #%20	!r7=Fehlerpar. (MMU CMD#)
                   1985 				 rl7 - MMU-Adresse
                   1986 				 rh7 - Kommando %20: R/W DSCR!
07C2 DD20          1987 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1988 
07C4 0D95  5555    1989 	ld	@r9, #%5555	!Test mit Daten '55'!
07C8 F829          1990 	dbjnz	rl0, L15A4
                   1991 
07CA A8A1          1992 	incb	rl2, #%02
07CC 0A0A  0606    1993 	cpb	rl2, #%06
07D0 5E0E  06BA'   1994 	jp	nz, L14E2	!r2=2 (2. Schleifendurchlauf)!
                   1995 				!bzw.!
                   1996 				!r2=4 (3. Schleifendurchlauf)!
                   1997 
                   1998 
                   1999 !-------------------------------------------
                   2000 Testschritt 84 (0304)
                   2001 Test der Normal-Break-Register-Daten
                   2002 -------------------------------------------!
                   2003 !
                   2004 --- Fehler 84, wenn Normal-Break-Register-Daten 'AA' oder '55' 
                   2005                  fehlerhaft sind ---
                   2006 !
                   2007 
07D4 2108  0084    2008 	ld	r8, #%84	!Fehler 84: System/Normal Break Register
                   2009 				              'As' Or '5s' Fault!
07D8 4D05  0000*   2010 	ld	ERRPAR_ID, #%0085 !korrigiert (original %0094)!
07DC 0085  
                   2011 				  !Fehlerparameter fuer Fehler 84:
                   2012 					 		r6, rl5, rl4 !
07DE 8811          2013 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
07E0 DD11          2014 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2015 	
07E2 2100  0001    2016 	ld	r0,#%0001
07E6 6F00  0000*   2017 	ld	REM_MMU1, r0	!Segmented Jumpers!
07EA 6F00  0000*   2018 	ld	REM_MMU2, r0	!Systemmode (?)!
                   2019 	
07EE 2106  FFD1    2020 	ld	r6, #NBREAK	!Test Normal-Break-Register!
                   2021 L1616:
07F2 2105  AAAA    2022 	ld	r5, #%AAAA	!rl5=Fehlerpar. (Testdatenwert)!
07F6 3E6D          2023 	outb	@r6, rl5	!Break-Reg. beschreiben!
07F8 3C6C          2024 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07FA DD3C          2025 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 84!
                   2026 
07FC 2105  5555    2027 	ld	r5, #%5555	!rl5=Fehlerpar. (Testdatenwert)!
0800 3E6D          2028 	outb	@r6, rl5	!Break-Reg. beschreiben!
0802 3C6C          2029 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
0804 DD41          2030 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 84!
                   2031 
                   2032 
                   2033 !----------------------------------------------
                   2034 Testschritt 85 (0305 'I')
                   2035 Test, ob STACK-MMU beim Limit-Test Trap erzeugt
                   2036 ----------------------------------------------!
                   2037 !
                   2038 --- Fehler 85, wenn STACK-MMU beim Limit-Test keinen Trap erzeugt ---
                   2039 !
                   2040 
                   2041 LB_18A8:
0806 2108  0085    2042 	ld	r8, #%85	!Fehler 85: Stack MMU Did Not Trap On
                   2043 					      Limit Test!
080A DD26          2044 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2045 
080C 2102  9000    2046 	ld	r2, #%9000
0810 3A26  FFD1    2047 	outb	NBREAK, rh2	!Normal-Break-Register mit %90 laden!
                   2048 
0814 2103  00DC'   2049 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
0818 A134          2050 	ld	r4, r3		!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
081A 2105  00E0'   2051 	ld	r5, #MMU_LISTE5	!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
                   2052 LB_18CE:
081E DDCB          2053 	calr	LD_3SDR		!Alle 64 SDR der 3 MMU's programmieren!
                   2054 
0820 2103  E000    2055 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
0824 C004          2056 	ldb	rh0, #%04	!MMU_ID: Stack-MMU muss Trap ausloesen!
0826 CCD2          2057 	ldb	rl4, #%D2	!Fuer Mode-Reg.: STACK-MMU!
0828 DDAF          2058 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 0305!
                   2059 
                   2060 !-------------------------
                   2061 Testschritt 86 (0305 'A')
                   2062 Test auf unerwarteten Trap
                   2063 -------------------------!
                   2064 !
                   2065 --- Fehler 86, wenn ein Trap ausgeloest wird ---
                   2066 !
                   2067 
082A 2108  0086    2068 	ld	r8, #%86	!Fehler 86: Unexpected Trap!
082E DD38          2069 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2070 	
0830 2103  E000    2071 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
0834 8800          2072 	xorb	rh0, rh0	!kein Trap darf ausgeloest werden!
0836 CCD1          2073 	ldb	rl4, #%D1	!Fuer Mode-Reg.: DATA-MMU!
0838 DDB7          2074 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 86!
                   2075 
                   2076 !-------------------------
                   2077 Testschritt 87 (0305 'G')
                   2078 Test auf unerwarteten Trap
                   2079 -------------------------!
                   2080 !
                   2081 --- Fehler 87, wenn ein Trap ausgeloest wird ---
                   2082 !
                   2083 
083A 2103  00DC'   2084 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
083E 2104  00E4'   2085 	ld	r4, #MMU_LISTE6	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0842 A135          2086 	ld	r5, r3		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
                   2087 LB_18FE:
0844 DDDE          2088 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2089 
0846 8977          2090 	xor	r7, r7
0848 DE17          2091 	calr	CLR_CTL_REG	!SAR:=0, DSCR:=0!
084A 2107  0BFA    2092 	ld	r7,  #DATA_MMU+%0B00	!Write SDR0 !
084E 2104  00DC'   2093 	ld	r4, #MMU_LISTE4
0852 2102  0004    2094 	ld	r2, #%0004
0856 3A43  0270    2095 	sotirb	@r7, @r4, r2	
                   2096 
                   2097 !Damit SDR 0 von DATA_MMU ohne Limitbegrenzung , sonst wird bei Testschritt 88 
                   2098  schon durch Befehlslesen ueber SDR0 der DATA_MMU Trap ausgeloest. Test be-
                   2099  ginnt erst bei SDR 2! 
085A 2108  0087    2100 	ld	r8, #%87	!Fehler 87: Unexpected Trap!
085E DD50          2101 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2102 
0860 2103  E000    2103 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
0864 8800          2104 	xorb	rh0, rh0	!kein Trap darf ausgeloest werden!
0866 CCD2          2105 	ldb	rl4, #%D2	!Fuer Mode-Reg.: STACK-MMU!
0868 DDCF          2106 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 0305!
                   2107 
                   2108 !----------------------------------------------
                   2109 Testschritt 88 (0305 'N')
                   2110 Test, ob DATA-MMU beim Limit-Test Trap erzeugt
                   2111 ----------------------------------------------!
                   2112 !
                   2113 --- Fehler 88, wenn DATA-MMU beim Limit-Test keinen Trap erzeugt ---
                   2114 !
                   2115 
086A 2108  0088    2116 	ld	r8, #%88	!Fehler 88: Data MMU Did Not Trap On
                   2117 					      Limit Test!
086E DD58          2118 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2119 
0870 2103  E000    2120 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
0874 C002          2121 	ldb	rh0, #%02	!MMU_ID: DATA-MMU muss Trap ausloesen!
0876 CCD1          2122 	ldb	rl4, #%D1
0878 DDD7          2123 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 88!
                   2124 
                   2125 !--------------------------------------------------
                   2126 Testschritt 89 (0305 'O')
                   2127 Test, ob STACK-MMU beim Read-Only-Test Trap erzeugt
                   2128 --------------------------------------------------!
                   2129 !
                   2130 --- Fehler 89, wenn STACK-MMU beim Read-Only-Test keinen Trap erzeugt ---
                   2131 !
                   2132 
087A 2103  00DC'   2133 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
087E 2104  00E8'   2134 	ld	r4, #MMU_LISTE7	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0882 A145          2135 	ld	r5, r4		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
0884 DDFE          2136 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2137 
0886 2108  0089    2138 	ld	r8, #%89	!Fehler 89: Stack MMU Did Not Trap On
                   2139 					      Read-Only Test!
088A DD66          2140 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2141 
088C 2103  E000    2142 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
0890 C004          2143 	ldb	rh0, #%04	!MMU_ID: STACK-MMU muss Trap ausloesen!
0892 CCD2          2144 	ldb	rl4, #%D2	!Mode-Reg.: STACK-MMU!
0894 DDE5          2145 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 89!
                   2146 
                   2147 !--------------------------------------------------
                   2148 Testschritt 90 (0305 'S')
                   2149 Test, ob DATA-MMU beim Read-Only-Test Trap erzeugt
                   2150 --------------------------------------------------!
                   2151 !
                   2152 --- Fehler 90, wenn DATA-MMU beim Read-Only-Test keinen Trap erzeugt ---
                   2153 !
                   2154 
0896 2108  0090    2155 	ld	r8, #%90 	!Fehler 90: Data MMU Did Not Trap On
                   2156 					      Read-Only Test!
089A DD6E          2157 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2158 
089C 2103  E000    2159 	ld	r3, #%E000	!Offsetadresse fuer Trap-Test!
08A0 C002          2160 	ldb	rh0, #%02	!MMU_ID: DATA-MMU muss Trap ausloesen!
08A2 CCD1          2161 	ldb	rl4, #%D1
08A4 DDED          2162 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 90!
                   2163 
                   2164 !------------------------------------------------
                   2165 Testschritt 91/92 (0306/0307 'T')
                   2166 Test, ob Uebersetzung der DATA-MMU fehlerfrei ist
                   2167 ------------------------------------------------!
                   2168 !
                   2169 --- Fehler 91, wenn Uebersetzung der DATA-MMU fehlerhaft ist ---
                   2170 --- Fehler 92, wenn ein Trap ausgeloest wurde ---
                   2171 !
                   2172 
08A6 2108  0091    2173 	ld	r8, #%91	!Fehler 91: Translation Fault On Data MMU!
                   2174 
08AA 4D05  0000*   2175 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 91:
08AE 009A  
                   2176 							r6, rl7, r5, r4 !
08B0 8811          2177 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
08B2 A411          2178 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
08B4 DD7B          2179 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2180 
08B6 2102  FFFF    2181 	ld	r2, #%FFFF
08BA 3AA6  FFD1    2182 	outb	NBREAK, rl2	!Normal-Break-Register mit %FF laden!
                   2183 
08BE 2103  00DC'   2184 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
08C2 A134          2185 	ld	r4, r3		!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
08C4 A135          2186 	ld	r5, r3		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
08C6 DE1F          2187 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2188 
08C8 8922          2189 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
08CA 2103  E000    2190 	ld	r3, #%E000	!Offsetadresse fuer Test!
08CE 2105  AAAA    2191 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert (auf Offset-
                   2192 				 adresse r3 zu schreiben))!
08D2 2106  00FA    2193 	ld	r6, #DATA_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2194 
                   2195 !Schleife fuer die Segmente 0-63 (r2)!
                   2196 TST_DATA_MMU:
08D6 0D35  0000    2197 	ld	@r3, #%0000	!Speicheradresse %E000 loeschen!
08DA 4D05  0000*   2198 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
08DE 0000  
                   2199 				    wird bei Segment-Trap gesetzt!
                   2200 LB_199E:	
08E0 2100  00D1    2201 	ld	r0, #%00D1
08E4 3A87  00FA    2202 	soutb	DATA_MMU,rl0	!Mode-Register mit %D1 laden (ID=1), d.h.
                   2203 				 DATA-MMU aktivieren!	
08E8 C8D0          2204 	ldb	rl0, #%D0
08EA 3A87  00FC    2205 	soutb	CODE_MMU, rl0	!Mode-Reg.: MSEN,TRNS,MST,ID!
                   2206 
08EE CC06          2207 	ldb	rl4, #%06
08F0 3AC6  FFC1    2208 	outb	S_BNK, rl4	!MMU-Treiber ein!
                   2209 
08F4 7D92          2210 	ldctl	r9, FCW		
08F6 A59F          2211 	set	r9, #%0F	!Segmented Mode ein!
08F8 4D04  0000*   2212 	test	REM_MMU2	!Normal-Mode eingestellt?!
08FC E601          2213 	jr	z, LB_19B2	!ja!
08FE A39E          2214 	res	r9, #%0E	!Normal-Mode einstellen!
                   2215 LB_19B2:
0900 7D9A          2216 	ldctl	FCW, r9
0902 2F25          2217 	ld	@r2, r5		!Speicheradresse rr2 (Segment rh2/Offset %E000)
                   2218 				 mit Datenwert %AAAA beschreiben!
                   2219 
0904 7B0A          2220 	mbit
                   2221 !Privilegierter Befehl im Normal-Mode, fuehrt zu Priv. Instr. Trap. 
                   2222  In der Service-Routine wird in System-Mode umgeschaltet.!
                   2223 
0906 3A06  FFC1    2224 	outb	S_BNK, rh0	!MMU-Treiber aus!
090A 3A07  00F0    2225 	soutb	ALL_MMU, rh0	!MMUs ausschalten!
                   2226 
090E 7F02          2227 	sc	#SC_NSEGV
                   2228 
0910 A02F          2229 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
0912 4D04  0000*   2230 	test	REM_MMU_ID	!Segment-Trap (Routine SEGMENT_TRAP)
                   2231 				 aufgetreten?!
0916 EE09          2232 	jr	nz, L1738	!ja, d.h. Fehler 92!
                   2233 
0918 2134          2234 	ld	r4, @r3		!r4=Fehlerpar. (rueckgelesener Datenwert!
091A DDCC          2235 	calr	BY_WO_CMP	!Vergleich r5/r4; ggf. Fehler 91!
                   2236 
091C A617          2237 	bitb	rh1, #%07	!Fehler aufgetreten?!
091E EE0D          2238 	jr	nz, L1748	!ja, d.h. naechster Testschritt!
                   2239 
0920 A820          2240 	incb	rh2, #%01
0922 0A02  4040    2241 	cpb	rh2, #%40
0926 EED7          2242 	jr	nz, TST_DATA_MMU !naechste logische Segmentnummer!
0928 E808          2243 	jr	L1748		!alle Segmentnummern abgearbeitet, d.h.
                   2244 				 naechster Testschritt!
                   2245 
                   2246 !Fehler 92!
                   2247 L1738:
092A 2108  0092    2248 	ld	r8, #%92	!Fehler 92: Unexpected Trap!
092E 4D05  0000*   2249 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 92:
0932 0098  
                   2250 							r6, rl7, r5 !
                   2251 
0934 6105  0000*   2252 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2253                                   Register BCSR und VTR nach Segment-Trap:
                   2254  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2255 				  rl5= Violation Type Register (VTR) !
0938 DD92          2256 	calr	MSG_ERROR	!Fehlerausgabe!
                   2257 
                   2258 !-------------------------------------------------
                   2259 Testschritt 93/94 (0308/0309 'I')
                   2260 Test, ob Uebersetzung der STACK-MMU fehlerfrei ist
                   2261 -------------------------------------------------!
                   2262 !
                   2263 --- Fehler 93, wenn Uebersetzung der STACK-MMU fehlerhaft ist ---
                   2264 --- Fehler 94, wenn ein Trap ausgeloest wurde ---
                   2265 !
                   2266 
                   2267 L1748:
093A 2108  0093    2268 	ld	r8, #%93	!Fehler 93: Translation Fault On Stack MMU!
093E 4D05  0000*   2269 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 93:
0942 009A  
                   2270 							r6, rl7, r5, r4!
0944 8811          2271 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0946 A411          2272 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
0948 DDC5          2273 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2274 
094A 2100  00D2    2275 	ld	r0, #%00D2
094E 3A06  FFD1    2276 	outb	NBREAK, rh0	!Normal-Break-Register mit %00 laden!
                   2277 
0952 2102  4000    2278 	ld	r2, #%4000	!Zugriff auf STACK_MMU im seg. Normalmode!
                   2279 LB_1A16:
0956 2106  00F6    2280 	ld	r6, #STACK_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2281 
                   2282 !Schleife fuer die Segmente 64-127 (r2)!
                   2283 TST_STACK_MMU:
095A 0D35  0000    2284 	ld	@r3, #%0000	!Speicheradresse %E000 loeschen!
095E 4D05  0000*   2285 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0962 0000  
                   2286 				    wird bei Segment-Trap gesetzt!
                   2287 
0964 C8D2          2288 	ldb	rl0, #%D2
0966 3A87  00F6    2289 	soutb	STACK_MMU, rl0	!Mode-Reg.:MSEN,TRNS,MST,ID!
096A C8D0          2290 	ldb	rl0, #%D0
096C 3A87  00FC    2291 	soutb	CODE_MMU, rl0	!Mode-Reg.:MSEN,TRNS,MST,ID!
0970 C8D1          2292 	ldb	rl0, #%D1
0972 3A87  00FA    2293 	soutb	DATA_MMU, rl0	!Mode-Reg.:MMSEN,TRNS,MST,ID!
                   2294 
0976 CC06          2295 	ldb	rl4, #%06
0978 3AC6  FFC1    2296 	outb	S_BNK, rl4	!MMU-Treiber ein!
                   2297 
097C 7D92          2298 	ldctl	r9, FCW
097E A59F          2299 	set	r9, #%0F	!Segmented Mode ein!
0980 4D04  0000*   2300 	test	REM_MMU2	!Normalmode eingestellt?!
0984 E601          2301 	jr	z, LB_1A42	!Ja!
0986 A39E          2302 	res	r9, #%0E	!Normalmode einstellen!
                   2303 LB_1A42:
0988 7D9A          2304 	ldctl	FCW, r9
098A 2F25          2305 	ld	@r2, r5		!Speicheradresse rr2 (Segment rh2/Offset %E000)
                   2306 				 mit Datenwert %AAAA beschreiben!
098C 7B0A          2307 	mbit
                   2308 !Privilegierter Befehl im Normal-Mode, fuehrt zu Priv. Instr.Trap.
                   2309 In der Service-Routine wird in System-Mode umgeschaltet.!
                   2310 
098E 3A06  FFC1    2311 	outb	S_BNK, rh0	!MMU-Treiber aus!
0992 3A07  00F0    2312 	soutb	ALL_MMU, rh0	!MMUs ausschalten!
0996 7F02          2313 	sc	#SC_NSEGV	
                   2314 
0998 A02F          2315 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
099A 4D04  0000*   2316 	test	REM_MMU_ID	!Segment-Trap (Routine SEGMENT_TRAP)
                   2317 				 aufgetreten?!
099E EE10          2318 	jr	nz, L17AA	!ja, d.h. Fehler 94!
                   2319 
09A0 2134          2320 	ld	r4, @r3		!r4=Fehlerpar. (rueckgelesener Datenwert!
09A2 DE10          2321 	calr	BY_WO_CMP	!Vergleich r5/r4; ggf. Fehler 93!
                   2322 
09A4 A617          2323 	bitb	rh1, #%07	!Fehler aufgetreten?!
09A6 EE14          2324 	jr	nz, L17BA	!ja, d.h. naechster Testschritt!
                   2325 
09A8 A820          2326 	incb	rh2, #%01
09AA 4D04  0000*   2327 	test	REM_MMU1
09AE E604          2328 	jr	z, LB_1A72
09B0 0A02  8080    2329 	cpb	rh2, #%80
09B4 EED2          2330 	jr	nz, TST_STACK_MMU
09B6 E80C          2331 	jr	L17BA
                   2332 LB_1A72:
09B8 0A02  4040    2333 	cpb	rh2, #%40
09BC EECE          2334 	jr	nz, TST_STACK_MMU !naechste logische Segmentnummer!
09BE E808          2335 	jr	L17BA		!alle Segmentnummern abgearbeitet, d.h.
                   2336 				 naechster Testschritt!
                   2337 
                   2338 !Fehler 94!
                   2339 L17AA:
09C0 2108  0094    2340 	ld	r8, #%94	!Fehler 0309: Unexpected Trap!
09C4 4D05  0000*   2341 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 94:
09C8 0098  
                   2342 							r6, rl7, r5 !
                   2343 
09CA 6105  0000*   2344 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2345                                   Register BCSR und VTR nach Segment-Trap:
                   2346  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2347 				  rl5= Violation Type Register (VTR) !
09CE DDDD          2348 	calr	MSG_ERROR	!Fehlerausgabe!
                   2349 
                   2350 !------------------------------------------------
                   2351 Testschritt 95/96 (0310/0311 'C')
                   2352 Test, ob Uebersetzung der CODE-MMU fehlerfrei ist
                   2353 ------------------------------------------------!
                   2354 !
                   2355 --- Fehler 95, wenn Uebersetzung der CODE-MMU fehlerhaft ist ---
                   2356 --- Fehler 96, wenn ein Trap ausgeloest wurde ---
                   2357 !
                   2358 
                   2359 L17BA:
                   2360 
09D0 2108  0095    2361 	ld	r8, #%95	!Fehler 95: Translation Fault On Code MMU!
09D4 4D05  0000*   2362 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 95:
09D8 009A  
                   2363 							r6, rl7, r5, r4 !
09DA 8811          2364 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
09DC A411          2365 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
09DE DE10          2366 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2367 
09E0 4D08  0000*   2368 	clr	REM_MMU2
                   2369 
09E4 7D95          2370 	ldctl	r9, PSAP
09E6 4D95  0026    2371 	ld	%26(r9), #CODE_TRAP !neue Trap-Routine fuer Segment-Trap
09EA 0BEE' 
                   2372 				     in PSAREA eintragen!
09EC 2104  0AD6'   2373 	ld	r4, #CODE_FELD
09F0 2105  E000    2374 	ld	r5, #%E000
09F4 2103  0004    2375 	ld	r3, #%0004
09F8 BA41  0350    2376 	ldirb	@r5, @r4, r3	!CODE_FELD NACH %E000 MOVEN!
                   2377 
09FC 2100  00D0    2378 	ld	r0, #%00D0
0A00 2106  00FC    2379 	ld	r6, #CODE_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2380 
0A04 CB02          2381 	ldb	rl3, #%02	!Kennzeichnung Testschritt 95 (rl3=2)!
0A06 C306          2382 	ldb	rh3, #%06	!Fuer S_BNK!
                   2383 LB_1ACC:
0A08 8922          2384 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
0A0A A125          2385 	ld	r5, r2		!r5=Fehlerpar. (Testdatenwert) = %0000
                   2386 				 (r4 soll durch Abarbeitung von CODE_FELD
                   2387 				 auf diesen Wert gesetzt werden)!
                   2388 
0A0C A12A          2389 	ld	r10, r2		!r10/r11 - Ansprungadresse Marke FKT_TST!
0A0E 210B  0A2E'   2390 	ld	r11, #FKT_TST	!(Segment 0, Offset #FKT_TST)!
                   2391 
0A12 210D  E000    2392 	ld	r13, #%E000	!Ansprungadresse (Offset) fuer CODE_FELD!
                   2393 
                   2394 !fuer Testschritt 95 und 97!
                   2395 !Schleife fuer die Segmente 0(1)-63 (r2)!
                   2396 TST_CODE_MMU:
0A16 A12C          2397 	ld	r12, r2		!Ansprungadresse (Segment) fuer CODE_FELD
                   2398 				 (Segment 0(1)-63)!
0A18 4D05  0000*   2399 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0A1C 0000  
                   2400 				    wird bei Segment-Trap gesetzt!
0A1E 2104  AAAA    2401 	ld	r4, #%AAAA	!r4=Fehlerpar. (zurueckgegebener Datenwert)
                   2402 				 setzen (wird bei Abarbeitung von
                   2403 				 CODE_FELD auf %0000 gesetzt)!
                   2404 
0A22 3A87  00FC    2405 	soutb	CODE_MMU, rl0	!Mode-Reg.:MSEN,TRNS,ID!
                   2406 
0A26 3A36  FFC1    2407 	outb	S_BNK, rh3	!MMU-Treiber ein!
                   2408 
0A2A 7F01          2409 	sc	#SC_SEGV
0A2C 1EC8          2410 	jp	@r12		!Sprung zu CODE_FELD auf Offsetadresse %E000
                   2411 				 im aktuellen Segment (r2) - r4 wird in
                   2412 				 CODE_FELD auf den Wert %0000 gesetzt;
                   2413 				 dann Fortsetzung bei FKT_TST!
                   2414 			!oder!
                   2415 				!Segment-Trap (Routine CODE_TRAP) -
                   2416 				 r4 wird nicht veraendert;
                   2417 				 dann Fortsetzung bei FKT_TST!
                   2418 FKT_TST:
0A2E 7F02          2419 	sc	#SC_NSEGV
0A30 3A06  FFC1    2420 	outb	S_BNK, rh0	!MMU-Treiber aus!
0A34 3A07  00FC    2421 	soutb	CODE_MMU, rh0	!Mode-Register mit %00 laden, d.h.
                   2422 				 CODE-MMU deaktivieren!
                   2423 
0A38 A02F          2424 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
                   2425 
0A3A A6B0          2426 	bitb	rl3, #%00	!rl3=2 bei Testschritt 95;
                   2427 				 rl3=1 bei Testschritt 97!
0A3C EE28          2428 	jr	nz, L1866	!Programmfortsetzung fuer Testschritt 97!
                   2429 
                   2430 !fuer Testschritt 95!
0A3E 4D04  0000*   2431 	test	REM_MMU_ID	!Segment-Trap (Routine CODE_TRAP) aufgetreten?!
0A42 EE2C          2432 	jr	nz, L1874	!ja, d.h. Fehler 96!
                   2433 
0A44 DE61          2434 	calr	BY_WO_CMP	!Vergleich r5/r4, d.h. ob CODE_FELD abge-
                   2435 				 arbeitet wurde und dabei r4 auf 0 gesetzt
                   2436 				 wurde; ggf. Fehler 95!
                   2437 
0A46 A617          2438 	bitb	rh1, #%07	!Fehler aufgetreten?!
0A48 EE04          2439 	jr	nz, L183C	!ja, d.h. naechster Testschritt!
                   2440 				!(korrigiert: im Original L1842)!
                   2441 
                   2442 !fuer Testschritt 95 und 97!
                   2443 L1834:
0A4A A820          2444 	incb	rh2, #%01
0A4C 0A02  4040    2445 	cpb	rh2, #%40
0A50 EEE2          2446 	jr	nz, TST_CODE_MMU !naechste logische Segmentnummer!
                   2447 
                   2448 				!alle Segmentnummern abgearbeitet, d.h.
                   2449 				 naechster Testschritt!
                   2450 
                   2451 !---------------------------------------------
                   2452 Testschritt 97 (0312 'S')
                   2453 Test, ob CODE-MMU beim Limit-Test Trap erzeugt
                   2454 ---------------------------------------------!
                   2455 !
                   2456 --- Fehler 97, wenn CODE-MMU beim Limit-Test keinen Trap erzeugt ---
                   2457 !
                   2458 
                   2459 L183C:
0A52 AAB0          2460 	decb	rl3, #%01	!rl3=1, d.h. Kennzeichnung Testschritt 97;
                   2461 				 rl3=0, d.h. Testschritt 97 beendet!
0A54 8CB4          2462 	testb	rl3
0A56 E62A          2463 	jr	z, MMU_TEST_END	!Ende des Testes!
                   2464 
                   2465 L1842:
0A58 2108  0097    2466 	ld	r8, #%97	!Fehler 97: No Trap On Code MMU Limit Test!
0A5C 8811          2467 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0A5E DE50          2468 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2469 
0A60 93F3          2470 	push	@r15, r3	!r3 retten!
0A62 2103  00E0'   2471 	ld	r3, #MMU_LISTE5	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
0A66 2104  00DC'   2472 	ld	r4, #MMU_LISTE4	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0A6A A145          2473 	ld	r5, r4		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
0A6C DEF2          2474 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2475 
0A6E 8977          2476 	xor	r7, r7
0A70 DF2B          2477 	calr	CLR_CTL_REG	!SAR:=0, DSCR:=0!
0A72 2105  0BFC    2478 	ld	r5, #CODE_MMU+%0B00	!Write SDR0!
0A76 2104  00DC'   2479 	ld 	r4, #MMU_LISTE4
0A7A 2102  0004    2480 	ld	r2, #%0004
0A7E 3A43  0250    2481 	sotirb	@r5, @r4, r2
                   2482 
                   2483 !Da auch die Programmabarbeitung ueber die CODE_MMU (SDR 0) erfolgt,  
                   2484  darf dort keine Limitbegrenzung vorliegen. Test beginnt bei SDR 1!
                   2485 
0A82 97F3          2486 	pop	r3, @r15	!r3 rueckretten!
                   2487 
0A84 2102  0100    2488 	ld	r2, #%0100	!rh2=logische Segmentnummer (1-63)!
0A88 2105  AAAA    2489 	ld	r5, #%AAAA	!ueberfluessig ???!
0A8C E8C4          2490 	jr	TST_CODE_MMU
                   2491 
                   2492 L1866:
0A8E 4D04  0000*   2493 	test	REM_MMU_ID	!Segment-Trap (Routine CODE_TRAP) aufgetreten?!
0A92 EEDB          2494 	jr	nz, L1834	!ja, d.h. kein Fehler;
                   2495 				 naechste Segmentnummer!
                   2496 
0A94 4D05  0000*   2497 	ld	ERRPAR_ID, #%0090 !Fehlerparameter fuer Fehler 97: r6, rl7 !
0A98 0090  
                   2498 
0A9A E807          2499 	jr	L1880		!Fehlerausgabe!
                   2500 
                   2501 !Fehler 96!
                   2502 L1874:
0A9C 2108  0096    2503 	ld	r8, #%96	!Fehler 96: Unexpected Trap!
0AA0 4D05  0000*   2504 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 96:
0AA4 0098  
                   2505 							r6, rl7, r5 !
0AA6 6105  0000*   2506 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2507                                   Register BCSR und VTR nach Segment-Trap:
                   2508  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2509 				  rl5= Violation Type Register (VTR) !
                   2510 
                   2511 L1880:
0AAA DE4B          2512 	calr	MSG_ERROR	!Fehlerausgabe!
                   2513 
                   2514 MMU_TEST_END:
0AAC 7D95          2515 	ldctl	r9, PSAP
0AAE 6104  0000*   2516 	ld	r4, REM_SEGMENT_TRAP
0AB2 6F94  0026    2517 	ld	%26(r9), r4	!Adresse der urspruenglichen Segment-Trap-
                   2518 				 Routine wieder in PSAREA abspeichern!
0AB6 6104  0000*   2519 	ld	r4, REM_PRIVINSTR_TRAP
0ABA 6F94  0016    2520 	ld	%16(r9), r4	!Adresse der urspruenglichen Priv.-Instr.-Trap-
                   2521 				 Routine wieder in PSAREA abspeichern!
0ABE 8888          2522 	xorb	rl0, rl0
0AC0 3A86  FFC1    2523 	outb	S_BNK, rl0	!MMU-Treiber aus!
0AC4 3A87  00F0    2524 	soutb	ALL_MMU, rl0	!Alle MMUs aus!
                   2525 
0AC8 DE63          2526 	calr	WR_2BS		! 2x Backspace, um letzte Testschritt-
                   2527 				 nummer zu ueberschreiben!
0ACA DE6D          2528 	calr	WR_2SP		!2x Space ausgeben!
0ACC DE65          2529 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   2530 
0ACE 1CF1  0806    2531 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0AD2 A9FD          2532 	inc	r15,#14
0AD4 9E08          2533 	ret
                   2534 
                   2535 CODE_FELD:
0AD6 8944          2536 	xor	r4,r4		!r4=Fehlerpar. (zurueckgegebener Datenwert)=
                   2537 				 %0000 (Kennzeichnung, dass CODE_FELD
                   2538 				 abgearbeitet wurde)!
0AD8 1EA8          2539 	jp	@r10		!Segment. Sprung zu FKT_TST!
                   2540 
0ADA               2541     end _MMU_
                   2542 
                   2543 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2544 PROCEDURE RAM_TEST_SEG
                   2545 RAM-Test eines Segmentes
                   2546 Input:	r6 - Segmentnummer des zu testenden Segments
                   2547 	rh1 Bit0=0 - Test nicht in Segment 0
                   2548 	        =1 - Test in Segment 0
                   2549 	r9 - Stand FCW
                   2550 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2551 
                   2552   INTERNAL
0ADA               2553     RAM_TEST_SEG procedure
                   2554       entry
                   2555 
                   2556 !-----------------------------------
                   2557 Testschritt 72 (0100)
                   2558 Test auf fehlerhafte Speicheradresse
                   2559 -----------------------------------!
                   2560 
                   2561 !Die 15 Adressen (0003,0006,000C,0018,0030,0060,00C0,0180,0300,0600,0C00,1800,
                   2562 3000,6000,C000) des betrachteten Segments werden beschrieben und wieder
                   2563 rueckgelesen.
                   2564 --- Fehler 72, wenn eine Speicherzelle fehlerhaft rueckgelesen wurde ---!
                   2565 
0ADA 2108  0072    2566 	ld	r8, #%72	!Fehler 72: MEM. ADDR. FAULT!
                   2567 
0ADE 4D05  0000*   2568 	ld	ERRPAR_ID, #%00E5 !Fehlerparameter fuer Fehler 72:
0AE2 00E5  
                   2569 							<r6>, r7, rl5, rl4 !
0AE4 0601  0101    2570 	andb	rh1, #%01	!Loeschen Bit1-7(rh1);
                   2571 				 Bit1(rh1):=0, d.h. Bytevergleich in BY_WO_CMP!
0AE8 DE95          2572 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2573 
                   2574 !15 Adresse des Segments beschreiben!
                   2575 
0AEA 2107  0003    2576 	ld	r7, #%0003	!Anfangs-Offset-Adresse!
0AEE CD0F          2577 	ldb	rl5, #%0F	!Adressenzaehler: 15 Adresse testen!
                   2578 RATE1:
0AF0 A59F          2579 	set	r9, #%0F
0AF2 7D9A          2580 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0AF4 2E6D          2581 	ldb	@r6, rl5	!Speicherzelle beschreiben
                   2582 				 (mit akt. Stand des Adressenzaehlers rl5)!
0AF6 A39F          2583 	res	r9, #%0F
0AF8 7D9A          2584 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0AFA B370          2585 	rl	r7, #%01	!Offsetadresse um 1 Bit nach links verschieben!
0AFC FD07          2586 	dbjnz	rl5, RATE1	!naechste Adresse!
                   2587 
                   2588 !Ruecklesen der beschriebenen Adressen!
                   2589 
0AFE B370          2590 	rl	r7, #%01	!Anfangs-Offset-Adressse := %0003!
0B00 CD0F          2591 	ldb	rl5, #%0F	!Adressenzaehler!
                   2592 RATE2:
0B02 A59F          2593 	set	r9, #%0F
0B04 7D9A          2594 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B06 206C          2595 	ldb	rl4, @r6	!Speicherzelle ruecklesen!
0B08 A39F          2596 	res	r9, #%0F
0B0A 7D9A          2597 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0B0C DEC5          2598 	calr	BY_WO_CMP	!Vergleich eingetragener Wert (rl5) mit
                   2599 				 rueckgelesenen Wert (rl4); 
                   2600 				 ggf. Fehler 72: Mem Addr Fault!
0B0E A617          2601 	bitb	rh1, #%07	!Fehler aufgetreten?!
0B10 EE02          2602 	jr	nz, RATE3	!ja --> naechster Testschritt!
                   2603 
0B12 B370          2604 	rl	r7, #%01	!Offsetadresse um 1 Bit nach links verschieben!
0B14 FD0A          2605 	dbjnz	rl5, RATE2	!naechste Adresse testen!
                   2606 
                   2607 !--------------------------------
                   2608 Testschritt 73 (0101)
                   2609 Test auf fehlerhafte Datenleitung
                   2610 --------------------------------!
                   2611 
                   2612 !Die Adresse %8000 des betrachteten Segments wird nacheinander mit den Werten
                   2613 0001,0002,0004,0008,0010,0020,0040,0080,0100,0200,0400,0800,1000,2000,4000,
                   2614 8000,0001 (jeweils ein Bit gesetzt) beschrieben und wieder rueckgelesen.
                   2615 --- Fehler 73, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   2616 
                   2617 RATE3:
0B16 2108  0073    2618 	ld	r8, #%73	!Fehler 73: Data Line Fault!
0B1A 4D05  0000*   2619 	ld	ERRPAR_ID, #%00EA !Fehlerparameter fuer Fehler 73, 74, 75:
0B1E 00EA  
                   2620 							<r6>, r7, r5, r4 !
0B20 0601  0101    2621 	andb	rh1, #%01	!Loeschen Bit1-7(rh1)!
0B24 A411          2622 	setb	rh1, #%01	!Bit1(rh1):=1,d.h. WORD-Vergleich in BY_WO_CMP!
0B26 DEB4          2623 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2624 
0B28 2107  8000    2625 	ld	r7, #%8000	!r7:=Offsetadresse!
0B2C 2105  0001    2626 	ld	r5, #1		!r5:=in RAM einzutragender Datenwert 
                   2627 				 (Anfangswert - Bit0 gesetzt)!
0B30 C811          2628 	ldb	rl0, #%11	!rl0:=Anzahl der Schritte!
                   2629 RATE4:
0B32 A59F          2630 	set	r9, #%0F
0B34 7D9A          2631 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B36 2F65          2632 	ld	@r6, r5		!r5 in RAM eintragen!
0B38 2164          2633 	ld	r4, @r6		!r4:=rueckgelesenen Wert!
0B3A A39F          2634 	res	r9, #%0F
0B3C 7D9A          2635 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
                   2636 
0B3E DEDE          2637 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 73!
0B40 A617          2638 	bitb	rh1, #%07	!Fehler aufgetreten?!
0B42 EE02          2639 	jr	nz, RATE5	!ja!
                   2640 
0B44 B350          2641 	rl	r5, #%01	!nein --> naechstes Bit testen!
0B46 F80B          2642 	dbjnz	rl0, RATE4
                   2643 
                   2644 !-----------------------------------------------
                   2645 Testschritt 74, 75 (0102, 0103)
                   2646 Test auf fehlerhafte '%AAAA'- bzw. '%5555'-Daten
                   2647 -----------------------------------------------!
                   2648 
                   2649 !Das ganze betrachtete Segment wird mit dem Datenwert %AAAA bzw. %5555 
                   2650 beschrieben und wieder rueckgelesen.
                   2651 --- Fehler 74, wenn ein %AAAA-Wert fehlerhaft rueckgelesen wurde ---
                   2652 --- Fehler 75, wenn ein %5555-Wert fehlerhaft rueckgelesen wurde ---!
                   2653 
                   2654 RATE5:
0B48 2108  0074    2655 	ld	r8, #%74 	!Fehler 74: 'A' Data Fault!
0B4C 2105  AAAA    2656 	ld	r5, #%AAAA	!zuerst %AAAA in RAM eintragen!
                   2657 RATE6:
0B50 0601  0303    2658 	andb	rh1, #%03	!Loeschen Bit2-7(rh1)!
0B54 DECB          2659 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2660 
0B56 A16C          2661 	ld	r12, r6		!r12=Segnr. Zieladresse:=Segnr. Quelladresse!
0B58 210D  0002    2662 	ld	r13, #%0002	!r13=Offset Zieladresse:= %0002!
0B5C 8977          2663 	xor	r7, r7		!r7=Offset Quelladresse:= %0000!
0B5E 2100  7FFF    2664 	ld	r0, #%7FFF	!r0=WORD-Anzahl fuer ldir!
0B62 A59F          2665 	set	r9, #%0F
0B64 7D9A          2666 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B66 2F65          2667 	ld	@r6, r5
0B68 BB61  00C0    2668 	ldir	@r12, @r6, r0	!ganzes Segment mit r5 beschreiben!
                   2669 
0B6C 8977          2670 	xor	r7, r7		!r7=Anfangs-Offset-Adresse fuer Vergleich:=%0!
0B6E 2100  8000    2671 	ld	r0, #%8000	!r0=Anzahl der Worte fuer Vergleich!
0B72 BB64  005E    2672 	cpir	r5, @r6, r0, nz	!Test ab Adr. 0 (max. bis Segmentende), bis
                   2673 				 zu einer Stelle, wo r5 nicht im RAM steht!
0B76 AB71          2674 	dec	r7, #%02	!r7 zeigt auf fehlerhafte RAM-Adresse!
0B78 2164          2675 	ld	r4, @r6		!fehlerhafte Adresse nochmal lesen!
0B7A A39F          2676 	res	r9, #%0F
0B7C 7D9A          2677 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0B7E DEFE          2678 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 74 bzw. 75!
0B80 0A0D  5555    2679 	cpb	rl5, #%55
0B84 9E06          2680 	ret	z
0B86 2108  0075    2681 	ld	r8, #%75 	!Fehler 75: '5' Data Fault!
0B8A 2105  5555    2682 	ld	r5, #%5555	!Test mit Datenwort %5555!
0B8E E8E0          2683 	jr	RATE6
0B90               2684     end RAM_TEST_SEG
                   2685 
                   2686 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2687 PROCEDURE PRIVINSTR_TRAP
                   2688 Trap-Routine bei Priv.-Instr.-Trap
                   2689 Umschaltung auf Systemmode
                   2690 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2691 
                   2692   INTERNAL
0B90               2693     PRIVINSTR_TRAP procedure
                   2694       entry
0B90 65FE  0002    2695 	set	%02(r15), #%0E
0B94 7F01          2696 	sc	#SC_SEGV
0B96 7B00          2697 	iret
0B98               2698     end PRIVINSTR_TRAP
                   2699 
                   2700 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2701 PROCEDURE SEGMENT_TRAP
                   2702 Trap-Routine bei Segment-Trap
                   2703 Output:	REM_MMU_BCSR - Inhalt Bus-Cycle-Status-Register (BCSR) der MMU bzw. 
                   2704 						0 bei Fehler
                   2705 	REM_MMU_VTR  - Inhalt Violation-Type-Register (VTR) der MMU bzw.
                   2706 						0 bei Fehler
                   2707 	REM_MMU_ID   - MMU_ID (1:CODE-MMU; 2:DATA-MMU; 3:STACK-MMU) bzw.
                   2708 						High-Teil=%FF bei Fehler
                   2709 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2710 
                   2711   INTERNAL
0B98               2712     SEGMENT_TRAP procedure
                   2713       entry
0B98 91F2          2714 	pushl	@r15, rr2
0B9A 61F2  0004    2715 	ld	r2, 4(r15)
0B9E AC2A          2716 	exb	rl2, rh2
0BA0 0702  0007    2717 	and	r2, #%0007	!rl2=MMU_ID!
                   2718 	
0BA4 0A0A  0101    2719 	cpb	rl2, #%01
0BA8 E609          2720 	jr	z, TRAP_CODE	!Trap durch CODE-MMU ausgeloest!
0BAA 0A0A  0202    2721 	cpb	rl2, #%02
0BAE E60B          2722 	jr	z, TRAP_DATA	!Trap durch DATA-MMU ausgeloest!
0BB0 0A0A  0404    2723 	cpb	rl2, #%04
0BB4 E60D          2724 	jr	z, TRAP_STACK	!Trap durch STACK-MMU ausgeloest!
                   2725 !Fehler: falscher MMU_ID!
0BB6 C2FF          2726 	ldb	rh2, #%FF	!High-Teil von REM_MMU_ID auf %FF setzen!
0BB8 8933          2727 	xor	r3, r3		!REM_MMU_BCSR/REM_MMU_VTR auf %00 setzen!
0BBA E80E          2728 	jr	TRAP_OUT
                   2729 
                   2730 TRAP_CODE:
0BBC 3AB5  02FC    2731 	sinb	rl3, CODE_MMU + %0200	!Read VTR!
0BC0 3A35  05FC    2732 	sinb	rh3, CODE_MMU + %0500	!Read BCSR!
0BC4 E809          2733 	jr	TRAP_OUT
                   2734 
                   2735 TRAP_DATA:
0BC6 3AB5  02FA    2736 	sinb	rl3, DATA_MMU + %0200	!Read VTR!
0BCA 3A35  05FA    2737 	sinb	rh3, DATA_MMU + %0500	!Read BCSR!
0BCE E804          2738 	jr	TRAP_OUT
                   2739 
                   2740 TRAP_STACK:
0BD0 3AB5  02F6    2741 	sinb	rl3, STACK_MMU + %0200	!Read VTR!
0BD4 3A35  05F6    2742 	sinb	rh3, STACK_MMU + %0500	!Read BCSR!
                   2743 
                   2744 TRAP_OUT:
0BD8 6F02  0000*   2745 	ld	REM_MMU_ID, r2	!Trap-Werte abspeichern!
0BDC 6F03  0000*   2746 	ld	REM_MMU_BCSR, r3
                   2747 
0BE0 3AA7  11F0    2748 	soutb	ALL_MMU + %1100, rl2 	!Reset VTR!
                   2749 
0BE4 95F2          2750 	popl	rr2, @r15
0BE6 7D92          2751 	ldctl	r9, FCW
0BE8 A59F          2752 	set	r9, #%0F	!Segment-Bit im FCW setzen!
0BEA 7D9A          2753 	ldctl	FCW, r9
0BEC 7B00          2754 	iret	
0BEE               2755     end SEGMENT_TRAP
                   2756 
                   2757 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2758 PROCEDURE CODE_TRAP
                   2759 Trap-Routine fuer Segment-Trap fuer Test der CODE-MMU
                   2760 Input:	rh0 - %00
                   2761 	r11 - Ruecksprungadresse (FKT_TST)
                   2762 Output:	REM_MMU_BCSR - Inhalt Bus-Cycle-Status-Register (BCSR) der CODE-MMU
                   2763 	REM_MMU_VTR  - Inhalt Violation-Type-Register (VTR) der CODE-MMU
                   2764 	REM_MMU_ID   - %FFFF
                   2765 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2766 
                   2767   INTERNAL
0BEE               2768     CODE_TRAP procedure
                   2769       entry
0BEE 3A07  00FC    2770 	soutb	CODE_MMU, rh0	!Mode-Register der CODE-MMU mit %00 laden
                   2771 				 (CODE-MMU deaktivieren)!
0BF2 3A06  FFC1    2772 	outb	S_BNK, rh0	!MMU's ausschalten!
0BF6 010F  0008    2773 	add	r15, #%0008	!(im Original %0009)!
0BFA 93F2          2774 	push	@r15, r2
                   2775 
0BFC 3AA5  02FC    2776 	sinb	rl2, CODE_MMU + %0200	!Read VTR!
0C00 3A25  05FC    2777 	sinb	rh2, CODE_MMU + %0500	!Read BSCR!
0C04 6F02  0000*   2778 	ld	REM_MMU_BCSR, r2
0C08 4D05  0000*   2779 	ld	REM_MMU_ID, #%FFFF
0C0C FFFF  
0C0E 3AA7  11FC    2780 	soutb	CODE_MMU + %1100, rl2	!Reset VTR!
                   2781 
0C12 2102  5000    2782 	ld	r2, #%5000
0C16 7D2A          2783 	ldctl	FCW, r2		!FCW setzen (nonseg./Systemmode/VI=EI/NVI=DI)!
0C18 97F2          2784 	pop	r2, @r15
0C1A 1EB8          2785 	jp	@r11		!Sprung zu FKT_TST!
0C1C               2786     end CODE_TRAP
                   2787 
                   2788 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2789 PROCEDURE CLR_CTL_REG
                   2790 Beschreiben der 2 Control-Register SAR (Segment-Adress-Register) und
                   2791 DSCR (Descriptor-Selector-Counter-Register)
                   2792 Input:	rl7 - Wert fuer SAR
                   2793 	rh7 - Wert fuer DSCR
                   2794 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2795 
                   2796   INTERNAL
0C1C               2797     CLR_CTL_REG procedure
                   2798       entry
0C1C 3AF7  01F0    2799 	soutb	ALL_MMU + %0100, rl7	!Write SAR!
0C20 3A77  20F0    2800 	soutb	ALL_MMU + %2000, rh7	!Write DSCR!
0C24 9E08          2801 	ret	
0C26               2802     end CLR_CTL_REG
                   2803 
                   2804 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2805 PROCEDURE LD_SDR
                   2806 Fuellen der 64 SDR einer MMU
                   2807 Input:	r6  - MMU-Adresse
                   2808 	r11 - Zeiger auf Anfang des Speicherbereiches (%100 Byte lang) mit
                   2809 	      dessen Inhalt die 64 SDR gefuellt werden sollen
                   2810 	      (64 SDR * 4 Byte je SDR = %100 Byte)
                   2811 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2812 
                   2813   INTERNAL
0C26               2814     LD_SDR procedure
                   2815       entry
0C26 5C09  000E    2816 	ldm	RG_FELD, r0, #%0F
0C2A 0000* 
0C2C 8977          2817 	xor	r7, r7
0C2E D00A          2818 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
                   2819 
0C30 0106  0F00    2820 	add	r6, #%0F00	!Write Descriptor and increment SAR!
0C34 2100  0100    2821 	ld	r0, #%0100
0C38 3AB3  0060    2822 	sotirb	@r6, @r11, r0	!alle 64 SDR (zu je 4 Byte) laden!
                   2823 
0C3C 8977          2824 	xor	r7, r7
0C3E D012          2825 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
0C40 5C01  000E    2826 	ldm	r0, RG_FELD, #%0F
0C44 0000* 
0C46 9E08          2827 	ret	
0C48               2828     end LD_SDR
                   2829 
                   2830 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2831 PROCEDURE RD_SDR
                   2832 Ruecklesen der 64 SDR einer MMU und Vergleich mit urspruenglich geladener SDR
                   2833 ggf. Fehler 80 bzw. 82
                   2834 Input:	r6  - MMU-Adresse
                   2835 	r11 - Zeiger auf Anfang des Speicherbereiches, mit dessen Inhalt die
                   2836 	      64 SDR gefuellt wurden
                   2837 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2838 
                   2839   INTERNAL
0C48               2840     RD_SDR procedure
                   2841       entry
0C48 91F2          2842 	pushl	@r15, rr2
0C4A 93FB          2843 	push	@r15, r11
0C4C 4D05  0000*   2844 	ld	ERRPAR_ID, #%0095 !Fehlerparameter fuer Fehler 80,81,82:
0C50 0095  
                   2845 							r6, rl7, rl5, rl4!
0C52 8811          2846 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
                   2847 
0C54 0106  0F00    2848 	add	r6, #%0F00	!Read Descriptor and increment SAR!
0C58 210A  E400    2849 	ld	r10, #%E400	!Anfangsadresse Puffer fuer rueckgelesene SDR!
0C5C 2100  0100    2850 	ld	r0, #%0100
0C60 3A61  00A0    2851 	sinirb	@r10, @r6, r0	!64 SDR der MMU zuruecklesen!
                   2852  
0C64 210A  E400    2853 	ld	r10, #%E400
0C68 2100  0100    2854 	ld	r0, #%0100
0C6C BAA6  00BE    2855 	cpsirb	@r11, @r10, r0, nz !Vergleich!
                   2856 				   !Befehl cpsirb wird beendet, bei Ungleich-
                   2857 				    heit von @r11/@10 bzw. wenn Bytezahl r0
                   2858 				    abgearbeitet ist!
0C70 ABA0          2859 	dec	r10, #%01
0C72 ABB0          2860 	dec	r11, #%01
0C74 20AC          2861 	ldb	rl4, @r10	!rl4=Fehlerpar. (zurueckgelesener Datenwert)!
0C76 20BD          2862 	ldb	rl5, @r11	!rl5=Fehlerpar. (Testdatenwert)!
0C78 030A  E400    2863 	sub	r10, #%E400
0C7C A1A7          2864 	ld	r7, r10		!rl7=Fehlerpar. (SDR FELD#)!
0C7E 0306  0F00    2865 	sub	r6, #%0F00	!r6=Fehlerpar. (MMU PORT#)!
0C82 DF80          2866 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 80 bzw. 82!
0C84 97FB          2867 	pop	r11, @r15
0C86 95F2          2868 	popl	rr2, @r15
0C88 9E08          2869 	ret	
0C8A               2870     end RD_SDR
                   2871 
                   2872 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2873 PROCEDURE LD_3SDR
                   2874 Fuellen der 64 SDR (zu je 4 Byte) der CODE-, DATA- und STACK-MMU
                   2875 Input:	r3 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2876 	     dessen Inhalt die 64 SDR der CODE-MMU gefuellt werden sollen
                   2877 	r4 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2878 	     dessen Inhalt die 64 SDR der DATA-MMU gefuellt werden sollen
                   2879 	r5 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2880 	     dessen Inhalt die 64 SDR der STACK-MMU gefuellt werden sollen
                   2881 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2882 
                   2883   INTERNAL
0C8A               2884     LD_3SDR procedure
                   2885       entry
0C8A 5C09  000E    2886 	ldm	RG_FELD, r0, #%0F
0C8E 0000* 
0C90 8977          2887 	xor	r7, r7
0C92 D03C          2888 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
                   2889 
0C94 C840          2890 	ldb	rl0, #%40		!Anzahl der SDR (64)!
0C96 2109  0FFC    2891 	ld	r9, #CODE_MMU + %0F00	!Write Descriptor and increment SAR!
0C9A 210A  0FFA    2892 	ld	r10, #DATA_MMU + %0F00 	!Write Descriptor and increment SAR!
0C9E 210B  0FF6    2893 	ld	r11, #STACK_MMU + %0F00	!Write Descriptor and increment SAR!
                   2894 LD_3LOOP:
0CA2 2102  0004    2895 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CA6 3A33  0290    2896 	sotirb	@r9, @r3, r2		!SDR CODE_MMU programmieren!
0CAA AB33          2897 	dec	r3, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
                   2898 
0CAC 2102  0004    2899 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CB0 3A43  02A0    2900 	sotirb	@r10, @r4, r2		!SDR DATA_MMU programmieren!
0CB4 AB43          2901 	dec	r4, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
                   2902 
0CB6 2102  0004    2903 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CBA 3A53  02B0    2904 	sotirb	@r11, @r5, r2		!SDR STACK_MMU programmieren!
0CBE AB53          2905 	dec	r5, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
0CC0 F810          2906 	dbjnz	rl0, LD_3LOOP		!naechstes SDR!
                   2907 
0CC2 D054          2908 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
0CC4 5C01  000E    2909 	ldm	r0, RG_FELD, #%0F
0CC8 0000* 
0CCA 9E08          2910 	ret	
0CCC               2911     end LD_3SDR
                   2912 
                   2913 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2914 PROCEDURE SEGMENT_TRAP_TEST
                   2915 Test, ob beim Beschreiben der Offsetadresse (r3) in jedem Segment ein Trap
                   2916 ausgeloest wird
                   2917 Input:	r3  - Offsetadresse fuer Trap-Test (Adresse, die in jedem Segment
                   2918 	      beschrieben werden soll)
                   2919 	rh0 - MMU_ID fuer MMU, die Trap ausloesen muss (2:DATA-MMU;4:STACK-MMU)
                   2920 	      bzw. rh0=0, wenn kein Segment-Trap erwartet wird
                   2921 	rl4 - ???
                   2922 Fehler 85, wenn
                   2923 - Segment-Trap nicht von der erwarteten MMU ausgeloest wurde (bei rh0=2,4)
                   2924 - Segment-Trap ausgeloest wurde, obwohl nicht erwartet (bei rh0=0)
                   2925 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2926 
                   2927   INTERNAL
0CCC               2928     SEGMENT_TRAP_TEST procedure
                   2929       entry
0CCC 91F2          2930 	pushl	@r15, rr2	!r2, r3 retten!
0CCE 93F9          2931 	push	@r15, r9	!r9 retten!
0CD0 8811          2932 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0CD2 8922          2933 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
0CD4 C202          2934 	ldb	rh2, #%02
0CD6 A6C1          2935 	bitb	rl4, #%01	!ID=2? (STACK-MMU)!
0CD8 E601          2936 	jr	z, L1ABE	!nein!
0CDA C242          2937 	ldb	rh2, #%42
                   2938 L1ABE:
0CDC 4D05  0000*   2939 	ld	ERRPAR_ID, #%0050 !Fehlerparameter fuer Fehler 85: rl6, rl7!
0CE0 0050  
0CE2 4D05  0000*   2940 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0CE6 0000  
                   2941 				    wird bei Segment-Trap gesetzt!
0CE8 8844          2942 	xorb	rh4, rh4
0CEA A6C1          2943 	bitb	rl4, #%01	!ID=2? (STACK-MMU)!
0CEC E609          2944 	jr	z, LB_24D0	!nein!
0CEE 3AC7  00F6    2945 	soutb	STACK_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0CF2 C480          2946 	ldb	rh4, #%80
0CF4 3A47  00FC    2947 	soutb	CODE_MMU, rh4	!Mode-Reg.: MSEN,ID!
0CF8 C481          2948 	ldb	rh4, #%81
0CFA 3A47  00FA    2949 	soutb	DATA_MMU, rh4	!Mode-Reg.: MSEN,ID!
0CFE E813          2950 	jr	LB_250E
                   2951 LB_24D0:
0D00 A6C0          2952 	bitb	rl4, #%00	!ID=1 ? (DATA-MMU)!
0D02 E609          2953 	jr	z, LB_24E6	!nein!
0D04 3AC7  00FA    2954 	soutb	DATA_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0D08 C480          2955 	ldb	rh4, #%80
0D0A 3A47  00FC    2956 	soutb	CODE_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D0E C482          2957 	ldb	rh4, #%82
0D10 3A47  00F6    2958 	soutb	STACK_MMU, rh4	!Mode-Reg.: MSEN, ID!
0D14 E808          2959 	jr	LB_250E
                   2960 LB_24E6:			!CODE-MMU!
0D16 3AC7  00FC    2961 	soutb	CODE_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0D1A C481          2962 	ldb	rh4, #%81
0D1C 3A47  00FA    2963 	soutb	DATA_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D20 C482          2964 	ldb	rh4, #%82
0D22 3A47  00F6    2965 	soutb	STACK_MMU, rh4	!Mode-Reg.: MSEN,ID!
                   2966 
                   2967 LB_250E:
0D26 C806          2968 	ldb	rl0, #%06	
0D28 3A86  FFC1    2969 	outb	S_BNK, rl0	!MMU-Treiber ein; Segmentierter User!
                   2970 
0D2C 7D92          2971 	ldctl	r9, FCW
0D2E A59F          2972 	set	r9, #%0F	!Segmented Mode ein!
0D30 4D04  0000*   2973 	test	REM_MMU2	!Normal-Mode eingstellt?!
0D34 E601          2974 	jr	z, LB_251A	!ja!
0D36 A39E          2975 	res	r9, #%0E	!Normal-Mode ein, um Zugriff auf STACK-MMU zu 
                   2976  				 ermoeglichen!
                   2977 LB_251A:
0D38 7D9A          2978 	ldctl	FCW, r9
                   2979 
0D3A 2F25          2980 	ld	@r2, r5		!Speicherzelle (Segment r2 / Offset r3)
                   2981 				 beschreiben!
                   2982 
                   2983 !Segmentverletzung soll erfolgen und zu Segment-Trap fuehren !
                   2984 
0D3C 7B0A          2985 	mbit
                   2986 
                   2987 !Priviligierter Befehl im Normal-Mode, fuehrt zu Priv. Instr. Trap. In der 
                   2988 Service-Routine wird in System-Mode umgeschaltet.!
                   2989 	
0D3E 8888          2990 	xorb	rl0, rl0
0D40 3A86  FFC1    2991 	outb	S_BNK, rl0	!MMU-Treiber aus!
0D44 3A87  00F0    2992 	soutb	ALL_MMU, rl0	!MMUs ausschalten!
                   2993 
0D48 7F02          2994 	sc	#SC_NSEGV	!Nonsegment. Mode ein!
                   2995 
0D4A 6106  0000*   2996 	ld	r6, REM_MMU_ID	!rl6=Fehlerpar. (MMU ID#)!
0D4E 8C64          2997 	testb	rh6	
0D50 EE12          2998 	jr	nz, L1B12	!Fehler 85 mit Fehlerpar. rl6, rl7:
                   2999 				 Segment-Trap mit falschem MMU_ID aufgetreten
                   3000 				 (nicht 1,2,4 - siehe SEGMENT_TRAP)!
0D52 8AE0          3001 	cpb	rh0, rl6	!Vergleich MMU_ID des Segment-Traps mit dem
                   3002 				 erwarteten MMU_ID!
0D54 EE0B          3003 	jr	nz, L1B08	!Fehler 85 mit Fehlerpar. rl6, rl7, r5:
                   3004 				 Segment-Trap erfolgte nicht mit erwarteten
                   3005 				 MMU_ID (bei rh0=2,4)
                   3006 				 bzw.
                   3007 				 Segment-Trap aufgetreten, obwohl keiner
                   3008 				 auftreten durfte (bei rh0=0)!
                   3009 L1AFE:
0D56 A820          3010 	incb	rh2, #%01	!Naechstes SDR!
0D58 A6C1          3011 	bitb	rl4, #%01	!STACK-MMU ?!
0D5A E604          3012 	jr	z, LB_254C	!nein!
0D5C 0A02  8080    3013 	cpb	rh2, #%80	!Alle SDR (66-128) behandelt ?!
0D60 EEBD          3014 	jr	nz, L1ABE	!nein!
0D62 E80D          3015 	jr	L1B1C		!ja!
                   3016 LB_254C:
0D64 0A02  4040    3017 	cpb	rh2, #%40	!Alle SDR (2-63) behandelt ?!
0D68 EEB9          3018 	jr	nz, L1ABE	!naechste logische Segmentnummer!
0D6A E809          3019 	jr	L1B1C		!alle Segmentnummern abgearbeitet,d.h. Ende!
                   3020 
                   3021 !Fehlereinsprung!
                   3022 L1B08:
0D6C 4D05  0000*   3023 	ld	ERRPAR_ID, #%0058 !Fehlerparameter fuer Fehler 85:
0D70 0058  
                   3024 							rl6, rl7, r5 !
0D72 6105  0000*   3025 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   3026                                   Register BCSR und VTR nach Segment-Trap:
                   3027  				  rh5= Bus Cycle Status Register (BCSR) / 
                   3028 				  rl5= Violation Type Register (VTR) !
                   3029 !Fehlereinsprung!
                   3030 L1B12:
0D76 A02F          3031 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#)!
0D78 DFB2          3032 	calr	MSG_ERROR	!Fehlerausgabe!
0D7A A617          3033 	bitb	rh1, #%07	!MSG_ERROR seit dem letzen Loeschen von rh1
                   3034 				 (am Anfang dieser Prozedur) bereits zweimal
                   3035 				 durchlaufen? !
0D7C E6EC          3036 	jr	z, L1AFE	!nein, d.h. naechste logische Segmentnummer!
                   3037 
                   3038 L1B1C:
0D7E 97F9          3039 	pop	r9, @r15
0D80 95F2          3040 	popl	rr2, @r15
0D82 9E08          3041 	ret	
0D84               3042     end SEGMENT_TRAP_TEST
                   3043 
                   3044 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3045 PROCEDURE BY_WO_CMP
                   3046 Vergleich zweier Byte-Register (rl4, rl5) bzw. zweier Word-Register (r4, r5); 
                   3047 bei Ungleichheit Fehlermeldung (MSG_ERROR)
                   3048 Input:	rl4/rl5 bzw. r4/r5 - zu vergleichende Register
                   3049 	rh1 Bit0=0 - Test nicht in Segment 0
                   3050 	        =1 - Test in Segment 0 
                   3051 	    Bit1=0 - Byte-Vergleich (rl4,rl5)
                   3052 	        =1 - Word-Vergleich (r4,r5)
                   3053 	r8,r7,r6,ERRPAR_ID - siehe Prozedur MSG_ERROR
                   3054 OUTPUT: siehe Prozedur MSG_ERROR (nur bei Abarbeitung von MSG_ERROR)
                   3055 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3056 
                   3057   INTERNAL
0D84               3058     BY_WO_CMP procedure
                   3059       entry
0D84 A611          3060 	bitb	rh1, #%01
0D86 E603          3061 	jr	z, BYWO_BY	!Byte-Vergleich!
0D88 8B45          3062 	cp	r5, r4		!Word-Vergleich!
0D8A 9E06          3063 	ret	z		!kein Fehler!
0D8C E802          3064 	jr	BYWO_ERR	!Fehler!
                   3065 BYWO_BY:
0D8E 8ACD          3066 	cpb	rl5, rl4	!Byte-Vergleich!
0D90 9E06          3067 	ret	z		!kein Fehler!
                   3068 
                   3069 BYWO_ERR:
0D92 A610          3070 	bitb	rh1, #%00	!Test in Segment 0?!
0D94 E640          3071 	jr	z, MSG_ERROR	!nein!
                   3072 
0D96 3A24  FFC1    3073 	inb	rh2, S_BNK	!ja!
0D9A A220          3074 	resb	rh2, #%00
0D9C 3A26  FFC1    3075 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
0DA0 DFC6          3076 	calr	MSG_ERROR	!Fehlerausgabe!
0DA2 3A24  FFC1    3077 	inb	rh2, S_BNK
0DA6 A420          3078 	setb	rh2, #%00
0DA8 3A26  FFC1    3079 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
0DAC 9E08          3080 	ret	
0DAE               3081     end BY_WO_CMP
                   3082 
                   3083 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3084 PROCEDURE FAT_ERR
                   3085 Ausgabe von T_ERR, Fehlerzeile und T_FERR auf Terminal
                   3086 Input:	siehe Prozedur MSG_ERROR
                   3087 Output: r2 - Stand Fehlerzaehler (ERR_CNT)
                   3088 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3089 
                   3090   INTERNAL
0DAE               3091     FAT_ERR procedure
                   3092       entry
0DAE DFCD          3093 	calr	MSG_ERROR	!Ausgabe T_ERR und Fehlerzeile auf Terminal!
                   3094 
                   3095 FAT_ERR1:
0DB0 DFD7          3096 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3097 				 nummer zu ueberschreiben!
0DB2 2102  0034'   3098 	ld	r2, #T_FERR
0DB6 7F0C          3099 	sc	#SC_WR_MSG	!Ausgabe T_FERR auf Terminal!
0DB8 7F10          3100 	sc	#SC_WR_OUTBFF_CR !Ausgabe CR auf Terminal!
0DBA 6102  0000*   3101 	ld	r2, ERR_CNT
0DBE 9E08          3102 	ret
0DC0               3103     end FAT_ERR
                   3104  
                   3105 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3106 PROCEDURE WR_TESTNR
                   3107 Ausgabe der Testschrittnummer auf Terminal
                   3108 Input:	r8 - Testschrittnummer
                   3109 	rh1 Bit0=0 - Test nicht in Segment 0
                   3110 	        =1 - Test in Segment 0 
                   3111 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3112 
                   3113   INTERNAL
0DC0               3114     WR_TESTNR procedure
                   3115       entry
0DC0 5C09  000E    3116 	ldm	RG_FELD, r0, #%0F
0DC4 0000* 
0DC6 A610          3117 	bitb	rh1, #%00	!Test in Segment 0?!
0DC8 E605          3118 	jr	z, WRTST1	!nein!
                   3119 
0DCA 3A24  FFC1    3120 	inb	rh2, S_BNK	!ja!
0DCE A220          3121 	resb	rh2, #%00
0DD0 3A26  FFC1    3122 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
                   3123 
                   3124 WRTST1:
0DD4 DFE9          3125 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3126 				 nummer zu ueberschreiben!
0DD6 A185          3127 	ld	r5, r8
0DD8 7F12          3128 	sc	#SC_BTOH8	!Testschrittnummer (aus rl5) in Ausgabepuffer 
                   3129 				 OUTBFF eintragen!
0DDA 7F26          3130 	sc	#SC_WR_OUTBFF	!Inhalt von OUTBFF auf Terminal ausgeben!
                   3131 
0DDC A610          3132 	bitb	rh1, #%00	!Test in Segment 0?!
0DDE E605          3133 	jr	z, WRTST2	!nein!
                   3134 
0DE0 3A24  FFC1    3135 	inb	rh2, S_BNK
0DE4 A420          3136 	setb	rh2, #%00
0DE6 3A26  FFC1    3137 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
                   3138 
                   3139 WRTST2:
0DEA 5C01  000E    3140 	ldm	r0, RG_FELD, #%0F
0DEE 0000* 
0DF0 9E08          3141 	ret
0DF2               3142     end WR_TESTNR	
                   3143 
                   3144 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3145 PROCEDURE WR_2SP
                   3146 Ausgabe von 2 Space auf Terminal
                   3147 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3148 
                   3149   INTERNAL
0DF2               3150     WR_2SP procedure
                   3151       entry
0DF2 91F0          3152 	pushl	@r15, rr0
0DF4 91F2          3153 	pushl	@r15, rr2
                   3154 
0DF6 C820          3155 	ldb	rl0, #' '
0DF8 7F06          3156 	sc	#SC_TYWR
0DFA C820          3157 	ldb	rl0, #' '
0DFC 7F06          3158 	sc	#SC_TYWR
                   3159 
0DFE 95F2          3160 	popl	rr2, @r15
0E00 95F0          3161 	popl	rr0, @r15
0E02 9E08          3162 	ret
0E04               3163     end WR_2SP
                   3164 	
                   3165 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3166 PROCEDURE WR_2BS
                   3167 Ausgabe von 2 Backspace auf Terminal
                   3168 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3169 
                   3170   INTERNAL
0E04               3171     WR_2BS procedure
                   3172       entry
0E04 91F0          3173 	pushl	@r15, rr0
0E06 91F2          3174 	pushl	@r15, rr2
                   3175 
0E08 C808          3176 	ldb	rl0, #BS
0E0A 7F06          3177 	sc	#SC_TYWR
0E0C C808          3178 	ldb	rl0, #BS
0E0E 7F06          3179 	sc	#SC_TYWR
                   3180 
0E10 95F2          3181 	popl	rr2, @r15
0E12 95F0          3182 	popl	rr0, @r15
0E14 9E08          3183 	ret
0E16               3184     end WR_2BS
                   3185 
                   3186 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3187 PROCEDURE MSG_ERROR
                   3188 Ausgabe T_ERR und Fehlerzeile (Fehlernummer und max. 4 Parameter) auf Terminal
                   3189 Input:	r8 - Fehlernummer
                   3190 	r6 - 1. Parameter der Fehlerzeile
                   3191 	r7 - 2. Parameter der Fehlerzeile
                   3192 	r5 - 3. Parameter der Fehlerzeile
                   3193 	r4 - 4. Parameter der Fehlerzeile
                   3194 	ERRPAR_ID - Spezifizierung, als was die 4 Fehlerparameter auszugeben
                   3195 	            sind:
                   3196  		    Bit 7,6 (ERRPAR_ID) fuer Parameter 1 (r6)
                   3197 		    Bit 5,4 (ERRPAR_ID) fuer Parameter 2 (r7)
                   3198 		    Bit 3,2 (ERRPAR_ID) fuer Parameter 3 (r5)
                   3199 		    Bit 1,0 (ERRPAR_ID) fuer Parameter 4 (r4)
                   3200 		    mit
                   3201 		    Bit x,x = 00 --> Parameter ist nicht auszugeben
                   3202 		    Bit x,x = 01 --> Ausgabe des rl-Reg. des Parameters
                   3203 		    Bit x,x = 10 --> Ausgabe des r-Reg. des Parameters
                   3204 		    Bit x,x = 11 --> Ausgabe des rh-Reg. des Parameters als
                   3205 				     Segmentnummer ('<yy>')
                   3206 Output:	ERR_CNT - Fehlerzaehler wurde incr., wenn Bit2(rh1)=0 war
                   3207 	Bit2(rh1) := 0
                   3208 	Bit6(rh1) := 1 
                   3209 	Bit7(rh1) := 1 , wenn Bit6(rh1) vorher =1 war
                   3210 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3211 
                   3212   INTERNAL
0E16               3213     MSG_ERROR procedure
                   3214       entry
0E16 5C09  000E    3215 	ldm	RG_FELD, r0, #%0F	!Registerinhalte r0-r14 retten!
0E1A 0000* 
0E1C DE7D          3216 	calr	MEM_MSG_ERR	!Fehlermeldung in ERR_LST eintragen!
0E1E 5C01  000E    3217 	ldm	r0, RG_FELD, #%0F
0E22 0000* 
                   3218 
                   3219 MSG_ERR1:
0E24 5C09  000E    3220 	ldm	RG_FELD, r0, #%0F
0E28 0000* 
                   3221 
0E2A 93F4          3222 	push	@r15, r4	!4. Parameter!
0E2C 93F5          3223 	push	@r15, r5	!3. Parameter!
0E2E 93F7          3224 	push	@r15, r7	!2. Parameter!
0E30 93F6          3225 	push	@r15, r6	!1. Parameter!
0E32 93F8          3226 	push	@r15, r8	!Fehlernummer!
                   3227 
0E34 D019          3228 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3229 				 nummer zu ueberschreiben!
                   3230 	
0E36 2102  0028'   3231 	ld	r2, #T_ERR
0E3A 5F00  0000*   3232 	call	WR_MSG		!Ausgabe Text T_ERR auf Terminal!
                   3233 !Aufbau der Fehlerzeile im Ausgabepuffer OUTBFF und Ausgabe auf Terminal!
0E3E 97F5          3234 	pop	r5, @r15
0E40 7F12          3235 	sc	#SC_BTOH8	!Fehlernummer in Ausgabepuffer OUTBFF eintr.!
0E42 C920          3236 	ldb	rl1, #' '
0E44 7F16          3237 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E46 C920          3238 	ldb	rl1, #' '
0E48 7F16          3239 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E4A C920          3240 	ldb	rl1, #' '
0E4C 7F16          3241 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
                   3242 	
0E4E 6107  0000*   3243 	ld	r7, ERRPAR_ID	!rl7 := Parameter-Identifier fuer Fehlerzeile!	
0E52 2106  0004    3244 	ld	r6, #%0004	!r6 := Anzahl der Parameter (=4)!
                   3245 MSER2:
0E56 8877          3246 	xorb	rh7, rh7	!rh7 loeschen!
0E58 B372          3247 	rl	r7, #%02	!Parameter-Identifier fuer betrachteten
                   3248 				 Parameter in rh7 schieben (Bit 0,1)!
0E5A 97F5          3249 	pop	r5, @r15	!r5 := betrachteter Parameter!	
0E5C 0A07  0101    3250 	cpb	rh7, #%01	!Parameter-Identifier = 1 ?!
0E60 EE02          3251 	jr	nz, MSER3	!nein!
                   3252 
0E62 7F12          3253 	sc	#SC_BTOH8	!ja --> rl-Reg. des Par. in OUTBFF eintr.!
0E64 E80A          3254 	jr	MSER5		!naechster Parameter!
                   3255 
                   3256 MSER3:
0E66 0A07  0202    3257 	cpb	rh7, #%02	!Parameter-Identifier = 2 ?!
0E6A EE02          3258 	jr	nz, MSER4	!nein!
                   3259 
0E6C 7F0E          3260 	sc	#SC_BTOH16	!ja --> r-Reg. des Par. in OUTBFF eintr.!
0E6E E805          3261 	jr	MSER5		!naechster Parameter!
                   3262 
                   3263 MSER4:
0E70 0A07  0303    3264 	cpb	rh7, #%03	!Parameter-Identifier = 3 ?!
0E74 EE02          3265 	jr	nz, MSER5	!nein --> Parameter nicht ausgeben!
                   3266 
0E76 A05D          3267 	ldb	rl5, rh5	!ja --> rh-Reg. des Parameters als!
0E78 7F14          3268 	sc	#SC_PUT_SEGNR	!Segmentnummer in OUTBFF eintragen!
                   3269 
                   3270 MSER5:
0E7A C920          3271 	ldb	rl1, #' '
0E7C 7F16          3272 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E7E F695          3273 	djnz	r6, MSER2	!naechster Parameter!
                   3274 
0E80 7F10          3275 	sc	#SC_WR_OUTBFF_CR !Ausgabe Inhalt OUTBFF mit CR auf Terminal!
0E82 D049          3276 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   3277 				 mit 2x Backspace beginnt!
                   3278 
0E84 5C01  000E    3279 	ldm	r0, RG_FELD, #%0F	!gerettete Registerinhalte r0-r14
0E88 0000* 
                   3280 					 zurueckspeichern!	
                   3281 
0E8A A612          3282 	bitb	rh1, #%02
0E8C EE02          3283 	jr	nz, LB_2286
0E8E 6900  0000*   3284 	inc	ERR_CNT, #%01	!Fehlerzaehler incr!
                   3285 LB_2286:
0E92 A212          3286 	resb	rh1, #%02
                   3287 
0E94 A616          3288 	bitb	rh1, #%06
0E96 E601          3289 	jr	z, MSER6
0E98 A417          3290 	setb	rh1, #%07	!SET Bit7(rh1), wenn Bit6(rh1)=1!
                   3291 MSER6:
0E9A A416          3292 	setb	rh1, #%06	!SET Bit6(rh1), wenn Bit6(rh1)=0!
0E9C 9E08          3293 	ret	
0E9E               3294     end MSG_ERROR
                   3295  
                   3296 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3297 PROCEDURE _MSG_MAXSEG
                   3298 Ausgabe  T_SEG/NSEG, TJUM, T_MAXS und hoechste Segmentnummer auf Terminal
                   3299 Output: r2 - Stand Fehlerzaehler (ERR_CNT)
                   3300 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3301 
                   3302   GLOBAL
0E9E               3303     _MSG_MAXSEG procedure
                   3304       entry
0E9E ABFD          3305 	dec	r15,#14		!Retten der Saferegister r8-r14!
0EA0 1CF9  0806    3306 	ldm	@r15,r8,#7
                   3307 	
0EA4 8888          3308 	xorb	rl0, rl0
0EA6 3A86  FFC1    3309 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   3310 
                   3311 
0EAA D05D          3312 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   3313 				 mit 2x Backspace beginnt!
0EAC 4D05  0000*   3314 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0EB0 0000  
                   3315 	
0EB2 2102  006C'   3316 	ld	r2, #T_MAXS
0EB6 7F0C          3317 	sc	#SC_WR_MSG	!Ausgabe Text T_MAXS auf Terminal!
0EB8 600D  0000*   3318 	ldb	rl5, MAX_SEGNR
0EBC 7F14          3319 	sc	#SC_PUT_SEGNR	!hoechste Segmentnr. in OUTBFF eintragen!
0EBE 7F10          3320 	sc	#SC_WR_OUTBFF_CR !Ausgabe der hoechsten Segmentnummer auf
                   3321 				  Terminal (mit CR)!
                   3322 
0EC0 1CF1  0806    3323 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0EC4 A9FD          3324 	inc	r15,#14
0EC6 9E08          3325 	ret	
0EC8               3326     end _MSG_MAXSEG
                   3327 
                   3328 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3329 PROCEDURE CRC_TEST
                   3330 CRC-Berechnung und Vergleich mit vorgegebenen Sollwert
                   3331 --- bei Fehler Sprung zu FAT_ERR und Ruecksprung zu Monitor ---
                   3332 
                   3333 (bei der CRC-Berechnung wird beginnend bei der angeg. Anfangsadresse nur
                   3334 jedes zweite Byte in die CRC-Berechnung einbezogen, da der Maschinenkode
                   3335 auf den EPROM's separiert ist (even/odd))
                   3336 
                   3337 Input:	r2 - Speicheranfangsadresse
                   3338 	r3 - Anzahl der in die CRC-Bildung einzubeziehenden Bytes
                   3339 	r4 - erwartete Pruefsumme
                   3340 	r5 - negierte erwartete Pruefsumme
                   3341 Output: r6 - Pruefsumme
                   3342 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3343 
                   3344   INTERNAL
0EC8               3345     CRC_TEST procedure
                   3346       entry
                   3347 !Vergleich erwartete Pruefsumme mit negierter erwarteter Pruefsumme!
0EC8 8945          3348 	xor	r5, r4
0ECA 0B05  FFFF    3349 	cp	r5, #%FFFF
0ECE EE25          3350 	jr	nz, CRCERR	!Fehler!
                   3351 
                   3352 !Berechnung der Pruefsumme!
0ED0 2106  FFFF    3353 	ld	r6, #-1
0ED4 2028          3354 CRC:	ldb	rl0, @r2
0ED6 8868          3355 	xorb	rl0, rh6
0ED8 A086          3356 	ldb	rh6, rl0
0EDA B284          3357 	rrb	rl0
0EDC B284          3358 	rrb	rl0
0EDE B284          3359 	rrb 	rl0
0EE0 B284          3360 	rrb	rl0
0EE2 0608  0F0F    3361 	andb	rl0, #%0F
0EE6 8868          3362 	xorb	rl0, rh6
0EE8 A086          3363 	ldb	rh6, rl0
0EEA B284          3364 	rrb	rl0
0EEC B284          3365 	rrb	rl0
0EEE B284          3366 	rrb	rl0
0EF0 A080          3367 	ldb	rh0, rl0
0EF2 0608  1F1F    3368 	andb	rl0, #%1F
0EF6 88E8          3369 	xorb	rl0, rl6
0EF8 A08E          3370 	ldb	rl6, rl0
0EFA A008          3371 	ldb	rl0, rh0
0EFC B284          3372 	rrb	rl0
0EFE 0608  F0F0    3373 	andb	rl0, #%F0
0F02 88E8          3374 	xorb	rl0, rl6
0F04 A08E          3375 	ldb	rl6, rl0
0F06 A008          3376 	ldb	rl0, rh0
0F08 0608  E0E0    3377 	andb	rl0, #%E0
0F0C 8868          3378 	xorb	rl0, rh6
0F0E A0E6          3379 	ldb	rh6, rl6
0F10 A08E          3380 	ldb	rl6, rl0
                   3381 
0F12 A921          3382 	inc	r2, #2		!naechstes Byte!
0F14 F3A1          3383 	djnz	r3, CRC
                   3384 
                   3385 !Vergleich der berechneten mit der erwarteten Pruefsumme!
0F16 8B46          3386 	cp	r6, r4
0F18 9E06          3387 	ret	z		!kein Fehler!
                   3388 CRCERR:
0F1A 97F5          3389 	pop	r5, @r15	!UP-RET aufheben!
0F1C 5E08  0DAE'   3390 	jp	FAT_ERR		!Fehlerabsprung!
0F20               3391     end CRC_TEST
                   3392 
                   3393 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3394 PROCEDURE PIO_TEST1
                   3395 
                   3396 Input:	r6 - PIO-Datenadresse
                   3397 	r7 - PIO-Controladresse
                   3398 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3399 
                   3400   INTERNAL
0F20               3401     PIO_TEST1 procedure
                   3402       entry
0F20 CD55          3403 	ldb	rl5, #%55	!rl5=Fehlerpar. (Testdatenwert)!
                   3404 				!Restriktion!
0F22 0B06  FFA3    3405 	cp	r6, #PIO2D_B
0F26 EE01          3406 	jr	nz, PIOTST11
0F28 CD75          3407 	ldb	rl5, #%75	!BIT5=1!
                   3408 
                   3409 PIOTST11:			!Restriktion: fuer Kanal kein Ausgabemode!
0F2A C8CF          3410 	ldb	rl0, #%CF	!PIO-Bitmode!
0F2C 3E78          3411 	outb	@r7, rl0
0F2E C800          3412 	ldb	rl0, #%00	!alle Bits auf Ausgabe!
0F30 3E78          3413 	outb	@r7, rl0
0F32 C807          3414 	ldb	rl0, #%07	!kein Interrupt!
0F34 3E78          3415 	outb	@r7, rl0
                   3416 
0F36 3E6D          3417 	outb	@r6, rl5	!Ausgabe des Testdatenwertes!
0F38 3C6C          3418 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgel. Datenwert)!
0F3A D0DC          3419 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 50!
                   3420 
                   3421 				!Restriktion!
0F3C C84F          3422 	ldb	rl0, #%4F	!PIO-Eingabemode!
0F3E 3E78          3423 	outb	@r7, rl0
                   3424 
0F40 0A0D  AAAA    3425 	cpb	rl5, #%AA
0F44 9E06          3426 	ret	z
0F46 CDAA          3427 	ldb	rl5, #%AA	!rl5=Fehlerpar. (naechster Testdatenwert)!
0F48 E8F0          3428 	jr	PIOTST11
0F4A               3429     end PIO_TEST1
                   3430 
                   3431 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3432 PROCEDURE CTC_TEST1
                   3433 
                   3434 Input:	r6 - CTC-Kanaladresse
                   3435 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3436 
                   3437   INTERNAL
0F4A               3438     CTC_TEST1 procedure
                   3439       entry
0F4A CDAA          3440 	ldb	rl5, #%AA	!rl5=Fehlerpar. (Testdatenwert)!
                   3441 CTCTST11:
0F4C 7C01          3442 	di	vi
0F4E C827          3443 	ldb	rl0, #%27	!Zeitgeber, Vorteiler 256!
0F50 3E68          3444 	outb	@r6, rl0
0F52 3E6D          3445 	outb	@r6, rl5	!Ausgabe des Testdatenwertes (Zeitkonstante)!
0F54 3C6C          3446 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgel. Datenwert)!
0F56 7C05          3447 	ei	vi
0F58 DFDF          3448 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
0F5A D0EC          3449 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 55!
0F5C 0A0D  5555    3450 	cpb	rl5, #%55
0F60 9E06          3451 	ret	z
0F62 CD55          3452 	ldb	rl5, #%55	!rl5=Fehlerpar. (naechster Testdatenwert)!
0F64 E8F3          3453 	jr	CTCTST11
0F66               3454     end CTC_TEST1
                   3455 
                   3456 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3457 PROCEDURE CTC_TEST2
                   3458 
                   3459 Input:	r6 - CTC-Kanaladresse
                   3460 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3461 
                   3462   INTERNAL
0F66               3463     CTC_TEST2 procedure
                   3464       entry
0F66 C807          3465 	ldb	rl0, #%07	!Zeitgeber, Vorteiler 16!
0F68 3E68          3466 	outb	@r6, rl0
0F6A CDFF          3467 	ldb	rl5, #%FF	!Zeitkonstante!
0F6C 3E6D          3468 	outb	@r6, rl5
                   3469 
0F6E C802          3470 	ldb	rl0, #2		!bestimmte Zeit warten!
                   3471 CTCTST21:
0F70 F801          3472 	dbjnz	rl0, CTCTST21
                   3473 	
0F72 3C6C          3474 	inb	rl4, @r6	!Zeitkonstante ruecklesen!
0F74 DFED          3475 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
                   3476 
0F76 8ADC          3477 	cpb	rl4, rl5
0F78 5E06  0E16'   3478 	jp	z, MSG_ERROR	!Fehler 56: Kanal zaehlt nicht!
0F7C 9E08          3479 	ret		
0F7E               3480     end CTC_TEST2
                   3481 
                   3482 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3483 PROCEDURE CTC_TEST3
                   3484 
                   3485 Input:	r6 - CTC-Kanaladresse
                   3486 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3487 
                   3488   INTERNAL
0F7E               3489     CTC_TEST3 procedure
                   3490       entry
0F7E C887          3491 	ldb	rl0, #%87	!Zeitgeber, Vorteiler 16, Int!
0F80 3E68          3492 	outb	@r6, rl0
                   3493 
0F82 4D05  0000*   3494 	ld	REM_INT, #0	!Interruptmerkerzelle loeschen!
0F86 0000  
                   3495 
0F88 C820          3496 	ldb	rl0, #%20	!Zeitkonstante!
0F8A 3E68          3497 	outb	@r6, rl0
                   3498 
0F8C C8FF          3499 	ldb	rl0, #%FF	!bestimmte Zeit auf Interrupt warten!
                   3500 CTCTST31:
0F8E 4D04  0000*   3501 	test	REM_INT		!Interrupt aufgetreten?!
0F92 EE04          3502 	jr	nz, CTC_INIT	!ja --> CTC-Kanal rueckssetzen,
                   3503 				        ggf. neu initialisieren!
0F94 F804          3504 	dbjnz	rl0, CTCTST31
                   3505 
0F96 DFFE          3506 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
0F98 5E08  0E16'   3507 	jp	MSG_ERROR	!Fehler 57!
0F9C               3508     end CTC_TEST3
                   3509 
                   3510 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3511 PROCEDURE CTC_INIT
                   3512 CTC-Kanal ruecksetzen;
                   3513 ggf. Neuprogrammierung von bereits programmierten Kanaelen (CTC0_0/CTC0_1)
                   3514 
                   3515 Input:	r6 - CTC-Kanaladresse
                   3516 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3517 
                   3518   INTERNAL
0F9C               3519     CTC_INIT procedure
                   3520       entry
0F9C C803          3521 	ldb	rl0, #%03	!CTC-Reset!
0F9E 3E68          3522 	outb	@r6, rl0
                   3523 
0FA0 0B06  FFA9    3524 	cp	r6, #CTC0_0
0FA4 5E06  0000*   3525 	jp	z, INIT_CTC0_0	!CTC0_0 fuer LOAD/SEND wieder initialisieren!
                   3526 
0FA8 0B06  FFAB    3527 	cp	r6, #CTC0_1
0FAC 9E0E          3528 	ret	nz
0FAE 4C04  40AC    3529 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0FB2 9E0E          3530 	ret	nz		!ja!
0FB4 5E08  0000*   3531 	jp	INIT_CTC0_1	!CTC0_1 fuer Terminalkanal SIO0_B wieder init.!
0FB8               3532     end CTC_INIT
                   3533 
                   3534 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3535 ISR CTC_ISR
                   3536 
                   3537 Input:  r6 - CTC-Kanaladresse
                   3538 Output:	REM_INT := %FFFF
                   3539 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3540 
                   3541   INTERNAL
0FB8               3542     CTC_ISR procedure
                   3543       entry
0FB8 7C01          3544 	di	vi
0FBA 93F0          3545 	push	@r15, r0
0FBC 4D05  0000*   3546 	ld	REM_INT, #%FFFF
0FC0 FFFF  
0FC2 C803          3547 	ldb	rl0, #%03	!CTC-Reset!
0FC4 3E68          3548 	outb	@r6, rl0
0FC6 2100  ED4D    3549 	ld	r0, #%ED4D	!U880-RETI ausgeben!
0FCA 3A06  FFE1    3550 	outb	RETI_P, rh0
0FCE 3A86  FFE1    3551 	outb	RETI_P, rl0
0FD2 97F0          3552 	pop	r0, @r15
0FD4 7C05          3553 	ei	vi
0FD6 7F01          3554 	sc	#SC_SEGV
0FD8 8D07          3555 	nop
0FDA 7B00          3556 	iret
0FDC               3557     end CTC_ISR
                   3558 
                   3559 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3560 PROCEDURE SIO_TEST1
                   3561 
                   3562 Input:	r6 - SIO-Datenadresse (nur Kanal B des entsprechenden SIO's)
                   3563 	r7 - SIO-Controladresse (nur Kanal B des entsprechenden SIO's)
                   3564 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3565 
                   3566   INTERNAL
0FDC               3567     SIO_TEST1 procedure
                   3568       entry
0FDC CDAA          3569 	ldb	rl5, #%AA	!rl5=Fehlerpar. (Testdatenwert)!
                   3570 SIOTST11:
0FDE C818          3571 	ldb	rl0, #SIO_R0+COMM3 !SIO-Kanal ruecksetzen!
0FE0 3E78          3572 	outb	@r7, rl0
                   3573 
0FE2 C811          3574 	ldb	rl0, #SIO_R1+COMM2
0FE4 C000          3575 	ldb	rh0, #%00	!Status veraendert Vektor nicht!
0FE6 3E78          3576 	outb	@r7, rl0
0FE8 3E70          3577 	outb	@r7, rh0
                   3578 
0FEA C812          3579 	ldb	rl0, #SIO_R2+COMM2
0FEC 3E78          3580 	outb	@r7, rl0	!Schreibregister 2 adressieren!
0FEE 3E7D          3581 	outb	@r7, rl5	!Ausgabe des Testdatenwertes an Int.-Reg.!
                   3582 
0FF0 3E78          3583 	outb	@r7, rl0	!Leseregister 2 adressieren!
0FF2 3C7C          3584 	inb	rl4, @r7	!rl4=Fehlerpar. (rueckgel. Datenwert)!
                   3585 
0FF4 DFB0          3586 	calr	SIO_INIT	!SIO-Port ggf. neu initialisieren!
0FF6 D13A          3587 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 55!
0FF8 0A0D  5555    3588 	cpb	rl5, #%55
0FFC 9E06          3589 	ret	z
0FFE CD55          3590 	ldb	rl5, #%55	!rl5=Fehlerpar. (naechster Testdatenwert)!
1000 E8EE          3591 	jr	SIOTST11
1002               3592     end SIO_TEST1
                   3593 
                   3594 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3595 PROCEDURE SIO0_A_TEST2 
                   3596           SIO0_B_TEST2
                   3597           SIO1_A_TEST2
                   3598           SIO1_B_TEST2
                   3599 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3600 
                   3601   INTERNAL
1002               3602     SIO0_A_TEST2 procedure
                   3603       entry
1002 2106  FF81    3604 	ld	r6, #SIO0D_A	!SIO-Datenadresse!
1006 2107  FF85    3605 	ld	r7, #SIO0C_A	!SIO-Controladresse!
100A 2105  FFA9    3606 	ld	r5, #CTC0_0	!zugehoeriger CTC-Kanal fuer Baudrate!
100E 2104  FF87    3607 	ld	r4, #SIO0C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3608 				 (Ausgabe nur an Kanal B des SIO's)!
1012 2103  FF85    3609 	ld	r3, #SIO0C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3610 				 (Ausgabe nur an Kanal A des SIO's)!
1016 E821          3611 	jr	SIO_TEST2
                   3612 
                   3613 SIO0_B_TEST2:
1018 2106  FF83    3614 	ld	r6, #SIO0D_B	!SIO-Datenadresse!
101C 2107  FF87    3615 	ld	r7, #SIO0C_B	!SIO-Controladresse!
1020 2105  FFAB    3616 	ld	r5, #CTC0_1	!zugehoeriger CTC-Kanal fuer Baudrate!
1024 2104  FF87    3617 	ld	r4, #SIO0C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3618 				 (Ausgabe nur an Kanal B des SIO's)!
1028 2103  FF85    3619 	ld	r3, #SIO0C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3620 				 (Ausgabe nur an Kanal A des SIO's)!
102C E816          3621 	jr	SIO_TEST2
                   3622 
                   3623 SIO1_A_TEST2:
102E 2106  FF89    3624 	ld	r6, #SIO1D_A	!SIO-Datenadresse!
1032 2107  FF8D    3625 	ld	r7, #SIO1C_A	!SIO-Controladresse!
1036 2105  FFAD    3626 	ld	r5, #CTC0_2	!zugehoeriger CTC-Kanal fuer Baudrate!
103A 2104  FF8F    3627 	ld	r4, #SIO1C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3628 				 (Ausgabe nur an Kanal B des SIO's)!
103E 2103  FF8D    3629 	ld	r3, #SIO1C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3630 				 (Ausgabe nur an Kanal A des SIO's)!
1042 E80B          3631 	jr	SIO_TEST2
                   3632 
                   3633 SIO1_B_TEST2:
1044 2106  FF8B    3634 	ld	r6, #SIO1D_B	!SIO-Datenadresse!
1048 2107  FF8F    3635 	ld	r7, #SIO1C_B	!SIO-Controladresse!
104C 2105  FFB1    3636 	ld	r5, #CTC1_0	!zugehoeriger CTC-Kanal fuer Baudrate!
1050 2104  FF8F    3637 	ld	r4, #SIO1C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3638 				 (Ausgabe nur an Kanal B des SIO's)!
1054 2103  FF8D    3639 	ld	r3, #SIO1C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3640 				 (Ausgabe nur an Kanal A des SIO's)!
1058 E800          3641 	jr	SIO_TEST2
                   3642 
                   3643 SIO_TEST2:
105A C057          3644 	ldb	rh0, #%57	!zugehoerigen CTC-Kanal fuer Baudrate progr.!
105C C802          3645 	ldb	rl0, #%02	!9600 Baud!
105E 3E50          3646 	outb	@r5, rh0
1060 3E58          3647 	outb	@r5, rl0
                   3648 
1062 2102  05F2'   3649 	ld	r2, #ITAB_SIO	!SIO-Kanal programmieren!
1066 2100  0009    3650 	ld	r0, #9
106A 3A22  0070    3651 	otirb	@r7, @r2, r0
106E 2102  05FB'   3652 	ld	r2, #ITAB_SIO_INTVEK
1072 2100  0002    3653 	ld	r0, #2
1076 3A22  0040    3654 	otirb	@r4, @r2, r0
                   3655 
107A 4D05  0000*   3656 	ld	REM_INT, #0	!Interruptmerkerzelle loeschen!
107E 0000  
                   3657 
1080 C800          3658 	ldb	rl0, #%00	
1082 3E68          3659 	outb	@r6, rl0	!Datenausgabe!
                   3660 
1084 2100  1000    3661 	ld	r0, #%1000	!bestimmte Zeit auf Interrupt warten!
                   3662 SIOTST21:
1088 4D04  0000*   3663 	test	REM_INT		!Interrupt aufgetreten?!
108C EE04          3664 	jr	nz, SIO_INIT	!ja!
108E F084          3665 	djnz	r0, SIOTST21
                   3666 
1090 DFFE          3667 	calr	SIO_INIT	!ggf. SIO-Port neu initialisieren!
1092 5E08  0E16'   3668 	jp	MSG_ERROR	!Fehler 61!
1096               3669     end SIO0_A_TEST2
                   3670 
                   3671   INTERNAL
05F2 18  14  8C    3672 ITAB_SIO ARRAY [* BYTE] := [SIO_R0+COMM3
05F5 03  00  05  
05F8 68  11  02  
                   3673                             SIO_R4 + COMM2
                   3674                             S2 + C32 + NOPRTY
                   3675                             SIO_R3
                   3676                             0			!Empfaenger aus!
                   3677                             SIO_R5
                   3678                             XENABLE + T8	!Sender ein!
                   3679                             SIO_R1 + COMM2
                   3680                             XMTRIE]		!Senderinterrupt ein!
                   3681 
05FB 02  20        3682 ITAB_SIO_INTVEK ARRAY [* BYTE] := [SIO_R2
                   3683 				   %20]		!VI_TAB_REST in PSAREA!
                   3684 
                   3685 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3686 PROCEDURE SIO_INIT
                   3687 Ruecksetzen des SIO- und CTC-Kanals;
                   3688 ggf. Neuprogrammierung von bereits programmierten Kanaelen 
                   3689 (SIO0_A/SIO0_B und CTC0_0/CTC0_1)
                   3690 
                   3691 Input:	r7 - SIO-Controladresse
                   3692 	r5 - zugeh. CTC-Kanaladresse fuer Baudrate
                   3693 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3694 
                   3695   INTERNAL
1096               3696     SIO_INIT procedure
                   3697       entry
1096 C818          3698 	ldb	rl0, #SIO_R0+COMM3 !SIO-Kanal ruecksetzen!
1098 3E78          3699 	outb	@r7, rl0
109A C803          3700 	ldb	rl0, #%03	!CTC-Kanal ruecksetzen!
109C 3E58          3701 	outb	@r5, rl0
                   3702 
109E 0B07  FF85    3703 	cp	r7, #SIO0C_A	!SIO0_A?!
10A2 EE04          3704 	jr	nz, SIOINIT1	!nein!
                   3705 
10A4 5F00  0000*   3706 	call	INIT_CTC0_0	!CTC0_0 fuer SIO0_A initialisieren!
10A8 5E08  0000*   3707 	jp	INIT_SIO0_A	!SIO0_A fuer LOAD/SEND wieder initialisieren!
                   3708 
                   3709 SIOINIT1:
10AC 0B07  FF87    3710 	cp	r7, #SIO0C_B	!SIO0_B!
10B0 9E0E          3711 	ret	nz		!nein!
                   3712 
10B2 4C04  40AC    3713 	testb	PTYPORT		!8-Bit-Teil aktiv?!
10B6 5E0E  0000*   3714 	jp	nz, INIT_SIO0_A	!ja --> SIO0_B nicht initialisieren, aber
                   3715 				 Interruptvektor fuer SIO0_A wieder init., da
                   3716 				 er bei Test von SIO0_B zerstoert wurde!
                   3717 
10BA 5F00  0000*   3718 	call	INIT_CTC0_1	!nein --> Terminalkanal SIO0_B wieder init.!
10BE 5E08  0000*   3719 	jp	INIT_SIO0_B	
10C2               3720     end SIO_INIT
                   3721 
                   3722 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3723 ISR SIO_ISR
                   3724 
                   3725 Input:  r7 - SIO-Controladresse
                   3726 	r3 - zugeh. SIO-Controladresse fuer RETI-Ausgabe (Kanal A des SIO's)
                   3727 Output:	REM_INT := %FFFF
                   3728 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3729 
                   3730   INTERNAL
10C2               3731     SIO_ISR procedure
                   3732       entry
10C2 93F0          3733 	push	@r15, r0
10C4 4D05  0000*   3734 	ld	REM_INT, #%FFFF
10C8 FFFF  
                   3735 
10CA C818          3736 	ldb	rl0, #SIO_R0+COMM3
10CC 3E78          3737 	outb	@r7, rl0	!SIO-Kanal zuruecksetzen!
                   3738 
10CE C838          3739 	ldb	rl0, #SIO_R0+RFI
10D0 3E38          3740 	outb	@r3, rl0	!RETI an SIO ausgeben!
                   3741 	
10D2 97F0          3742 	pop	r0, @r15
10D4 7F01          3743 	sc	#SC_SEGV
10D6 8D07          3744 	nop
10D8 7B00          3745 	iret
10DA               3746     end SIO_ISR
                   3747 
                   3748 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3749 DO_WDC
                   3750 Fuer WDC-Test lese/schreibzugriff auf Sec.1, Kopf1, Zyl.0, Drive0
                   3751 Inputs:	rh7= Kommandocode
                   3752 	 r3= Pufferadresse
                   3753 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3754 
                   3755 INTERNAL
10DA               3756    DO_WDC procedure
                   3757 	entry
                   3758 
10DA CF00          3759 	ldb	rl7,#0			! Laufwerks-Nr. !
10DC 2106  0000    3760 	ld	r6,#0			! Zylinder-Nr.  !
10E0 C501          3761 	ldb	rh5,#1			! Kopf-Nr.      !
10E2 CD01          3762 	ldb	rl5,#1			! Sektor-Nr.    !
10E4 2104  0200    3763 	ld	r4,#sizeof BUFFER	! Sektorlaenge  !
10E8 5F00  0000*   3764 	call	wdc			! WDC-Treiber   !
10EC 9E08          3765 	ret
                   3766 
10EE               3767 end DO_WDC
                   3768 
                   3769 
                   3770 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3771 _INI_ERR_LST
                   3772 Initialisierung fuer Fehlerlistenausgabe
                   3773  ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3774 
                   3775 GLOBAL
10EE               3776   _INI_ERR_LST procedure
                   3777       entry
10EE ABFD          3778 	dec	r15, #14	!Retten der Safereg. r8-r14!
10F0 1CF9  0806    3779 	ldm	@r15,r8,#7
                   3780 
10F4 8900          3781 	xor	r0, r0		!Loeschen r0!
10F6 3A86  FFC1    3782 	outb	S_BNK, rl0	!Monitor PROM & RAM einschalten!
                   3783 
10FA 4D05  00FC'   3784 	ld	CNT_ERR_LST, #0	!Loeschen Zaehler fuer Eintrag. in ERR_LST!
10FE 0000  
1100 6F00  00FE'   3785 	ld	CUM_CNT_ERR, r0	!Loeschen des kumulat. Zaehlers!
                   3786 
1104 2101  0102'   3787 	ld	r1, #ERR_LST
1108 2102  0104'   3788 	ld	r2, #ERR_LST+2
110C 2103  0077    3789 	ld 	r3, #119
1110 2F10          3790 	ld	@r1, r0		!Erstes WORD loeschen!
1112 BB11  0320    3791 	ldir	@r2, @r1, r3	!Ganzen Bereich ERR_LST LOESCHEN!
                   3792 
1116 4D05  0100'   3793 	ld	PTR_ERR_LST, #ERR_LST-2	!Pointer fuer Ausgabe von ERR_LST!
111A 0100' 
                   3794 
111C 1CF1  0806    3795 	ldm	r8, @r15, #7	!Rueckretten der Saferegister!
1120 A9FD          3796 	inc	r15, #14
1122 9E08          3797 	ret
1124               3798       end  _INI_ERR_LST
                   3799 
                   3800 
                   3801 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3802 MEM_MSG_ERR   
                   3803 Speichern der Fehlermeldung in ERR_LST.
                   3804 Aufruf aus MSG_ERROR (Eingabeparameter siehe dort).
                   3805 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3806 
                   3807   INTERNAL
1124               3808     MEM_MSG_ERR   procedure
                   3809       entry
1124 210A  01F0'   3810 	ld	r10, #ERR_LST+238	!Letzte Eintragung in ERR_LST!  
1128 210B  01E4'   3811 	ld	r11, #ERR_LST+226	!Vorletzte Eintragung in ERR_LST!
112C 210C  0072    3812 	ld	r12, #114		!Zaehler:=114, d.h. 19 Eintragungen!
1130 BBB9  0CA0    3813 	lddr	@r10, @r11, r12		!Ganze Tabelle um eine Eintragung nach 
                   3814 					 unten schieben!
1134 210A  010F'   3815 	ld	r10, #ERR_LST+13	!Fuer oberste Eintragung in Liste!
1138 93A4          3816 	push	@r10, r4		!4. Parameter!
113A 93A5          3817 	push	@r10, r5		!3. Parameter!
113C 93A7          3818 	push	@r10, r7		!2. Parameter!
113E 93A6          3819 	push	@r10, r6		!1. Parameter!
1140 93A8          3820 	push	@r10, r8		!Fehler-Nummer!
1142 53A0  0000*   3821 	push	@r10, ERRPAR_ID		!Spezifikation fuer Parameter!
                   3822 
1146 6900  00FE'   3823 	inc	CUM_CNT_ERR, #01	!Kumulativer Fehlerzaehler!
114A 4D01  00FC'   3824 	cp	CNT_ERR_LST, #20	!Schon 20 Fehler eingetragen?!
114E 0014  
1150 9E06          3825 	ret	z			!Ja!
                   3826 
1152 6900  00FC'   3827 	inc	CNT_ERR_LST, #01	!Fehlerzaehler erhoehen!
1156 690B  0100'   3828 	inc	PTR_ERR_LST, #12	!Pointer weist auf letzten Parameter der
                   3829 					 ersten Eintragung in ERR_LST!
115A 9E08          3830 	ret
115C               3831       end MEM_MSG_ERR
                   3832 
                   3833 
                   3834 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3835 _MEM_MSG_OUT
                   3836 Ausgabe der gesamten Fehlerliste. Aufruf aus sa.diags nach Kommando "d". 
                   3837 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3838 
                   3839   GLOBAL
115C               3840      _MEM_MSG_OUT   procedure
                   3841        entry
115C ABFD          3842 	dec	r15, #14		!Retten der Saferegister r8-r14!
115E 1CF9  0806    3843 	ldm	@r15, r8, #7
                   3844 
1162 8811          3845 	xorb	rh1,rh1			!Flagbyte loeschen!
1164 3A16  FFC1    3846 	outb	S_BNK, rh1		!MONITOR PROM & RAM EINSCHALTEN!
1168 2102  0076'   3847 	ld	r2, #T_CUM_ERR1
116C 5F00  0000*   3848 	call	WR_MSG			!Text 1 ausgeben!
                   3849 
1170 4D01  00FC'   3850 	cp	CNT_ERR_LST, #0		!Schon Fehler aufgetreten?!
1174 0000  
1176 E628          3851 	jr	z, OUT1
                   3852 
1178 2107  00F8'   3853 	ld	r7, #PAR_CNT_ERR	!Adresse fuer Druckparameter!
117C 6106  00FE'   3854 	ld	r6, CUM_CNT_ERR		!ZAehler!
1180 5F00  0000*   3855 	call	_printf			!Ausgabe der Gesamtfehleranzahl!
                   3856 
1184 2102  00A0'   3857 	ld	r2, #T_CUM_ERR3
1188 5F00  0000*   3858 	call	WR_MSG
118C 5F00  0000*   3859 	call	WR_CRLF
1190 5F00  0DF2'   3860 	call	WR_2SP
                   3861 
1194 6102  0100'   3862 	ld	r2, PTR_ERR_LST		 
1198 6103  00FC'   3863 	ld 	r3, CNT_ERR_LST
                   3864 
                   3865 OUT3:					!Alle Parameter bereitstellen!
119C 2124          3866 	ld	r4, @r2			!4. Parameter!
119E AB21          3867 	dec	r2, #02
11A0 2125          3868 	ld	r5, @r2			!3. Parameter!
11A2 AB21          3869 	dec	r2, #02			 
11A4 2127          3870 	ld	r7, @r2			!2. Parameter!
11A6 AB21          3871 	dec	r2, #02			 
11A8 2126          3872 	ld	r6, @r2			!1. Parameter!
11AA AB21          3873 	dec	r2, #02			 
11AC 2128          3874 	ld	r8, @r2			!Fehler-Nummer!
11AE AB21          3875 	dec	r2, #02
11B0 2129          3876 	ld	r9, @r2			!Spezifikatin fuer Parameter!
11B2 AB21          3877 	dec	r2, #02
11B4 6F09  0000*   3878 	ld	ERRPAR_ID, r9		
                   3879 	
11B8 93F2          3880 	push	@r15, r2		!r2 ablegen!
11BA 93F3          3881 	push	@r15, r3		!r3 ablegen!
                   3882 
11BC D1CD          3883 	calr	MSG_ERR1		!Ausgabe einer Fehlermitteilung!
11BE 97F3          3884 	pop	r3, @r15
11C0 97F2          3885 	pop	r2, @r15
11C2 AB30          3886 	dec	r3, #01			!CNT_ERR_LST!
11C4 E609          3887 	jr	z, OUT2			!Alle Fehler ausgegeben!
                   3888 
11C6 E8EA          3889 	jr	OUT3
                   3890 
11C8 2102  0098'   3891 OUT1:	ld 	r2, #T_CUM_ERR2
11CC 5F00  0000*   3892 	call	WR_MSG
11D0 2102  00A0'   3893 	ld	r2, #T_CUM_ERR3
11D4 5F00  0000*   3894 	call	WR_MSG
                   3895 
11D8 1CF1  0806    3896 OUT2:	ldm	r8, @r15, #7 
11DC A9FD          3897 	inc	r15, #14
11DE 9E08          3898 	ret
                   3899 
11E0               3900  end  _MEM_MSG_OUT
                   3901 			
                   3902 
                   3903 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3904 PROCEDURE TEST_
                   3905 DUMMY-Routine fuer Monitorkommando
                   3906 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3907 
                   3908    GLOBAL
11E0               3909      TEST_    procedure
                   3910 	entry
                   3911 
11E0 8D07          3912 	nop
11E2 9E08          3913 	ret
11E4               3914      end  TEST_
                   3915 
                   3916 end satest
                   3917 

   0 errors
Assembly complete
