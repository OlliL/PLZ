

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 pm MODULE
                      2 GLOBAL
0000                  3  x_q WORD
                      4 INTERNAL
                      5  x_p PROCEDURE
                      6  LOCAL
0002                  7   x_q BYTE
0004                  8   x_q WORD
             **** ERROR   99
0006                  9   x_g WORD
0000                 10  ENTRY
0000 6101  0006'     11   ld r1,x_g
0004                 12  END x_p
             **** ERROR  255/0000
                     13  x_s PROCEDURE
                     14  LOCAL
0008                 15   x_g BYTE
0004                 16  ENTRY
0004 6009  0008'     17   ldb rl1,x_g
0008                 18  END x_s
                     19 END pm

   2 errors
Assembly complete
