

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
                     23 sa_inout_s module
                     24  
                     25 $nonsegmented
                     26 
                     27 
                     28 !*--------------------------------------------------------*!
                     29 !*
                     30  * Realisierung von in und out Befehlen fuer C
                     31  *!
                     32 !*--------------------------------------------------------*!
                     33 
                     34   global
                     35  
0000                 36     _otirb !@r7, @r6, r5! procedure
                     37       entry
0000 3A62  0570      38 	otirb	@r7, @r6, r5
0004 9E08            39 	ret	
0006                 40     end _otirb
                     41 
0006                 42     _outb !@r7, rl6! procedure
                     43       entry
0006 3E7E            44 	outb	@r7, rl6
0008 9E08            45 	ret	
000A                 46     end _outb
                     47 
000A                 48     _inb !rl2, @r7! procedure
                     49       entry
000A 3C7A            50 	inb	rl2, @r7
000C 8822            51 	xorb	rh2, rh2
000E 9E08            52 	ret	
0010                 53     end _inb
                     54 
0010                 55     _out !@r7, r6! procedure
                     56       entry
0010 3F76            57 	out	@r7, r6
0012 9E08            58 	ret	
0014                 59     end _out
                     60 
0014                 61     _in !r2, @r7! procedure
                     62       entry
0014 3D72            63 	in	r2, @r7
0016 9E08            64 	ret	
0018                 65     end _in
                     66 
                     67 end sa_inout_s

   0 errors
Assembly complete
