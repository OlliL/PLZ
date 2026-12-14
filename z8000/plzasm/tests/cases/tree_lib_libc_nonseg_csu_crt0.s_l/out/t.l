

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] crt0.s		Rev : 3.2	09/12/83 00:05:03 !
                      2 
                      3 crt0 module
                      4 
                      5 internal
0000                  6 foo		word
                      7 
                      8 external
                      9 _environ	word
                     10 __callex	procedure
                     11 _exit		procedure
                     12 _main		procedure
                     13 
                     14 global
                     15 
0000                 16 start procedure
                     17 	entry
0000 21F7            18 		ld	r7,@r15
0002 76F6  0002      19 		lda	r6,%0000+2(r15)
0006 2162            20 		ld	r2,@r6
0008 4D28  FFFE      21 		clr	%0000-2(r2)
000C A165            22 		ld	r5,r6
000E 9200            23 		subl	rr0,rr0
0010 BB54  0106      24 		cpir	r0,@r5,r1,eq
0014 8B25            25 		cp	r5,r2
0016 E701            26 		jr	ult,_foo
0018 AB51            27 		dec	r5,#2
                     28 _foo:
001A 6F05  0000*     29 		ld	_environ,r5
001E 5F00  0000*     30 		call	_main
0022 A127            31 		ld	r7,r2
0024 5F00  0000*     32 		call	__callex
0028 7F01            33 		sc	#1
002A                 34 end start
                     35 end crt0

   0 errors
Assembly complete
