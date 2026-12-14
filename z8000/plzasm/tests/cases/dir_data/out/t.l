

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SECTION d1
                      3 GLOBAL
0000 0001             4   a WORD := 1
                      5 $ABS %200
0200 0002             6   b WORD := 2
             **** ERROR    8
                      7 $REL
                      8 $SDEFAULT
                      9   c WORD := 3
             **** ERROR   62
                     10 $IF 0 $THEN
                     11   d WORD
                     12 $ELSE
                     13   e WORD
             **** ERROR   62
                     14 $FI
0000                 15 $EVEN
                     16   f BYTE
             **** ERROR   62
                     17 $LISTOFF
  18   g BYTE
             **** ERROR   62
                     19 $LISTON
                     20   h WORD
             **** ERROR   62
                     21 tproc PROCEDURE
                     22 ENTRY
0000 6105  0000'     23   ld r5,a
             **** ERROR   62
0004 6105  0200      24   ld r5,b
0008 6105  0000*     25   ld r5,e
000C 9E08            26   ret
                     27 END tproc
                     28 END t

   7 errors
Assembly complete
