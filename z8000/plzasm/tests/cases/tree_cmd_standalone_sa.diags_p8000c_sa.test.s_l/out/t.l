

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
                    606 
0000 000A           607 T_ERR	WORD := %000A
0002 2A  2A  2A     608 	ARRAY [* BYTE] :='*** ERROR '
0005 20  45  52  
0008 52  4F  52  
000B 20  
000C 0010           609 T_FERR	WORD := %0010
000E 07             610 	BYTE := BEL
000F 2A  2A  2A     611 	ARRAY [* BYTE] := '*** FATAL ERROR'
0012 20  46  41  
0015 54  41  4C  
0018 20  45  52  
001B 52  4F  52  
001E 0009           612 T_SEG	WORD := %0009
0020 53  45  47     613 	ARRAY [* BYTE] := 'SEGMENTED'
0023 4D  45  4E  
0026 54  45  44  
002A 000D           614 T_NSEG	WORD := %000D
002C 4E  4F  4E     615 	ARRAY [* BYTE] := 'NON-SEGMENTED'
002F 2D  53  45  
0032 47  4D  45  
0035 4E  54  45  
0038 44  
003A 0008           616 T_JUM	WORD := %0008
003C 20  4A  55     617 	ARRAY [* BYTE] := ' JUMPERS'
003F 4D  50  45  
0042 52  53  
0044 0007           618 T_MAXS	WORD := %0007
0046 4D  41  58     619 	ARRAY [* BYTE] := 'MAXSEG='
0049 53  45  47  
004C 3D  
                    620 
                    621 T_CUM_ERR1:
004E 001F           622 	WORD := %001F
0050 53  65  69     623 	ARRAY [* BYTE]  := 'Seit Start von sa.diags traten '
0053 74  20  53  
0056 74  61  72  
0059 74  20  76  
005C 6F  6E  20  
005F 73  61  2E  
0062 64  69  61  
0065 67  73  20  
0068 74  72  61  
006B 74  65  6E  
006E 20  
                    624 T_CUM_ERR2:
0070 0006           625 	WORD := %0006
0072 6B  65  69     626 	ARRAY [* BYTE]  := 'keine '
0075 6E  65  20  
                    627 T_CUM_ERR3:
                    628 
0078 000B           629 	WORD := %000B
007A 46  65  68     630 	ARRAY [* BYTE] := 'Fehler auf.'  
007D 6C  65  72  
0080 20  61  75  
0083 66  2E  
                    631 
                    632 !+++++++++
                    633 MMU-Listen
                    634 +++++++++!
                    635 
                    636  INTERNAL
                    637 MMU_LISTE1:			!MMU-Adressen!
0086 00FC           638 	WORD	:= CODE_MMU
0088 00FA           639 	WORD	:= DATA_MMU
008A 00F6           640 	WORD	:= STACK_MMU
008C 00FC           641 	WORD	:= CODE_MMU
008E 00FA           642 	WORD	:= DATA_MMU
                    643 MMU_LISTE2:			!Adressen der SDR-Tabellen!
0090 00D0'          644 	WORD	:= SDRT0
0092 01D0'          645 	WORD	:= SDRT1
0094 01D0'          646 	WORD	:= SDRT1
                    647 
                    648 MMU_LISTE3:			!1. Byte: Ausgabewert fuer SAR;
                    649 				 2. Byte: Ausgabewert fuer DSCR;
                    650  				 3. Byte: Datenwert, der rueckgelesen werden
                    651 					  muesste !
0096 00  00  00     652 	ARRAY [3 BYTE] := [%00 %00 %00]
0099 00  01  01     653 	ARRAY [3 BYTE] := [%00 %01 %01]
009C 00  02  02     654 	ARRAY [3 BYTE] := [%00 %02 %02]
009F 00  03  03     655 	ARRAY [3 BYTE] := [%00 %03 %03]
00A2 01  00  04     656 	ARRAY [3 BYTE] := [%01 %00 %04]
00A5 02  00  08     657 	ARRAY [3 BYTE] := [%02 %00 %08]
00A8 04  00  10     658 	ARRAY [3 BYTE] := [%04 %00 %10]
00AB 08  00  20     659 	ARRAY [3 BYTE] := [%08 %00 %20]
00AE 10  00  40     660 	ARRAY [3 BYTE] := [%10 %00 %40]
00B1 20  00  80     661 	ARRAY [3 BYTE] := [%20 %00 %80]
                    662 
                    663 ! Segmentdeskriptoren 
                    664 				     ___________Segmentbasisadresse
                    665 				     |    ______Limitfeld
                    666 				     |    | ____Attributfeld
                    667 				     |    | |				!
00B4 0000  FF00     668 MMU_LISTE4:	array [2 word] := [%0000 %FF00] ! 256 Bloecke		!
00B8 0000  0000     669 MMU_LISTE5:	array [2 word] := [%0000 %0000] !   1 Block		!
00BC 0000  FF20     670 MMU_LISTE6:	array [2 word] := [%0000 %FF20] !   1 Block  /down write!
00C0 0000  FF01     671 MMU_LISTE7:	array [2 word] := [%0000 %FF01] ! 256 Bloecke/ read only!
00C4 0100  0000     672 MMU_LISTE8:	array [2 word] := [%0100 %0000] !   1 Block		!
00C8 0101  0000     673 MMU_LISTE9:	array [2 word] := [%0101 %0000] !   1 Block		!
00CC 0000  0020     674 MMU_LISTE10:	array [2 word] := [%0000 %0020] ! 256 Bloecke/down write!
                    675 
                    676 ! SDR - Tabellen !
                    677 
00D0                678 SDRT0:	array [64 long]
01D0                679 SDRT1:	array [64 long]
02D0                680 SDRT2:	array [64 long]
03D0                681 SDRT3:	array [64 long]
04D0                682 SDRT4:	array [64 long]
                    683 
                    684 !*******************************
                    685 Speicherbereich fuer Fehlerliste
                    686 *******************************!
                    687 
                    688    INTERNAL
                    689 PAR_CNT_ERR:
05D0 25  64  20     690 	ARRAY [4 BYTE] := [%25 %64 %20 %0]   !Parameter fuer _printf!
05D3 00  
                    691 CNT_ERR_LST:
05D4                692 	WORD 			!Zaehler fuer eingetragene Fehler (max. 20)!
                    693 CUM_CNT_ERR:
05D6                694 	WORD			!Kumulativer Zaehler!
                    695 PTR_ERR_LST:
05D8                696 	WORD			!Zeiger auf Fehlerliste!
                    697 ERR_LST:
05DA                698 	ARRAY [120 WORD]	!Speicherbereich fuer 20 Fehlermeldungen!
                    699 
                    700 
                    701 !*****************************************************
                    702 Speicherreservierungen fuer WDC-Test (Procedure: _WDC_)
                    703 ******************************************************!
                    704 
                    705 TYPE
                    706 BUFFER ARRAY [%200 BYTE]	! Sektorpuffer  !
                    707 
                    708 INTERNAL
06CA                709 TDAT BUFFER			! Testdatenfeld !
08CA                710 WDC_BUFF BUFFER			! Sektorpuffer  !
                    711 
                    712 !*********
                    713 Prozeduren
                    714 *********!
                    715 
                    716 !------------------------------------------------------------------------------
                    717 In diesem Modul wird das Register rh1 als Flagbyte verwendet. Die einzelnen
                    718 Bits haben dabei folgende Bedeutung:
                    719 Bit 0 = 0  RAM-Test nicht in Segment 0
                    720       = 1  RAM-Test in Segment 0
                    721            (gesetzt in RAM_TEST_SEG0;
                    722             getestet in BY_WO_CMP, WR_TESTNR)
                    723 Bit 1 = 0  Byte-Vergleich
                    724       = 1  Word-Vergleich
                    725            (gesetzt in RAM_TEST_SEG, MMU_TEST;
                    726             getestet in BY_WO_CMP)
                    727 Bit 2 = 0  ERR_CNT wird in MSG_ERROR inkrementiert
                    728       = 1  ERR_CNT wird in MSG_ERROR nicht inkrementiert
                    729            (getestet und rueckgesetzt in MSG_ERROR)
                    730 Bit 6 = 0  MSG_ERROR wurde seit dem letzten Loeschen des Bits nicht
                    731            schon einmal durchlaufen
                    732       = 1  MSG_ERROR wurde bereits vorher einmal durchlaufen
                    733            (gesetzt und getestet in MSG_ERROR)
                    734 Bit 7 = 0  MSG_ERROR wurde seit dem letzten Loeschen des Bits nicht
                    735            zweimal durchlaufen
                    736       = 1  MSG_ERROR wurde zweimal durchlaufen
                    737            (gesetzt in MSG_ERR;
                    738             getestet in RAM_TEST_SEG, MMU_TEST, SEGMENT_TRAP_TEST)
                    739 ------------------------------------------------------------------------------!
                    740 
                    741 !+++++++++++++++++++++++++++
                    742 PROCEDURE PLACE_
                    743 platzreservierung fuer %8000
                    744 +++++++++++++++++++++++++++!
                    745 
                    746    INTERNAL
0000                747      PLACE_   procedure
                    748 	entry
0000 0000           749 		 wval	%0000
0002                750 	end	PLACE_
                    751 
                    752 !++++++++++++++++++++++++++++
                    753 PROCEDURE TEST_
                    754 TEST-Routine (Monitorkommando)
                    755 ++++++++++++++++++++++++++++!
                    756 
                    757   GLOBAL
0002                758      _EPROM_ procedure
                    759       entry
0002 ABFD           760 	dec	r15,#14		!Retten der Saferegister r8-r14!
0004 1CF9  0806     761 	ldm	@r15,r8,#7
                    762 
0008 8888           763 	xorb	rl0, rl0
000A 3A86  FFC1     764 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    765 
000E D906           766 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    767 				 mit 2x Backspace beginnt!
0010 4D05  0000*    768 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0014 0000  
                    769 	
                    770 !-------------------------
                    771 Testschritt 40  (EPROM)
                    772 Test der EPROM-Pruefsummen
                    773 -------------------------!
                    774 
                    775 !Fuer jeden EPROM wird zuerst getestet, ob die im Modul p_crc abgelegte
                    776 Pruefsumme fehlerfrei ist (durch Vergleich mit ihrem ebenfalls in p_crc
                    777 abgelegten negierten Wert) - danach wird die Pruefsumme des EPROM's berechnet
                    778 und mit dem in p_crc abgelegten Wert verglichen
                    779 --- Fehler 40 bei fehlerhafter Pruefsumme ---!
                    780 
0016 2108  0040     781 	ld	r8, #%40	!Fehler 40: falsche EPROM-Pruefsumme!
001A 4D05  0000*    782 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 40:
001E 0000  
                    783 				 keine Parameter!
0020 8811           784 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0022 D929           785 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    786 
0024 2102  0000     787 	ld	r2, #%0000	!Anfangsadresse fuer Pruefsummenbildung!
0028 2103  1000     788 	ld	r3, #%1000	!Bytezahl!
002C 6104  3FF0     789 	ld	r4, MON16_1H	!erwartete Pruefsumme (aus Modul p_crc)!
0030 6105  3FF2     790 	ld	r5, N_MON16_1H	!erwartete negierte Pruefsumme (aus p_crc)!
0034 D8AE           791 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_1H; 
                    792 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    793 
0036 2102  0001     794 	ld	r2, #%0001	!Anfangsadresse fuer Pruefsummenbildung!
003A 2103  1000     795 	ld	r3, #%1000	!Bytezahl!
003E 6104  3FF4     796 	ld	r4, MON16_1L	!erwartete Pruefsumme (aus Modul p_crc)!
0042 6105  3FF6     797 	ld	r5, N_MON16_1L	!erwartete negierte Pruefsumme (aus p_crc)!
0046 D8B7           798 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_1L; 
                    799 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    800 
0048 2102  2000     801 	ld	r2, #%2000	!Anfangsadresse fuer Pruefsummenbildung!
004C 2103  0FF8     802 	ld	r3, #%1000-8	!Bytezahl (letzten 8 Byte nicht in CRC-Bildung
                    803 				 einbeziehen, da dort die geraden Werte der
                    804 				 EPROM-Pruefsummen abgespeichert sind)!
0050 6104  3FF8     805 	ld	r4, MON16_2H	!erwartete Pruefsumme (aus Modul p_crc)!
0054 6105  3FFA     806 	ld	r5, N_MON16_2H	!erwartete negierte Pruefsumme (aus p_crc)!
0058 D8C0           807 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_2H; 
                    808 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    809 
005A 2102  2001     810 	ld	r2, #%2001	!Anfangsadresse fuer Pruefsummenbildung!
005E 2103  0FF8     811 	ld	r3, #%1000-8	!Bytezahl (letzten 8 Byte nicht in CRC-Bildung
                    812 				 einbeziehen, da dort die ungeraden Werte der
                    813 				 EPROM-Pruefsummen abgespeichert sind)!
0062 6104  3FFC     814 	ld	r4, MON16_2L	!erwartete Pruefsumme (aus Modul p_crc)!
0066 6105  3FFE     815 	ld	r5, N_MON16_2L	!erwartete negierte Pruefsumme (aus p_crc)!
006A D8C9           816 	calr	CRC_TEST	!Pruefsummentest fuer EPROM MON16_2L; 
                    817 				 bei Fehler Abbruch des Testes (FATAL ERROR)!
                    818 
006C D92C           819 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    820 				 nummer zu ueberschreiben!
006E D936           821 	calr	WR_2SP		!2x Space ausgeben!
0070 D92E           822 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    823 
0072 1CF1  0806     824 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0076 A9FD           825 	inc	r15,#14
0078 9E08           826 	ret
007A                827    end	_EPROM_
                    828 !---------------------------------------------------
                    829 Testschritt 46  (SRAM)
                    830 Test des statischen RAM auf fehlerhafte Datenleitung
                    831 ---------------------------------------------------!
                    832 
                    833 !Die Adresse %4000 (1. Adr. des statischen RAM) wird nacheinander mit den Werten
                    834 0001,0002,0004,0008,0010,0020,0040,0080,0100,0200,0400,0800,1000,2000,4000,
                    835 8000,0001 (jeweils ein Bit gesetzt) beschrieben und wieder rueckgelesen.
                    836 --- Fehler 46, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                    837 
                    838   GLOBAL
007A                839      _STAT_RAM_   procedure
                    840    entry
007A ABFD           841 	dec	r15,#14		!Retten der Saferegister r8-r14!
007C 1CF9  0806     842 	ldm	@r15,r8,#7
                    843 	
0080 8888           844 	xorb	rl0, rl0
0082 3A86  FFC1     845 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    846 
0086 D942           847 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    848 				 mit 2x Backspace beginnt!
0088 4D05  0000*    849 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
008C 0000  
                    850 	
008E 2108  0046     851 	ld	r8, #%46	!Fehler 46: fehlerhafte Datenleitung!
0092 4D05  0000*    852 	ld	ERRPAR_ID, #%0029 !Fehlerparameter fuer Fehler 46,47,48:
0096 0029  
                    853 				 				r7, r5, r4!
0098 8811           854 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
009A A411           855 	setb	rh1, #%01	!Word-Vergleich in BY_WO_CMP!
009C D966           856 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    857 
009E 2107  4000     858 	ld	r7, #%4000	!r7=Fehlerpar. (Testadresse)!
00A2 2105  0001     859 	ld	r5, #%0001	!r5=Fehlerpar. (Testdatenwert)!
00A6 C811           860 	ldb	rl0, #%11	!rl0:=Anzahl der Testdatenwerte!
00A8 2176           861 TSRAM1:	ld	r6, @r7		!urspruengl. Wert auf Testadresse retten!
00AA 2F75           862 	ld	@r7, r5		!Testdatenwert auf Testadr. eintragen!
00AC 2174           863 	ld	r4, @r7		!r4=Fehlerpar. (rueckgel. Datenwert)!
00AE 2F76           864 	ld	@r7, r6		!urspruengl. Wert wieder eintragen!
00B0 D98E           865 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 46!
00B2 A617           866 	bitb	rh1, #7		!Fehler aufgetreten?!
00B4 EE02           867 	jr	nz, TSRAM2	!ja --> naechster Testschritt!
00B6 B350           868 	rl	r5, #1		!nein --> neuer Testdatenwert!
00B8 F809           869 	dbjnz	rl0, TSRAM1
                    870 	
                    871 !-----------------------------------------------
                    872 Testschritt 47/48  (SRAM)
                    873 Test auf fehlerhafte '%AAAA'- bzw. '%5555'-Daten
                    874 -----------------------------------------------!
                    875 
                    876 !Der statische RAM wird mit dem Datenwert %AAAA bzw. %5555 
                    877 beschrieben und wieder rueckgelesen.
                    878 --- Fehler 47, wenn ein %AAAA-Wert fehlerhaft rueckgelesen wurde ---
                    879 --- Fehler 48, wenn ein %5555-Wert fehlerhaft rueckgelesen wurde ---!
                    880 
                    881 TSRAM2:
00BA 2108  0047     882 	ld	r8, #%47	!Fehler 47: fehlerhafte '%AAAA'-Daten!
00BE 2105  AAAA     883 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert)!
                    884 TSRAM3:
00C2 8811           885 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
00C4 A411           886 	setb	rh1, #%01	!Word-Vergleich in BY_WO_CMP!
00C6 D97B           887 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
00C8 2107  4000     888 	ld	r7, #%4000	!r7=Fehlerpar. (Testadresse)!
00CC 2100  0400     889 	ld	r0, #%400	!r0:=Word-Anzahl statischer RAM!
00D0 2176           890 TSRAM4:	ld	r6, @r7		!urspruengl. Wert auf Testadresse retten!
00D2 2F75           891 	ld	@r7, r5		!Testdatenwert auf Testadr. eintragen!
00D4 2174           892 	ld	r4, @r7		!r4=Fehlerpar. (rueckgel. Datenwert)!
00D6 2F76           893 	ld	@r7, r6		!urspruengl. Wert wieder eintragen!
00D8 D9A2           894 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 47 bzw. 48!
00DA A617           895 	bitb	rh1, #7		!Fehler aufgetreten?!
00DC EE02           896 	jr	nz, TSRAM5	!ja --> naechster Testschritt!
00DE A971           897 	inc	r7, #2		!nein --> naechste Testadresse!
00E0 F089           898 	djnz	r0, TSRAM4
                    899 TSRAM5:
00E2 0B05  5555     900 	cp	r5, #%5555	!Testschritt 48 abgearbeitet?!
00E6 E605           901 	jr	z,TSRAM6	!ja, Test beenden!
                    902 
                    903 
00E8 2108  0048     904 	ld	r8, #%48	!Fehler 48: fehlerhafte '%5555'-Daten!
00EC 2105  5555     905 	ld	r5, #%5555	!r5=Fehlerpar. (Testdatenwert)!
00F0 E8E8           906 	jr	TSRAM3
                    907 
                    908 TSRAM6:
                    909 
00F2 D96F           910 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    911 				 nummer zu ueberschreiben!
00F4 D979           912 	calr	WR_2SP		!2x Space ausgeben!
00F6 D971           913 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    914 
00F8 1CF1  0806     915 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
00FC A9FD           916 	inc	r15,#14
00FE 9E08           917 	ret
0100                918    end   _STAT_RAM_
                    919 !----------------------------------------
                    920 Testschritt 50  (PIO2)
                    921 Test auf fehlerhafte Daten 'AA' oder '55'
                    922 ----------------------------------------!
                    923 
                    924 !An die Datenkanaele A und B des PIO2 werden die Daten 'AA' bzw. '55'
                    925 ausgegeben und rueckgelesen
                    926 --- Fehler 50, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                    927 
                    928 !An diesem PIO ist der Winchestercontroller angeschlossen. Deshalb sind
                    929 beim PIO-Test bestimmete Restriktionen einzuhalten, die sonst nicht
                    930 noetig waeren!
                    931 
                    932 GLOBAL
0100                933   _PIO_  procedure
                    934    entry
0100 ABFD           935 	dec	r15,#14		!Retten der Saferegister r8-r14!
0102 1CF9  0806     936 	ldm	@r15,r8,#7
                    937 	
0106 8888           938 	xorb	rl0, rl0
0108 3A86  FFC1     939 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                    940 
010C D985           941 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    942 				 mit 2x Backspace beginnt!
010E 4D05  0000*    943 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0112 0000  
                    944 	
0114 2108  0050     945 	ld	r8, #%50         !Fehler 50: fehlerhafte '%AA' bzw. '%55'-Daten!
0118 4D05  0000*    946 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 50:
011C 0085  
                    947 				 				r6, rl5, rl4!
011E 8811           948 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                    949 				 Byte-Vergleich in BY_WO_CMP!
0120 D9A8           950 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                    951 
                    952 				!Restriktion!
0122 C820           953 	ldb	rl0, #%20	!Bit5=1; BIT6=0!
0124 3A86  FFA3     954 	outb	PIO2D_B, rl0
0128 C80F           955 	ldb	rl0, #%0F	!Ausgabemode fuer Kanal B!
012A 3A86  FFA7     956 	outb	PIO2C_B, rl0
                    957 
012E 2106  FFA1     958 	ld	r6, #PIO2D_A	!r6=Fehlerpar. (PIO-Adresse)!
0132 2107  FFA5     959 	ld	r7, #PIO2C_A
0136 D903           960 	calr	PIO_TEST1
0138 2106  FFA3     961 	ld	r6, #PIO2D_B	!r6=Fehlerpar. (PIO-Adresse)!
013C 2107  FFA7     962 	ld	r7, #PIO2C_B
0140 D908           963 	calr	PIO_TEST1
                    964 
                    965 
0142 D997           966 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                    967 				 nummer zu ueberschreiben!
0144 D9A1           968 	calr	WR_2SP		!2x Space ausgeben!
0146 D999           969 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                    970 
0148 1CF1  0806     971 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
014C A9FD           972 	inc	r15,#14
014E 9E08           973 	ret
0150                974    end	_PIO_
                    975 
                    976 
                    977 !---------------------------------------------------------
                    978 Testschritt 52/53 (WDC)
                    979 Test auf fehlerhafte Daten 'AAAA' oder '5555' fuer WDC-RAM
                    980 ---------------------------------------------------------!
                    981 
                    982 !Der WDC-RAM wird auf der Adresse %2E00 mit den Datenwerten %AAAA bzw.
                    983 %5555 beschrieben und wieder rueckgelesen
                    984 --- Fehler 52, wenn beim Schreiben ein Fehler vom WDC gemeldet wurde ---
                    985 --- Fehler 53, wenn beim Ruecklesen ein Fehler vom WDC gemeldet wurde bzw.
                    986                wenn der rueckgesene Wert nicht mit dem geschriebenen Wert
                    987                uebereinstimmt ---!
                    988 
                    989 GLOBAL
0150                990   _WDC_  procedure
                    991    entry
0150 ABFD           992 	dec	r15,#14		!Retten der Saferegister r8-r14!
0152 1CF9  0806     993 	ldm	@r15,r8,#7
0156 8888           994 	xorb	rl0, rl0
0158 3A86  FFC1     995 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
015C D9AD           996 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                    997 				 mit 2x Backspace beginnt!
015E 4D05  0000*    998 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0162 0000  
0164 2105  AAAA     999 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert)!
                   1000 TWDC1:	
0168 2108  0052    1001 	ld	r8, #%52	!Fehler 52: Schreiben in WDC-RAM fehlerhaft!
016C 4D05  0000*   1002 	ld	ERRPAR_ID, #%48	!Fehlerpar. fuer Fehler 52: rl6, r5!
0170 0048  
0172 8811          1003 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0174 D9D2          1004 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1005 
0176 93F5          1006 	push	@r15, r5
0178 93F8          1007 	push	@r15, r8
017A 93F1          1008 	push	@r15, r1
017C 6F05  0000*   1009 	ld	REM_WDC1, r5	!Testdatenwert abspeichern!
0180 2107  0004    1010 	ld	r7, #4		!Requestcode fuer WDC: Write WDC-RAM!
0184 CE00          1011 	ldb	rl6, #%00	!Low-Teil WDC-RAM-Adresse (%2E00)!
0186 CD2E          1012 	ldb	rl5, #%2E	!High-Teil WDC-RAM-Adresse (%2E00)!
0188 2108  0000    1013 	ld	r8, #%00	!Pufferadresse (Segment)!
018C 2109  0000*   1014 	ld	r9, #REM_WDC1	!Pufferadresse (Offset)!
0190 210A  0002    1015 	ld	r10, #2		!Laenge (2 Byte)!
0194 7F1E          1016 	sc	#SC_DISK
0196 97F1          1017 	pop	r1, @r15
0198 97F8          1018 	pop	r8, @r15
019A 97F5          1019 	pop	r5, @r15
019C 8D24          1020 	test	r2		!Returncode!
019E E604          1021 	jr	z, TWDC2	!kein Fehler aufgetreten!
                   1022 
01A0 A0AE          1023 	ldb	rl6, rl2	!rl6=Fehlerpar. := Returncode!
01A2 93F5          1024 	push	@r15, r5
01A4 D9BF          1025 	calr	MSG_ERROR	!Fehler 52!
01A6 97F5          1026 	pop	r5, @r15
                   1027 
                   1028 TWDC2:
