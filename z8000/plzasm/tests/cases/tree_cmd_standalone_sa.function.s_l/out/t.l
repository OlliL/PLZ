

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	Standalone	Modul sa.function.s
                      7  
                      8  
                      9 	Bearbeiter:	P. Hoge
                     10 	Datum:		04/01/87 11:20:56
                     11 	Version:	1.1
                     12  
                     13 *******************************************************************************
                     14  
                     15  Dieser Modul gestattet die Benutzung der Boot Systemfunktionen
                     16  von einem User Programm aus. Dieser Modul wird zusammen mit
                     17  dem Modul misc.c zur libb.a
                     18  
                     19 *******************************************************************************
                     20 ******************************************************************************!
                     21  
                     22 
                     23 sa_function_s module
                     24  
                     25 $nonsegmented
                     26  
                     27  
                     28   external
                     29  
                     30 	_printfv procedure
                     31  
                     32   global
                     33  
0000                 34     _printf procedure
                     35       entry
0000 2DF2            36 	ex	r2, @r15
0002 93F3            37 	push	@r15, r3
0004 93F4            38 	push	@r15, r4
0006 93F5            39 	push	@r15, r5
0008 93F6            40 	push	@r15, r6
000A A1F6            41 	ld	r6, r15
000C 93F2            42 	push	@r15, r2
000E 5F00  0000*     43 	call	_printfv
0012 21F2            44 	ld	r2, @r15
0014 A9FB            45 	inc	r15, #12
0016 1E28            46 	jp	@r2
0018                 47     end _printf
                     48  
0018                 49     _exit procedure
                     50       entry
0018 C900            51 	ldb	rl1, #0
001A E813            52 	jr	system
001C                 53     end _exit
                     54  
001C                 55     _read procedure	!read nach Segment 0!
                     56       entry
001C C901            57 	ldb	rl1, #1
001E E811            58  	jr	system
0020                 59     end _read
                     60  
0020                 61     _write procedure	!von Segment 0!
                     62       entry
0020 C902            63 	ldb	rl1, #2
0022 E80F            64 	jr	system
0024                 65     end _write
                     66  
0024                 67     _open procedure
                     68       entry
0024 C903            69 	ldb	rl1, #3
0026 E80D            70 	jr	system
0028                 71     end _open
                     72  
0028                 73     _close procedure
                     74       entry
0028 C904            75 	ldb	rl1, #4
002A E80B            76 	jr	system
002C                 77     end _close
                     78  
002C                 79     _lseek procedure
                     80       entry
002C C905            81 	ldb	rl1, #5
002E E809            82 	jr	system
0030                 83     end _lseek
                     84  
0030                 85     _loadit procedure
                     86       entry
0030 C906            87 	ldb	rl1, #6
0032 E807            88 	jr	system
0034                 89     end _loadit
                     90  
0034                 91     _getchar procedure
                     92       entry
0034 C907            93 	ldb	rl1, #7
0036 E805            94 	jr	system
0038                 95     end _getchar
                     96  
0038                 97     _putchar procedure
                     98       entry
0038 C908            99 	ldb	rl1, #8
003A E803           100 	jr	system
003C                101     end _putchar
                    102  
003C                103     _getc procedure
                    104       entry
003C C909           105 	ldb	rl1, #9
003E E801           106 	jr	system
0040                107     end _getc
                    108  
0040                109     _getw procedure
                    110       entry
0040 C90A           111 	ldb	rl1, #10
0042                112     end _getw
                    113  
                    114   internal
                    115  
0042                116     system procedure
                    117       entry
0042 2100  C000     118 	ld	r0, #%C000
0046 7D0A           119 	ldctl	FCW, r0
                    120 !$segmented!
0048 5F00           121 	wval	%5F00		!call <3F>%8002!
004A BF00           122 	wval	%BF00
004C 8002           123 	wval	%8002
004E 2100  5800     124 	ld	r0, #%5800
0052 7D0A           125 	ldctl	FCW, r0
                    126 !nonsegmented!
0054 9E08           127 	ret
0056                128     end system
                    129 
                    130 end sa_function_s

   0 errors
Assembly complete
