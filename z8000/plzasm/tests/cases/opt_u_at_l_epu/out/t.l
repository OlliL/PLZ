

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	fadd f0,f1
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
                      6 	fld f2,@r3
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
                      7 	fldctl fflags,r4
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
                      8 	fcp f0,f1
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
                      9 	fsqr f1,f2
             **** ERROR   91/0000
             **** ERROR   91/0000
             **** ERROR   91/0000
0000 9E08            10 	ret
0002                 11 END tproc
                     12 END t

  16 errors
Assembly complete