01A8 2108  0053    1029 	ld	r8, #%53	!Fehler 53: Lesen aus WDC-RAM fehlerhaft!
01AC 4D05  0000*   1030 	ld	ERRPAR_ID, #%4A	!Fehlerpar. fuer Fehler 53: rl6, r5, r4!
01B0 004A  
01B2 8811          1031 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
01B4 A411          1032 	setb	rh1, #01	!Word-Vergleich in BY_WO_CMP!
01B6 D9F3          1033 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1034 
01B8 93F5          1035 	push	@r15, r5
01BA 93F8          1036 	push	@r15, r8
01BC 93F1          1037 	push	@r15, r1
01BE 4D05  0000*   1038 	ld	REM_WDC2, #0	!Platz fuer rueckgelesenen Datenwert loeschen!
01C2 0000  
01C4 2107  0003    1039 	ld	r7, #3		!Requestcode fuer WDC: Read WDC-RAM!
01C8 CE00          1040 	ldb	rl6, #%00	!Low-Teil WDC-RAM-Adresse (%2E00)!
01CA CD2E          1041 	ldb	rl5, #%2E	!High-Teil WDC-RAM-Adresse (%2E00)!
01CC 2108  0000    1042 	ld	r8, #%00	!Pufferadresse (Segment)!
01D0 2109  0000*   1043 	ld	r9, #REM_WDC2	!Pufferadresse (Offset)!
01D4 210A  0002    1044 	ld	r10, #2		!Laenge (2 Byte)!
01D8 7F1E          1045 	sc	#SC_DISK
01DA 97F1          1046 	pop	r1, @r15
01DC 97F8          1047 	pop	r8, @r15
01DE 97F5          1048 	pop	r5, @r15
01E0 A0AE          1049 	ldb	rl6, rl2	!rl6=Fehlerpar. := Returncode!
01E2 6104  0000*   1050 	ld	r4, REM_WDC2	!r4=Fehlerpar. := rueckgelesener Datenwert!
01E6 8D24          1051 	test	r2		!Returncode!
01E8 E604          1052 	jr	z, TWDC3	!kein Fehler aufgetreten!
                   1053 
01EA 93F5          1054 	push	@r15, r5
01EC D9E3          1055 	calr	MSG_ERROR	!Fehler 53!
01EE 97F5          1056 	pop	r5, @r15
01F0 E864          1057 	jr	TWDC_END
                   1058 TWDC3:	
01F2 93F5          1059 	push	@r15, r5
01F4 DA30          1060 	calr	BY_WO_CMP	!Vergleich r4/r5, ggf. Fehler 53!
01F6 97F5          1061 	pop	r5, @r15
                   1062 TWDC4:
01F8 0B05  5555    1063 	cp	r5, #%5555
01FC E603          1064 	jr	z, TWDC5	!naechster Testschritt!
01FE 2105  5555    1065 	ld	r5, #%5555	!Test mit Datenwert %5555!
0202 E8B2          1066 	jr	TWDC1
                   1067 
                   1068 !-------------------------------------------
                   1069 Testschritt 54 (WDC)
                   1070 Test auf richtige Kommandoauswertung des WDC
                   1071 -------------------------------------------!
                   1072 
                   1073 !An den WDC wird ein ungueltiger Kommandokode ausgegeben; als Returnkode
                   1074 muesste daruafhin %01 zurueckgegeben werden
                   1075 --- Fehler 54, wenn der Returncode ungleich %01 ist ---!
                   1076 
                   1077 TWDC5:
0204 2108  0054    1078 	ld	r8, #%54	!Fehler 54: falsche Kommandoauswertung des WDC!
0208 4D05  0000*   1079 	ld	ERRPAR_ID, #%40	!Fehlerpar. fuer Fehler 54: rl6!
020C 0040  
020E 8811          1080 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0210 DA20          1081 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1082 	
0212 93F8          1083 	push	@r15, r8
0214 93F1          1084 	push	@r15, r1
0216 2107  0005    1085 	ld	r7, #5		!Requestcode fuer WDC: ungueltiger Code!
021A 7F1E          1086 	sc	#SC_DISK
021C 97F1          1087 	pop	r1, @r15
021E 97F8          1088 	pop	r8, @r15
0220 0B02  0001    1089 	cp	r2, #%01	!Returncode =  %01?!
0224 E603          1090 	jr	z, TWDC6	!ja, d.h. kein Fehler!
                   1091 
0226 CEC1          1092 	ldb	rl6, #%C1	!WDC-Fehlerkode %C1 ausgeben!
0228 DA01          1093 	calr	MSG_ERROR	!Fehler 54!
022A E847          1094 	jr	TWDC_END
                   1095 
                   1096 TWDC6:
                   1097 
                   1098 ! Testdaten auf Zylinder 0, Kopf 1, Sektor 1 schreiben. 
                   1099   Meldet der WDC kein Status 0 (r2>0), dann wird der
                   1100   Fehlercode %58 mit Statusbyte rl2 ausgegeben !
                   1101 
                   1102 ! Testdatenbereich TDAT initialisieren !
022C 2107  06CA'   1103 	ld	r7,#TDAT
0230 A176          1104 	ld	r6,r7
0232 A960          1105 	inc	r6,#1
0234 2105  0200    1106 	ld	r5, #sizeof BUFFER
0238 0C75  5555    1107 	ldb	@r7,#%55	! Erstes Byte laden !
023C BA71  0560    1108 	ldirb	@r6,@r7,r5	! Bereich fuellen   !
                   1109 
0240 4D05  0000*   1110 	ld	ERRPAR_ID,#%40	! Fehlerparameter (rl6) !
0244 0040  
                   1111 
0246 C702          1112 	ldb	rh7,#2		! WDC-Kommandocode !
0248 2103  06CA'   1113 	ld	r3,#TDAT	! Programmbereich der auf HD geschrieben wird!
024C D8B1          1114 	calr	DO_WDC
                   1115 
024E 8D24          1116 	test	r2		! Returncode = 0 ? !
0250 E605          1117 	jr	z,TWDC10
                   1118 
0252 2108  0058    1119 	ld	r8,#%58		! Fehlercode !
0256 A0AE          1120 	ldb	rl6,rl2		! rl6=Fehlerpar. := Returncode !
0258 DA19          1121 	calr	MSG_ERROR	! Fehlerausgabe !
025A E82F          1122 	jr	TWDC_END
                   1123 
                   1124 TWDC10:
                   1125 ! Zylinder 0, Kopf 1, Sektor 1 in Datenpuffer lesen.
                   1126   Meldet der WDC kein Status 0 (r2>0), dann wird der
                   1127   Fehlercode %59 mit Statusbyte rl2 ausgegeben !
                   1128 
025C C701          1129 	ldb	rh7,#1		! WDC-Kommandocode !
025E 2103  08CA'   1130 	ld	r3,#WDC_BUFF	! Zieladresse !
0262 D8BC          1131 	calr	DO_WDC		! WDC action !
                   1132 
0264 8D24          1133 	test	r2
0266 E605          1134 	jr	z,TWDC20
                   1135 
0268 2108  0059    1136 	ld	r8,#%59		! Code fuer Schreibfehler HD !
026C A0AE          1137 	ldb	rl6,rl2		! Parameter = Statusbyte !
026E DA24          1138 	calr	MSG_ERROR
0270 E824          1139 	jr	TWDC_END
                   1140 
                   1141 TWDC20:
                   1142 ! Datenpuffer mit Solldaten vergleichen. Sind die Daten des
                   1143   gelesenen Sektors nicht mit den Daten beim Schreiben ueberein,
                   1144   wird der Fehlercode %51 gemeldet.
                   1145   Parameter sind:   Sollbyte    Istbyte     Lfd.-Nr.          !
                   1146 
0272 4D05  0000*   1147 	ld	ERRPAR_ID,#%58	! Ausgabe rl6,rl7,r5 !
0276 0058  
                   1148 
0278 2109  08CA'   1149 	ld	r9,#WDC_BUFF	! Istdatenbereich !
027C 210A  06CA'   1150 	ld	r10,#TDAT	! Solldatenbereich !
0280 2104  0200    1151 	ld	r4,#sizeof BUFFER	! Datenlaenge !
0284 A145          1152 	ld	r5,r4
0286 BAA6  049E    1153 	cpsirb	@r9,@r10,r4,NE	! Vergleich bis ungleichheit !
028A EE09          1154 	jr	nz,TWDC30	! JP wenn keine Fehler !
                   1155 
028C 2108  0051    1156 	ld	r8,#%51		! Fehler beim schreiben/lesen eines Sektors !
0290 AB90          1157 	dec	r9,#1		! Adresse zurueckstellen !
0292 209F          1158 	ldb	rl7,@r9		! Ist-Byte laden !
0294 ABA0          1159 	dec	r10,#1		! Adsresse zurueckstellen !
0296 20AE          1160 	ldb	rl6,@r10	! Soll-Byte laden !
0298 8345          1161 	sub	r5,r4		! Lfd.-Nr. := %200 - counter r4 !
029A DA3A          1162 	calr	MSG_ERROR
029C E80E          1163 	jr	TWDC_END
                   1164 
                   1165 TWDC30:
                   1166 ! Zylinder 0, Kopf 1, Sektor 1 loeschen. !
                   1167 
029E 2107  08CA'   1168 	ld	r7,#WDC_BUFF
02A2 A176          1169 	ld	r6,r7
02A4 A960          1170 	inc	r6,#1
02A6 2105  0200    1171 	ld	r5, #sizeof BUFFER
02AA 0C75  0000    1172 	ldb	@r7,#0		! Erstes Byte laden !
02AE BA71  0560    1173 	ldirb	@r6,@r7,r5	! Sektorpuffer loeschen !
                   1174 
02B2 C702          1175 	ldb	rh7,#2		! WDC-Kommandocode (write) !
02B4 2103  08CA'   1176 	ld	r3,#WDC_BUFF
02B8 D8E7          1177 	calr	DO_WDC		! Sektor loeschen !
                   1178 
                   1179 
                   1180 TWDC_END:
02BA C820          1181 	ldb	rl0, #%20	!Bit5=1; BIT6=0!
02BC 3A86  FFA3    1182 	outb	PIO2D_B, rl0	! RESET an WDC !
                   1183 
02C0 DA56          1184 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1185 				 nummer zu ueberschreiben!
02C2 DA60          1186 	calr	WR_2SP		!2x Space ausgeben!
02C4 DA58          1187 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1188 
02C6 1CF1  0806    1189 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
02CA A9FD          1190 	inc	r15,#14
02CC 9E08          1191 	ret
02CE               1192    end	_WDC_
                   1193 
                   1194 
                   1195 !--------------------------------------------------------------------
                   1196 Testschritt 55  (CTC0/CTC1)
                   1197 Test auf fehlerhafte Daten 'AA' oder '55' fuer Zeitkonstantenregister
                   1198 --------------------------------------------------------------------!
                   1199 
                   1200 !An die Zeitkonstantenregister der einzelnen CTC-Kanaele die Daten 
                   1201 'AA' bzw. '55' ausgegeben und rueckgelesen
                   1202 --- Fehler 55, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   1203 
                   1204 GLOBAL
02CE               1205   _CTC_  procedure
                   1206    entry
02CE ABFD          1207 	dec	r15,#14		!Retten der Saferegister r8-r14!
02D0 1CF9  0806    1208 	ldm	@r15,r8,#7
                   1209 	
02D4 8888          1210 	xorb	rl0, rl0
02D6 3A86  FFC1    1211 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1212 
02DA DA6C          1213 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1214 				 mit 2x Backspace beginnt!
02DC 4D05  0000*   1215 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
02E0 0000  
                   1216 	
02E2 2108  0055    1217 	ld	r8, #%55         !Fehler 55: fehlerhafte '%AA' bzw. '%55'-Daten!
02E6 4D05  0000*   1218 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 55:
02EA 0085  
                   1219 				 				r6, rl5, rl4!
02EC 8811          1220 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                   1221 				 Byte-Vergleich in BY_WO_CMP!
02EE DA8F          1222 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1223 
02F0 2100  FFFF    1224 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1225 				 nummer zu garantieren im Falle, dass die
                   1226 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1227 				 erfolgt und nicht ueber Koppelschnittstelle!
02F4 F081          1228 WARTE1:	djnz	r0, WARTE1
                   1229 
02F6 2106  FFA9    1230 	ld	r6, #CTC0_0	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
02FA D9D0          1231 	calr	CTC_TEST1
02FC 2106  FFAB    1232 	ld	r6, #CTC0_1	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0300 D9D3          1233 	calr	CTC_TEST1
0302 2106  FFAD    1234 	ld	r6, #CTC0_2	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0306 D9D6          1235 	calr	CTC_TEST1
0308 2106  FFAF    1236 	ld	r6, #CTC0_3	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
030C D9D9          1237 	calr	CTC_TEST1
030E 2106  FFB1    1238 	ld	r6, #CTC1_0	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0312 D9DC          1239 	calr	CTC_TEST1
0314 2106  FFB3    1240 	ld	r6, #CTC1_1	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0318 D9DF          1241 	calr	CTC_TEST1
031A 2106  FFB5    1242 	ld	r6, #CTC1_2	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
031E D9E2          1243 	calr	CTC_TEST1
0320 2106  FFB7    1244 	ld	r6, #CTC1_3	!r6=Fehlerpar. (CTC-Kanal-Adresse)!
0324 D9E5          1245 	calr	CTC_TEST1
                   1246 
                   1247 !--------------------------
                   1248 Testschritt 56  (CTC0/CTC1)
                   1249 Test, ob CTC-Kanaele zaehlen
                   1250 ---------------------------!
                   1251 
                   1252 !Die CTC-Kanaele werden im Zeitgebermode programmiert, es wird eine
                   1253 Zeitkonstante ausgegeben und diese nach einer bestimmten Wartezeit rueckgelesen
                   1254 --- Fehler 56, wenn sich die Zeitkonstante nicht gaendert hat, d.h. wenn
                   1255     der Kanal nicht zaehlt ---!
                   1256 
0326 2108  0056    1257 	ld	r8, #%56         !Fehler 56: CTC-Kanal zaehlt nicht!
032A 4D05  0000*   1258 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 56: r6!
032E 0080  
0330 8811          1259 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0332 DAB1          1260 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1261 
0334 2100  FFFF    1262 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1263 				 nummer zu garantieren im Falle, dass die
                   1264 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1265 				 erfolgt und nicht ueber Koppelschnittstelle!
0338 F081          1266 WARTE2:	djnz	r0, WARTE2
                   1267 
033A 2106  FFA9    1268 	ld	r6, #CTC0_0	!r6=Fehlerpar. (CTC-Kanaladresse)!
033E D9E4          1269 	calr	CTC_TEST2
0340 2106  FFAB    1270 	ld	r6, #CTC0_1	!r6=Fehlerpar. (CTC-Kanaladresse)!
0344 D9E7          1271 	calr	CTC_TEST2
0346 2106  FFAD    1272 	ld	r6, #CTC0_2	!r6=Fehlerpar. (CTC-Kanaladresse)!
034A D9EA          1273 	calr	CTC_TEST2
034C 2106  FFAF    1274 	ld	r6, #CTC0_3	!r6=Fehlerpar. (CTC-Kanaladresse)!
0350 D9ED          1275 	calr	CTC_TEST2
0352 2106  FFB1    1276 	ld	r6, #CTC1_0	!r6=Fehlerpar. (CTC-Kanaladresse)!
0356 D9F0          1277 	calr	CTC_TEST2
0358 2106  FFB3    1278 	ld	r6, #CTC1_1	!r6=Fehlerpar. (CTC-Kanaladresse)!
035C D9F3          1279 	calr	CTC_TEST2
035E 2106  FFB5    1280 	ld	r6, #CTC1_2	!r6=Fehlerpar. (CTC-Kanaladresse)!
0362 D9F6          1281 	calr	CTC_TEST2
0364 2106  FFB7    1282 	ld	r6, #CTC1_3	!r6=Fehlerpar. (CTC-Kanaladresse)!
0368 D9F9          1283 	calr	CTC_TEST2
                   1284 
                   1285 !--------------------------
                   1286 Testschritt 57  (CTC0/CTC1)
                   1287 Test des Interruptsystems
                   1288 --------------------------!
                   1289 
                   1290 !Die CTC-Kanaele werden auf ihre Interruptfaehigkeit getestet, indem sie
                   1291 als Zeitgeber programmiert werden (mit Interrupt) und eine Zeitkonstante
                   1292 ausgegeben wird
                   1293 --- Fehler 57, wenn kein Interrupt erfolgt ---!
                   1294 
036A 2108  0057    1295 	ld	r8, #%57         !Fehler 57: CTC-Kanal interruptet nicht!
036E 4D05  0000*   1296 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 57: r6!
0372 0080  
0374 8811          1297 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0376 DAD3          1298 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1299 
0378 2100  FFFF    1300 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1301 				 nummer zu garantieren im Falle, dass die
                   1302 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1303 				 erfolgt und nicht ueber Koppelschnittstelle!
037C F081          1304 WARTE3:	djnz	r0, WARTE3
                   1305 
037E 53F0  447E    1306 	push	@r15, VI_TAB_REST+2	!urspruengl. Wert retten!
0382 53F0  4482    1307 	push	@r15, VI_TAB_REST+6	!urspruengl. Wert retten!
0386 53F0  4486    1308 	push	@r15, VI_TAB_REST+10	!urspruengl. Wert retten!
038A 53F0  448A    1309 	push	@r15, VI_TAB_REST+14	!urspruengl. Wert retten!
                   1310 
038E 4D05  447E    1311 	ld	VI_TAB_REST+2, #CTC_ISR	!Adresse ISR in PSAREA eintr.!
0392 0FCA' 
0394 4D05  4482    1312 	ld	VI_TAB_REST+6, #CTC_ISR	!Adresse ISR in PSAREA eintr.!
0398 0FCA' 
039A 4D05  4486    1313 	ld	VI_TAB_REST+10, #CTC_ISR !Adresse ISR in PSAREA eintr.!
039E 0FCA' 
03A0 4D05  448A    1314 	ld	VI_TAB_REST+14, #CTC_ISR !Adresse ISR in PSAREA eintr.!
03A4 0FCA' 
                   1315 
03A6 C820          1316 	ldb	rl0, #%20	!Interruptvektor (VI_TAB_REST)!
03A8 3A86  FFA9    1317 	outb	CTC0_0, rl0
03AC 3A86  FFB1    1318 	outb	CTC1_0, rl0
                   1319 
03B0 2106  FFA9    1320 	ld	r6, #CTC0_0
03B4 DA13          1321 	calr	CTC_TEST3
03B6 2106  FFAB    1322 	ld	r6, #CTC0_1
03BA DA16          1323 	calr	CTC_TEST3
03BC 2106  FFAD    1324 	ld	r6, #CTC0_2
03C0 DA19          1325 	calr	CTC_TEST3
03C2 2106  FFAF    1326 	ld	r6, #CTC0_3
03C6 DA1C          1327 	calr	CTC_TEST3
03C8 2106  FFB1    1328 	ld	r6, #CTC1_0
03CC DA1F          1329 	calr	CTC_TEST3
03CE 2106  FFB3    1330 	ld	r6, #CTC1_1
03D2 DA22          1331 	calr	CTC_TEST3
03D4 2106  FFB5    1332 	ld	r6, #CTC1_2
03D8 DA25          1333 	calr	CTC_TEST3
03DA 2106  FFB7    1334 	ld	r6, #CTC1_3
03DE DA28          1335 	calr	CTC_TEST3
                   1336 
03E0 57F0  448A    1337 	pop	VI_TAB_REST+14, @r15	!urspruengl. Wert zurueckspeichern!
03E4 57F0  4486    1338 	pop	VI_TAB_REST+10, @r15	!urspruengl. Wert zurueckspeichern!
03E8 57F0  4482    1339 	pop	VI_TAB_REST+6, @r15	!urspruengl. Wert zurueckspeichern!
03EC 57F0  447E    1340 	pop	VI_TAB_REST+2, @r15	!urspruengl. Wert zurueckspeichern!
                   1341 
                   1342 
03F0 DAEE          1343 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1344 				 nummer zu ueberschreiben!
03F2 DAF8          1345 	calr	WR_2SP		!2x Space ausgeben!
03F4 DAF0          1346 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1347 
03F6 1CF1  0806    1348 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
03FA A9FD          1349 	inc	r15,#14
03FC 9E08          1350 	ret	
03FE               1351    end	_CTC_
                   1352 
                   1353 !---------------------------------------------------------------
                   1354 Testschritt 60  (SIO0/SIO1)
                   1355 Test auf fehlerhafte Daten 'AA' oder '55' fuer Interruptregister
                   1356 ---------------------------------------------------------------!
                   1357 
                   1358 !An die Interruptregister der SIO's werden die Daten 'AA' bzw. '55'
                   1359 ausgegeben und rueckgelesen
                   1360 --- Fehler 60, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   1361 
                   1362 GLOBAL
03FE               1363   _SIO_	  procedure
                   1364    entry
03FE ABFD          1365 	dec	r15,#14		!Retten der Saferegister r8-r14!
0400 1CF9  0806    1366 	ldm	@r15,r8,#7
                   1367 	
0404 8888          1368 	xorb	rl0, rl0
0406 3A86  FFC1    1369 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1370 
040A DB04          1371 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1372 				 mit 2x Backspace beginnt!
040C 4D05  0000*   1373 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0410 0000  
                   1374 	
0412 2108  0060    1375 	ld	r8, #%60         !Fehler 60: fehlerhafte '%AA' bzw. '%55'-Daten!
0416 4D05  0000*   1376 	ld	ERRPAR_ID, #%0085 !Fehlerparameter fuer Fehler 60:
041A 0085  
                   1377 				 				r6, rl5, rl4!
041C 8811          1378 	xorb	rh1, rh1	!Flagbyte rh1 loeschen,
                   1379 				 Byte-Vergleich in BY_WO_CMP!
041E DB27          1380 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1381 
0420 2100  FFFF    1382 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1383 				 nummer zu garantieren im Falle, dass die
                   1384 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1385 				 erfolgt und nicht ueber Koppelschnittstelle!
0424 F081          1386 WARTE4:	djnz	r0, WARTE4
                   1387 
0426 2106  FF83    1388 	ld	r6, #SIO0D_B	!r6=Fehlerpar. (SIO-Adresse)!
042A 2107  FF87    1389 	ld	r7, #SIO0C_B
042E DA21          1390 	calr	SIO_TEST1
0430 2106  FF8B    1391 	ld	r6, #SIO1D_B	!r6=Fehlerpar. (SIO-Adresse)!
0434 2107  FF8F    1392 	ld	r7, #SIO1C_B
0438 DA26          1393 	calr	SIO_TEST1
                   1394 
                   1395 !--------------------------
                   1396 Testschritt 61  (SIO0/SIO1)
                   1397 Test des Interruptsystems
                   1398 --------------------------!
                   1399 
                   1400 !Die SIO-Ports werden auf ihre Interruptfaehigkeit getestet, indem sie
                   1401 auf Senderinterrupt programmiert werden und ein Byte ausgegeben wird
                   1402 --- Fehler 61, wenn kein Interrupt erfolgt ---!
                   1403 
043A 2108  0061    1404 	ld	r8, #%61         !Fehler 61: SIO-Port interruptet nicht!
043E 4D05  0000*   1405 	ld	ERRPAR_ID, #%0080 !Fehlerparameter fuer Fehler 61: r6!
0442 0080  
0444 8811          1406 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0446 DB3B          1407 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1408 
0448 2100  FFFF    1409 	ld	r0, #%FFFF	!Wartezeit, um Ausgabe der Testschritt-
                   1410 				 nummer zu garantieren im Falle, dass die
                   1411 				 Ausgabe ueber Terminalkanal SIO0_B / CTC0_1 
                   1412 				 erfolgt und nicht ueber Koppelschnittstelle!
044C F081          1413 WARTE5:	djnz	r0, WARTE5
                   1414 
044E 53F0  447E    1415 	push	@r15, VI_TAB_REST+2	!urspruengl. Wert retten!
0452 53F0  448E    1416 	push	@r15, VI_TAB_REST+18	!urspruengl. Wert retten!
                   1417 
0456 4D05  447E    1418 	ld	VI_TAB_REST+2, #SIO_ISR	!Adresse ISR in PSAREA eintr.!
045A 10D4' 
045C 4D05  448E    1419 	ld	VI_TAB_REST+18, #SIO_ISR !Adresse ISR in PSAREA eintr.!
0460 10D4' 
                   1420 
0462 DA28          1421 	calr	SIO0_A_TEST2
0464 DA1E          1422 	calr	SIO0_B_TEST2
0466 DA14          1423 	calr	SIO1_A_TEST2
0468 DA0A          1424 	calr	SIO1_B_TEST2
                   1425 
046A 57F0  448E    1426 	pop	VI_TAB_REST+18 @r15	!urspruengl. Wert zurueckspeichern!
046E 57F0  447E    1427 	pop	VI_TAB_REST+2, @r15	!urspruengl. Wert zurueckspeichern!
                   1428 
                   1429 
0472 DB2F          1430 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1431 				 nummer zu ueberschreiben!
0474 DB39          1432 	calr	WR_2SP		!2x Space ausgeben!
0476 DB31          1433 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1434 
0478 1CF1  0806    1435 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
047C A9FD          1436 	inc	r15,#14
                   1437 	
