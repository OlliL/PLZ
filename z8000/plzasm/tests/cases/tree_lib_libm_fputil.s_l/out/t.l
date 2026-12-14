

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fputil.s	1.8 01/18/83 13:46:56 - 87wega3.2 !
                      2 
                      3 fputil module
                      4 
                      5   global
0000                  6     _frexp procedure
                      7       entry
0000 8F30  8003       8 	fldd	r0,f3
0004 A104             9 	ld	r4,r0
0006 B349  FFFC      10 	sra	r4,#4
000A 0704  07FF      11 	and	r4,#%07FF
000E 0304  03FE      12 	sub	r4,#%03FE
0012 2F74            13 	ld	@r7,r4
0014 0700  800F      14 	and	r0,#%800F
0018 0500  3FE0      15 	or	r0,#%3FE0
001C 8F08  8003      16 	fldd	f0,r0
0020 9E08            17 	ret
0022                 18     end _frexp
                     19 
0022                 20     _ldexp procedure
                     21       entry
0022 B379  0004      22 	sla	r7,#4
0026 8F30  8003      23 	fldd	r0,f3
002A 8170            24 	add	r0,r7
002C 8F08  8003      25 	fldd	f0,r0
0030 9E08            26 	ret
0032                 27     end _ldexp
                     28 
0032                 29     _modf procedure
                     30       entry
0032 8E04  C642      31 	fsetmode	rz
0036 8E14  83D0      32 	fint	f1,f3
003A 8E04  C640      33 	fsetmode	rn
003E 0F7C  8103      34 	fldd	@r7,f1
0042 8E34  4190      35 	fsub	f3,f1
0046 8E04  8380      36 	fabs	f0,f3
004A 9E08            37 	ret
004C                 38     end _modf
                     39 
004C                 40     _initfp procedure
                     41       entry
004C 9200            42 	subl	rr0,rr0
004E 8F48  C001      43 	fldctl	fflags,rr0
0052 8F58  C001      44 	fldctl	user,rr0
0056 9E08            45 	ret
0058                 46     end _initfp
                     47 
0058                 48     _floor procedure
                     49       entry
0058 8F50  C001      50 	fldctl	rr0,user
005C 8E04  C646      51 	fsetmode	rm
0060 E804            52 	jr	L1
0062                 53     end _floor
                     54 
0062                 55     _ceil procedure
                     56       entry
0062 8F50  C001      57 	fldctl	rr0,user
0066 8E04  C644      58 	fsetmode	rp
                     59 L1:
006A 8E04  83D0      60 	fint	f0,f3
006E 8F58  C001      61 	fldctl	user,rr0
0072 9E08            62 	ret
0074                 63     end _ceil
                     64 
0074                 65     _fabs procedure
                     66       entry
0074 8E04  8380      67 	fabs	f0,f3
0078 9E08            68 	ret
007A                 69     end _fabs
                     70 
007A                 71     _sqrt procedure
                     72       entry
007A 8E04  83C0      73 	fsqr	f0,f3
007E 9E08            74 	ret
0080                 75     end _sqrt
                     76 
                     77 end fputil

   0 errors
Assembly complete
