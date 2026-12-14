

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ptrace.s	2.1  09/12/83 11:42:55 - 87wega3.2 !
                      2 
                      3 ptrace module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9     _errno	word
                     10 
                     11   global
0000                 12     _ptrace procedure
                     13       entry
0000 A170            14 	ld	r0,r7
0002 A161            15 	ld	r1,r6
0004 A152            16 	ld	r2,r5
0006 A143            17 	ld	r3,r4
0008 8944            18 	xor	r4,r4
000A 6F04  0000      19 	ld	_errno,r4
000E 0000* 
0010 7F1A            20 	sc	#26
0012 A142            21 	ld	r2,r4
0014 9E0F            22 	ret	nc
0016 5E08  0000      23 	jp	cerror
001A 0000* 
001C                 24     end _ptrace
                     25 end ptrace

   0 errors
Assembly complete
