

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
                     10 	fldd	r0,f3
             **** ERROR   91
0000 A104            11 	ld	r4,r0
0002 B349  FFFC      12 	sra	r4,#4
0006 0704  07FF      13 	and	r4,#%07FF
000A 0304  03FE      14 	sub	r4,#%03FE
000E 2F64            15 	ld	@rr6,r4
0010 0700  800F      16 	and	r0,#%800F
0014 0500  3FE0      17 	or	r0,#%3FE0
                     18 	fldd	f0,r0
             **** ERROR   91
0018 9E08            19 	ret
001A                 20     end _frexp
                     21 
001A                 22     _ldexp procedure
                     23       entry
001A B379  0004      24 	sla	r7,#4
                     25 	fldd	r0,f3
             **** ERROR   91
001E 8170            26 	add	r0,r7
                     27 	fldd	f0,r0
             **** ERROR   91
0020 9E08            28 	ret
0022                 29     end _ldexp
                     30 
0022                 31     _modf procedure
                     32       entry
                     33 	fsetmode	rz
             **** ERROR   91
                     34 	fint	f1,f3
             **** ERROR   91
                     35 	fsetmode	rn
             **** ERROR   91
                     36 	fldd	@rr6,f1
             **** ERROR   91
                     37 	fsub	f3,f1
             **** ERROR   91
                     38 	fabs	f0,f3
             **** ERROR   91
0022 9E08            39 	ret
0024                 40     end _modf
                     41 
0024                 42     _initfp procedure
                     43       entry
0024 9200            44 	subl	rr0,rr0
                     45 	fldctl	fflags,rr0
             **** ERROR   91
                     46 	fldctl	user,rr0
             **** ERROR   91
0026 9E08            47 	ret
0028                 48     end _initfp
                     49 
0028                 50     _floor procedure
                     51       entry
                     52 	fldctl	rr0,user
             **** ERROR   91
                     53 	fsetmode	rm
             **** ERROR   91
0028 E800            54 	jr	L1
002A                 55     end _floor
                     56 
002A                 57     _ceil procedure
                     58       entry
                     59 	fldctl	rr0,user
             **** ERROR   91
                     60 	fsetmode	rp
             **** ERROR   91
                     61 L1:
                     62 	fint	f0,f3
             **** ERROR   91
                     63 	fldctl	user,rr0
             **** ERROR   91
002A 9E08            64 	ret
002C                 65     end _ceil
                     66 
002C                 67     _fabs procedure
                     68       entry
                     69 	fabs	f0,f3
             **** ERROR   91
002C 9E08            70 	ret
002E                 71     end _fabs
                     72 
002E                 73     _sqrt procedure
                     74       entry
                     75 	fsqr	f0,f3
             **** ERROR   91
002E 9E08            76 	ret
0030                 77     end _sqrt
                     78 
                     79 end fputil

  20 errors
Assembly complete
