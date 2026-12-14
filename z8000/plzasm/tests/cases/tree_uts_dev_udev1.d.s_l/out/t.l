

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	KERN 3.2	Modul:	udev1.d.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		$D$
                     10 	Version:	$R$
                     11  
                     12 *******************************************************************************
                     13  
                     14 	dummy udev1 - device Treiber
                     15  
                     16 	zur Erfuellung der Referenzen im Kern, wenn kein udev1 vorhanden.
                     17 	Der dummy Treiber wurde extra in Assembler geschrieben, um
                     18 	kuerzesten Code zu sichern.
                     19  
                     20 	Einbinden in LIB2:
                     21 	as -u -o udev1.o udev1.d.s
                     22 	ar r LIB2 udev1.o
                     23 	rm udev1.o
                     24 	(cp LIB2 /usr/sys/dev/LIB2)
                     25  
                     26 	(Bitte nicht udev1.c fuer LIB2 verwenden)
                     27  
                     28 *******************************************************************************
                     29 ******************************************************************************!
                     30  
                     31 
                     32  
                     33 udev1_s module
                     34 
                     35 $segmented
                     36 
                     37   global
                     38  
0000                 39     _usr1int procedure
                     40       entry
0000 5E08  0000      41 	jp	_unexint
0004 0000* 
0006                 42     end _usr1int
                     43 
0006                 44     _usr1ope procedure
                     45       entry
0006                 46     end _usr1ope
                     47 
0006                 48     _usr1clo procedure
                     49       entry
0006                 50     end _usr1clo
                     51 
0006                 52     _usr1str procedure
                     53       entry
0006                 54     end _usr1str
                     55 
0006                 56     _u1open procedure
                     57       entry
0006                 58     end _u1open
                     59 
0006                 60     _u1close procedure
                     61       entry
0006                 62     end _u1close
                     63 
0006                 64     _u1read procedure
                     65       entry
0006                 66     end _u1read
                     67 
0006                 68     _u1write procedure
                     69       entry
0006                 70     end _u1write
                     71 
0006                 72     _u1ioctl procedure
                     73       entry
0006 4C05  0000      74 	ldb	_u+%15, #19	!u.u_error = ENODEV!
000A 0015* 1313  
000E 9E08            75 	ret	
0010                 76     end _u1ioctl
                     77 
                     78 end udev1_s

   0 errors
Assembly complete
