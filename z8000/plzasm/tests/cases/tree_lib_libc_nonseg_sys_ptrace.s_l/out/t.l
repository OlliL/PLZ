

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ptrace.s	2.1  09/12/83 11:42:55 - 87wega3.2 !
                      2 
                      3 ptrace module
                      4 
                      5   external
                      6     cerror	procedure
                      7     _errno	word
                      8 
                      9   global
0000                 10     _ptrace procedure
                     11       entry
0000 A170            12 	ld	r0,r7
0002 A161            13 	ld	r1,r6
0004 A152            14 	ld	r2,r5
0006 A143            15 	ld	r3,r4
0008 8944            16 	xor	r4,r4
000A 6F04  0000*     17 	ld	_errno,r4
000E 7F1A            18 	sc	#26
0010 A142            19 	ld	r2,r4
0012 9E0F            20 	ret	nc
0014 5E08  0000*     21 	jp	cerror
0018                 22     end _ptrace
                     23 end ptrace

   0 errors
Assembly complete
