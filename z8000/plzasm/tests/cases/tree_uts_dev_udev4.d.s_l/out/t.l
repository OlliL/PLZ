

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 !******************************************************************************
                      2 *******************************************************************************
                      3  
                      4 	W E G A - Quelle	(C) ZFT/KEAW Abt. Basissoftware - 1985
                      5  
                      6 	KERN 3.2	Modul:	udev4.d.s
                      7  
                      8 	Bearbeiter:	P. Hoge
                      9 	Datum:		$D$
                     10 	Version:	$R$
                     11  
                     12 *******************************************************************************
                     13  
                     14 	dummy udev4 - device Treiber
                     15  
                     16 	zur Erfuellung der Referenzen im Kern, wenn kein udev4 vorhanden.
                     17 	Der dummy Treiber wurde extra in Assembler geschrieben, um
                     18 	kuerzesten Code zu sichern.
                     19  
                     20 	Einbinden in LIB2:
                     21 	as -u -o udev4.o udev4.d.s
                     22 	ar r LIB2 udev4.o
                     23 	rm udev4.o
                     24 	(cp LIB2 /usr/sys/dev/LIB2)
                     25  
                     26 	(Bitte nicht udev4.c fuer LIB2 verwenden)
                     27  
                     28 *******************************************************************************
                     29 ******************************************************************************!
                     30  
                     31 
                     32  
                     33 udev4_s module
                     34 
                     35 $segmented
                     36 
                     37   global
                     38  
0000                 39     _usr4int procedure
                     40       entry
0000 5E08  0000      41 	jp	_unexint
0004 0000* 
0006                 42     end _usr4int
                     43 
0006                 44     _usr4ope procedure
                     45       entry
0006                 46     end _usr4ope
                     47 
0006                 48     _usr4clo procedure
                     49       entry
0006                 50     end _usr4clo
                     51 
0006                 52     _usr4str procedure
                     53       entry
0006                 54     end _usr4str
                     55 
0006                 56     _u4open procedure
                     57       entry
0006                 58     end _u4open
                     59 
0006                 60     _u4close procedure
                     61       entry
0006                 62     end _u4close
                     63 
0006                 64     _u4read procedure
                     65       entry
0006                 66     end _u4read
                     67 
0006                 68     _u4write procedure
                     69       entry
0006                 70     end _u4write
                     71 
0006                 72     _u4ioctl procedure
                     73       entry
0006 4C05  0000      74 	ldb	_u+%15, #19	!u.u_error = ENODEV!
000A 0015* 1313  
000E 9E08            75 	ret	
0010                 76     end _u4ioctl
                     77 
                     78 end udev4_s

   0 errors
Assembly complete
