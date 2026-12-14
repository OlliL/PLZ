

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1988
                      5  
                      6 	KERN 3.2	Modul:	mt.d.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		29.7.88
                     10 	Version:	1.1
                     11  
                     12 *******************************************************************************
                     13  
                     14 	dummy Magnetband-Treiber
                     15  
                     16 	zur Erfuellung der Referenzen im Kern, wenn kein mt.c vorhanden.
                     17 	Der dummy Treiber wurde extra in Assembler geschrieben, um
                     18 	kuerzesten Code zu sichern.
                     19  
                     20 	Einbinden in LIB2:
                     21 	as -u -o mt.o mt.d.s
                     22 	ar r LIB2 mt.o
                     23 	rm mt.o
                     24 	(cp LIB2 /usr/sys/dev/LIB2)
                     25  
                     26 *******************************************************************************
                     27 ******************************************************************************!
                     28  
                     29 
                     30  
                     31 mt_s module
                     32 
                     33 $segmented
                     34 
                     35   global
                     36  
0000                 37     _mtint procedure
                     38       entry
0000 5E08  0000      39 	jp	_unexint
0004 0000* 
0006                 40     end _mtint
                     41 
0006                 42     _mtopen procedure
                     43       entry
0006                 44     end _mtopen
                     45 
0006                 46     _mtclose procedure
                     47       entry
0006                 48     end _mtclose
                     49 
0006                 50     _mtstrat procedure
                     51       entry
0006                 52     end _mtstrat
                     53 
0006                 54     _mtread procedure
                     55       entry
0006                 56     end _mtread
                     57 
0006                 58     _mtwrite procedure
                     59       entry
0006                 60     end _mtwrite
                     61 
0006                 62     _mtioctl procedure
                     63       entry
0006 4C05  0000      64 	ldb	_u+%15, #19	!u.u_error = ENODEV!
000A 0015* 1313  
000E 9E08            65 	ret	
0010                 66     end _mtioctl
                     67 
                     68 end mt_s

   0 errors
Assembly complete