047E 9E08          1438 	ret
0480               1439    end   _SIO_
                   1440 !---------------------------------------------
                   1441 Testschritt 70  (0000 'P')
                   1442 Test auf externen Speicher (hoechstes Segment)
                   1443 ---------------------------------------------!
                   1444 
                   1445 !Beginnend bei Segment 0 wird jeweils bei den Offsetadressen %8000 und %FFFE
                   1446 getestet, ob RAM vorhanden ist (auf der Adresse wird die Segmentnummer des
                   1447 betrachteten Segments eingetragen und rueckgelesen). Wenn auf beiden Adressen
                   1448 kein RAM vorhanden ist, ist die vorherige Segmentadresse die hoechste.
                   1449 --- Fehler 70, wenn kein Segment vorhanden ist ---!
                   1450 
                   1451 GLOBAL  
0480               1452   _DYN_RAM_  procedure
                   1453    entry
0480 ABFD          1454 	dec	r15,#14		!Retten der Saferegister r8-r14!
0482 1CF9  0806    1455 	ldm	@r15,r8,#7
                   1456 	
0486 8888          1457 	xorb	rl0, rl0
0488 3A86  FFC1    1458 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1459 
048C DB45          1460 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1461 				 mit 2x Backspace beginnt!
048E 4D05  0000*   1462 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0492 0000  
                   1463 	
0494 2108  0070    1464 	ld	r8, #%70	!Fehler 70: NO EXTERNAL MEMORY!
0498 4D05  0000*   1465 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 70:
049C 0000  
                   1466 				 			keine Parameter!
049E 8811          1467 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
04A0 DB68          1468 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1469 
04A2 8966          1470 	xor	r6, r6		!r6 (rh6) := Segmentnummer (=0)!
04A4 6F06  0000*   1471 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer initialisieren (:=0)!
                   1472 
04A8 CDA5          1473         ldb	rl5, #%A5	
                   1474 C_SEG:
04AA C802          1475 	ldb	rl0, #%02	!Schleifenzaehler (2 Adressen testen)!
04AC A065          1476 	ldb	rh5, rh6	!rh5:=Segmentnummer des zu testenden Segments!
04AE 2107  8000    1477 	ld	r7, #%8000	!1. betrachtete Offsetadresse des Segments!
                   1478 C_SEGL:
04B2 7F01          1479 	sc	#SC_SEGV
04B4 2F65          1480 	ld	@r6, r5		!r5 (rh5=akt.Segnr./rl5=%A5) in RAM eintragen!
04B6 2164          1481 	ld	r4, @r6		!ruecklesen!
04B8 7F02          1482 	sc	#SC_NSEGV
04BA 8B45          1483 	cp	r5, r4		!ruecklesbar!
04BC E609          1484 	jr	z, INC_SEG	!Sprung wenn Segment vorhanden!
04BE 2107  FFFE    1485 	ld	r7, #%FFFE	!2. betrachtete Offsetadresse des Segments!	
04C2 F809          1486 	dbjnz	rl0, C_SEGL
                   1487 
04C4 AA60          1488 	decb	rh6, #%01	!betrachtetes Segment nicht vorhanden;
                   1489 				 rh6:=hoechstes vorhandenes Segment!
04C6 0A06  0000    1490 	cpb	rh6, #0
04CA E906          1491 	jr	ge, _SEG_IO	!mindestens Segment 0 vorhanden!
04CC 5E08  0DC0'   1492 	jp	FAT_ERR		!Fehler: kein Segment vorhanden!
                   1493 
                   1494 INC_SEG:
04D0 6F06  0000*   1495 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer retten!
04D4 A860          1496 	incb	rh6, #1		!Segmentadresse erhoehen!
04D6 E8E9          1497 	jr 	C_SEG		!naechstes Segment testen!
                   1498 
                   1499 !------------------------
                   1500 Testschritt 71 (0001 'O')
                   1501 Test Segmentadressen
                   1502 ------------------------!
                   1503 
                   1504 !Beginnend beim hoechsten Segment wird bis zum Segment 0 auf den Offset-
                   1505 adressen %8000 und %FFFE die im vorherigen Testschritt auf diesen Adressen
                   1506 eingetragenen Segmentnummern rueckgelesen und mit der Segmentnummer des
                   1507 betrachteten Segments verglichen.
                   1508 --- Fehler 71, wenn der Vergleich auf beiden Adressen eines Segments
                   1509                  					negativ ausfaellt ---!
                   1510 
                   1511 _SEG_IO:
04D8 2108  0071    1512 	ld	r8, #%71	!Fehler 71: SEG. ADDR. FAULT!
04DC 4D05  0000*   1513 	ld	ERRPAR_ID, #%00E1 !Fehlerparameter fuer Fehler 71:
04E0 00E1  
                   1514 				   <rh6>, r7, rl4 !
04E2 DB89          1515 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1516 T_SEGR:
04E4 C802          1517 	ldb	rl0, #%02	!Schleifenzaehler (2 Adressen testen)!
04E6 2107  8000    1518 	ld	r7, #%8000	!1. betrachtete Offsetadresse des Segments!
                   1519 SEGR_LOOP:
04EA 7F01          1520 	sc	#SC_SEGV
04EC 206C          1521 	ldb	rl4, @r6	!ruecklesen der im vorherigen Testschritt in
                   1522 				 RAM eingetragene Segmentnummer!
04EE 7F02          1523 	sc	#SC_NSEGV
04F0 8AC6          1524 	cpb	rh6, rl4	!ruecklesbar ? !
04F2 E605          1525 	jr	z, DEC_SEG	!Segment i.O.!
04F4 2107  FFFE    1526 	ld	r7, #%FFFE	!2. betrachtete Offsetadresse des Segments!
04F8 F808          1527 	dbjnz	rl0, SEGR_LOOP
04FA 5E08  0DC0'   1528 	jp	FAT_ERR		!Fehler: falsche Segmentadresse!
                   1529 
                   1530 DEC_SEG:
04FE AA60          1531 	decb	rh6, #%01	!Segmentnummer decrementieren!
0500 0A06  0000    1532 	cpb	rh6, #%00
0504 E9EF          1533 	jr	ge, T_SEGR	!naechstes Segment testen!
                   1534 
                   1535 !------------------------------------------------------------------
                   1536 Testschritte  72, 73, 74, 75, 76 (0100, 0101, 0102, 0103, 0104 'W')
                   1537 RAM-Test (ausser Segment 0)
                   1538 ------------------------------------------------------------------!
                   1539 
                   1540 !
                   1541 --- Fehler 72, 73, 74, 75 - siehe RAM_TEST_SEG ---
                   1542 --- Fehler 76 wenn kein fehlerfreies Segment groesser 0 vorhanden ist ---
                   1543 !
                   1544 
0506 4D05  0000*   1545 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
050A 0000  
050C 4D05  0000*   1546 	ld	REM_ERR_CNT, #0	!Merker: Stand Fehlerzaehler loeschen!
0510 0000  
0512 8811          1547 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0514 6106  0000*   1548 	ld	r6, MAX_SEGNR	!r6:=hoechste Segmentnummer!
0518 7D92          1549 	ldctl	r9, FCW		!r9:=Stand FCW!
                   1550 
                   1551 RAM_CHK:
051A DD18          1552 	calr	RAM_TEST_SEG	!RAM-Test im Segment r6!
                   1553 
051C 6102  0000*   1554 	ld	r2, ERR_CNT	!r2:=Stand Fehlerzaehler nach Aufruf von
                   1555 				     RAM_TEST_SEG!
0520 4B02  0000*   1556 	cp	r2, REM_ERR_CNT	!Vergleich mit Stand Fehlerzaehler vor
                   1557 				 Aufruf von RAM_TEST_SEG!
0524 E612          1558 	jr	z, T_LOOP	!kein Fehler aufgetreten --> Segment r6 i.O.!
                   1559 
                   1560 				!Segment r6 nicht i.O.!
0526 6F02  0000*   1561 	ld	REM_ERR_CNT, r2	!neuen Stand Fehlerzaehler merken!
052A 4B06  0000*   1562 	cp	r6, MAX_SEGNR	!war fehlerhaftes Segment das hoechste?!
052E EE0D          1563 	jr	nz, T_LOOP	!nein --> naechstes Segment testen!
                   1564 
                   1565 				!ja!
0530 2108  0076    1566 	ld	r8, #%76	!Fehler 76: No Good Segments Above Zero!
0534 4D05  0000*   1567 	ld	ERRPAR_ID, #%0000 !Fehlerparameter fuer Fehler 76:
0538 0000  
                   1568 				   keine Parameter!
053A DBB5          1569 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1570 
053C AA60          1571 	decb	rh6, #%01	!hoechste SEGMENTNR. DEKREMENTIEREN!
053E 8C64          1572 	testb	rh6
0540 5E06  0DC0'   1573 	jp	z, FAT_ERR	!hoechste Segmentnummer war 1 und Segment 1 ist
                   1574 				 fehlerhaft --> Fehler 76!
0544 6F06  0000*   1575 	ld	MAX_SEGNR, r6	!hoechste Segmentnummer neu laden, da
                   1576 				 bisheriges hoechstes Segment fehlerhaft ist!
0548 A860          1577 	incb	rh6, #%01
                   1578 
                   1579 T_LOOP:				!naechtes Segment testen!
054A AA60          1580 	decb	rh6, #%01	!SEGMENTNR. DEKREMENTIEREN!
054C 0A06  0000    1581 	cpb	rh6, #%00
0550 EAE4          1582 	jr	gt, RAM_CHK	!alle Segmente > 0 testen!
                   1583 
                   1584 !------------------------------------------------------
                   1585 Testschritt 72, 73, 74, 75 (0100, 0101, 0102, 0103 'E')
                   1586 RAM-Test Segment 0
                   1587 ------------------------------------------------------!
                   1588 
                   1589 !
                   1590 --- Fehler 72,73,74,75 - siehe RAM_TEST_SEG ---
                   1591 !
0552 8966          1592 	xor	r6, r6		!Segmentnummer 0!
0554 2103  FFC1    1593 	ld	r3, #S_BNK	!Adresse S_BNK fuer Monitor PROM+RAM
                   1594 				 ein- und ausschalten!
                   1595 
0558 A16A          1596 	ld	r10, r6		!Quell-Segment=0!
055A 610C  0000*   1597 	ld	r12, MAX_SEGNR	!Ziel-Segment=hoechstes Segment!
055E A16B          1598 	ld	r11, r6		!Quell-Offset=0!
0560 A16D          1599 	ld	r13, r6		!Ziel-Offset=0!
0562 2109  8000    1600 	ld	r9, #%8000	!Transferlaenge=ganzes Segment!
0566 7F01          1601 	sc	#SC_SEGV
0568 BBA1  09C0    1602 	ldir	@r12, @r10, r9 	!Transfer des Monitors in hoechstes Segment!
                   1603 
056C 210D  0592'   1604 	ld	r13, #RAM_TEST_SEG0 !Adresse fuer Programmfortsetzung laden
                   1605 				     (RAM_TEST_SEG0 im hoechsten Segment)!
0570 210B  0576'   1606 	ld	r11, #CONTINUE	!Folgeadresse nach RAM_TEST_SEG0 laden!
                   1607 				
0574 1EC8          1608 	jp	@r12		!Sprung in hoechstes Segment zu RAM_TEST_SEG0!
                   1609 
                   1610 CONTINUE:
0576 7D92          1611 	ldctl	r9,FCW
0578 A39F          1612 	res	r9,#%0F
057A 7D9A          1613 	ldctl	FCW,r9		!Nichtsegmentierten Mode einstellen!
                   1614 	
057C 4103  0000*   1615 	add	r3,ERR_CNT	!Fehler aus RAM_TEST_SEG0 addieren!
0580 6F03  0000*   1616 	ld	ERR_CNT,r3	
                   1617 
                   1618 
0584 DBB8          1619 	calr	WR_2BS		!2x Backspace, um letzte Testschritt-
                   1620 				 nummer zu ueberschreiben!
0586 DBC2          1621 	calr	WR_2SP		!2x Space ausgeben!
0588 DBBA          1622 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   1623 
058A 1CF1  0806    1624 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
058E A9FD          1625 	inc	r15,#14
0590 9E08          1626 	ret
0592               1627    end   _DYN_RAM_
                   1628 
                   1629 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1630 PROCEDURE RAM_TEST_SEG0
                   1631 RAM-Test im Segment 0 ausfuehren
                   1632 Input:	r6 - Segmentnummer des zu testenden Segments (= %0000)
                   1633 Output:	r3 - Stand Fehlerzaehler (ERR_CNT)
                   1634 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1635 
                   1636   INTERNAL
0592               1637     RAM_TEST_SEG0 procedure
                   1638       entry
0592 7D92          1639 	ldctl	r9, FCW		!r9:=Stand FCW!
0594 A39F          1640 	res	r9, #%0F
0596 7D9A          1641 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
                   1642 
0598 93FC          1643 	push	@r15,r12	!r12 retten!
                   1644 
                   1645 !Terminalinterrupts sperren!
059A 4C04  40AC    1646 	testb	PTYPORT		!8-Bit-Teil aktiv?!
059E E608          1647 	jr	z, RATE01	!nein!
                   1648 
                   1649 				!Terminal 8-Bit-Teil:
                   1650 				 Empfaenger- und Senderinterrupts sperren!
05A0 C827          1651 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
05A2 C001          1652 	ldb	rh0, #SIO_R1
05A4 5F00  0000*   1653 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05A8 C000          1654 	ldb	rh0, #DRCVRI	!Empfaengerinterrupt aus!
05AA 5F00  0000*   1655 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05AE E806          1656 	jr	RATE02
                   1657 RATE01:				!Terminal 16-Bit-Teil:
                   1658 				 Empfaengerinterrupts sperren!
05B0 2102  FF87    1659 	ld	r2, #SIO0C_B	
05B4 C401          1660 	ldb	rh4, #SIO_R1
05B6 3E24          1661 	outb	@r2, rh4
05B8 CC00          1662 	ldb	rl4, #DRCVRI	!Empfaengerinterrupt aus!
05BA 3E2C          1663 	outb	@r2, rl4
                   1664 	
                   1665 RATE02:
05BC 3A24  FFC1    1666 	inb	rh2, S_BNK
05C0 A420          1667 	setb	rh2, #%00
05C2 3A26  FFC1    1668 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
                   1669 
05C6 A410          1670 	setb	rh1, #%00	!Test in Segment 0!
05C8 DD6F          1671 	calr	RAM_TEST_SEG	!Ramtest des Segment 0!
                   1672 
05CA 3A24  FFC1    1673 	inb	rh2, S_BNK
05CE A220          1674 	resb	rh2, #%00
05D0 3A26  FFC1    1675 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
                   1676 
                   1677 !Terminalinterrupts wieder zulassen!
05D4 4C04  40AC    1678 	testb	PTYPORT		!8-Bit-Teil aktiv?!
05D8 E608          1679 	jr	z, RATE03	!nein!
                   1680 
                   1681 				!Terminal 8-Bit-Teil:
                   1682 				 Empfaenger- und Senderinterrupts zulassen!
05DA C827          1683 	ldb	rl0, #SIO0C_B_8	!Adresse SIO0C_B auf 8-Bit-Teil!
05DC C001          1684 	ldb	rh0, #SIO_R1
05DE 5F00  0000*   1685 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05E2 C01E          1686 	ldb	rh0, #PDAVCT+SAVECT+XMTRIE
05E4 5F00  0000*   1687 	call	KP_OUTB		!Datenbyte rh0 an SIO-Adr. rl0 ausgeben!
05E8 E806          1688 	jr	RATE04
                   1689 RATE03:				!Terminal 16-Bit-Teil:
                   1690 				 Empfaengerinterrupts zulassen!
05EA 2102  FF87    1691 	ld	r2, #SIO0C_B	
05EE C401          1692 	ldb	rh4, #SIO_R1
05F0 3E24          1693 	outb	@r2, rh4
05F2 CC1C          1694 	ldb	rl4, #PDAVCT+SAVECT
05F4 3E2C          1695 	outb	@r2, rl4
                   1696 
                   1697 RATE04:
05F6 6103  0000*   1698 	ld	r3, ERR_CNT	!r3:=Anzahl der Fehler bei RAM_TEST_SEG0
                   1699 				 (RAM-Zelle ERR_CNT liegt hier im hoechsten
                   1700 				 Segment)!
05FA 97FC          1701 	pop	r12,@r15	!r12 wiederherstellen!
                   1702 
05FC A59F          1703 	set	r9, #%0F
05FE 7D9A          1704 	ldctl	FCW, r9		!segmentierten Mode einstellen!
                   1705 
0600 A1B2          1706 	ld	r2,r11		!Folgeadresse nach RAM_TEST_SEG0!
0602 8966          1707 	xor	r6,r6
0604 A16B          1708 	ld	r11,r6		!Zieloffset!
0606 A16D          1709 	ld	r13,r6		!Quelloffset!
0608 2109  8000    1710 	ld	r9,#%8000	!Anzahl!
060C BBC1  09A0    1711 	ldir	@r10,@r12,r9	!Rueckspeichern Segment 0!
0610 A12B          1712 	ld	r11,r2
                   1713 
0612 1EA8          1714 	jp	@r10		!Ruecksprung ins Segment 0 zu CONTINUE!
0614               1715     end RAM_TEST_SEG0
                   1716 
                   1717 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   1718 PROCEDURE MMU_TEST
                   1719 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   1720 
                   1721   GLOBAL
0614               1722     _MMU_ procedure
                   1723       entry
0614 ABFD          1724 	dec	r15,#14		!Retten der Saferegister r8-r14!
0616 1CF9  0806    1725 	ldm	@r15,r8,#7
                   1726 	
061A 8888          1727 	xorb	rl0, rl0
061C 3A86  FFC1    1728 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   1729 
0620 DC0F          1730 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   1731 				 mit 2x Backspace beginnt!
0622 4D05  0000*   1732 	ld	ERR_CNT,#%0000	!Fehlerzaehler loeschen!
0626 0000  
                   1733 
0628 8811          1734 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
                   1735 
                   1736 !MMU-ID in Mode-Register eintragen!
062A CA02          1737 	ldb	rl2,#%02
062C 3AA7  00F0    1738 	soutb	ALL_MMU, rl2	!Fuer alle 3 MMU: ID=02!
0630 3AA7  11F0    1739 	SOUTB	ALL_MMU + %1100, RL2	!Reset Violation-Type-Register!
                   1740 
                   1741 !Adresse fuer Segment-Trap und Priv.-Instr.-Trap aus PSAREA retten!
0634 7D95          1742 	ldctl	r9, PSAP	!=PSAPOFF!
0636 6194  0026    1743 	ld	r4, %26(r9)	!Offsetadresse fuer Segment-Trap!
063A 6F04  0000*   1744 	ld	REM_SEGMENT_TRAP, r4
063E 6194  0016    1745 	ld	r4, %16(r9)	!Offsetadresse fuer Priv.-Instr.-Trap!
0642 6F04  0000*   1746 	ld	REM_PRIVINSTR_TRAP, r4
                   1747 !Adresse fuer Segment-Trap und Priv. Instr. Trap in PSAREA neu setzen!
0646 4D95  0022    1748 	ld	%22(r9), #%4000	!FCW=nonsegmented!
064A 4000  
064C 4D95  0024    1749 	ld	%24(r9), #%0000	!Segmentadresse=0!
0650 0000  
0652 4D95  0026    1750 	ld	%26(r9), #SEGMENT_TRAP	!Offsetadresse!
0656 0BAA' 
0658 4D95  0012    1751 	ld	%12(r9), #%4000	!FCW=nonsegmented!
065C 4000  
065E 4D95  0014    1752 	ld	%14(r9), #%0000	!Segmentadresse=0!
0662 0000  
0664 4D95  0016    1753 	ld	%16(r9), #PRIVINSTR_TRAP !Offsetadresse!
0668 0BA2' 
                   1754 
                   1755 !SDR-Tabellen fuer Test laden! 
066A 210A  01D0'   1756 	ld	r10, #SDRT1	!SDRT1 ... SDRT1+%FF mit %00 laden!
066E 210B  01D1'   1757 	ld	r11, #SDRT1 + 1
0672 8955          1758 	xor	r5, r5
0674 2100  00FF    1759 	ld	r0, #255
0678 2EAD          1760 	ldb	@r10, rl5
067A BAA1  00B0    1761 	ldirb	@r11, @r10, r0
                   1762  
067E 210A  00D0'   1763 	ld	r10, #SDRT0	!SDRT0 ... SDRT0+%FF mit %00 BIS %FF laden!
                   1764 LD_INC:
0682 2EAD          1765 	ldb	@r10, rl5
0684 A9A0          1766 	inc	r10, #1
0686 A950          1767 	inc	r5, #1
0688 A650          1768 	bitb	rh5, #0
068A E6FB          1769 	jr	z, LD_INC
                   1770  
068C 210A  02D0'   1771 	ld	r10, #SDRT2	!SDRT2 ... SDRT2+%FF mit %AA laden!
0690 210B  02D1'   1772 	ld	r11, #SDRT2 + 1
0694 2105  AAAA    1773 	ld	r5, #%AAAA
0698 2100  00FF    1774 	ld	r0, #255
069C 2EAD          1775 	ldb	@r10, rl5
069E BAA1  00B0    1776 	ldirb	@r11, @r10, r0
                   1777  
