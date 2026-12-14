

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 EXTERNAL
                      3 xp PROCEDURE
                      4 GLOBAL
0000                  5 q1 PROCEDURE
                      6 ENTRY
0000 8D07             7 nop
0002 8D07             8 nop
0004 9E08             9 ret
0006                 10 END q1
0006                 11 tproc PROCEDURE
                     12 ENTRY
0006 8D07            13 back: nop
0008 2105  0000      14 ld r5,#SIZEOF q1
             **** ERROR  101
000C 2105  0000      15 ld r5,#SIZEOF tproc
             **** ERROR  101
0010 2105  0000      16 ld r5,#SIZEOF q2
             **** ERROR  101
0014 2105  0000      17 ld r5,#SIZEOF back
             **** ERROR  101
0018 2105  0000      18 ld r5,#SIZEOF fwd
             **** ERROR  101
001C 2105  0000      19 ld r5,#SIZEOF xp
             **** ERROR  101
0020 2105  0002      20 ld r5,#SIZEOF q1+2
             **** ERROR  101
0024 1404  0000      21 ldl rr4,#SIZEOF q2
             **** ERROR  101
0028 0000  FFFF  
002C FFFF  
002A 0000  0000      22 wval SIZEOF q1
0032 0000  0000  
0036 6135  0000      23 ld r5,SIZEOF q1(r3)
             **** ERROR  101
003A 9E08            24 fwd: ret
0032                 25 END tproc
0032                 26 q2 PROCEDURE
                     27 ENTRY
0032 8D07            28 nop
0034 9E08            29 ret
0036                 30 END q2
                     31 END t

   9 errors
Assembly complete
