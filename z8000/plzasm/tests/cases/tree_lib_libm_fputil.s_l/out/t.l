

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fputil.s	1.8 01/18/83 13:46:56 - 87wega3.2 !
                      2 
                      3 fputil module
                      4 
                      5   global
0000                  6     _frexp procedure
                      7       entry
                      8 	fldd	r0,f3
             **** ERROR   91
0000 A104             9 	ld	r4,r0
0002 B349  FFFC      10 	sra	r4,#4
0006 0704  07FF      11 	and	r4,#%07FF
000A 0304  03FE      12 	sub	r4,#%03FE
000E 2F74            13 	ld	@r7,r4
0010 0700  800F      14 	and	r0,#%800F
0014 0500  3FE0      15 	or	r0,#%3FE0
                     16 	fldd	f0,r0
             **** ERROR   91
0018 9E08            17 	ret
001A                 18     end _frexp
                     19 
001A                 20     _ldexp procedure
                     21       entry
001A B379  0004      22 	sla	r7,#4
                     23 	fldd	r0,f3
             **** ERROR   91
001E 8170            24 	add	r0,r7
                     25 	fldd	f0,r0
             **** ERROR   91
0020 9E08            26 	ret
0022                 27     end _ldexp
                     28 
0022                 29     _modf procedure
                     30       entry
                     31 	fsetmode	rz
             **** ERROR   91
                     32 	fint	f1,f3
             **** ERROR   91
                     33 	fsetmode	rn
             **** ERROR   91
                     34 	fldd	@r7,f1
             **** ERROR   91
                     35 	fsub	f3,f1
             **** ERROR   91
                     36 	fabs	f0,f3
             **** ERROR   91
0022 9E08            37 	ret
0024                 38     end _modf
                     39 
0024                 40     _initfp procedure
                     41       entry
0024 9200            42 	subl	rr0,rr0
                     43 	fldctl	fflags,rr0
             **** ERROR   91
                     44 	fldctl	user,rr0
             **** ERROR   91
0026 9E08            45 	ret
0028                 46     end _initfp
                     47 
0028                 48     _floor procedure
                     49       entry
                     50 	fldctl	rr0,user
             **** ERROR   91
                     51 	fsetmode	rm
             **** ERROR   91
0028 E800            52 	jr	L1
002A                 53     end _floor
                     54 
002A                 55     _ceil procedure
                     56       entry
                     57 	fldctl	rr0,user
             **** ERROR   91
                     58 	fsetmode	rp
             **** ERROR   91
                     59 L1:
                     60 	fint	f0,f3
             **** ERROR   91
                     61 	fldctl	user,rr0
             **** ERROR   91
002A 9E08            62 	ret
002C                 63     end _ceil
                     64 
002C                 65     _fabs procedure
                     66       entry
                     67 	fabs	f0,f3
             **** ERROR   91
002C 9E08            68 	ret
002E                 69     end _fabs
                     70 
002E                 71     _sqrt procedure
                     72       entry
                     73 	fsqr	f0,f3
             **** ERROR   91
002E 9E08            74 	ret
0030                 75     end _sqrt
                     76 
                     77 end fputil

  20 errors
Assembly complete