06A2 210A  03D0'   1778 	ld	r10, #SDRT3	!SDRT3 ... SDRT3+%FF mit %55 laden!	
06A6 210B  03D1'   1779 	ld	r11, #SDRT3 + 1
06AA 2105  5555    1780 	ld	r5, #%5555
06AE 2100  00FF    1781 	ld	r0, #%00FF
06B2 2EAD          1782 	ldb	@r10, rl5
06B4 BAA1  00B0    1783 	ldirb	@r11, @r10, r0
                   1784 
                   1785 !Schleife L14E2 (Testschritt 80, 81, 82, 83) wird 3x durchlaufen mit 
                   1786 r2=0,2,4 (r2-Zeiger auf 1. MMU-Adresse in MMU_LISTE1 fuer den entsprechenden
                   1787 Durchlauf!
06B8 8922          1788 	xor	r2, r2		!r2=0 (1. Schleifendurchlauf)
                   1789 				 Reihenfolge der MMU's:
                   1790 				 1. CODE-, 2. DATA-, 3. STACK-MMU!
                   1791 				!r2=2 (2. Schleifendurchlauf)
                   1792 				 Reihenfolge der MMU's:
                   1793 				 1. DATA-, 2. STACK-, 3. CODE-MMU!
                   1794 				!r2=4 (3. Schleifendurchlauf)
                   1795 				 Reihenfolge der MMU's:
                   1796 				 1. STACK-, 2. CODE-, 3. DATA-MMU!
                   1797 L14E2:
                   1798 
                   1799 !---------------------------------------------------------
                   1800 Testschritt 80 (0300)
                   1801 Test auf individuelle Adressierbarkeit der einzelnen MMU's
                   1802 ---------------------------------------------------------! 
                   1803 !
                   1804 --- Fehler 80, wenn MMU's nicht einzeln addressierbar ---
                   1805 !
                   1806 
06BA 2108  0080    1807 	ld	r8, #%80	!Fehler 80: MMU's Not Individually Adressable!
06BE DC77          1808 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1809 
06C0 8933          1810 	xor	r3, r3	
                   1811 
                   1812 !64 SDR der 3 MMU's fuellen!
06C2 6126  0086'   1813 	ld	r6, MMU_LISTE1(r2) !Adresse der 1. MMU des entsprechenden
                   1814 				    Durchlaufes: CODE-MMU (1. Durchlauf)
                   1815 			                    bzw. DATA-MMU (2. Durchlauf)
                   1816 				            bzw. STACK-MMU (3. Durchlauf) !
06C6 210B  00D0'   1817 	ld	r11, #SDRT0	!Anfangsadresse der SDR-Tabelle im Speicher!
06CA DD4A          1818 	calr	LD_SDR		!64 SDR der 1. MMU  des Durchlaufes fuellen mit
                   1819  			       Inhalt des Speicherbereiches SDRT0 ... SDRT0+%FF!
                   1820 
06CC A8A1          1821 	incb	rl2, #%02
06CE 6126  0086'   1822 	ld	r6, MMU_LISTE1(r2) !Adresse der 2. MMU des entsprechenden
                   1823 				    Durchlaufes: DATA-MMU (1. Durchlauf)
                   1824 					    bzw. STACK-MMU (2. Durchlauf)
                   1825 					    bzw. CODE-MMU (3. Durchlauf) !
06D2 210B  01D0'   1826 	ld	r11, #SDRT1	!Anfangsadresse der SDR-Tabelle im Speicher!
06D6 DD50          1827 	calr	LD_SDR		!64 SDR der 2. MMU des Durchlaufes fuellen mit
                   1828 			       Inhalt des Speicherbereiches SDRT1 ... SDRT1+%FF!
                   1829 
06D8 A8A1          1830 	incb	rl2, #%02
06DA 6126  0086'   1831 	ld	r6, MMU_LISTE1(r2) !Adresse der 3. MMU des entsprechenden
                   1832 				    Durchlaufes: STACK-MMU (1.Durchlauf)
                   1833 					    bzw. CODE-MMU (2. Durchlauf)
                   1834 					    bzw. DATA-MMU (3. Durchlauf)!
06DE DD54          1835 	calr	LD_SDR		!64 SDR der 3. MMU des Durchlaufes fuellen mit
                   1836 			       Inhalt des Speicherbereiches SDRT1 ... SDRT1+%FF!
                   1837 
06E0 AAA3          1838 	decb	rl2, #%04	!Zeiger in MMU_LISTE1 wieder auf 1. MMU des
                   1839 				 entsprechenden Durchlaufes stellen!
                   1840 
                   1841 !Vergleich: geschriebener mit rueckgelesener SDR-Tabelle fuer die
                   1842 3 MMU's des entsprechenden Durchlaufes
                   1843 (r3=0: 1. MMU / r3=2: 2. MMU / r3=4: 3. MMU des Durchlaufes)!
                   1844 L150E:
06E2 A139          1845 	ld	r9, r3
06E4 8129          1846 	add	r9, r2
06E6 6196  0086'   1847 	ld	r6, MMU_LISTE1(r9) !Adresse der 1. bzw. 2. bzw. 3. MMU
                   1848 				    entsprechend r3!
06EA 613B  0090'   1849 	ld	r11, MMU_LISTE2(r3) !Anfangsadresse der zugehoerigen SDR-
                   1850 				     Tabelle im Speicher!
06EE DD4B          1851 	calr	RD_SDR		!Vergleich: geschriebene und rueckgelesene
                   1852 				 SDR-Tabelle; ggf. Fehler 80!
06F0 A8B1          1853 	incb	rl3, #2		! Pointer auf naechste Adresse stellen !
06F2 0A0B  0606    1854 	cpb	rl3, #6
06F6 EEF5          1855 	jr	nz, L150E	!naechste MMU!
                   1856 
                   1857 !----------------------------------
                   1858 Testschritt 81 (0301)
                   1859 Test der SAR- bzw. DSCR-Indizierung
                   1860 ----------------------------------!
                   1861 !
                   1862 --- Fehler 81, wenn die SAR- oder DSCR-Indizierung fehlerhaft ist ---
                   1863 !
                   1864 
06F8 2108  0081    1865 	ld	r8, #%81	!Fehler 81: SAR Or DSCR Indexing Fault!
06FC 0601  0101    1866 	andb	rh1, #%01	!Flagbyte Bit 1-7 loeschen!
0700 DC98          1867 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1868 
0702 2100  001E    1869 	ld	r0, #%001E	!Anzahl der Bytes der MMU_LISTE3!
                   1870 				!(10 x 3 Bytes)!
0706 6126  0086'   1871 	ld	r6, MMU_LISTE1(R2) !Adresse der 1. MMU des entsprechenden
                   1872 				    Durchlaufes: CODE-MMU (1. Durchlauf)
                   1873 					    bzw. DATA-MMU (2. Durchlauf)
                   1874 					    bzw. STACK-MMU (3. Durchlauf) !
070A 2103  0096'   1875 	ld	r3, #MMU_LISTE3
                   1876 !Schleife L1538 wird 10 mal durchlaufen, wobei bei jedem Durchlauf 3 Bytes
                   1877  der MMU_LISTE3 benutzt werden (1.Byte: write SAR; 2.Byte: write DSCR; 
                   1878  3.Byte: Datenwert, der rueckgelesen werden muesste)!
                   1879 L1538:
070E A16A          1880 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0710 010A  0100    1881 	add	r10, #%0100	!Write Segment-Adress-Register (SAR)!
0714 203F          1882 	ldb	rl7, @r3
0716 B2F1  0002    1883 	sllb	rl7, #%02	!Shift 2 nach links!
071A 3A33  00A8    1884 	soutib	@r10, @r3, r0	!Beschreiben SAR mit akt. Byte der MMU_LISTE3!
                   1885 				!incr r3 / decr r0!
                   1886 
071E A16A          1887 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0720 010A  2000    1888 	add	r10, #%2000	!Write Descriptor-Selector-Counter-Reg. (DSCR)!
0724 003F          1889 	addb	rl7, @r3	!rl7=Fehlerpar. (SDR FELD#)!
0726 3A33  00A8    1890 	soutib	@r10, @r3, r0	!Beschreiben DSCR mit akt. Byte der MMU_LISTE3!
                   1891 				!incr r3 / decr r0!
                   1892 
072A A16A          1893 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
072C 010A  0F00    1894 	add	r10, #%0F00	!Read Descriptor and increment SAR!
0730 203D          1895 	ldb	rl5, @r3	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1896 				 rueckgelesen werden muesste))!
0732 2109  0000*   1897 	ld	r9, #REM_MMU_SINOUT !Speicherplatz fuer rueckgelesenen Wert!
0736 3AA1  0098    1898 	sinib	@r9, @r10, r0	!Ruecklesen!
                   1899 				!incr r9 / decr r0!
073A AB90          1900 	dec	r9, #%01
073C 209C          1901 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
073E DCD5          1902 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 81!
0740 A617          1903 	bitb	rh1, #%07
0742 EE06          1904 	jr	nz, L1578	!Fehler aufgetreten, naechster Testschritt!
0744 A930          1905 	inc	r3, #%01	!r3 auf naechstes Byte in MMU_LISTE3 stellen!
0746 8C84          1906 	testb	rl0		!MMU_LISTE3 abgearbeitet?!
0748 EEE2          1907 	jr	nz, L1538	!nein!
                   1908 
                   1909 !--------------------
                   1910 Testschritt 82 (0302)
                   1911 Test der SDR-Daten
                   1912 --------------------!
                   1913 !
                   1914 --- Fehler 82, wenn SDR-Daten 'AA' oder '55' fehlerhaft sind ---
                   1915 !
                   1916 
074A 2108  0082    1917 	ld	r8, #%82	!Fehler 82: SDR 'As' Or '5s' Data Fault!
074E DCBF          1918 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1919 
                   1920 L1578:
0750 210B  02D0'   1921 	ld	r11, #SDRT2	!Anfangsadresse der SDR-Tabelle im Speicher!
0754 DD8F          1922 	calr	LD_SDR		!64 SDR der 1. MMU des Durchlaufes fuellen
                   1923 			 mit 'AA' (Inhalt Speicherbereich SDRT2 ... SDRT2+%FF)!
0756 DD7F          1924 	calr	RD_SDR		!Vergleich geschriebene mit rueckgelesene
                   1925 				 SDR-Tabelle; ggf. Fehler 82!
0758 210B  03D0'   1926 	ld	r11, #SDRT3	!Anfangsadresse der SDR-Tabelle im Speicher!
075C DD93          1927 	calr	LD_SDR		!64 SDR der 1. MMU des Durchlaufes fuellen
                   1928 			 mit '55' (Inhalt Speicherbereich SDRT3 ... SDRT3+%FF)!
075E DD83          1929 	calr	RD_SDR		!Vergleich geschriebene mit rueckgelesene
                   1930 				 SDR-Tabelle; ggf. Fehler 82!
                   1931 
                   1932 !----------------------------------
                   1933 Testschritt 83 (0303)
                   1934 Test der MMU-Control-Register-Daten
                   1935 ----------------------------------!
                   1936 !
                   1937 --- Fehler 83, wenn MMU-Control-Register-Daten 'AA' oder '55' 
                   1938                  fehlerhaft sind ---
                   1939 !
                   1940 
0760 2108  0083    1941 	ld	r8, #%83	!Fehler 83: MMU Control Register 'As' Or '5s'
                   1942 					      Fault!
0764 8811          1943 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0766 4D05  0000*   1944 	ld	ERRPAR_ID, #%0025 !Fehlerparameter fuer Fehler 83:
076A 0025  
                   1945 							   r7, rl5, rl4!
076C DCCE          1946 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   1947 
076E 2109  0000*   1948 	ld	r9, #REM_MMU_SINOUT !Speicherplatz fuer Testdaten!
0772 0D95  AAAA    1949 	ld	@r9, #%AAAA	!Test mit Daten 'AA'!
0776 C802          1950 	ldb	rl0, #%02	!2 Durchlaeufe fuer Schleife L15A4
                   1951 				 (fuer Daten 'AA' bzw. '55')!
                   1952 L15A4:
                   1953 !Beschreiben der Control-Register aller MMU's!
0778 209D          1954 	ldb	rl5, @r9	!rl5=Fehlerpar. (Testdatenwert)!
077A 3AD7  00F0    1955 	soutb	ALL_MMU + %0000, rl5	!Write Mode-Register!
077E 3AD7  01F0    1956 	soutb	ALL_MMU + %0100, rl5	!Write Segment-Adress-Register (SAR)!
0782 3AD7  20F0    1957 	soutb	ALL_MMU + %2000, rl5	!Write Descriptor-Selector-Counter-
                   1958 					 Register (DSCR)!
                   1959 !Ruecklesen der Control-Register der 1. MMU des Durchlaufes und Vergleich!
0786 A16A          1960 	ld	r10, r6		!Adresse der 1. MMU des Durchlaufes!
0788 010A  0000    1961 	add	r10, #%0000	!Read Mode-Register!
078C 3AA1  0B98    1962 	sinib	@r9, @r10, r11	!Ruecklesen Mode-Register!
0790 AB90          1963 	dec	r9, #%01
0792 209C          1964 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
0794 A167          1965 	ld	r7, r6		!r7=Fehlerpar. (MMU CMD#)
                   1966 				 rl7 - MMU-Adresse
                   1967 				 rh7 - Kommando %00: R/W Mode-Register!
0796 DD01          1968 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1969 
0798 A16A          1970 	ld	r10, r6
079A 010A  0100    1971 	add	r10, #%0100	!Read Segment-Adress-Register (SAR)!
079E 3AA1  0B98    1972 	sinib	@r9, @r10, r11	!Ruecklesen SAR!
07A2 AB90          1973 	dec	r9, #%01
07A4 209C          1974 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07A6 060D  3F3F    1975 	andb	rl5, #%3F	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1976 				 rueckgelesen werden muesste))!
07AA A870          1977 	incb	rh7, #%01	!r7=Fehlerpar. (MMU CMD#)
                   1978 				 rl7 - MMU-Adresse
                   1979 				 rh7 - Kommando %01: R/W SAR!
07AC DD0C          1980 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1981 
07AE A16A          1982 	ld	r10, r6
07B0 010A  2000    1983 	add	r10, #%2000	!Read Descriptor-Selector-Counter-Register!
07B4 3AA1  0B98    1984 	sinib	@r9, @r10, r11	!Ruecklesen DSCR!
07B8 AB90          1985 	dec	r9, #%01
07BA 209C          1986 	ldb	rl4, @r9	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07BC 060D  0303    1987 	andb	rl5, #%03	!rl5=Fehlerpar. (Testdatenwert (Datenwert, der
                   1988 				 rueckgelesen werden muesste))!
07C0 C720          1989 	ldb	rh7, #%20	!r7=Fehlerpar. (MMU CMD#)
                   1990 				 rl7 - MMU-Adresse
                   1991 				 rh7 - Kommando %20: R/W DSCR!
07C2 DD17          1992 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 83!
                   1993 
07C4 0D95  5555    1994 	ld	@r9, #%5555	!Test mit Daten '55'!
07C8 F829          1995 	dbjnz	rl0, L15A4
                   1996 
07CA A8A1          1997 	incb	rl2, #%02
07CC 0A0A  0606    1998 	cpb	rl2, #%06
07D0 5E0E  06BA'   1999 	jp	nz, L14E2	!r2=2 (2. Schleifendurchlauf)!
                   2000 				!bzw.!
                   2001 				!r2=4 (3. Schleifendurchlauf)!
                   2002 
                   2003 
                   2004 !-------------------------------------------
                   2005 Testschritt 84 (0304)
                   2006 Test der Normal-Break-Register-Daten
                   2007 -------------------------------------------!
                   2008 !
                   2009 --- Fehler 84, wenn Normal-Break-Register-Daten 'AA' oder '55' 
                   2010                  fehlerhaft sind ---
                   2011 !
                   2012 
07D4 2108  0084    2013 	ld	r8, #%84	!Fehler 84: System/Normal Break Register
                   2014 				              'As' Or '5s' Fault!
07D8 4D05  0000*   2015 	ld	ERRPAR_ID, #%0085 !korrigiert (original %0094)!
07DC 0085  
                   2016 				  !Fehlerparameter fuer Fehler 84:
                   2017 					 		r6, rl5, rl4 !
07DE 8811          2018 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
07E0 DD08          2019 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2020 	
07E2 2100  0001    2021 	ld	r0,#%0001
07E6 6F00  0000*   2022 	ld	REM_MMU1, r0	!Segmented Jumpers!
07EA 6F00  0000*   2023 	ld	REM_MMU2, r0	!Systemmode (?)!
                   2024 	
07EE 2106  FFD1    2025 	ld	r6, #NBREAK	!Test Normal-Break-Register!
                   2026 L1616:
07F2 2105  AAAA    2027 	ld	r5, #%AAAA	!rl5=Fehlerpar. (Testdatenwert)!
07F6 3E6D          2028 	outb	@r6, rl5	!Break-Reg. beschreiben!
07F8 3C6C          2029 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
07FA DD33          2030 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 84!
                   2031 
07FC 2105  5555    2032 	ld	r5, #%5555	!rl5=Fehlerpar. (Testdatenwert)!
0800 3E6D          2033 	outb	@r6, rl5	!Break-Reg. beschreiben!
0802 3C6C          2034 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgelesener Datenwert)!
0804 DD38          2035 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 84!
                   2036 
                   2037 
                   2038 !----------------------------------------------
                   2039 Testschritt 85 (0305 'I')
                   2040 Test, ob STACK-MMU beim Limit-Test Trap erzeugt
                   2041 ----------------------------------------------!
                   2042 !
                   2043 --- Fehler 85, wenn STACK-MMU beim Limit-Test keinen Trap erzeugt ---
                   2044 !
                   2045 
                   2046 LB_18A8:
0806 2108  0085    2047 	ld	r8, #%85	!Fehler 85: Stack MMU Did Not Trap On
                   2048 					      Limit Test!
080A DD1D          2049 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2050 
080C 2102  9000    2051 	ld	r2, #%9000
0810 3A26  FFD1    2052 	outb	NBREAK, rh2	!Normal-Break-Register mit %90 laden!
                   2053 
0814 2103  00B4'   2054 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
0818 A134          2055 	ld	r4, r3		!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
081A 2105  00B8'   2056 	ld	r5, #MMU_LISTE5	!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
                   2057 LB_18CE:
081E DDC2          2058 	calr	LD_3SDR		!Alle 64 SDR der 3 MMU's programmieren!
                   2059 
0820 2103  00D0'   2060 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
0824 C004          2061 	ldb	rh0, #%04	!MMU_ID: Stack-MMU muss Trap ausloesen!
0826 CCD2          2062 	ldb	rl4, #%D2	!Fuer Mode-Reg.: STACK-MMU!
0828 DDA6          2063 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 0305!
                   2064 
                   2065 !-------------------------
                   2066 Testschritt 86 (0305 'A')
                   2067 Test auf unerwarteten Trap
                   2068 -------------------------!
                   2069 !
                   2070 --- Fehler 86, wenn ein Trap ausgeloest wird ---
                   2071 !
                   2072 
082A 2108  0086    2073 	ld	r8, #%86	!Fehler 86: Unexpected Trap!
082E DD2F          2074 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2075 	
0830 2103  00D0'   2076 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
0834 8800          2077 	xorb	rh0, rh0	!kein Trap darf ausgeloest werden!
0836 CCD1          2078 	ldb	rl4, #%D1	!Fuer Mode-Reg.: DATA-MMU!
0838 DDAE          2079 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 86!
                   2080 
                   2081 !-------------------------
                   2082 Testschritt 87 (0305 'G')
                   2083 Test auf unerwarteten Trap
                   2084 -------------------------!
                   2085 !
                   2086 --- Fehler 87, wenn ein Trap ausgeloest wird ---
                   2087 !
                   2088 
083A 2103  00B4'   2089 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
083E 2104  00BC'   2090 	ld	r4, #MMU_LISTE6	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0842 A135          2091 	ld	r5, r3		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
                   2092 LB_18FE:
0844 DDD5          2093 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2094 
0846 8977          2095 	xor	r7, r7
0848 DE0E          2096 	calr	CLR_CTL_REG	!SAR:=0, DSCR:=0!
084A 2107  0BFA    2097 	ld	r7,  #DATA_MMU+%0B00	!Write SDR0 !
084E 2104  00B4'   2098 	ld	r4, #MMU_LISTE4
0852 2102  0004    2099 	ld	r2, #%0004
0856 3A43  0270    2100 	sotirb	@r7, @r4, r2	
                   2101 
                   2102 !Damit SDR 0 von DATA_MMU ohne Limitbegrenzung , sonst wird bei Testschritt 88 
                   2103  schon durch Befehlslesen ueber SDR0 der DATA_MMU Trap ausgeloest. Test be-
                   2104  ginnt erst bei SDR 2! 
085A 2108  0087    2105 	ld	r8, #%87	!Fehler 87: Unexpected Trap!
085E DD47          2106 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2107 
0860 2103  00D0'   2108 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
0864 8800          2109 	xorb	rh0, rh0	!kein Trap darf ausgeloest werden!
0866 CCD2          2110 	ldb	rl4, #%D2	!Fuer Mode-Reg.: STACK-MMU!
0868 DDC6          2111 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 0305!
                   2112 
                   2113 !----------------------------------------------
                   2114 Testschritt 88 (0305 'N')
                   2115 Test, ob DATA-MMU beim Limit-Test Trap erzeugt
                   2116 ----------------------------------------------!
                   2117 !
                   2118 --- Fehler 88, wenn DATA-MMU beim Limit-Test keinen Trap erzeugt ---
                   2119 !
                   2120 
086A 2108  0088    2121 	ld	r8, #%88	!Fehler 88: Data MMU Did Not Trap On
                   2122 					      Limit Test!
086E DD4F          2123 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2124 
0870 2103  00D0'   2125 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
0874 C002          2126 	ldb	rh0, #%02	!MMU_ID: DATA-MMU muss Trap ausloesen!
0876 CCD1          2127 	ldb	rl4, #%D1
0878 DDCE          2128 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 88!
                   2129 
                   2130 !--------------------------------------------------
                   2131 Testschritt 89 (0305 'O')
                   2132 Test, ob STACK-MMU beim Read-Only-Test Trap erzeugt
                   2133 --------------------------------------------------!
                   2134 !
                   2135 --- Fehler 89, wenn STACK-MMU beim Read-Only-Test keinen Trap erzeugt ---
                   2136 !
                   2137 
087A 2103  00B4'   2138 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
087E 2104  00C0'   2139 	ld	r4, #MMU_LISTE7	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0882 A145          2140 	ld	r5, r4		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
0884 DDF5          2141 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2142 
0886 2108  0089    2143 	ld	r8, #%89	!Fehler 89: Stack MMU Did Not Trap On
                   2144 					      Read-Only Test!
088A DD5D          2145 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2146 
088C 2103  00D0'   2147 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
0890 C004          2148 	ldb	rh0, #%04	!MMU_ID: STACK-MMU muss Trap ausloesen!
0892 CCD2          2149 	ldb	rl4, #%D2	!Mode-Reg.: STACK-MMU!
0894 DDDC          2150 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 89!
                   2151 
                   2152 !--------------------------------------------------
                   2153 Testschritt 90 (0305 'S')
                   2154 Test, ob DATA-MMU beim Read-Only-Test Trap erzeugt
                   2155 --------------------------------------------------!
                   2156 !
                   2157 --- Fehler 90, wenn DATA-MMU beim Read-Only-Test keinen Trap erzeugt ---
                   2158 !
                   2159 
0896 2108  0090    2160 	ld	r8, #%90 	!Fehler 90: Data MMU Did Not Trap On
                   2161 					      Read-Only Test!
089A DD65          2162 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2163 
089C 2103  00D0'   2164 	ld	r3, #SDRT0	!Offsetadresse fuer Trap-Test!
08A0 C002          2165 	ldb	rh0, #%02	!MMU_ID: DATA-MMU muss Trap ausloesen!
08A2 CCD1          2166 	ldb	rl4, #%D1
08A4 DDE4          2167 	calr	SEGMENT_TRAP_TEST !Trap-Test; ggf. Fehler 90!
                   2168 
                   2169 !------------------------------------------------
                   2170 Testschritt 91/92 (0306/0307 'T')
                   2171 Test, ob Uebersetzung der DATA-MMU fehlerfrei ist
                   2172 ------------------------------------------------!
                   2173 !
                   2174 --- Fehler 91, wenn Uebersetzung der DATA-MMU fehlerhaft ist ---
                   2175 --- Fehler 92, wenn ein Trap ausgeloest wurde ---
                   2176 !
                   2177 
08A6 2108  0091    2178 	ld	r8, #%91	!Fehler 91: Translation Fault On Data MMU!
                   2179 
08AA 4D05  0000*   2180 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 91:
08AE 009A  
                   2181 							r6, rl7, r5, r4 !
08B0 8811          2182 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
08B2 A411          2183 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
08B4 DD72          2184 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2185 
08B6 2102  FFFF    2186 	ld	r2, #%FFFF
08BA 3AA6  FFD1    2187 	outb	NBREAK, rl2	!Normal-Break-Register mit %FF laden!
                   2188 
08BE 2103  00B4'   2189 	ld	r3, #MMU_LISTE4	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
08C2 A134          2190 	ld	r4, r3		!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
08C4 A135          2191 	ld	r5, r3		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
08C6 DE16          2192 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2193 
08C8 8922          2194 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
08CA 2103  00D0'   2195 	ld	r3, #SDRT0	!Offsetadresse fuer Test!
08CE 2105  AAAA    2196 	ld	r5, #%AAAA	!r5=Fehlerpar. (Testdatenwert (auf Offset-
                   2197 				 adresse r3 zu schreiben))!
08D2 2106  00FA    2198 	ld	r6, #DATA_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2199 
                   2200 !Schleife fuer die Segmente 0-63 (r2)!
                   2201 TST_DATA_MMU:
08D6 0D35  0000    2202 	ld	@r3, #%0000	!Speicheradresse SDRT0 loeschen!
08DA 4D05  0000*   2203 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
08DE 0000  
                   2204 				    wird bei Segment-Trap gesetzt!
                   2205 LB_199E:	
08E0 2100  00D1    2206 	ld	r0, #%00D1
08E4 3A87  00FA    2207 	soutb	DATA_MMU,rl0	!Mode-Register mit %D1 laden (ID=1), d.h.
                   2208 				 DATA-MMU aktivieren!	
08E8 C8D0          2209 	ldb	rl0, #%D0
08EA 3A87  00FC    2210 	soutb	CODE_MMU, rl0	!Mode-Reg.: MSEN,TRNS,MST,ID!
                   2211 
08EE CC06          2212 	ldb	rl4, #%06
08F0 3AC6  FFC1    2213 	outb	S_BNK, rl4	!MMU-Treiber ein!
                   2214 
08F4 7D92          2215 	ldctl	r9, FCW		
08F6 A59F          2216 	set	r9, #%0F	!Segmented Mode ein!
08F8 4D04  0000*   2217 	test	REM_MMU2	!Normal-Mode eingestellt?!
08FC E601          2218 	jr	z, LB_19B2	!ja!
08FE A39E          2219 	res	r9, #%0E	!Normal-Mode einstellen!
                   2220 LB_19B2:
0900 7D9A          2221 	ldctl	FCW, r9
0902 2F25          2222 	ld	@r2, r5		!Speicheradresse rr2 (Segment rh2/Offset SDRT0)
                   2223 				 mit Datenwert %AAAA beschreiben!
                   2224 
0904 7B0A          2225 	mbit
                   2226 !Privilegierter Befehl im Normal-Mode, fuehrt zu Priv. Instr. Trap. 
                   2227  In der Service-Routine wird in System-Mode umgeschaltet.!
                   2228 
0906 3A06  FFC1    2229 	outb	S_BNK, rh0	!MMU-Treiber aus!
090A 3A07  00F0    2230 	soutb	ALL_MMU, rh0	!MMUs ausschalten!
                   2231 
090E 7F02          2232 	sc	#SC_NSEGV
                   2233 
0910 A02F          2234 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
0912 4D04  0000*   2235 	test	REM_MMU_ID	!Segment-Trap (Routine SEGMENT_TRAP)
                   2236 				 aufgetreten?!
0916 EE09          2237 	jr	nz, L1738	!ja, d.h. Fehler 92!
                   2238 
