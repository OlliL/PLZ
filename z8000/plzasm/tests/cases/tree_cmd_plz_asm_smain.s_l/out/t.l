

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! smain.s: /bin/as 0x0036..0x0052 (PLZ/ASM; u8as: smain.o). _main is called by the start-up (crt0 kind zilog); in an
                      2   overlay (_inovl set) the arguments are cleared. !
                      3 
                      4 smain MODULE
                      5 
                      6 EXTERNAL
                      7 _exit PROCEDURE
                      8 _pmain PROCEDURE
                      9 _inovl BYTE
                     10 
                     11 GLOBAL
0000                 12 _main PROCEDURE
                     13 ENTRY
0000 4C01  0000*     14 	cpb _inovl,#0
0004 0000  
0006 E604            15 	IF NE THEN
0008 2107  0000      16 		ld r7,#0
000C 2106  0000      17 		ld r6,#0
                     18 	FI
0010 5F00  0000*     19 	call _pmain
0014 A127            20 	ld r7,r2
0016 5F00  0000*     21 	call _exit
001A 7F01            22 	sc #1
001C                 23 END _main
                     24 
                     25 END smain

   0 errors
Assembly complete
