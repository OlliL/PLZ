

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fputil.s	1.8 01/18/83 13:46:56 - 87wega3.2 !
                      2 
                      3 fputil module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _frexp procedure
                      9       entry
0000 8F30  8003      10 	fldd	r0,f3
0004 A104            11 	ld	r4,r0
0006 B349  FFFC      12 	sra	r4,#4
000A 0704  07FF      13 	and	r4,#%07FF
000E 0304  03FE      14 	sub	r4,#%03FE
0012 2F64            15 	ld	@rr6,r4
0014 0700  800F      16 	and	r0,#%800F
0018 0500  3FE0      17 	or	r0,#%3FE0
001C 8F08  8003      18 	fldd	f0,r0
0020 9E08            19 	ret
0022                 20     end _frexp
                     21 
0022                 22     _ldexp procedure
                     23       entry
0022 B379  0004      24 	sla	r7,#4
0026 8F30  8003      25 	fldd	r0,f3
002A 8170            26 	add	r0,r7
002C 8F08  8003      27 	fldd	f0,r0
0030 9E08            28 	ret
0032                 29     end _ldexp
                     30 
0032                 31     _modf procedure
                     32       entry
0032 8E04  C642      33 	fsetmode	rz
0036 8E14  83D0      34 	fint	f1,f3
003A 8E04  C640      35 	fsetmode	rn
003E 0F6C  8103      36 	fldd	@rr6,f1
0042 8E34  4190      37 	fsub	f3,f1
0046 8E04  8380      38 	fabs	f0,f3
004A 9E08            39 	ret
004C                 40     end _modf
                     41 
004C                 42     _initfp procedure
                     43       entry
004C 9200            44 	subl	rr0,rr0
004E 8F48  C001      45 	fldctl	fflags,rr0
0052 8F58  C001      46 	fldctl	user,rr0
0056 9E08            47 	ret
0058                 48     end _initfp
                     49 
0058                 50     _floor procedure
                     51       entry
0058 8F50  C001      52 	fldctl	rr0,user
005C 8E04  C646      53 	fsetmode	rm
0060 E804            54 	jr	L1
0062                 55     end _floor
                     56 
0062                 57     _ceil procedure
                     58       entry
0062 8F50  C001      59 	fldctl	rr0,user
0066 8E04  C644      60 	fsetmode	rp
                     61 L1:
006A 8E04  83D0      62 	fint	f0,f3
006E 8F58  C001      63 	fldctl	user,rr0
0072 9E08            64 	ret
0074                 65     end _ceil
                     66 
0074                 67     _fabs procedure
                     68       entry
0074 8E04  8380      69 	fabs	f0,f3
0078 9E08            70 	ret
007A                 71     end _fabs
                     72 
007A                 73     _sqrt procedure
                     74       entry
007A 8E04  83C0      75 	fsqr	f0,f3
007E 9E08            76 	ret
0080                 77     end _sqrt
                     78 
                     79 end fputil

   0 errors
Assembly complete
