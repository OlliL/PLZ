

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3 
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1986
                      5 	P8000-PROM (MONITOR)	Modul: p_ram
                      6 
                      7 	Bearbeiter:	J. Zabel
                      8 	Datum:		15.04.1987
                      9 	Version:	2.0
                     10 
                     11 *******************************************************************************
                     12 ******************************************************************************!
                     13 
                     14 
                     15 p_ram module
                     16 
                     17 $SECTION RAM
                     18 
                     19 !******************************************************************************
                     20 Arbeitsspeicher
                     21 ******************************************************************************!
                     22 
                     23 GLOBAL
                     24 
                     25 !+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     26 
0000                 27 RAM_ANF
                     28 
                     29 		ARRAY [%10 WORD]
0020                 30 NSP_OFF		WORD
                     31 	
0022                 32 		ARRAY [%3F WORD]	!Stackbereich!
00A0                 33 STACK		WORD
                     34 
00A2                 35 		ARRAY [4 WORD]
                     36 
00AA                 37 _numterm	WORD 			!Anzahl der Terminals!
00AC                 38 PTYPORT		BYTE			!Terminalkanal:
                     39 					 00 - SIO0_B (16-Bit-Teil)
                     40 					 01 - SIO0_B (8-Bit-Teil) ueber 
                     41 					      Koppelschnittstelle (UDOS 
                     42 					      auf 8-Bit-Teil nicht verfuegbar)
                     43 					 02 - SIO0_B (8-Bit-Teil) ueber 
                     44 					      Koppelschnittstelle (UDOS 
                     45 					      auf 8-Bit-Teil verfuegbar)!
00AD                 46 XEMPTY		BYTE			!fuer interruptgesyeuerten Terminal-
                     47 					 betrieb ueber Koppelschnittstelle:
                     48 					 00 - Sendepuffer SIO0_B (8-Bit-Teil)
                     49 									leer
                     50 					 FF - Sendepuffer SIO0_B (8-Bit-Teil)
                     51 								  nicht leer!
00AE                 52 		BYTE
00AF                 53 KONV		BYTE			!Hilfsbyte zur Konvertierung!
00B0                 54 INBFF		ARRAY [%80 BYTE]	!Eingabepuffer!
0130                 55 OUTBFF		ARRAY [%80 BYTE]	!Ausgabepuffer!
01B0                 56 PTYBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                     57 					 gesteuerte Eingabe vom Terminal-
                     58 					 kanal!
02B0                 59 MCZBFF		ARRAY [%0EA BYTE]	!Ein-/Ausgabepuffer fuer LOAD/SEND!
039A                 60 MAXLEN		WORD			!maximale Zeilenlaenge!
039C                 61 INPTR		WORD			!Zeiger fuer Eingabepuffer INBFF!
039E                 62 OUTPTR		WORD			!Zeiger fuer Ausgabepuffer OUTBFF 
                     63 		                         (Pufferlaenge)!
03A0                 64 COUNT_PTY	WORD			!aktuelle Anzahl der Zeichen in PTYBFF!
03A2                 65 INPTR_PTY	WORD			!Eingabezeiger fuer PTYBFF
                     66 					 (naechster freier Platz)!
03A4                 67 OUTPTR_PTY	WORD			!Ausgabezeiger fuer PTYBFF
                     68 					 (naechstes auszulesende Zeichen)!
03A6                 69 INPTR_MCZ	WORD			!Eingabezeiger fuer MCZBFF!
03A8                 70 OUTPTR_MCZ	WORD			!Ausgabezeiger fuer MCZBFF!
03AA                 71 B_WORD		WORD			!Speicherinhalt auf der BREAK-Adresse!
03AC                 72 B_ADR_S		WORD			!Segmentnummer der BREAK-Adresse!
03AE                 73 B_ADR_O		WORD			!Offset der BREAK-Adresse!
03B0                 74 RR14_V		LONG			!VARIABLER STACK, FUER NEXT UND BREAK!
03B4                 75 W23B4		WORD
03B6                 76 FCW_V		WORD			!VARIABLES FCW FUER NEXT UND BREAK!
03B8                 77 PORT_BF		WORD			!Puffer fuer gelesenen bzw. zu
                     78 					 schreibenden PORT-Datenwert!	
