

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! endres.s: /bin/as 0x2c36..0x2c6a (PLZ/ASM): 52 zero bytes in the code behind the resident part (the overlays
                      2   start at 0x2c6a); $SECTION puts the array into the code section. !
                      3 
                      4 endres MODULE
                      5 $SECTION endres_p
                      6 INTERNAL
0000                  7 pad ARRAY [52 BYTE]
                      8 END endres

   0 errors
Assembly complete
