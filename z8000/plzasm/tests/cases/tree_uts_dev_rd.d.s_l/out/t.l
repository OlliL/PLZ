

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1988
                      5  
                      6 	KERN 3.2	Modul:	rd.d.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		29.7.88
                     10 	Version:	1.1
                     11  
                     12 *******************************************************************************
                     13  
                     14 	dummy RAM-Disk-Treiber
                     15  
                     16 	zur Erfuellung der Referenzen im Kern, wenn kein rd.c vorhanden.
                     17 	Der dummy Treiber wurde extra in Assembler geschrieben, um
                     18 	kuerzesten Code zu sichern.
                     19  
                     20 	Einbinden in LIB2:
                     21 	as -u -o rd.o rd.d.s
                     22 	ar r LIB2 rd.o
                     23 	rm rd.o
                     24 	(cp LIB2 /usr/sys/dev/LIB2)
                     25  
                     26 *******************************************************************************
                     27 ******************************************************************************!
                     28  
                     29 
                     30  
                     31 rd_s module
                     32 
                     33 $segmented
                     34 
                     35   global
                     36  
0000                 37     _rdint procedure
                     38       entry
0000 5E08  0000      39 	jp	_unexint
0004 0000* 
0006                 40     end _rdint
                     41 
0006                 42     _rdopen procedure
                     43       entry
0006                 44     end _rdopen
                     45 
0006                 46     _rdclose procedure
                     47       entry
0006                 48     end _rdclose
                     49 
0006                 50     _rdstrat procedure
                     51       entry
0006                 52     end _rdstrat
                     53 
0006                 54     _rdread procedure
                     55       entry
0006                 56     end _rdread
                     57 
0006                 58     _rdwrite procedure
                     59       entry
0006 4C05  0000      60 	ldb	_u+%15, #19	!u.u_error = ENODEV!
000A 0015* 1313  
000E 9E08            61 	ret	
0010                 62     end _rdwrite
                     63 
                     64 end rd_s

   0 errors
Assembly complete
