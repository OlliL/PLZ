

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
0000 8E04  4180       5 	fadd f0,f1
0004 0F34  8204       6 	fld f2,@r3
0008 FFFF  FFFF       7 	fldctl fflags,r4
             **** ERROR   91
000C 8E04  4110       8 	fcp f0,f1
0010 8E14  82C0       9 	fsqr f1,f2
0014 9E08            10 	ret
0016                 11 END tproc
                     12 END t

   1 error 
Assembly complete