03BA                 79 PORT_IO		WORD			!Adresse des PORT-I/O-Programms!
03BC                 80 		WORD			!unbenutzt!
03BE                 81 SV_R		ARRAY [14 WORD]		!Registerrettungsbereich!
03DA                 82 SVSTK		LONG
03DE                 83 PC_SEG		WORD			!Programmcounter (Segmentnummer)!
03E0                 84 PC_OFF		WORD			!Programmcounter (Offsetadresse)!
03E2                 85 FCW_		WORD			!FCW im Registerrettungsbereich!
03E4                 86 RF_CTR		WORD			!Merker: Refresh Control Register!
03E6                 87 N4_		WORD			!Normalstack R14!
03E8                 88 N5_		WORD			!Normalstack R15!
03EA                 89 PS_		WORD			!Program-Status-Area Segment!
03EC                 90 PO_	 	WORD			!Program-Status-Area Offset!
03EE                 91 		WORD			!unbenutzt!
                     92 
                     93 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                     94 Flags
                     95 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                     96 
03F0                 97 FLAG0	BYTE
                     98 
                     99 !
                    100 7 6 5 4 3 2 1 0
                    101               0-> 0: empf. Zeichen vom Terminalkanal ist ASCII-Zeichen 
                    102 		     (Reset Bit 7 des Zeichens, Test auf ^S, ^Q, ESC)
                    103                   1: empf. Zeichen vom Terminalkanal ist beliebiges Datenbyte
                    104 		     (keine Sonderbehandlung)
                    105                   P: ENTRY(0), PTY_INT(T), KOPPEL_INT(T), QUIT(1), 
                    106 		     NMI_INT(T/0), MCZ_INT(T), RM_BOOT(0)
                    107             1---> 0:
                    108                   1:
                    109                   P: ENTRY(1)
                    110           2-----> 0: Ausgabe an Terminal nicht gesperrt (^Q)
                    111                   1: Ausgabe an Terminal gesperrt (^S)
                    112                   P: ENTRY(1), TYWR(T), PTY_INT(0,1), KOPPEL_INT(0,1)
                    113         3-------> 0: und gleichzeitig Bit4/FLAG0=0: ESC wirkt nicht als
                    114                      Abbruchtaste, sondern ist normales ASCII-Zeichen
                    115                   1: ESC wirkt als Abbruchtaste
                    116                      (Bit5/FLAG0 wird bei Eingabe von ESC gesetzt)
                    117                   P: ENTRY(0), PTY_INT(T)
                    118       4---------> 0: und gleichzeitig Bit3/FLAG0=0: ESC wirkt nicht als
                    119                      Abbruchtaste, sondern ist normales ASCII-Zeichen
                    120                   1: ESC wirkt als Abbruchtaste
                    121                      (Bit5/FLAG0 wird bei Eingabe von ESC gesetzt)
                    122                   P: ENTRY(0), PTY_INT(T), KOPPEL_INT(T), LOAD(1)
                    123     5-----------> 0: Abbruchtaste nicht gedrueckt
                    124                   1: Abbruchtaste gedrueckt (ESC)
                    125                   P: ENTRY(0), PTY_INT(1), KOPPEL_INT(1), LOAD(T), SAW_MCZ(T)
                    126   6-------------> 0:
                    127                   1:
                    128                   P: ENTRY(0)
                    129 7---------------> 0:
                    130                   1:
                    131                   P: ENTRY(0)
                    132 !
                    133 
                    134 
