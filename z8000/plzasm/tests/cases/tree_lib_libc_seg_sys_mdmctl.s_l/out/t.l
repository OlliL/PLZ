

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] mdmctl.s	2.2  09/12/83 11:42:19 - 87wega3.2 !
                      2 
                      3 mdmctl module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _mdmctl procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A141            14 	ld	r1,r4
0004 A152            15 	ld	r2,r5
0006 7F3E            16 	sc	#62
0008 9E0F            17 	ret	nc
000A 5E08  0000      18 	jp	cerror
000E 0000* 
0010                 19     end _mdmctl
                     20 end mdmctl

   0 errors
Assembly complete