0918 2134          2239 	ld	r4, @r3		!r4=Fehlerpar. (rueckgelesener Datenwert!
091A DDC3          2240 	calr	BY_WO_CMP	!Vergleich r5/r4; ggf. Fehler 91!
                   2241 
091C A617          2242 	bitb	rh1, #%07	!Fehler aufgetreten?!
091E EE0D          2243 	jr	nz, L1748	!ja, d.h. naechster Testschritt!
                   2244 
0920 A820          2245 	incb	rh2, #%01
0922 0A02  4040    2246 	cpb	rh2, #%40
0926 EED7          2247 	jr	nz, TST_DATA_MMU !naechste logische Segmentnummer!
0928 E808          2248 	jr	L1748		!alle Segmentnummern abgearbeitet, d.h.
                   2249 				 naechster Testschritt!
                   2250 
                   2251 !Fehler 92!
                   2252 L1738:
092A 2108  0092    2253 	ld	r8, #%92	!Fehler 92: Unexpected Trap!
092E 4D05  0000*   2254 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 92:
0932 0098  
                   2255 							r6, rl7, r5 !
                   2256 
0934 6105  0000*   2257 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2258                                   Register BCSR und VTR nach Segment-Trap:
                   2259  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2260 				  rl5= Violation Type Register (VTR) !
0938 DD89          2261 	calr	MSG_ERROR	!Fehlerausgabe!
                   2262 
                   2263 !-------------------------------------------------
                   2264 Testschritt 93/94 (0308/0309 'I')
                   2265 Test, ob Uebersetzung der STACK-MMU fehlerfrei ist
                   2266 -------------------------------------------------!
                   2267 !
                   2268 --- Fehler 93, wenn Uebersetzung der STACK-MMU fehlerhaft ist ---
                   2269 --- Fehler 94, wenn ein Trap ausgeloest wurde ---
                   2270 !
                   2271 
                   2272 L1748:
093A 2108  0093    2273 	ld	r8, #%93	!Fehler 93: Translation Fault On Stack MMU!
093E 4D05  0000*   2274 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 93:
0942 009A  
                   2275 							r6, rl7, r5, r4!
0944 8811          2276 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0946 A411          2277 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
0948 DDBC          2278 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2279 
094A 2100  00D2    2280 	ld	r0, #%00D2
094E 3A06  FFD1    2281 	outb	NBREAK, rh0	!Normal-Break-Register mit %00 laden!
                   2282 
0952 2102  4000    2283 	ld	r2, #%4000	!Zugriff auf STACK_MMU im seg. Normalmode!
                   2284 LB_1A16:
0956 2106  00F6    2285 	ld	r6, #STACK_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2286 
                   2287 !Schleife fuer die Segmente 64-127 (r2)!
                   2288 TST_STACK_MMU:
095A 0D35  0000    2289 	ld	@r3, #%0000	!Speicheradresse SDRT0 loeschen!
095E 4D05  0000*   2290 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0962 0000  
                   2291 				    wird bei Segment-Trap gesetzt!
                   2292 
0964 C8D2          2293 	ldb	rl0, #%D2
0966 3A87  00F6    2294 	soutb	STACK_MMU, rl0	!Mode-Reg.:MSEN,TRNS,MST,ID!
096A C8D0          2295 	ldb	rl0, #%D0
096C 3A87  00FC    2296 	soutb	CODE_MMU, rl0	!Mode-Reg.:MSEN,TRNS,MST,ID!
0970 C8D1          2297 	ldb	rl0, #%D1
0972 3A87  00FA    2298 	soutb	DATA_MMU, rl0	!Mode-Reg.:MMSEN,TRNS,MST,ID!
                   2299 
0976 CC06          2300 	ldb	rl4, #%06
0978 3AC6  FFC1    2301 	outb	S_BNK, rl4	!MMU-Treiber ein!
                   2302 
097C 7D92          2303 	ldctl	r9, FCW
097E A59F          2304 	set	r9, #%0F	!Segmented Mode ein!
0980 4D04  0000*   2305 	test	REM_MMU2	!Normalmode eingestellt?!
0984 E601          2306 	jr	z, LB_1A42	!Ja!
0986 A39E          2307 	res	r9, #%0E	!Normalmode einstellen!
                   2308 LB_1A42:
0988 7D9A          2309 	ldctl	FCW, r9
098A 2F25          2310 	ld	@r2, r5		!Speicheradresse rr2 (Segment rh2/Offset SDRT0)
                   2311 				 mit Datenwert %AAAA beschreiben!
098C 7B0A          2312 	mbit
                   2313 !Privilegierter Befehl im Normal-Mode, fuehrt zu Priv. Instr.Trap.
                   2314 In der Service-Routine wird in System-Mode umgeschaltet.!
                   2315 
098E 3A06  FFC1    2316 	outb	S_BNK, rh0	!MMU-Treiber aus!
0992 3A07  00F0    2317 	soutb	ALL_MMU, rh0	!MMUs ausschalten!
0996 7F02          2318 	sc	#SC_NSEGV	
                   2319 
0998 A02F          2320 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
099A 4D04  0000*   2321 	test	REM_MMU_ID	!Segment-Trap (Routine SEGMENT_TRAP)
                   2322 				 aufgetreten?!
099E EE10          2323 	jr	nz, L17AA	!ja, d.h. Fehler 94!
                   2324 
09A0 2134          2325 	ld	r4, @r3		!r4=Fehlerpar. (rueckgelesener Datenwert!
09A2 DE07          2326 	calr	BY_WO_CMP	!Vergleich r5/r4; ggf. Fehler 93!
                   2327 
09A4 A617          2328 	bitb	rh1, #%07	!Fehler aufgetreten?!
09A6 EE14          2329 	jr	nz, L17BA	!ja, d.h. naechster Testschritt!
                   2330 
09A8 A820          2331 	incb	rh2, #%01
09AA 4D04  0000*   2332 	test	REM_MMU1
09AE E604          2333 	jr	z, LB_1A72
09B0 0A02  8080    2334 	cpb	rh2, #%80
09B4 EED2          2335 	jr	nz, TST_STACK_MMU
09B6 E80C          2336 	jr	L17BA
                   2337 LB_1A72:
09B8 0A02  4040    2338 	cpb	rh2, #%40
09BC EECE          2339 	jr	nz, TST_STACK_MMU !naechste logische Segmentnummer!
09BE E808          2340 	jr	L17BA		!alle Segmentnummern abgearbeitet, d.h.
                   2341 				 naechster Testschritt!
                   2342 
                   2343 !Fehler 94!
                   2344 L17AA:
09C0 2108  0094    2345 	ld	r8, #%94	!Fehler 0309: Unexpected Trap!
09C4 4D05  0000*   2346 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 94:
09C8 0098  
                   2347 							r6, rl7, r5 !
                   2348 
09CA 6105  0000*   2349 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2350                                   Register BCSR und VTR nach Segment-Trap:
                   2351  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2352 				  rl5= Violation Type Register (VTR) !
09CE DDD4          2353 	calr	MSG_ERROR	!Fehlerausgabe!
                   2354 
                   2355 !------------------------------------------------
                   2356 Testschritt 95/96 (0310/0311 'C')
                   2357 Test, ob Uebersetzung der CODE-MMU fehlerfrei ist
                   2358 ------------------------------------------------!
                   2359 !
                   2360 --- Fehler 95, wenn Uebersetzung der CODE-MMU fehlerhaft ist ---
                   2361 --- Fehler 96, wenn ein Trap ausgeloest wurde ---
                   2362 !
                   2363 
                   2364 L17BA:
                   2365 
09D0 2108  0095    2366 	ld	r8, #%95	!Fehler 95: Translation Fault On Code MMU!
09D4 4D05  0000*   2367 	ld	ERRPAR_ID, #%009A !Fehlerparameter fuer Fehler 95:
09D8 009A  
                   2368 							r6, rl7, r5, r4 !
09DA 8811          2369 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
09DC A411          2370 	setb	rh1, #%01	!WORD-Vergleich in BY_WO_CMP!
09DE DE07          2371 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2372 
09E0 4D08  0000*   2373 	clr	REM_MMU2
                   2374 
09E4 7D95          2375 	ldctl	r9, PSAP
09E6 4D95  0026    2376 	ld	%26(r9), #CODE_TRAP !neue Trap-Routine fuer Segment-Trap
09EA 0C00' 
                   2377 				     in PSAREA eintragen!
09EC 2104  0AE8'   2378 	ld	r4, #CODE_FELD
09F0 2105  00D0'   2379 	ld	r5, #SDRT0
09F4 2103  0004    2380 	ld	r3, #%0004
09F8 BA41  0350    2381 	ldirb	@r5, @r4, r3	!CODE_FELD NACH SDRT0 MOVEN!
                   2382 
09FC 2100  00D0    2383 	ld	r0, #%00D0
0A00 2106  00FC    2384 	ld	r6, #CODE_MMU	!r6=Fehlerpar. (MMU PORT#)!
                   2385 
0A04 CB02          2386 	ldb	rl3, #%02	!Kennzeichnung Testschritt 95 (rl3=2)!
0A06 C306          2387 	ldb	rh3, #%06	!Fuer S_BNK!
                   2388 LB_1ACC:
0A08 8922          2389 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
0A0A A125          2390 	ld	r5, r2		!r5=Fehlerpar. (Testdatenwert) = %0000
                   2391 				 (r4 soll durch Abarbeitung von CODE_FELD
                   2392 				 auf diesen Wert gesetzt werden)!
                   2393 
0A0C A12A          2394 	ld	r10, r2		!r10/r11 - Ansprungadresse Marke FKT_TST!
0A0E 210B  0A3C'   2395 	ld	r11, #FKT_TST	!(Segment 0, Offset #FKT_TST)!
                   2396 
0A12 210D  00D0'   2397 	ld	r13, #SDRT0	!Ansprungadresse (Offset) fuer CODE_FELD!
                   2398 
                   2399 !fuer Testschritt 95 und 97!
                   2400 !Schleife fuer die Segmente 0(1)-63 (r2)!
                   2401 TST_CODE_MMU:
0A16 A12C          2402 	ld	r12, r2		!Ansprungadresse (Segment) fuer CODE_FELD
                   2403 				 (Segment 0(1)-63)!
0A18 4D05  0000*   2404 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0A1C 0000  
                   2405 				    wird bei Segment-Trap gesetzt!
0A1E 2104  AAAA    2406 	ld	r4, #%AAAA	!r4=Fehlerpar. (zurueckgegebener Datenwert)
                   2407 				 setzen (wird bei Abarbeitung von
                   2408 				 CODE_FELD auf %0000 gesetzt)!
                   2409 
0A22 C892          2410 	ldb	rl0, #%92
0A24 3A87  00F6    2411 	soutb	STACK_MMU, rl0	!Mode-Reg.:MSEN,ID!
0A28 C891          2412 	ldb	rl0, #%91
0A2A 3A87  00FA    2413 	soutb	DATA_MMU, rl0	!Mode-Reg.:MSEN,ID!
0A2E C8D0          2414 	ldb	rl0, #%D0
0A30 3A87  00FC    2415 	soutb	CODE_MMU, rl0	!Mode-Reg.:MSEN,TRNS,ID!
                   2416 
0A34 3A36  FFC1    2417 	outb	S_BNK, rh3	!MMU-Treiber ein!
                   2418 
0A38 7F01          2419 	sc	#SC_SEGV
0A3A 1EC8          2420 	jp	@r12		!Sprung zu CODE_FELD auf Offsetadresse SDRT0
                   2421 				 im aktuellen Segment (r2) - r4 wird in
                   2422 				 CODE_FELD auf den Wert %0000 gesetzt;
                   2423 				 dann Fortsetzung bei FKT_TST!
                   2424 			!oder!
                   2425 				!Segment-Trap (Routine CODE_TRAP) -
                   2426 				 r4 wird nicht veraendert;
                   2427 				 dann Fortsetzung bei FKT_TST!
                   2428 FKT_TST:
0A3C 7F02          2429 	sc	#SC_NSEGV
0A3E 3A06  FFC1    2430 	outb	S_BNK, rh0	!MMU-Treiber aus!
0A42 C080          2431 	ldb	rh0, #%80
0A44 3A07  00FC    2432 	soutb	CODE_MMU, rh0	!Mode-Register mit %00 laden, d.h.
                   2433 				 CODE-MMU deaktivieren!
0A48 8800          2434 	xorb	rh0, rh0
                   2435 
0A4A A02F          2436 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#) =log. Segmentnummer!
                   2437 
0A4C A6B0          2438 	bitb	rl3, #%00	!rl3=2 bei Testschritt 95;
                   2439 				 rl3=1 bei Testschritt 97!
0A4E EE28          2440 	jr	nz, L1866	!Programmfortsetzung fuer Testschritt 97!
                   2441 
                   2442 !fuer Testschritt 95!
0A50 4D04  0000*   2443 	test	REM_MMU_ID	!Segment-Trap (Routine CODE_TRAP) aufgetreten?!
0A54 EE2C          2444 	jr	nz, L1874	!ja, d.h. Fehler 96!
                   2445 
0A56 DE61          2446 	calr	BY_WO_CMP	!Vergleich r5/r4, d.h. ob CODE_FELD abge-
                   2447 				 arbeitet wurde und dabei r4 auf 0 gesetzt
                   2448 				 wurde; ggf. Fehler 95!
                   2449 
0A58 A617          2450 	bitb	rh1, #%07	!Fehler aufgetreten?!
0A5A EE04          2451 	jr	nz, L183C	!ja, d.h. naechster Testschritt!
                   2452 				!(korrigiert: im Original L1842)!
                   2453 
                   2454 !fuer Testschritt 95 und 97!
                   2455 L1834:
0A5C A820          2456 	incb	rh2, #%01
0A5E 0A02  4040    2457 	cpb	rh2, #%40
0A62 EED9          2458 	jr	nz, TST_CODE_MMU !naechste logische Segmentnummer!
                   2459 
                   2460 				!alle Segmentnummern abgearbeitet, d.h.
                   2461 				 naechster Testschritt!
                   2462 
                   2463 !---------------------------------------------
                   2464 Testschritt 97 (0312 'S')
                   2465 Test, ob CODE-MMU beim Limit-Test Trap erzeugt
                   2466 ---------------------------------------------!
                   2467 !
                   2468 --- Fehler 97, wenn CODE-MMU beim Limit-Test keinen Trap erzeugt ---
                   2469 !
                   2470 
                   2471 L183C:
0A64 AAB0          2472 	decb	rl3, #%01	!rl3=1, d.h. Kennzeichnung Testschritt 97;
                   2473 				 rl3=0, d.h. Testschritt 97 beendet!
0A66 8CB4          2474 	testb	rl3
0A68 E62A          2475 	jr	z, MMU_TEST_END	!Ende des Testes!
                   2476 
                   2477 L1842:
0A6A 2108  0097    2478 	ld	r8, #%97	!Fehler 97: No Trap On Code MMU Limit Test!
0A6E 8811          2479 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0A70 DE50          2480 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2481 
0A72 93F3          2482 	push	@r15, r3	!r3 retten!
0A74 2103  00B8'   2483 	ld	r3, #MMU_LISTE5	!r3 - Zeiger auf SDR-Feld fuer CODE-MMU!
0A78 2104  00B4'   2484 	ld	r4, #MMU_LISTE4	!r4 - Zeiger auf SDR-Feld fuer DATA-MMU!
0A7C A145          2485 	ld	r5, r4		!r5 - Zeiger auf SDR-Feld fuer STACK-MMU!
0A7E DEF2          2486 	calr	LD_3SDR		!SDR der 3 MMU's programmieren!
                   2487 
0A80 8977          2488 	xor	r7, r7
0A82 DF2B          2489 	calr	CLR_CTL_REG	!SAR:=0, DSCR:=0!
0A84 2105  0BFC    2490 	ld	r5, #CODE_MMU+%0B00	!Write SDR0!
0A88 2104  00B4'   2491 	ld 	r4, #MMU_LISTE4
0A8C 2102  0004    2492 	ld	r2, #%0004
0A90 3A43  0250    2493 	sotirb	@r5, @r4, r2
                   2494 
                   2495 !Da auch die Programmabarbeitung ueber die CODE_MMU (SDR 0) erfolgt,  
                   2496  darf dort keine Limitbegrenzung vorliegen. Test beginnt bei SDR 1!
                   2497 
0A94 97F3          2498 	pop	r3, @r15	!r3 rueckretten!
                   2499 
0A96 2102  0100    2500 	ld	r2, #%0100	!rh2=logische Segmentnummer (1-63)!
0A9A 2105  AAAA    2501 	ld	r5, #%AAAA	!ueberfluessig ???!
0A9E E8BB          2502 	jr	TST_CODE_MMU
                   2503 
                   2504 L1866:
0AA0 4D04  0000*   2505 	test	REM_MMU_ID	!Segment-Trap (Routine CODE_TRAP) aufgetreten?!
0AA4 EEDB          2506 	jr	nz, L1834	!ja, d.h. kein Fehler;
                   2507 				 naechste Segmentnummer!
                   2508 
0AA6 4D05  0000*   2509 	ld	ERRPAR_ID, #%0090 !Fehlerparameter fuer Fehler 97: r6, rl7 !
0AAA 0090  
                   2510 
0AAC E807          2511 	jr	L1880		!Fehlerausgabe!
                   2512 
                   2513 !Fehler 96!
                   2514 L1874:
0AAE 2108  0096    2515 	ld	r8, #%96	!Fehler 96: Unexpected Trap!
0AB2 4D05  0000*   2516 	ld	ERRPAR_ID, #%0098 !Fehlerparameter fuer Fehler 96:
0AB6 0098  
                   2517 							r6, rl7, r5 !
0AB8 6105  0000*   2518 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   2519                                   Register BCSR und VTR nach Segment-Trap:
                   2520  				  rh5= Bus Cycle Status Register (BCSR) / 
                   2521 				  rl5= Violation Type Register (VTR) !
                   2522 
                   2523 L1880:
0ABC DE4B          2524 	calr	MSG_ERROR	!Fehlerausgabe!
                   2525 
                   2526 MMU_TEST_END:
0ABE 7D95          2527 	ldctl	r9, PSAP
0AC0 6104  0000*   2528 	ld	r4, REM_SEGMENT_TRAP
0AC4 6F94  0026    2529 	ld	%26(r9), r4	!Adresse der urspruenglichen Segment-Trap-
                   2530 				 Routine wieder in PSAREA abspeichern!
0AC8 6104  0000*   2531 	ld	r4, REM_PRIVINSTR_TRAP
0ACC 6F94  0016    2532 	ld	%16(r9), r4	!Adresse der urspruenglichen Priv.-Instr.-Trap-
                   2533 				 Routine wieder in PSAREA abspeichern!
0AD0 8888          2534 	xorb	rl0, rl0
0AD2 3A86  FFC1    2535 	outb	S_BNK, rl0	!MMU-Treiber aus!
0AD6 3A87  00F0    2536 	soutb	ALL_MMU, rl0	!Alle MMUs aus!
                   2537 
0ADA DE63          2538 	calr	WR_2BS		! 2x Backspace, um letzte Testschritt-
                   2539 				 nummer zu ueberschreiben!
0ADC DE6D          2540 	calr	WR_2SP		!2x Space ausgeben!
0ADE DE65          2541 	calr	WR_2BS		!Zurueck zum Zeilenanfang!
                   2542 
0AE0 1CF1  0806    2543 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0AE4 A9FD          2544 	inc	r15,#14
0AE6 9E08          2545 	ret
                   2546 
                   2547 CODE_FELD:
0AE8 8944          2548 	xor	r4,r4		!r4=Fehlerpar. (zurueckgegebener Datenwert)=
                   2549 				 %0000 (Kennzeichnung, dass CODE_FELD
                   2550 				 abgearbeitet wurde)!
0AEA 1EA8          2551 	jp	@r10		!Segment. Sprung zu FKT_TST!
                   2552 
0AEC               2553     end _MMU_
                   2554 
                   2555 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2556 PROCEDURE RAM_TEST_SEG
                   2557 RAM-Test eines Segmentes
                   2558 Input:	r6 - Segmentnummer des zu testenden Segments
                   2559 	rh1 Bit0=0 - Test nicht in Segment 0
                   2560 	        =1 - Test in Segment 0
                   2561 	r9 - Stand FCW
                   2562 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2563 
                   2564   INTERNAL
0AEC               2565     RAM_TEST_SEG procedure
                   2566       entry
                   2567 
                   2568 !-----------------------------------
                   2569 Testschritt 72 (0100)
                   2570 Test auf fehlerhafte Speicheradresse
                   2571 -----------------------------------!
                   2572 
                   2573 !Die 15 Adressen (0003,0006,000C,0018,0030,0060,00C0,0180,0300,0600,0C00,1800,
                   2574 3000,6000,C000) des betrachteten Segments werden beschrieben und wieder
                   2575 rueckgelesen.
                   2576 --- Fehler 72, wenn eine Speicherzelle fehlerhaft rueckgelesen wurde ---!
                   2577 
0AEC 2108  0072    2578 	ld	r8, #%72	!Fehler 72: MEM. ADDR. FAULT!
                   2579 
0AF0 4D05  0000*   2580 	ld	ERRPAR_ID, #%00E5 !Fehlerparameter fuer Fehler 72:
0AF4 00E5  
                   2581 							<r6>, r7, rl5, rl4 !
0AF6 0601  0101    2582 	andb	rh1, #%01	!Loeschen Bit1-7(rh1);
                   2583 				 Bit1(rh1):=0, d.h. Bytevergleich in BY_WO_CMP!
0AFA DE95          2584 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2585 
                   2586 !15 Adresse des Segments beschreiben!
                   2587 
0AFC 2107  0003    2588 	ld	r7, #%0003	!Anfangs-Offset-Adresse!
0B00 CD0F          2589 	ldb	rl5, #%0F	!Adressenzaehler: 15 Adresse testen!
                   2590 RATE1:
0B02 A59F          2591 	set	r9, #%0F
0B04 7D9A          2592 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B06 2E6D          2593 	ldb	@r6, rl5	!Speicherzelle beschreiben
                   2594 				 (mit akt. Stand des Adressenzaehlers rl5)!
0B08 A39F          2595 	res	r9, #%0F
0B0A 7D9A          2596 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0B0C B370          2597 	rl	r7, #%01	!Offsetadresse um 1 Bit nach links verschieben!
0B0E FD07          2598 	dbjnz	rl5, RATE1	!naechste Adresse!
                   2599 
                   2600 !Ruecklesen der beschriebenen Adressen!
                   2601 
0B10 B370          2602 	rl	r7, #%01	!Anfangs-Offset-Adressse := %0003!
0B12 CD0F          2603 	ldb	rl5, #%0F	!Adressenzaehler!
                   2604 RATE2:
0B14 A59F          2605 	set	r9, #%0F
0B16 7D9A          2606 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B18 206C          2607 	ldb	rl4, @r6	!Speicherzelle ruecklesen!
0B1A A39F          2608 	res	r9, #%0F
0B1C 7D9A          2609 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0B1E DEC5          2610 	calr	BY_WO_CMP	!Vergleich eingetragener Wert (rl5) mit
                   2611 				 rueckgelesenen Wert (rl4); 
                   2612 				 ggf. Fehler 72: Mem Addr Fault!
0B20 A617          2613 	bitb	rh1, #%07	!Fehler aufgetreten?!
0B22 EE02          2614 	jr	nz, RATE3	!ja --> naechster Testschritt!
                   2615 
0B24 B370          2616 	rl	r7, #%01	!Offsetadresse um 1 Bit nach links verschieben!
0B26 FD0A          2617 	dbjnz	rl5, RATE2	!naechste Adresse testen!
                   2618 
                   2619 !--------------------------------
                   2620 Testschritt 73 (0101)
                   2621 Test auf fehlerhafte Datenleitung
                   2622 --------------------------------!
                   2623 
                   2624 !Die Adresse %8000 des betrachteten Segments wird nacheinander mit den Werten
                   2625 0001,0002,0004,0008,0010,0020,0040,0080,0100,0200,0400,0800,1000,2000,4000,
                   2626 8000,0001 (jeweils ein Bit gesetzt) beschrieben und wieder rueckgelesen.
                   2627 --- Fehler 73, wenn ein Wert fehlerhaft rueckgelesen wurde ---!
                   2628 
                   2629 RATE3:
0B28 2108  0073    2630 	ld	r8, #%73	!Fehler 73: Data Line Fault!
0B2C 4D05  0000*   2631 	ld	ERRPAR_ID, #%00EA !Fehlerparameter fuer Fehler 73, 74, 75:
0B30 00EA  
                   2632 							<r6>, r7, r5, r4 !
0B32 0601  0101    2633 	andb	rh1, #%01	!Loeschen Bit1-7(rh1)!
0B36 A411          2634 	setb	rh1, #%01	!Bit1(rh1):=1,d.h. WORD-Vergleich in BY_WO_CMP!
0B38 DEB4          2635 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2636 
0B3A 2107  8000    2637 	ld	r7, #%8000	!r7:=Offsetadresse!
0B3E 2105  0001    2638 	ld	r5, #1		!r5:=in RAM einzutragender Datenwert 
                   2639 				 (Anfangswert - Bit0 gesetzt)!
0B42 C811          2640 	ldb	rl0, #%11	!rl0:=Anzahl der Schritte!
                   2641 RATE4:
0B44 A59F          2642 	set	r9, #%0F
0B46 7D9A          2643 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B48 2F65          2644 	ld	@r6, r5		!r5 in RAM eintragen!
0B4A 2164          2645 	ld	r4, @r6		!r4:=rueckgelesenen Wert!
0B4C A39F          2646 	res	r9, #%0F
0B4E 7D9A          2647 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
                   2648 
0B50 DEDE          2649 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 73!
0B52 A617          2650 	bitb	rh1, #%07	!Fehler aufgetreten?!
0B54 EE02          2651 	jr	nz, RATE5	!ja!
                   2652 
0B56 B350          2653 	rl	r5, #%01	!nein --> naechstes Bit testen!
0B58 F80B          2654 	dbjnz	rl0, RATE4
                   2655 
                   2656 !-----------------------------------------------
                   2657 Testschritt 74, 75 (0102, 0103)
                   2658 Test auf fehlerhafte '%AAAA'- bzw. '%5555'-Daten
                   2659 -----------------------------------------------!
                   2660 
                   2661 !Das ganze betrachtete Segment wird mit dem Datenwert %AAAA bzw. %5555 
                   2662 beschrieben und wieder rueckgelesen.
                   2663 --- Fehler 74, wenn ein %AAAA-Wert fehlerhaft rueckgelesen wurde ---
                   2664 --- Fehler 75, wenn ein %5555-Wert fehlerhaft rueckgelesen wurde ---!
                   2665 
                   2666 RATE5:
0B5A 2108  0074    2667 	ld	r8, #%74 	!Fehler 74: 'A' Data Fault!
0B5E 2105  AAAA    2668 	ld	r5, #%AAAA	!zuerst %AAAA in RAM eintragen!
                   2669 RATE6:
0B62 0601  0303    2670 	andb	rh1, #%03	!Loeschen Bit2-7(rh1)!
0B66 DECB          2671 	calr	WR_TESTNR	!Ausgabe der Testschrittnummer!
                   2672 
0B68 A16C          2673 	ld	r12, r6		!r12=Segnr. Zieladresse:=Segnr. Quelladresse!
0B6A 210D  0002    2674 	ld	r13, #%0002	!r13=Offset Zieladresse:= %0002!
0B6E 8977          2675 	xor	r7, r7		!r7=Offset Quelladresse:= %0000!
0B70 2100  7FFF    2676 	ld	r0, #%7FFF	!r0=WORD-Anzahl fuer ldir!
0B74 A59F          2677 	set	r9, #%0F
0B76 7D9A          2678 	ldctl	FCW, r9		!segmentierten Mode einstellen!
0B78 2F65          2679 	ld	@r6, r5
0B7A BB61  00C0    2680 	ldir	@r12, @r6, r0	!ganzes Segment mit r5 beschreiben!
                   2681 
0B7E 8977          2682 	xor	r7, r7		!r7=Anfangs-Offset-Adresse fuer Vergleich:=%0!
0B80 2100  8000    2683 	ld	r0, #%8000	!r0=Anzahl der Worte fuer Vergleich!
0B84 BB64  005E    2684 	cpir	r5, @r6, r0, nz	!Test ab Adr. 0 (max. bis Segmentende), bis
                   2685 				 zu einer Stelle, wo r5 nicht im RAM steht!
0B88 AB71          2686 	dec	r7, #%02	!r7 zeigt auf fehlerhafte RAM-Adresse!
0B8A 2164          2687 	ld	r4, @r6		!fehlerhafte Adresse nochmal lesen!
0B8C A39F          2688 	res	r9, #%0F
0B8E 7D9A          2689 	ldctl	FCW, r9		!nichtsegmentierten Mode einstellen!
0B90 DEFE          2690 	calr	BY_WO_CMP	!Vergleich r4/r5; ggf. Fehler 74 bzw. 75!
0B92 0A0D  5555    2691 	cpb	rl5, #%55
0B96 9E06          2692 	ret	z
0B98 2108  0075    2693 	ld	r8, #%75 	!Fehler 75: '5' Data Fault!
0B9C 2105  5555    2694 	ld	r5, #%5555	!Test mit Datenwort %5555!
0BA0 E8E0          2695 	jr	RATE6
0BA2               2696     end RAM_TEST_SEG
                   2697 
                   2698 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2699 PROCEDURE PRIVINSTR_TRAP
                   2700 Trap-Routine bei Priv.-Instr.-Trap
                   2701 Umschaltung auf Systemmode
                   2702 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2703 
                   2704   INTERNAL
0BA2               2705     PRIVINSTR_TRAP procedure
                   2706       entry
0BA2 65FE  0002    2707 	set	%02(r15), #%0E
0BA6 7F01          2708 	sc	#SC_SEGV
0BA8 7B00          2709 	iret
0BAA               2710     end PRIVINSTR_TRAP
                   2711 
                   2712 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2713 PROCEDURE SEGMENT_TRAP
                   2714 Trap-Routine bei Segment-Trap
                   2715 Output:	REM_MMU_BCSR - Inhalt Bus-Cycle-Status-Register (BCSR) der MMU bzw. 
                   2716 						0 bei Fehler
                   2717 	REM_MMU_VTR  - Inhalt Violation-Type-Register (VTR) der MMU bzw.
                   2718 						0 bei Fehler
                   2719 	REM_MMU_ID   - MMU_ID (1:CODE-MMU; 2:DATA-MMU; 3:STACK-MMU) bzw.
                   2720 						High-Teil=%FF bei Fehler
                   2721 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2722 
                   2723   INTERNAL
0BAA               2724     SEGMENT_TRAP procedure
                   2725       entry
0BAA 91F2          2726 	pushl	@r15, rr2
0BAC 61F2  0004    2727 	ld	r2, 4(r15)
0BB0 AC2A          2728 	exb	rl2, rh2
0BB2 0702  0007    2729 	and	r2, #%0007	!rl2=MMU_ID!
                   2730 	
0BB6 0A0A  0101    2731 	cpb	rl2, #%01
0BBA E609          2732 	jr	z, TRAP_CODE	!Trap durch CODE-MMU ausgeloest!
0BBC 0A0A  0202    2733 	cpb	rl2, #%02
0BC0 E60B          2734 	jr	z, TRAP_DATA	!Trap durch DATA-MMU ausgeloest!
0BC2 0A0A  0404    2735 	cpb	rl2, #%04
0BC6 E60D          2736 	jr	z, TRAP_STACK	!Trap durch STACK-MMU ausgeloest!
                   2737 !Fehler: falscher MMU_ID!
0BC8 C2FF          2738 	ldb	rh2, #%FF	!High-Teil von REM_MMU_ID auf %FF setzen!
0BCA 8933          2739 	xor	r3, r3		!REM_MMU_BCSR/REM_MMU_VTR auf %00 setzen!
0BCC E80E          2740 	jr	TRAP_OUT
                   2741 
                   2742 TRAP_CODE:
0BCE 3AB5  02FC    2743 	sinb	rl3, CODE_MMU + %0200	!Read VTR!
0BD2 3A35  05FC    2744 	sinb	rh3, CODE_MMU + %0500	!Read BCSR!
0BD6 E809          2745 	jr	TRAP_OUT
                   2746 
                   2747 TRAP_DATA:
0BD8 3AB5  02FA    2748 	sinb	rl3, DATA_MMU + %0200	!Read VTR!
0BDC 3A35  05FA    2749 	sinb	rh3, DATA_MMU + %0500	!Read BCSR!
0BE0 E804          2750 	jr	TRAP_OUT
                   2751 
                   2752 TRAP_STACK:
0BE2 3AB5  02F6    2753 	sinb	rl3, STACK_MMU + %0200	!Read VTR!
0BE6 3A35  05F6    2754 	sinb	rh3, STACK_MMU + %0500	!Read BCSR!
                   2755 
                   2756 TRAP_OUT:
0BEA 6F02  0000*   2757 	ld	REM_MMU_ID, r2	!Trap-Werte abspeichern!
0BEE 6F03  0000*   2758 	ld	REM_MMU_BCSR, r3
                   2759 
0BF2 3AA7  11F0    2760 	soutb	ALL_MMU + %1100, rl2 	!Reset VTR!
                   2761 
0BF6 95F2          2762 	popl	rr2, @r15
0BF8 7D92          2763 	ldctl	r9, FCW
0BFA A59F          2764 	set	r9, #%0F	!Segment-Bit im FCW setzen!
0BFC 7D9A          2765 	ldctl	FCW, r9
0BFE 7B00          2766 	iret	
0C00               2767     end SEGMENT_TRAP
                   2768 
                   2769 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2770 PROCEDURE CODE_TRAP
                   2771 Trap-Routine fuer Segment-Trap fuer Test der CODE-MMU
                   2772 Input:	rh0 - %00
                   2773 	r11 - Ruecksprungadresse (FKT_TST)
                   2774 Output:	REM_MMU_BCSR - Inhalt Bus-Cycle-Status-Register (BCSR) der CODE-MMU
                   2775 	REM_MMU_VTR  - Inhalt Violation-Type-Register (VTR) der CODE-MMU
                   2776 	REM_MMU_ID   - %FFFF
                   2777 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2778 
                   2779   INTERNAL
0C00               2780     CODE_TRAP procedure
                   2781       entry
0C00 3A06  FFC1    2782 	outb	S_BNK, rh0	!MMU's ausschalten!
0C04 3A07  00FC    2783 	soutb	CODE_MMU, rh0	!Mode-Register der CODE-MMU mit %00 laden
                   2784 				 (CODE-MMU deaktivieren)!
0C08 010F  0008    2785 	add	r15, #%0008	!(im Original %0009)!
0C0C 93F2          2786 	push	@r15, r2
                   2787 
0C0E 3AA5  02FC    2788 	sinb	rl2, CODE_MMU + %0200	!Read VTR!
0C12 3A25  05FC    2789 	sinb	rh2, CODE_MMU + %0500	!Read BSCR!
0C16 6F02  0000*   2790 	ld	REM_MMU_BCSR, r2
0C1A 4D05  0000*   2791 	ld	REM_MMU_ID, #%FFFF
0C1E FFFF  
0C20 3AA7  11FC    2792 	soutb	CODE_MMU + %1100, rl2	!Reset VTR!
                   2793 
0C24 2102  5000    2794 	ld	r2, #%5000
0C28 7D2A          2795 	ldctl	FCW, r2		!FCW setzen (nonseg./Systemmode/VI=EI/NVI=DI)!
0C2A 97F2          2796 	pop	r2, @r15
0C2C 1EB8          2797 	jp	@r11		!Sprung zu FKT_TST!
0C2E               2798     end CODE_TRAP
                   2799 
                   2800 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2801 PROCEDURE CLR_CTL_REG
                   2802 Beschreiben der 2 Control-Register SAR (Segment-Adress-Register) und
                   2803 DSCR (Descriptor-Selector-Counter-Register)
                   2804 Input:	rl7 - Wert fuer SAR
                   2805 	rh7 - Wert fuer DSCR
                   2806 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2807 
                   2808   INTERNAL
0C2E               2809     CLR_CTL_REG procedure
                   2810       entry
0C2E 3AF7  01F0    2811 	soutb	ALL_MMU + %0100, rl7	!Write SAR!
0C32 3A77  20F0    2812 	soutb	ALL_MMU + %2000, rh7	!Write DSCR!
0C36 9E08          2813 	ret	
0C38               2814     end CLR_CTL_REG
                   2815 
                   2816 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2817 PROCEDURE LD_SDR
                   2818 Fuellen der 64 SDR einer MMU
                   2819 Input:	r6  - MMU-Adresse
                   2820 	r11 - Zeiger auf Anfang des Speicherbereiches (%100 Byte lang) mit
                   2821 	      dessen Inhalt die 64 SDR gefuellt werden sollen
                   2822 	      (64 SDR * 4 Byte je SDR = %100 Byte)
                   2823 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2824 
                   2825   INTERNAL
0C38               2826     LD_SDR procedure
                   2827       entry
0C38 5C09  000E    2828 	ldm	RG_FELD, r0, #%0F
0C3C 0000* 
0C3E 8977          2829 	xor	r7, r7
0C40 D00A          2830 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
                   2831 
0C42 0106  0F00    2832 	add	r6, #%0F00	!Write Descriptor and increment SAR!
0C46 2100  0100    2833 	ld	r0, #%0100
0C4A 3AB3  0060    2834 	sotirb	@r6, @r11, r0	!alle 64 SDR (zu je 4 Byte) laden!
                   2835 
0C4E 8977          2836 	xor	r7, r7
0C50 D012          2837 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
0C52 5C01  000E    2838 	ldm	r0, RG_FELD, #%0F
0C56 0000* 
0C58 9E08          2839 	ret	
0C5A               2840     end LD_SDR
                   2841 
                   2842 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2843 PROCEDURE RD_SDR
                   2844 Ruecklesen der 64 SDR einer MMU und Vergleich mit urspruenglich geladener SDR
                   2845 ggf. Fehler 80 bzw. 82
                   2846 Input:	r6  - MMU-Adresse
                   2847 	r11 - Zeiger auf Anfang des Speicherbereiches, mit dessen Inhalt die
                   2848 	      64 SDR gefuellt wurden
                   2849 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2850 
                   2851   INTERNAL
0C5A               2852     RD_SDR procedure
                   2853       entry
0C5A 91F2          2854 	pushl	@r15, rr2
0C5C 93FB          2855 	push	@r15, r11
0C5E 4D05  0000*   2856 	ld	ERRPAR_ID, #%0095 !Fehlerparameter fuer Fehler 80,81,82:
0C62 0095  
                   2857 							r6, rl7, rl5, rl4!
0C64 8811          2858 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
                   2859 
0C66 0106  0F00    2860 	add	r6, #%0F00	!Read Descriptor and increment SAR!
0C6A 210A  04D0'   2861 	ld	r10, #SDRT4	!Anfangsadresse Puffer fuer rueckgelesene SDR!
0C6E 2100  0100    2862 	ld	r0, #%0100
0C72 3A61  00A0    2863 	sinirb	@r10, @r6, r0	!64 SDR der MMU zuruecklesen!
                   2864  
0C76 210A  04D0'   2865 	ld	r10, #SDRT4
0C7A 2100  0100    2866 	ld	r0, #%0100
0C7E BAA6  00BE    2867 	cpsirb	@r11, @r10, r0, nz !Vergleich!
                   2868 				   !Befehl cpsirb wird beendet, bei Ungleich-
                   2869 				    heit von @r11/@10 bzw. wenn Bytezahl r0
                   2870 				    abgearbeitet ist!
0C82 ABA0          2871 	dec	r10, #%01
0C84 ABB0          2872 	dec	r11, #%01
0C86 20AC          2873 	ldb	rl4, @r10	!rl4=Fehlerpar. (zurueckgelesener Datenwert)!
0C88 20BD          2874 	ldb	rl5, @r11	!rl5=Fehlerpar. (Testdatenwert)!
0C8A 030A  04D0'   2875 	sub	r10, #SDRT4
0C8E A1A7          2876 	ld	r7, r10		!rl7=Fehlerpar. (SDR FELD#)!
0C90 0306  0F00    2877 	sub	r6, #%0F00	!r6=Fehlerpar. (MMU PORT#)!
0C94 DF80          2878 	calr	BY_WO_CMP	!Vergleich rl5/rl4; ggf. Fehler 80 bzw. 82!
0C96 97FB          2879 	pop	r11, @r15
0C98 95F2          2880 	popl	rr2, @r15
0C9A 9E08          2881 	ret	
0C9C               2882     end RD_SDR
                   2883 
                   2884 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2885 PROCEDURE LD_3SDR
                   2886 Fuellen der 64 SDR (zu je 4 Byte) der CODE-, DATA- und STACK-MMU
                   2887 Input:	r3 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2888 	     dessen Inhalt die 64 SDR der CODE-MMU gefuellt werden sollen
                   2889 	r4 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2890 	     dessen Inhalt die 64 SDR der DATA-MMU gefuellt werden sollen
                   2891 	r5 - Zeiger auf Anfangsadresse des Speicherbereiches (4 Byte), mit
                   2892 	     dessen Inhalt die 64 SDR der STACK-MMU gefuellt werden sollen
                   2893 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2894 
                   2895   INTERNAL
0C9C               2896     LD_3SDR procedure
                   2897       entry
0C9C 5C09  000E    2898 	ldm	RG_FELD, r0, #%0F
0CA0 0000* 
0CA2 8977          2899 	xor	r7, r7
0CA4 D03C          2900 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
                   2901 
0CA6 C840          2902 	ldb	rl0, #%40		!Anzahl der SDR (64)!
0CA8 2109  0FFC    2903 	ld	r9, #CODE_MMU + %0F00	!Write Descriptor and increment SAR!
0CAC 210A  0FFA    2904 	ld	r10, #DATA_MMU + %0F00 	!Write Descriptor and increment SAR!
0CB0 210B  0FF6    2905 	ld	r11, #STACK_MMU + %0F00	!Write Descriptor and increment SAR!
                   2906 LD_3LOOP:
0CB4 2102  0004    2907 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CB8 3A33  0290    2908 	sotirb	@r9, @r3, r2		!SDR CODE_MMU programmieren!
0CBC AB33          2909 	dec	r3, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
                   2910 
0CBE 2102  0004    2911 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CC2 3A43  02A0    2912 	sotirb	@r10, @r4, r2		!SDR DATA_MMU programmieren!
0CC6 AB43          2913 	dec	r4, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
                   2914 
0CC8 2102  0004    2915 	ld	r2, #4			!Descriptorlaenge (4 Byte je SDR)!
0CCC 3A53  02B0    2916 	sotirb	@r11, @r5, r2		!SDR STACK_MMU programmieren!
0CD0 AB53          2917 	dec	r5, #%04		!Zeiger auf Anfangsadr. zurueckstellen!
0CD2 F810          2918 	dbjnz	rl0, LD_3LOOP		!naechstes SDR!
                   2919 
0CD4 D054          2920 	calr	CLR_CTL_REG	!Loeschen der Control-Register SAR und DSCR!
0CD6 5C01  000E    2921 	ldm	r0, RG_FELD, #%0F
0CDA 0000* 
0CDC 9E08          2922 	ret	
0CDE               2923     end LD_3SDR
                   2924 
                   2925 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   2926 PROCEDURE SEGMENT_TRAP_TEST
                   2927 Test, ob beim Beschreiben der Offsetadresse (r3) in jedem Segment ein Trap
                   2928 ausgeloest wird
                   2929 Input:	r3  - Offsetadresse fuer Trap-Test (Adresse, die in jedem Segment
                   2930 	      beschrieben werden soll)
                   2931 	rh0 - MMU_ID fuer MMU, die Trap ausloesen muss (2:DATA-MMU;4:STACK-MMU)
                   2932 	      bzw. rh0=0, wenn kein Segment-Trap erwartet wird
                   2933 	rl4 - ???
                   2934 Fehler 85, wenn
                   2935 - Segment-Trap nicht von der erwarteten MMU ausgeloest wurde (bei rh0=2,4)
                   2936 - Segment-Trap ausgeloest wurde, obwohl nicht erwartet (bei rh0=0)
                   2937 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   2938 
                   2939   INTERNAL
0CDE               2940     SEGMENT_TRAP_TEST procedure
                   2941       entry
0CDE 91F2          2942 	pushl	@r15, rr2	!r2, r3 retten!
0CE0 93F9          2943 	push	@r15, r9	!r9 retten!
0CE2 8811          2944 	xorb	rh1, rh1	!Flagbyte rh1 loeschen!
0CE4 8922          2945 	xor	r2, r2		!rh2=logische Segmentnummer (0-63)!
0CE6 C202          2946 	ldb	rh2, #%02
0CE8 A6C1          2947 	bitb	rl4, #%01	!ID=2? (STACK-MMU)!
0CEA E601          2948 	jr	z, L1ABE	!nein!
0CEC C242          2949 	ldb	rh2, #%42
                   2950 L1ABE:
0CEE 4D05  0000*   2951 	ld	ERRPAR_ID, #%0050 !Fehlerparameter fuer Fehler 85: rl6, rl7!
0CF2 0050  
0CF4 4D05  0000*   2952 	ld	REM_MMU_ID, #%0000 !Merker: MMU-ID loeschen -
0CF8 0000  
                   2953 				    wird bei Segment-Trap gesetzt!
0CFA 8844          2954 	xorb	rh4, rh4
0CFC A6C1          2955 	bitb	rl4, #%01	!ID=2? (STACK-MMU)!
0CFE E609          2956 	jr	z, LB_24D0	!nein!
0D00 3AC7  00F6    2957 	soutb	STACK_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0D04 C480          2958 	ldb	rh4, #%80
0D06 3A47  00FC    2959 	soutb	CODE_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D0A C481          2960 	ldb	rh4, #%81
0D0C 3A47  00FA    2961 	soutb	DATA_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D10 E813          2962 	jr	LB_250E
                   2963 LB_24D0:
0D12 A6C0          2964 	bitb	rl4, #%00	!ID=1 ? (DATA-MMU)!
0D14 E609          2965 	jr	z, LB_24E6	!nein!
0D16 3AC7  00FA    2966 	soutb	DATA_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0D1A C480          2967 	ldb	rh4, #%80
0D1C 3A47  00FC    2968 	soutb	CODE_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D20 C482          2969 	ldb	rh4, #%82
0D22 3A47  00F6    2970 	soutb	STACK_MMU, rh4	!Mode-Reg.: MSEN, ID!
0D26 E808          2971 	jr	LB_250E
                   2972 LB_24E6:			!CODE-MMU!
0D28 3AC7  00FC    2973 	soutb	CODE_MMU, rl4	!Mode-Reg.: MSEN,TRNS,MST,ID!
0D2C C481          2974 	ldb	rh4, #%81
0D2E 3A47  00FA    2975 	soutb	DATA_MMU, rh4	!Mode-Reg.: MSEN,ID!
0D32 C482          2976 	ldb	rh4, #%82
0D34 3A47  00F6    2977 	soutb	STACK_MMU, rh4	!Mode-Reg.: MSEN,ID!
                   2978 
                   2979 LB_250E:
0D38 C806          2980 	ldb	rl0, #%06	
0D3A 3A86  FFC1    2981 	outb	S_BNK, rl0	!MMU-Treiber ein; Segmentierter User!
                   2982 
0D3E 7D92          2983 	ldctl	r9, FCW
0D40 A59F          2984 	set	r9, #%0F	!Segmented Mode ein!
0D42 4D04  0000*   2985 	test	REM_MMU2	!Normal-Mode eingstellt?!
0D46 E601          2986 	jr	z, LB_251A	!ja!
0D48 A39E          2987 	res	r9, #%0E	!Normal-Mode ein, um Zugriff auf STACK-MMU zu 
                   2988  				 ermoeglichen!
                   2989 LB_251A:
0D4A 7D9A          2990 	ldctl	FCW, r9
                   2991 
0D4C 2F25          2992 	ld	@r2, r5		!Speicherzelle (Segment r2 / Offset r3)
                   2993 				 beschreiben!
                   2994 
                   2995 !Segmentverletzung soll erfolgen und zu Segment-Trap fuehren !
                   2996 
0D4E 7B0A          2997 	mbit
                   2998 
                   2999 !Priviligierter Befehl im Normal-Mode, fuehrt zu Priv. Instr. Trap. In der 
                   3000 Service-Routine wird in System-Mode umgeschaltet.!
                   3001 	
0D50 8888          3002 	xorb	rl0, rl0
0D52 3A86  FFC1    3003 	outb	S_BNK, rl0	!MMU-Treiber aus!
0D56 3A87  00F0    3004 	soutb	ALL_MMU, rl0	!MMUs ausschalten!
                   3005 
0D5A 7F02          3006 	sc	#SC_NSEGV	!Nonsegment. Mode ein!
                   3007 
0D5C 6106  0000*   3008 	ld	r6, REM_MMU_ID	!rl6=Fehlerpar. (MMU ID#)!
0D60 8C64          3009 	testb	rh6	
0D62 EE12          3010 	jr	nz, L1B12	!Fehler 85 mit Fehlerpar. rl6, rl7:
                   3011 				 Segment-Trap mit falschem MMU_ID aufgetreten
                   3012 				 (nicht 1,2,4 - siehe SEGMENT_TRAP)!
0D64 8AE0          3013 	cpb	rh0, rl6	!Vergleich MMU_ID des Segment-Traps mit dem
                   3014 				 erwarteten MMU_ID!
0D66 EE0B          3015 	jr	nz, L1B08	!Fehler 85 mit Fehlerpar. rl6, rl7, r5:
                   3016 				 Segment-Trap erfolgte nicht mit erwarteten
                   3017 				 MMU_ID (bei rh0=2,4)
                   3018 				 bzw.
                   3019 				 Segment-Trap aufgetreten, obwohl keiner
                   3020 				 auftreten durfte (bei rh0=0)!
                   3021 L1AFE:
0D68 A820          3022 	incb	rh2, #%01	!Naechstes SDR!
0D6A A6C1          3023 	bitb	rl4, #%01	!STACK-MMU ?!
0D6C E604          3024 	jr	z, LB_254C	!nein!
0D6E 0A02  8080    3025 	cpb	rh2, #%80	!Alle SDR (66-128) behandelt ?!
0D72 EEBD          3026 	jr	nz, L1ABE	!nein!
0D74 E80D          3027 	jr	L1B1C		!ja!
                   3028 LB_254C:
0D76 0A02  4040    3029 	cpb	rh2, #%40	!Alle SDR (2-63) behandelt ?!
0D7A EEB9          3030 	jr	nz, L1ABE	!naechste logische Segmentnummer!
0D7C E809          3031 	jr	L1B1C		!alle Segmentnummern abgearbeitet,d.h. Ende!
                   3032 
                   3033 !Fehlereinsprung!
                   3034 L1B08:
0D7E 4D05  0000*   3035 	ld	ERRPAR_ID, #%0058 !Fehlerparameter fuer Fehler 85:
0D82 0058  
                   3036 							rl6, rl7, r5 !
0D84 6105  0000*   3037 	ld	r5, REM_MMU_BCSR !r5=Fehlerpar. (VDAT) - Werte der Status-
                   3038                                   Register BCSR und VTR nach Segment-Trap:
                   3039  				  rh5= Bus Cycle Status Register (BCSR) / 
                   3040 				  rl5= Violation Type Register (VTR) !
                   3041 !Fehlereinsprung!
                   3042 L1B12:
0D88 A02F          3043 	ldb	rl7, rh2	!rl7=Fehlerpar. (SDR#)!
0D8A DFB2          3044 	calr	MSG_ERROR	!Fehlerausgabe!
0D8C A617          3045 	bitb	rh1, #%07	!MSG_ERROR seit dem letzen Loeschen von rh1
                   3046 				 (am Anfang dieser Prozedur) bereits zweimal
                   3047 				 durchlaufen? !
0D8E E6EC          3048 	jr	z, L1AFE	!nein, d.h. naechste logische Segmentnummer!
                   3049 
                   3050 L1B1C:
0D90 97F9          3051 	pop	r9, @r15
0D92 95F2          3052 	popl	rr2, @r15
0D94 9E08          3053 	ret	
0D96               3054     end SEGMENT_TRAP_TEST
                   3055 
                   3056 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3057 PROCEDURE BY_WO_CMP
                   3058 Vergleich zweier Byte-Register (rl4, rl5) bzw. zweier Word-Register (r4, r5); 
                   3059 bei Ungleichheit Fehlermeldung (MSG_ERROR)
                   3060 Input:	rl4/rl5 bzw. r4/r5 - zu vergleichende Register
                   3061 	rh1 Bit0=0 - Test nicht in Segment 0
                   3062 	        =1 - Test in Segment 0 
                   3063 	    Bit1=0 - Byte-Vergleich (rl4,rl5)
                   3064 	        =1 - Word-Vergleich (r4,r5)
                   3065 	r8,r7,r6,ERRPAR_ID - siehe Prozedur MSG_ERROR
                   3066 OUTPUT: siehe Prozedur MSG_ERROR (nur bei Abarbeitung von MSG_ERROR)
                   3067 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3068 
                   3069   INTERNAL
0D96               3070     BY_WO_CMP procedure
                   3071       entry
0D96 A611          3072 	bitb	rh1, #%01
0D98 E603          3073 	jr	z, BYWO_BY	!Byte-Vergleich!
0D9A 8B45          3074 	cp	r5, r4		!Word-Vergleich!
0D9C 9E06          3075 	ret	z		!kein Fehler!
0D9E E802          3076 	jr	BYWO_ERR	!Fehler!
                   3077 BYWO_BY:
0DA0 8ACD          3078 	cpb	rl5, rl4	!Byte-Vergleich!
0DA2 9E06          3079 	ret	z		!kein Fehler!
                   3080 
                   3081 BYWO_ERR:
0DA4 A610          3082 	bitb	rh1, #%00	!Test in Segment 0?!
0DA6 E640          3083 	jr	z, MSG_ERROR	!nein!
                   3084 
0DA8 3A24  FFC1    3085 	inb	rh2, S_BNK	!ja!
0DAC A220          3086 	resb	rh2, #%00
0DAE 3A26  FFC1    3087 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
0DB2 DFC6          3088 	calr	MSG_ERROR	!Fehlerausgabe!
0DB4 3A24  FFC1    3089 	inb	rh2, S_BNK
0DB8 A420          3090 	setb	rh2, #%00
0DBA 3A26  FFC1    3091 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
0DBE 9E08          3092 	ret	
0DC0               3093     end BY_WO_CMP
                   3094 
                   3095 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3096 PROCEDURE FAT_ERR
                   3097 Ausgabe von T_ERR, Fehlerzeile und T_FERR auf Terminal
                   3098 Input:	siehe Prozedur MSG_ERROR
                   3099 Output: r2 - Stand Fehlerzaehler (ERR_CNT)
                   3100 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3101 
                   3102   INTERNAL
0DC0               3103     FAT_ERR procedure
                   3104       entry
0DC0 DFCD          3105 	calr	MSG_ERROR	!Ausgabe T_ERR und Fehlerzeile auf Terminal!
                   3106 
                   3107 FAT_ERR1:
0DC2 DFD7          3108 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3109 				 nummer zu ueberschreiben!
0DC4 2102  000C'   3110 	ld	r2, #T_FERR
0DC8 7F0C          3111 	sc	#SC_WR_MSG	!Ausgabe T_FERR auf Terminal!
0DCA 7F10          3112 	sc	#SC_WR_OUTBFF_CR !Ausgabe CR auf Terminal!
0DCC 6102  0000*   3113 	ld	r2, ERR_CNT
0DD0 9E08          3114 	ret
0DD2               3115     end FAT_ERR
                   3116  
                   3117 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3118 PROCEDURE WR_TESTNR
                   3119 Ausgabe der Testschrittnummer auf Terminal
                   3120 Input:	r8 - Testschrittnummer
                   3121 	rh1 Bit0=0 - Test nicht in Segment 0
                   3122 	        =1 - Test in Segment 0 
                   3123 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3124 
                   3125   GLOBAL
0DD2               3126     WR_TESTNR procedure
                   3127       entry
0DD2 5C09  000E    3128 	ldm	RG_FELD, r0, #%0F
0DD6 0000* 
0DD8 A610          3129 	bitb	rh1, #%00	!Test in Segment 0?!
0DDA E605          3130 	jr	z, WRTST1	!nein!
                   3131 
0DDC 3A24  FFC1    3132 	inb	rh2, S_BNK	!ja!
0DE0 A220          3133 	resb	rh2, #%00
0DE2 3A26  FFC1    3134 	outb	S_BNK, rh2	!Monitor PROM+RAM einschalten!
                   3135 
                   3136 WRTST1:
0DE6 DFE9          3137 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3138 				 nummer zu ueberschreiben!
0DE8 A185          3139 	ld	r5, r8
0DEA 7F12          3140 	sc	#SC_BTOH8	!Testschrittnummer (aus rl5) in Ausgabepuffer 
                   3141 				 OUTBFF eintragen!
0DEC 7F26          3142 	sc	#SC_WR_OUTBFF	!Inhalt von OUTBFF auf Terminal ausgeben!
                   3143 
0DEE A610          3144 	bitb	rh1, #%00	!Test in Segment 0?!
0DF0 E605          3145 	jr	z, WRTST2	!nein!
                   3146 
0DF2 3A24  FFC1    3147 	inb	rh2, S_BNK
0DF6 A420          3148 	setb	rh2, #%00
0DF8 3A26  FFC1    3149 	outb	S_BNK, rh2	!Monitor PROM+RAM ausschalten!
                   3150 
                   3151 WRTST2:
0DFC 5C01  000E    3152 	ldm	r0, RG_FELD, #%0F
0E00 0000* 
0E02 9E08          3153 	ret
0E04               3154     end WR_TESTNR	
                   3155 
                   3156 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3157 PROCEDURE WR_2SP
                   3158 Ausgabe von 2 Space auf Terminal
                   3159 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3160 
                   3161   GLOBAL
0E04               3162     WR_2SP procedure
                   3163       entry
0E04 91F0          3164 	pushl	@r15, rr0
0E06 91F2          3165 	pushl	@r15, rr2
                   3166 
0E08 C820          3167 	ldb	rl0, #' '
0E0A 7F06          3168 	sc	#SC_TYWR
0E0C C820          3169 	ldb	rl0, #' '
0E0E 7F06          3170 	sc	#SC_TYWR
                   3171 
0E10 95F2          3172 	popl	rr2, @r15
0E12 95F0          3173 	popl	rr0, @r15
0E14 9E08          3174 	ret
0E16               3175     end WR_2SP
                   3176 	
                   3177 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3178 PROCEDURE WR_2BS
                   3179 Ausgabe von 2 Backspace auf Terminal
                   3180 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3181 
                   3182   GLOBAL
0E16               3183     WR_2BS procedure
                   3184       entry
0E16 91F0          3185 	pushl	@r15, rr0
0E18 91F2          3186 	pushl	@r15, rr2
                   3187 
0E1A C808          3188 	ldb	rl0, #BS
0E1C 7F06          3189 	sc	#SC_TYWR
0E1E C808          3190 	ldb	rl0, #BS
0E20 7F06          3191 	sc	#SC_TYWR
                   3192 
0E22 95F2          3193 	popl	rr2, @r15
0E24 95F0          3194 	popl	rr0, @r15
0E26 9E08          3195 	ret
0E28               3196     end WR_2BS
                   3197 
                   3198 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3199 PROCEDURE MSG_ERROR
                   3200 Ausgabe T_ERR und Fehlerzeile (Fehlernummer und max. 4 Parameter) auf Terminal
                   3201 Input:	r8 - Fehlernummer
                   3202 	r6 - 1. Parameter der Fehlerzeile
                   3203 	r7 - 2. Parameter der Fehlerzeile
                   3204 	r5 - 3. Parameter der Fehlerzeile
                   3205 	r4 - 4. Parameter der Fehlerzeile
                   3206 	ERRPAR_ID - Spezifizierung, als was die 4 Fehlerparameter auszugeben
                   3207 	            sind:
                   3208  		    Bit 7,6 (ERRPAR_ID) fuer Parameter 1 (r6)
                   3209 		    Bit 5,4 (ERRPAR_ID) fuer Parameter 2 (r7)
                   3210 		    Bit 3,2 (ERRPAR_ID) fuer Parameter 3 (r5)
                   3211 		    Bit 1,0 (ERRPAR_ID) fuer Parameter 4 (r4)
                   3212 		    mit
                   3213 		    Bit x,x = 00 --> Parameter ist nicht auszugeben
                   3214 		    Bit x,x = 01 --> Ausgabe des rl-Reg. des Parameters
                   3215 		    Bit x,x = 10 --> Ausgabe des r-Reg. des Parameters
                   3216 		    Bit x,x = 11 --> Ausgabe des rh-Reg. des Parameters als
                   3217 				     Segmentnummer ('<yy>')
                   3218 Output:	ERR_CNT - Fehlerzaehler wurde incr., wenn Bit2(rh1)=0 war
                   3219 	Bit2(rh1) := 0
                   3220 	Bit6(rh1) := 1 
                   3221 	Bit7(rh1) := 1 , wenn Bit6(rh1) vorher =1 war
                   3222 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3223 
                   3224   GLOBAL
0E28               3225     MSG_ERROR procedure
                   3226       entry
0E28 5C09  000E    3227 	ldm	RG_FELD, r0, #%0F	!Registerinhalte r0-r14 retten!
0E2C 0000* 
0E2E DE7D          3228 	calr	MEM_MSG_ERR	!Fehlermeldung in ERR_LST eintragen!
0E30 5C01  000E    3229 	ldm	r0, RG_FELD, #%0F
0E34 0000* 
                   3230 
                   3231 MSG_ERR1:
0E36 5C09  000E    3232 	ldm	RG_FELD, r0, #%0F
0E3A 0000* 
                   3233 
0E3C 93F4          3234 	push	@r15, r4	!4. Parameter!
0E3E 93F5          3235 	push	@r15, r5	!3. Parameter!
0E40 93F7          3236 	push	@r15, r7	!2. Parameter!
0E42 93F6          3237 	push	@r15, r6	!1. Parameter!
0E44 93F8          3238 	push	@r15, r8	!Fehlernummer!
                   3239 
0E46 D019          3240 	calr	WR_2BS		!2x Backspace ausgeben, um letzte Testschritt-
                   3241 				 nummer zu ueberschreiben!
                   3242 	
0E48 2102  0000'   3243 	ld	r2, #T_ERR
0E4C 5F00  0000*   3244 	call	WR_MSG		!Ausgabe Text T_ERR auf Terminal!
                   3245 !Aufbau der Fehlerzeile im Ausgabepuffer OUTBFF und Ausgabe auf Terminal!
0E50 97F5          3246 	pop	r5, @r15
0E52 7F12          3247 	sc	#SC_BTOH8	!Fehlernummer in Ausgabepuffer OUTBFF eintr.!
0E54 C920          3248 	ldb	rl1, #' '
0E56 7F16          3249 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E58 C920          3250 	ldb	rl1, #' '
0E5A 7F16          3251 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E5C C920          3252 	ldb	rl1, #' '
0E5E 7F16          3253 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
                   3254 	
0E60 6107  0000*   3255 	ld	r7, ERRPAR_ID	!rl7 := Parameter-Identifier fuer Fehlerzeile!	
0E64 2106  0004    3256 	ld	r6, #%0004	!r6 := Anzahl der Parameter (=4)!
                   3257 MSER2:
0E68 8877          3258 	xorb	rh7, rh7	!rh7 loeschen!
0E6A B372          3259 	rl	r7, #%02	!Parameter-Identifier fuer betrachteten
                   3260 				 Parameter in rh7 schieben (Bit 0,1)!
0E6C 97F5          3261 	pop	r5, @r15	!r5 := betrachteter Parameter!	
0E6E 0A07  0101    3262 	cpb	rh7, #%01	!Parameter-Identifier = 1 ?!
0E72 EE02          3263 	jr	nz, MSER3	!nein!
                   3264 
0E74 7F12          3265 	sc	#SC_BTOH8	!ja --> rl-Reg. des Par. in OUTBFF eintr.!
0E76 E80A          3266 	jr	MSER5		!naechster Parameter!
                   3267 
                   3268 MSER3:
0E78 0A07  0202    3269 	cpb	rh7, #%02	!Parameter-Identifier = 2 ?!
0E7C EE02          3270 	jr	nz, MSER4	!nein!
                   3271 
0E7E 7F0E          3272 	sc	#SC_BTOH16	!ja --> r-Reg. des Par. in OUTBFF eintr.!
0E80 E805          3273 	jr	MSER5		!naechster Parameter!
                   3274 
                   3275 MSER4:
0E82 0A07  0303    3276 	cpb	rh7, #%03	!Parameter-Identifier = 3 ?!
0E86 EE02          3277 	jr	nz, MSER5	!nein --> Parameter nicht ausgeben!
                   3278 
0E88 A05D          3279 	ldb	rl5, rh5	!ja --> rh-Reg. des Parameters als!
0E8A 7F14          3280 	sc	#SC_PUT_SEGNR	!Segmentnummer in OUTBFF eintragen!
                   3281 
                   3282 MSER5:
0E8C C920          3283 	ldb	rl1, #' '
0E8E 7F16          3284 	sc	#SC_PUT_CHR	!Space in OUTBFF eintragen!
0E90 F695          3285 	djnz	r6, MSER2	!naechster Parameter!
                   3286 
0E92 7F10          3287 	sc	#SC_WR_OUTBFF_CR !Ausgabe Inhalt OUTBFF mit CR auf Terminal!
0E94 D049          3288 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   3289 				 mit 2x Backspace beginnt!
                   3290 
0E96 5C01  000E    3291 	ldm	r0, RG_FELD, #%0F	!gerettete Registerinhalte r0-r14
0E9A 0000* 
                   3292 					 zurueckspeichern!	
                   3293 
0E9C A612          3294 	bitb	rh1, #%02
0E9E EE02          3295 	jr	nz, LB_2286
0EA0 6900  0000*   3296 	inc	ERR_CNT, #%01	!Fehlerzaehler incr!
                   3297 LB_2286:
0EA4 A212          3298 	resb	rh1, #%02
                   3299 
0EA6 A616          3300 	bitb	rh1, #%06
0EA8 E601          3301 	jr	z, MSER6
0EAA A417          3302 	setb	rh1, #%07	!SET Bit7(rh1), wenn Bit6(rh1)=1!
                   3303 MSER6:
0EAC A416          3304 	setb	rh1, #%06	!SET Bit6(rh1), wenn Bit6(rh1)=0!
0EAE 9E08          3305 	ret	
0EB0               3306     end MSG_ERROR
                   3307  
                   3308 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3309 PROCEDURE _MSG_MAXSEG
                   3310 Ausgabe  T_SEG/NSEG, TJUM, T_MAXS und hoechste Segmentnummer auf Terminal
                   3311 Output: r2 - Stand Fehlerzaehler (ERR_CNT)
                   3312 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3313 
                   3314   GLOBAL
0EB0               3315     _MSG_MAXSEG procedure
                   3316       entry
0EB0 ABFD          3317 	dec	r15,#14		!Retten der Saferegister r8-r14!
0EB2 1CF9  0806    3318 	ldm	@r15,r8,#7
                   3319 	
0EB6 8888          3320 	xorb	rl0, rl0
0EB8 3A86  FFC1    3321 	outb	S_BNK, rl0	!MONITOR PROM & RAM EINSCHALTEN!
                   3322 
                   3323 
0EBC D05D          3324 	calr 	WR_2SP		!2 Space ausgeben, da Testschrittausgabe
                   3325 				 mit 2x Backspace beginnt!
0EBE 4D05  0000*   3326 	ld	ERR_CNT, #%0000	!Fehlerzaehler loeschen!
0EC2 0000  
                   3327 	
0EC4 2102  0044'   3328 	ld	r2, #T_MAXS
0EC8 7F0C          3329 	sc	#SC_WR_MSG	!Ausgabe Text T_MAXS auf Terminal!
0ECA 600D  0000*   3330 	ldb	rl5, MAX_SEGNR
0ECE 7F14          3331 	sc	#SC_PUT_SEGNR	!hoechste Segmentnr. in OUTBFF eintragen!
0ED0 7F10          3332 	sc	#SC_WR_OUTBFF_CR !Ausgabe der hoechsten Segmentnummer auf
                   3333 				  Terminal (mit CR)!
                   3334 
0ED2 1CF1  0806    3335 	ldm	r8,@r15,#7	!Rueckretten der Safe-Register r8-r14!
0ED6 A9FD          3336 	inc	r15,#14
0ED8 9E08          3337 	ret	
0EDA               3338     end _MSG_MAXSEG
                   3339 
                   3340 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3341 PROCEDURE CRC_TEST
                   3342 CRC-Berechnung und Vergleich mit vorgegebenen Sollwert
                   3343 --- bei Fehler Sprung zu FAT_ERR und Ruecksprung zu Monitor ---
                   3344 
                   3345 (bei der CRC-Berechnung wird beginnend bei der angeg. Anfangsadresse nur
                   3346 jedes zweite Byte in die CRC-Berechnung einbezogen, da der Maschinenkode
                   3347 auf den EPROM's separiert ist (even/odd))
                   3348 
                   3349 Input:	r2 - Speicheranfangsadresse
                   3350 	r3 - Anzahl der in die CRC-Bildung einzubeziehenden Bytes
                   3351 	r4 - erwartete Pruefsumme
                   3352 	r5 - negierte erwartete Pruefsumme
                   3353 Output: r6 - Pruefsumme
                   3354 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3355 
                   3356   INTERNAL
0EDA               3357     CRC_TEST procedure
                   3358       entry
                   3359 !Vergleich erwartete Pruefsumme mit negierter erwarteter Pruefsumme!
0EDA 8945          3360 	xor	r5, r4
0EDC 0B05  FFFF    3361 	cp	r5, #%FFFF
0EE0 EE25          3362 	jr	nz, CRCERR	!Fehler!
                   3363 
                   3364 !Berechnung der Pruefsumme!
0EE2 2106  FFFF    3365 	ld	r6, #-1
0EE6 2028          3366 CRC:	ldb	rl0, @r2
0EE8 8868          3367 	xorb	rl0, rh6
0EEA A086          3368 	ldb	rh6, rl0
0EEC B284          3369 	rrb	rl0
0EEE B284          3370 	rrb	rl0
0EF0 B284          3371 	rrb 	rl0
0EF2 B284          3372 	rrb	rl0
0EF4 0608  0F0F    3373 	andb	rl0, #%0F
0EF8 8868          3374 	xorb	rl0, rh6
0EFA A086          3375 	ldb	rh6, rl0
0EFC B284          3376 	rrb	rl0
0EFE B284          3377 	rrb	rl0
0F00 B284          3378 	rrb	rl0
0F02 A080          3379 	ldb	rh0, rl0
0F04 0608  1F1F    3380 	andb	rl0, #%1F
0F08 88E8          3381 	xorb	rl0, rl6
0F0A A08E          3382 	ldb	rl6, rl0
0F0C A008          3383 	ldb	rl0, rh0
0F0E B284          3384 	rrb	rl0
0F10 0608  F0F0    3385 	andb	rl0, #%F0
0F14 88E8          3386 	xorb	rl0, rl6
0F16 A08E          3387 	ldb	rl6, rl0
0F18 A008          3388 	ldb	rl0, rh0
0F1A 0608  E0E0    3389 	andb	rl0, #%E0
0F1E 8868          3390 	xorb	rl0, rh6
0F20 A0E6          3391 	ldb	rh6, rl6
0F22 A08E          3392 	ldb	rl6, rl0
                   3393 
0F24 A921          3394 	inc	r2, #2		!naechstes Byte!
0F26 F3A1          3395 	djnz	r3, CRC
                   3396 
                   3397 !Vergleich der berechneten mit der erwarteten Pruefsumme!
0F28 8B46          3398 	cp	r6, r4
0F2A 9E06          3399 	ret	z		!kein Fehler!
                   3400 CRCERR:
0F2C 97F5          3401 	pop	r5, @r15	!UP-RET aufheben!
0F2E 5E08  0DC0'   3402 	jp	FAT_ERR		!Fehlerabsprung!
0F32               3403     end CRC_TEST
                   3404 
                   3405 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3406 PROCEDURE PIO_TEST1
                   3407 
                   3408 Input:	r6 - PIO-Datenadresse
                   3409 	r7 - PIO-Controladresse
                   3410 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3411 
                   3412   INTERNAL
0F32               3413     PIO_TEST1 procedure
                   3414       entry
0F32 CD55          3415 	ldb	rl5, #%55	!rl5=Fehlerpar. (Testdatenwert)!
                   3416 				!Restriktion!
0F34 0B06  FFA3    3417 	cp	r6, #PIO2D_B
0F38 EE01          3418 	jr	nz, PIOTST11
0F3A CD75          3419 	ldb	rl5, #%75	!BIT5=1!
                   3420 
                   3421 PIOTST11:			!Restriktion: fuer Kanal kein Ausgabemode!
0F3C C8CF          3422 	ldb	rl0, #%CF	!PIO-Bitmode!
0F3E 3E78          3423 	outb	@r7, rl0
0F40 C800          3424 	ldb	rl0, #%00	!alle Bits auf Ausgabe!
0F42 3E78          3425 	outb	@r7, rl0
0F44 C807          3426 	ldb	rl0, #%07	!kein Interrupt!
0F46 3E78          3427 	outb	@r7, rl0
                   3428 
0F48 3E6D          3429 	outb	@r6, rl5	!Ausgabe des Testdatenwertes!
0F4A 3C6C          3430 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgel. Datenwert)!
0F4C D0DC          3431 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 50!
                   3432 
                   3433 				!Restriktion!
0F4E C84F          3434 	ldb	rl0, #%4F	!PIO-Eingabemode!
0F50 3E78          3435 	outb	@r7, rl0
                   3436 
0F52 0A0D  AAAA    3437 	cpb	rl5, #%AA
0F56 9E06          3438 	ret	z
0F58 CDAA          3439 	ldb	rl5, #%AA	!rl5=Fehlerpar. (naechster Testdatenwert)!
0F5A E8F0          3440 	jr	PIOTST11
0F5C               3441     end PIO_TEST1
                   3442 
                   3443 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3444 PROCEDURE CTC_TEST1
                   3445 
                   3446 Input:	r6 - CTC-Kanaladresse
                   3447 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3448 
                   3449   INTERNAL
0F5C               3450     CTC_TEST1 procedure
                   3451       entry
0F5C CDAA          3452 	ldb	rl5, #%AA	!rl5=Fehlerpar. (Testdatenwert)!
                   3453 CTCTST11:
0F5E 7C01          3454 	di	vi
0F60 C827          3455 	ldb	rl0, #%27	!Zeitgeber, Vorteiler 256!
0F62 3E68          3456 	outb	@r6, rl0
0F64 3E6D          3457 	outb	@r6, rl5	!Ausgabe des Testdatenwertes (Zeitkonstante)!
0F66 3C6C          3458 	inb	rl4, @r6	!rl4=Fehlerpar. (rueckgel. Datenwert)!
0F68 7C05          3459 	ei	vi
0F6A DFDF          3460 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
0F6C D0EC          3461 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 55!
0F6E 0A0D  5555    3462 	cpb	rl5, #%55
0F72 9E06          3463 	ret	z
0F74 CD55          3464 	ldb	rl5, #%55	!rl5=Fehlerpar. (naechster Testdatenwert)!
0F76 E8F3          3465 	jr	CTCTST11
0F78               3466     end CTC_TEST1
                   3467 
                   3468 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3469 PROCEDURE CTC_TEST2
                   3470 
                   3471 Input:	r6 - CTC-Kanaladresse
                   3472 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3473 
                   3474   INTERNAL
0F78               3475     CTC_TEST2 procedure
                   3476       entry
0F78 C807          3477 	ldb	rl0, #%07	!Zeitgeber, Vorteiler 16!
0F7A 3E68          3478 	outb	@r6, rl0
0F7C CDFF          3479 	ldb	rl5, #%FF	!Zeitkonstante!
0F7E 3E6D          3480 	outb	@r6, rl5
                   3481 
0F80 C802          3482 	ldb	rl0, #2		!bestimmte Zeit warten!
                   3483 CTCTST21:
0F82 F801          3484 	dbjnz	rl0, CTCTST21
                   3485 	
0F84 3C6C          3486 	inb	rl4, @r6	!Zeitkonstante ruecklesen!
0F86 DFED          3487 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
                   3488 
0F88 8ADC          3489 	cpb	rl4, rl5
0F8A 5E06  0E28'   3490 	jp	z, MSG_ERROR	!Fehler 56: Kanal zaehlt nicht!
0F8E 9E08          3491 	ret		
0F90               3492     end CTC_TEST2
                   3493 
                   3494 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3495 PROCEDURE CTC_TEST3
                   3496 
                   3497 Input:	r6 - CTC-Kanaladresse
                   3498 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3499 
                   3500   INTERNAL
0F90               3501     CTC_TEST3 procedure
                   3502       entry
0F90 C887          3503 	ldb	rl0, #%87	!Zeitgeber, Vorteiler 16, Int!
0F92 3E68          3504 	outb	@r6, rl0
                   3505 
0F94 4D05  0000*   3506 	ld	REM_INT, #0	!Interruptmerkerzelle loeschen!
0F98 0000  
                   3507 
0F9A C820          3508 	ldb	rl0, #%20	!Zeitkonstante!
0F9C 3E68          3509 	outb	@r6, rl0
                   3510 
0F9E C8FF          3511 	ldb	rl0, #%FF	!bestimmte Zeit auf Interrupt warten!
                   3512 CTCTST31:
0FA0 4D04  0000*   3513 	test	REM_INT		!Interrupt aufgetreten?!
0FA4 EE04          3514 	jr	nz, CTC_INIT	!ja --> CTC-Kanal rueckssetzen,
                   3515 				        ggf. neu initialisieren!
0FA6 F804          3516 	dbjnz	rl0, CTCTST31
                   3517 
0FA8 DFFE          3518 	calr	CTC_INIT	!CTC-Kanal ruecksetzen,ggf. neu initialisieren!
0FAA 5E08  0E28'   3519 	jp	MSG_ERROR	!Fehler 57!
0FAE               3520     end CTC_TEST3
                   3521 
                   3522 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3523 PROCEDURE CTC_INIT
                   3524 CTC-Kanal ruecksetzen;
                   3525 ggf. Neuprogrammierung von bereits programmierten Kanaelen (CTC0_0/CTC0_1)
                   3526 
                   3527 Input:	r6 - CTC-Kanaladresse
                   3528 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3529 
                   3530   INTERNAL
0FAE               3531     CTC_INIT procedure
                   3532       entry
0FAE C803          3533 	ldb	rl0, #%03	!CTC-Reset!
0FB0 3E68          3534 	outb	@r6, rl0
                   3535 
0FB2 0B06  FFA9    3536 	cp	r6, #CTC0_0
0FB6 5E06  0000*   3537 	jp	z, INIT_CTC0_0	!CTC0_0 fuer LOAD/SEND wieder initialisieren!
                   3538 
0FBA 0B06  FFAB    3539 	cp	r6, #CTC0_1
0FBE 9E0E          3540 	ret	nz
0FC0 4C04  40AC    3541 	testb	PTYPORT		!8-Bit-Teil aktiv?!
0FC4 9E0E          3542 	ret	nz		!ja!
0FC6 5E08  0000*   3543 	jp	INIT_CTC0_1	!CTC0_1 fuer Terminalkanal SIO0_B wieder init.!
0FCA               3544     end CTC_INIT
                   3545 
                   3546 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3547 ISR CTC_ISR
                   3548 
                   3549 Input:  r6 - CTC-Kanaladresse
                   3550 Output:	REM_INT := %FFFF
                   3551 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3552 
                   3553   INTERNAL
0FCA               3554     CTC_ISR procedure
                   3555       entry
0FCA 7C01          3556 	di	vi
0FCC 93F0          3557 	push	@r15, r0
0FCE 4D05  0000*   3558 	ld	REM_INT, #%FFFF
0FD2 FFFF  
0FD4 C803          3559 	ldb	rl0, #%03	!CTC-Reset!
0FD6 3E68          3560 	outb	@r6, rl0
0FD8 2100  ED4D    3561 	ld	r0, #%ED4D	!U880-RETI ausgeben!
0FDC 3A06  FFE1    3562 	outb	RETI_P, rh0
0FE0 3A86  FFE1    3563 	outb	RETI_P, rl0
0FE4 97F0          3564 	pop	r0, @r15
0FE6 7C05          3565 	ei	vi
0FE8 7F01          3566 	sc	#SC_SEGV
0FEA 8D07          3567 	nop
0FEC 7B00          3568 	iret
0FEE               3569     end CTC_ISR
                   3570 
                   3571 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3572 PROCEDURE SIO_TEST1
                   3573 
                   3574 Input:	r6 - SIO-Datenadresse (nur Kanal B des entsprechenden SIO's)
                   3575 	r7 - SIO-Controladresse (nur Kanal B des entsprechenden SIO's)
                   3576 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3577 
                   3578   INTERNAL
0FEE               3579     SIO_TEST1 procedure
                   3580       entry
0FEE CDAA          3581 	ldb	rl5, #%AA	!rl5=Fehlerpar. (Testdatenwert)!
                   3582 SIOTST11:
0FF0 C818          3583 	ldb	rl0, #SIO_R0+COMM3 !SIO-Kanal ruecksetzen!
0FF2 3E78          3584 	outb	@r7, rl0
                   3585 
0FF4 C811          3586 	ldb	rl0, #SIO_R1+COMM2
0FF6 C000          3587 	ldb	rh0, #%00	!Status veraendert Vektor nicht!
0FF8 3E78          3588 	outb	@r7, rl0
0FFA 3E70          3589 	outb	@r7, rh0
                   3590 
0FFC C812          3591 	ldb	rl0, #SIO_R2+COMM2
0FFE 3E78          3592 	outb	@r7, rl0	!Schreibregister 2 adressieren!
1000 3E7D          3593 	outb	@r7, rl5	!Ausgabe des Testdatenwertes an Int.-Reg.!
                   3594 
1002 3E78          3595 	outb	@r7, rl0	!Leseregister 2 adressieren!
1004 3C7C          3596 	inb	rl4, @r7	!rl4=Fehlerpar. (rueckgel. Datenwert)!
                   3597 
1006 DFB0          3598 	calr	SIO_INIT	!SIO-Port ggf. neu initialisieren!
1008 D13A          3599 	calr	BY_WO_CMP	!Vergleich rl4/rl5; ggf. Fehler 55!
100A 0A0D  5555    3600 	cpb	rl5, #%55
100E 9E06          3601 	ret	z
1010 CD55          3602 	ldb	rl5, #%55	!rl5=Fehlerpar. (naechster Testdatenwert)!
1012 E8EE          3603 	jr	SIOTST11
1014               3604     end SIO_TEST1
                   3605 
                   3606 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3607 PROCEDURE SIO0_A_TEST2 
                   3608           SIO0_B_TEST2
                   3609           SIO1_A_TEST2
                   3610           SIO1_B_TEST2
                   3611 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3612 
                   3613   INTERNAL
1014               3614     SIO0_A_TEST2 procedure
                   3615       entry
1014 2106  FF81    3616 	ld	r6, #SIO0D_A	!SIO-Datenadresse!
1018 2107  FF85    3617 	ld	r7, #SIO0C_A	!SIO-Controladresse!
101C 2105  FFA9    3618 	ld	r5, #CTC0_0	!zugehoeriger CTC-Kanal fuer Baudrate!
1020 2104  FF87    3619 	ld	r4, #SIO0C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3620 				 (Ausgabe nur an Kanal B des SIO's)!
1024 2103  FF85    3621 	ld	r3, #SIO0C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3622 				 (Ausgabe nur an Kanal A des SIO's)!
1028 E821          3623 	jr	SIO_TEST2
                   3624 
                   3625 SIO0_B_TEST2:
102A 2106  FF83    3626 	ld	r6, #SIO0D_B	!SIO-Datenadresse!
102E 2107  FF87    3627 	ld	r7, #SIO0C_B	!SIO-Controladresse!
1032 2105  FFAB    3628 	ld	r5, #CTC0_1	!zugehoeriger CTC-Kanal fuer Baudrate!
1036 2104  FF87    3629 	ld	r4, #SIO0C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3630 				 (Ausgabe nur an Kanal B des SIO's)!
103A 2103  FF85    3631 	ld	r3, #SIO0C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3632 				 (Ausgabe nur an Kanal A des SIO's)!
103E E816          3633 	jr	SIO_TEST2
                   3634 
                   3635 SIO1_A_TEST2:
1040 2106  FF89    3636 	ld	r6, #SIO1D_A	!SIO-Datenadresse!
1044 2107  FF8D    3637 	ld	r7, #SIO1C_A	!SIO-Controladresse!
1048 2105  FFAD    3638 	ld	r5, #CTC0_2	!zugehoeriger CTC-Kanal fuer Baudrate!
104C 2104  FF8F    3639 	ld	r4, #SIO1C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3640 				 (Ausgabe nur an Kanal B des SIO's)!
1050 2103  FF8D    3641 	ld	r3, #SIO1C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3642 				 (Ausgabe nur an Kanal A des SIO's)!
1054 E80B          3643 	jr	SIO_TEST2
                   3644 
                   3645 SIO1_B_TEST2:
1056 2106  FF8B    3646 	ld	r6, #SIO1D_B	!SIO-Datenadresse!
105A 2107  FF8F    3647 	ld	r7, #SIO1C_B	!SIO-Controladresse!
105E 2105  FFB1    3648 	ld	r5, #CTC1_0	!zugehoeriger CTC-Kanal fuer Baudrate!
1062 2104  FF8F    3649 	ld	r4, #SIO1C_B	!SIO-Controladresse f. Ausgabe des INT-Vektors
                   3650 				 (Ausgabe nur an Kanal B des SIO's)!
1066 2103  FF8D    3651 	ld	r3, #SIO1C_A	!SIO-Controladresse fuer RETI-Ausgabe
                   3652 				 (Ausgabe nur an Kanal A des SIO's)!
106A E800          3653 	jr	SIO_TEST2
                   3654 
                   3655 SIO_TEST2:
106C C057          3656 	ldb	rh0, #%57	!zugehoerigen CTC-Kanal fuer Baudrate progr.!
106E C802          3657 	ldb	rl0, #%02	!9600 Baud!
1070 3E50          3658 	outb	@r5, rh0
1072 3E58          3659 	outb	@r5, rl0
                   3660 
1074 2102  0ACA'   3661 	ld	r2, #ITAB_SIO	!SIO-Kanal programmieren!
1078 2100  0009    3662 	ld	r0, #9
107C 3A22  0070    3663 	otirb	@r7, @r2, r0
1080 2102  0AD3'   3664 	ld	r2, #ITAB_SIO_INTVEK
1084 2100  0002    3665 	ld	r0, #2
1088 3A22  0040    3666 	otirb	@r4, @r2, r0
                   3667 
108C 4D05  0000*   3668 	ld	REM_INT, #0	!Interruptmerkerzelle loeschen!
1090 0000  
                   3669 
1092 C800          3670 	ldb	rl0, #%00	
1094 3E68          3671 	outb	@r6, rl0	!Datenausgabe!
                   3672 
1096 2100  1000    3673 	ld	r0, #%1000	!bestimmte Zeit auf Interrupt warten!
                   3674 SIOTST21:
109A 4D04  0000*   3675 	test	REM_INT		!Interrupt aufgetreten?!
109E EE04          3676 	jr	nz, SIO_INIT	!ja!
10A0 F084          3677 	djnz	r0, SIOTST21
                   3678 
10A2 DFFE          3679 	calr	SIO_INIT	!ggf. SIO-Port neu initialisieren!
10A4 5E08  0E28'   3680 	jp	MSG_ERROR	!Fehler 61!
10A8               3681     end SIO0_A_TEST2
                   3682 
                   3683   INTERNAL
0ACA 18  14  8C    3684 ITAB_SIO ARRAY [* BYTE] := [SIO_R0+COMM3
0ACD 03  00  05  
0AD0 68  11  02  
                   3685                             SIO_R4 + COMM2
                   3686                             S2 + C32 + NOPRTY
                   3687                             SIO_R3
                   3688                             0			!Empfaenger aus!
                   3689                             SIO_R5
                   3690                             XENABLE + T8	!Sender ein!
                   3691                             SIO_R1 + COMM2
                   3692                             XMTRIE]		!Senderinterrupt ein!
                   3693 
0AD3 02  20        3694 ITAB_SIO_INTVEK ARRAY [* BYTE] := [SIO_R2
                   3695 				   %20]		!VI_TAB_REST in PSAREA!
                   3696 
                   3697 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3698 PROCEDURE SIO_INIT
                   3699 Ruecksetzen des SIO- und CTC-Kanals;
                   3700 ggf. Neuprogrammierung von bereits programmierten Kanaelen 
                   3701 (SIO0_A/SIO0_B und CTC0_0/CTC0_1)
                   3702 
                   3703 Input:	r7 - SIO-Controladresse
                   3704 	r5 - zugeh. CTC-Kanaladresse fuer Baudrate
                   3705 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3706 
                   3707   INTERNAL
10A8               3708     SIO_INIT procedure
                   3709       entry
10A8 C818          3710 	ldb	rl0, #SIO_R0+COMM3 !SIO-Kanal ruecksetzen!
10AA 3E78          3711 	outb	@r7, rl0
10AC C803          3712 	ldb	rl0, #%03	!CTC-Kanal ruecksetzen!
10AE 3E58          3713 	outb	@r5, rl0
                   3714 
10B0 0B07  FF85    3715 	cp	r7, #SIO0C_A	!SIO0_A?!
10B4 EE04          3716 	jr	nz, SIOINIT1	!nein!
                   3717 
10B6 5F00  0000*   3718 	call	INIT_CTC0_0	!CTC0_0 fuer SIO0_A initialisieren!
10BA 5E08  0000*   3719 	jp	INIT_SIO0_A	!SIO0_A fuer LOAD/SEND wieder initialisieren!
                   3720 
                   3721 SIOINIT1:
10BE 0B07  FF87    3722 	cp	r7, #SIO0C_B	!SIO0_B!
10C2 9E0E          3723 	ret	nz		!nein!
                   3724 
10C4 4C04  40AC    3725 	testb	PTYPORT		!8-Bit-Teil aktiv?!
10C8 5E0E  0000*   3726 	jp	nz, INIT_SIO0_A	!ja --> SIO0_B nicht initialisieren, aber
                   3727 				 Interruptvektor fuer SIO0_A wieder init., da
                   3728 				 er bei Test von SIO0_B zerstoert wurde!
                   3729 
10CC 5F00  0000*   3730 	call	INIT_CTC0_1	!nein --> Terminalkanal SIO0_B wieder init.!
10D0 5E08  0000*   3731 	jp	INIT_SIO0_B	
10D4               3732     end SIO_INIT
                   3733 
                   3734 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3735 ISR SIO_ISR
                   3736 
                   3737 Input:  r7 - SIO-Controladresse
                   3738 	r3 - zugeh. SIO-Controladresse fuer RETI-Ausgabe (Kanal A des SIO's)
                   3739 Output:	REM_INT := %FFFF
                   3740 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3741 
                   3742   INTERNAL
10D4               3743     SIO_ISR procedure
                   3744       entry
10D4 93F0          3745 	push	@r15, r0
10D6 4D05  0000*   3746 	ld	REM_INT, #%FFFF
10DA FFFF  
                   3747 
10DC C818          3748 	ldb	rl0, #SIO_R0+COMM3
10DE 3E78          3749 	outb	@r7, rl0	!SIO-Kanal zuruecksetzen!
                   3750 
10E0 C838          3751 	ldb	rl0, #SIO_R0+RFI
10E2 3E38          3752 	outb	@r3, rl0	!RETI an SIO ausgeben!
                   3753 	
10E4 97F0          3754 	pop	r0, @r15
10E6 7F01          3755 	sc	#SC_SEGV
10E8 8D07          3756 	nop
10EA 7B00          3757 	iret
10EC               3758     end SIO_ISR
                   3759 
                   3760 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3761 DO_WDC
                   3762 Fuer WDC-Test lese/schreibzugriff auf Sec.1, Kopf1, Zyl.0, Drive0
                   3763 Inputs:	rh7= Kommandocode
                   3764 	 r3= Pufferadresse
                   3765 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3766 
                   3767 INTERNAL
10EC               3768    DO_WDC procedure
                   3769 	entry
                   3770 
10EC CF00          3771 	ldb	rl7,#0			! Laufwerks-Nr. !
10EE 2106  0000    3772 	ld	r6,#0			! Zylinder-Nr.  !
10F2 C501          3773 	ldb	rh5,#1			! Kopf-Nr.      !
10F4 CD01          3774 	ldb	rl5,#1			! Sektor-Nr.    !
10F6 2104  0200    3775 	ld	r4,#sizeof BUFFER	! Sektorlaenge  !
10FA 5F00  0000*   3776 	call	wdc			! WDC-Treiber   !
10FE 9E08          3777 	ret
                   3778 
1100               3779 end DO_WDC
                   3780 
                   3781 
                   3782 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3783 _INI_ERR_LST
                   3784 Initialisierung fuer Fehlerlistenausgabe
                   3785  ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3786 
                   3787 GLOBAL
1100               3788   _INI_ERR_LST procedure
                   3789       entry
1100 ABFD          3790 	dec	r15, #14	!Retten der Safereg. r8-r14!
1102 1CF9  0806    3791 	ldm	@r15,r8,#7
                   3792 
1106 8900          3793 	xor	r0, r0		!Loeschen r0!
1108 3A86  FFC1    3794 	outb	S_BNK, rl0	!Monitor PROM & RAM einschalten!
                   3795 
110C 4D05  05D4'   3796 	ld	CNT_ERR_LST, #0	!Loeschen Zaehler fuer Eintrag. in ERR_LST!
1110 0000  
1112 6F00  05D6'   3797 	ld	CUM_CNT_ERR, r0	!Loeschen des kumulat. Zaehlers!
                   3798 
1116 2101  05DA'   3799 	ld	r1, #ERR_LST
111A 2102  05DC'   3800 	ld	r2, #ERR_LST+2
111E 2103  0077    3801 	ld 	r3, #119
1122 2F10          3802 	ld	@r1, r0		!Erstes WORD loeschen!
1124 BB11  0320    3803 	ldir	@r2, @r1, r3	!Ganzen Bereich ERR_LST LOESCHEN!
                   3804 
1128 4D05  05D8'   3805 	ld	PTR_ERR_LST, #ERR_LST-2	!Pointer fuer Ausgabe von ERR_LST!
112C 05D8' 
                   3806 
112E 1CF1  0806    3807 	ldm	r8, @r15, #7	!Rueckretten der Saferegister!
1132 A9FD          3808 	inc	r15, #14
1134 9E08          3809 	ret
1136               3810       end  _INI_ERR_LST
                   3811 
                   3812 
                   3813 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3814 MEM_MSG_ERR   
                   3815 Speichern der Fehlermeldung in ERR_LST.
                   3816 Aufruf aus MSG_ERROR (Eingabeparameter siehe dort).
                   3817 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3818 
                   3819   INTERNAL
1136               3820     MEM_MSG_ERR   procedure
                   3821       entry
1136 210A  06C8'   3822 	ld	r10, #ERR_LST+238	!Letzte Eintragung in ERR_LST!  
113A 210B  06BC'   3823 	ld	r11, #ERR_LST+226	!Vorletzte Eintragung in ERR_LST!
113E 210C  0072    3824 	ld	r12, #114		!Zaehler:=114, d.h. 19 Eintragungen!
1142 BBB9  0CA0    3825 	lddr	@r10, @r11, r12		!Ganze Tabelle um eine Eintragung nach 
                   3826 					 unten schieben!
1146 210A  05E7'   3827 	ld	r10, #ERR_LST+13	!Fuer oberste Eintragung in Liste!
114A 93A4          3828 	push	@r10, r4		!4. Parameter!
114C 93A5          3829 	push	@r10, r5		!3. Parameter!
114E 93A7          3830 	push	@r10, r7		!2. Parameter!
1150 93A6          3831 	push	@r10, r6		!1. Parameter!
1152 93A8          3832 	push	@r10, r8		!Fehler-Nummer!
1154 53A0  0000*   3833 	push	@r10, ERRPAR_ID		!Spezifikation fuer Parameter!
                   3834 
1158 6900  05D6'   3835 	inc	CUM_CNT_ERR, #01	!Kumulativer Fehlerzaehler!
115C 4D01  05D4'   3836 	cp	CNT_ERR_LST, #20	!Schon 20 Fehler eingetragen?!
1160 0014  
1162 9E06          3837 	ret	z			!Ja!
                   3838 
1164 6900  05D4'   3839 	inc	CNT_ERR_LST, #01	!Fehlerzaehler erhoehen!
1168 690B  05D8'   3840 	inc	PTR_ERR_LST, #12	!Pointer weist auf letzten Parameter der
                   3841 					 ersten Eintragung in ERR_LST!
116C 9E08          3842 	ret
116E               3843       end MEM_MSG_ERR
                   3844 
                   3845 
                   3846 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3847 _MEM_MSG_OUT
                   3848 Ausgabe der gesamten Fehlerliste. Aufruf aus sa.diags nach Kommando "d". 
                   3849 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3850 
                   3851   GLOBAL
116E               3852      _MEM_MSG_OUT   procedure
                   3853        entry
116E ABFD          3854 	dec	r15, #14		!Retten der Saferegister r8-r14!
1170 1CF9  0806    3855 	ldm	@r15, r8, #7
                   3856 
1174 8811          3857 	xorb	rh1,rh1			!Flagbyte loeschen!
1176 3A16  FFC1    3858 	outb	S_BNK, rh1		!MONITOR PROM & RAM EINSCHALTEN!
117A 2102  004E'   3859 	ld	r2, #T_CUM_ERR1
117E 5F00  0000*   3860 	call	WR_MSG			!Text 1 ausgeben!
                   3861 
1182 4D01  05D4'   3862 	cp	CNT_ERR_LST, #0		!Schon Fehler aufgetreten?!
1186 0000  
1188 E628          3863 	jr	z, OUT1
                   3864 
118A 2107  05D0'   3865 	ld	r7, #PAR_CNT_ERR	!Adresse fuer Druckparameter!
118E 6106  05D6'   3866 	ld	r6, CUM_CNT_ERR		!ZAehler!
1192 5F00  0000*   3867 	call	_printf			!Ausgabe der Gesamtfehleranzahl!
                   3868 
1196 2102  0078'   3869 	ld	r2, #T_CUM_ERR3
119A 5F00  0000*   3870 	call	WR_MSG
119E 5F00  0000*   3871 	call	WR_CRLF
11A2 5F00  0E04'   3872 	call	WR_2SP
                   3873 
11A6 6102  05D8'   3874 	ld	r2, PTR_ERR_LST		 
11AA 6103  05D4'   3875 	ld 	r3, CNT_ERR_LST
                   3876 
                   3877 OUT3:					!Alle Parameter bereitstellen!
11AE 2124          3878 	ld	r4, @r2			!4. Parameter!
11B0 AB21          3879 	dec	r2, #02
11B2 2125          3880 	ld	r5, @r2			!3. Parameter!
11B4 AB21          3881 	dec	r2, #02			 
11B6 2127          3882 	ld	r7, @r2			!2. Parameter!
11B8 AB21          3883 	dec	r2, #02			 
11BA 2126          3884 	ld	r6, @r2			!1. Parameter!
11BC AB21          3885 	dec	r2, #02			 
11BE 2128          3886 	ld	r8, @r2			!Fehler-Nummer!
11C0 AB21          3887 	dec	r2, #02
11C2 2129          3888 	ld	r9, @r2			!Spezifikatin fuer Parameter!
11C4 AB21          3889 	dec	r2, #02
11C6 6F09  0000*   3890 	ld	ERRPAR_ID, r9		
                   3891 	
11CA 93F2          3892 	push	@r15, r2		!r2 ablegen!
11CC 93F3          3893 	push	@r15, r3		!r3 ablegen!
                   3894 
11CE D1CD          3895 	calr	MSG_ERR1		!Ausgabe einer Fehlermitteilung!
11D0 97F3          3896 	pop	r3, @r15
11D2 97F2          3897 	pop	r2, @r15
11D4 AB30          3898 	dec	r3, #01			!CNT_ERR_LST!
11D6 E609          3899 	jr	z, OUT2			!Alle Fehler ausgegeben!
                   3900 
11D8 E8EA          3901 	jr	OUT3
                   3902 
11DA 2102  0070'   3903 OUT1:	ld 	r2, #T_CUM_ERR2
11DE 5F00  0000*   3904 	call	WR_MSG
11E2 2102  0078'   3905 	ld	r2, #T_CUM_ERR3
11E6 5F00  0000*   3906 	call	WR_MSG
                   3907 
11EA 1CF1  0806    3908 OUT2:	ldm	r8, @r15, #7 
11EE A9FD          3909 	inc	r15, #14
11F0 9E08          3910 	ret
                   3911 
11F2               3912  end  _MEM_MSG_OUT
                   3913 			
                   3914 
                   3915 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                   3916 PROCEDURE TEST_
                   3917 DUMMY-Routine fuer Monitorkommando
                   3918 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                   3919 
                   3920    GLOBAL
11F2               3921      TEST_    procedure
                   3922 	entry
                   3923 
11F2 8D07          3924 	nop
11F4 9E08          3925 	ret
11F6               3926      end  TEST_
                   3927 
                   3928 end satest
                   3929 

   0 errors
Assembly complete