03F1                135 FLAG1	BYTE
                    136 
                    137 !
                    138 7 6 5 4 3 2 1 0
                    139               0-> 0: keine Segmentnummer angegeben (???)
                    140                   1: Segmentnummer angegeben (???)
                    141                   P: ENTRY(0), GET_SGNR(0,1)
                    142             1---> 0: noch Parameter einlesen
                    143                   1: alle Parameter eingelesen
                    144                   P: ENTRY(0), DISPLAY (0,1,T)
                    145           2-----> 0: kein NEXT-Betrieb
                    146                   1: NEXT-Betrieb
                    147                   P: ENTRY(0,T/0), NEXT(1)
                    148         3-------> 0: nur Grossbuchstaben erlaubt
                    149                      (Kleinbuchstaben werden in Grossbuchstaben umgewandelt)
                    150                   1: Klein- und Grossbuchstaben erlaubt
                    151                   P: ENTRY(1), RD_LINE_BFF(T)
                    152       4---------> 0: Ausgabe bei CR abbrechen
                    153                   1: Ausgabe nicht bei CR abbrechen
                    154                   P: ENTRY(0), WR_OUTBFF(T)
                    155     5-----------> 0:
                    156                   1:
                    157                   P: ENTRY(0)
                    158   6-------------> 0:
                    159                   1:
                    160                   P: ENTRY(0)
                    161 7---------------> 0:
                    162                   1:
                    163                   P: ENTRY(0)
                    164 !
                    165 
                    166 
                    167 
                    168 
                    169 
                    170 
                    171 
                    172 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    173 Variablen (initialisiert bei Systemstart)
                    174 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    175 
03F2                176 CHRDEL	BYTE		!Zeichen loeschen (Backspace %08)!
03F3                177 LINDEL	BYTE		!Zeile loeschen (Line delete %7F)!
03F4                178 XONCHR	BYTE		!Terminalausgabe fortsetzen (^Q %11)!
03F5                179 XOFCHR	BYTE		!Terminalausgabe anhalten (^S %13)!
03F6                180 NULLCT	WORD		!Anzahl der Nullen nach CR bei Terminalausgabe (%0000)!
03F8                181 B_CODE	WORD		!Unterbrechungscode Z8000 (7F00)!
03FA                182 STKCTR	WORD		!Zaehler der Stackoperationen fuer NEXT (%0004)!
03FC                183 NXTCTR	WORD		!SCHRITTZAEHLER FUER NEXT (%0001)!
03FE                184 PROMT	WORD		!Promt-Zeichen (%2000)!
                    185 
                    186 
                    187 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    188 Program Status Area (initialisiert bei Systemstart)
                    189 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    190 
0400                191 PSAREA
                    192 !		                    ID    FCW   PCSEG PCOFF!
                    193 		ARRAY [4 WORD] !:= [%0000 %0000 %0000 %0000]
                    194 		               RESERVED!
0408                195 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 UINSTR_ERR] 
                    196 		               UNIMLEMENTED INSTRUCTIONS!
0410                197 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 PINSTR_ERR] 
                    198 		               PRIVILEGED INSTRUCTIONS!
0418                199 		ARRAY [4 WORD] !:= [%0000 %C000 %8000 SC_ENTRY]
                    200 		               SYSTEM_CALL INSTRUCTIONS!
0420                201 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 MMU_ERR] 
                    202 		               SEGMENT TRAP!
0428                203 PSA_NMI		ARRAY [4 WORD] !:= [%0000 %4000 %8000 AUTOBOOT bzw. NMI_INT] 
                    204 		               NONMASKABLE INTERRUPT
                    205 		               (AUTOBOOT vor erster Terminaleingabe;
                    206 		                NMI_INT nach erster Terminaleingabe)!
0430                207 		ARRAY [4 WORD] !:= [%0000 %4000 %8000 NVI_ERR] 
                    208 		               NONVECTORED INTERRUPT!
                    209 
                    210 ! VECTORED INTERRUPT!
                    211 
0438                212 		ARRAY [2 WORD] !:= [%0000 %4000] 
                    213 		               VECTORED INTERRUPT (ID, FCW)!
                    214 
                    215 ! VI - Sprung-Tabelle (128 Eintraege) !
                    216 !		                    SEG   OFFSET!
                    217 
                    218 !CTC0!
043C                219 VI_CTC0_0	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0440                220 VI_CTC0_1	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0444                221 VI_CTC0_2	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0448                222 VI_CTC0_3	ARRAY [2 WORD] !:= [%8000 VI_ERR bzw. GO_INT bzw. NXT_INT]
                    223 		               fuer GO bzw. NEXT!
                    224 
                    225 !PIO1!
044C                226 VI_PIO1_B	ARRAY [2 WORD] !:= [%8000 KOPPEL_INT]
                    227 		               VI Zeichen empfangen (von Koppelschnittstelle)!
0450                228 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0454                229 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0458                230 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
                    231 
                    232 !SIO0!
