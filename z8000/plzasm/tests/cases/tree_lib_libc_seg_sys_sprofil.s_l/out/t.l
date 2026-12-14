

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sprofil.s	1.1  08/17/83 15:23:42 - 87wega3.2 !
                      2 
                      3 sprofil module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _stkseg	procedure
                      9     cerror	procedure
                     10 
                     11   global
0000                 12     _sprofil procedure
                     13       entry
0000 A128            14 	ld	r8,r2
0002 61F9  0004*     15 	ld	r9,|_stkseg+4|(r15)
0006 A170            16 	ld	r0,r7
0008 A141            17 	ld	r1,r4
000A A152            18 	ld	r2,r5
000C A184            19 	ld	r4,r8
000E A195            20 	ld	r5,r9
0010 7F34            21 	sc	#%34
0012 A142            22 	ld	r2,r4
0014 5E07  0000      23 	jp	c,cerror
0018 0000* 
001A 9E08            24 	ret
001C                 25     end _sprofil
                     26 end sprofil

   0 errors
Assembly complete
