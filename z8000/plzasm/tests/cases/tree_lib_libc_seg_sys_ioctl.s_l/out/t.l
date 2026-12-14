

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ioctl.s	2.1  09/12/83 11:41:45 - 87wega3.2 !
                      2 
                      3 ioctl module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _ioctl procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 9442            15 	ldl	rr2,rr4
0006 1404  0000      16 	ldl	rr4,#%00000000
000A 0000  
000C 7F36            17 	sc	#54
000E A142            18 	ld	r2,r4
0010 9E0F            19 	ret	nc
0012 5E08  0000      20 	jp	cerror
0016 0000* 
0018                 21     end _ioctl
                     22 end ioctl

   0 errors
Assembly complete