045C                233 VI_SIO0_B	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0460                234 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0464                235 		ARRAY [2 WORD] !:= [%8000 PTY_INT]
                    236 		               VI Zeichen empfangen (fuer Terminaleingabe)!
0468                237 		ARRAY [2 WORD] !:= [%8000 PTY_ERR]
                    238 		               VI Empfangssonderfall (fuer Empfangsfehler)!
046C                239 VI_SIO0_A	ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0470                240 		ARRAY [2 WORD] !:= [%8000 VI_ERR] !
0474                241 		ARRAY [2 WORD] !:= [%8000 MCZ_INT]
                    242 		               VI Zeichen empfangen (fuer MCZ-Eingabe)!
0478                243 		ARRAY [2 WORD] !:= [%8000 MCZ_ERR]
                    244 		               VI Empfangssonderfall (fuer Empfangsfehler)!
                    245 
                    246 ! Rest der 128 Eintraege der VI-Sprung-Tabelle!
047C                247 VI_TAB_REST	ARRAY [224 WORD] !:= [%8000 VI_ERR] !
                    248  
                    249 
                    250 
                    251 
                    252 
                    253 
                    254 
                    255 
                    256 
                    257 
                    258 
                    259 
                    260 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    261 Arbeitsspeicher fuer Kommando "T" (Hardwareeigentest)
                    262 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    263 
063C                264 RG_FELD		ARRAY [%1A WORD]	!Feld zur Registerrettung!
                    265 
0670                266 REM_MMU_BCSR	BYTE	!Merker: Inhalt BUS CYCLE STATUS REGISTER!
0671                267 REM_MMU_VTR	BYTE	!Merker: Inhalt VIOLATION TYPE REGISTER!
0672                268 REM_MMU_ID	WORD	!Merker: MMU-Identifikation!
0674                269 REM_ERR_CNT	WORD	!Merker: Stand Fehlerzaehler!
0676                270 REM_SEGMENT_TRAP WORD	!Merker: urspruengliche Offsetadresse fuer Segmenttrap!
0678                271 REM_PRIVINSTR_TRAP WORD	!Merker: urspruengl. Offsetadr. fuer Priv.-Instr.-Trap!
067A                272 REM_MMU_SINOUT	WORD	!Merker: MMU-Ein-/Ausgabewerte!
067C                273 ERR_CNT		WORD	!Fehlerzaehler!
067E                274 MAX_SEGNR	WORD	!Merker: hoechste vorhandene Segmentnummer!
0680                275 PUDC_PTR	WORD	!Absoluter Zeiger fuer Zeichenkette T_PUDC!
0682                276 REM_PUDC	WORD	!Merker: Text T_PUDC vollstaendig ausgegeben
                    277 		                 (%0000-->nein / %FFFF-->ja)!
0684                278 ERRPAR_ID	WORD	!Spezifizierung der 4 Parameter der auszugebenden
                    279 			 Fehlerzeile (Prozedur MSG_ERROR)!
0686                280 REM_MMU1	WORD
0688                281 REM_MMU2	WORD
068A                282 REM_INT		WORD	!Merker: Interrupt aufgetreten (0-->nein)!
                    283 
068C                284 		ARRAY [%36 WORD] !unbenutzt!
                    285 
                    286 
                    287 !++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
                    288 Arbeitsspeicher fuer Kommandos "GE"/"S"/"O U" und Floppytreiber 
                    289 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++!
                    290 
06F8                291 FILENAME_PTR	WORD			!Anfangsadresse Dateiname!
                    292 
06FA                293 COUNT_UDOS	WORD			!akt. Anzahl der Zeichen in UDOSBFF!
06FC                294 INPTR_UDOS	WORD			!Eingabezeiger fuer UDOSBFF 
                    295 					 (naechster freier Platz)!
06FE                296 OUTPTR_UDOS	WORD			!Ausgabezeiger fuer UDOSBFF
                    297 			 		 naechstes auszulesende Zeichen)!
0700                298 UDOSBFF		ARRAY [%100 BYTE]	!Eingabepuffer fuer interrupt-
                    299 					 gesteuerte Eingabe bei Dateitransfer
                    300 					 von/zu UDOS bzw. Blocktransfer!
                    301 end p_ram

   0 errors
Assembly complete
