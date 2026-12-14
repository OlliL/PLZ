

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! extlib.s: /bin/as 0x002a..0x0036 (PLZ/ASM; u8as: extlib.o). libref is never called: its calls make ld take creat,
                      2   getpid and unlink out of libc before the PLZ modules, which come behind libc in the link. !
                      3 
                      4 extlib MODULE
                      5 
                      6 EXTERNAL
                      7 _creat PROCEDURE
                      8 _getpid PROCEDURE
                      9 _unlink PROCEDURE
                     10 
                     11 GLOBAL
0000                 12 libref PROCEDURE
                     13 ENTRY
0000 5F00  0000*     14 	call _creat
0004 5F00  0000*     15 	call _getpid
0008 5F00  0000*     16 	call _unlink
000C                 17 END libref
                     18 
                     19 END extlib

   0 errors
Assembly complete
