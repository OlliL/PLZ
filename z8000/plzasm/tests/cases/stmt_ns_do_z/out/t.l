

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	outer: DO
                      6 	  inner: DO
0000 EE01             7 	    IF z THEN EXIT FROM outer FI
0002 E80B  
0004 EF01             8 	    IF c THEN REPEAT FROM outer FI
0006 E8FC  
0008 E701             9 	    IF nc THEN EXIT FI
000A E805  
000C EC01            10 	    IF ov THEN REPEAT FI
000E E8F8  
0010 E802            11 	    EXIT FROM inner
0012 E8F6            12 	    REPEAT FROM inner
0014 E8F5            13 	  OD
0016 E801            14 	  EXIT
0018 E8F3            15 	OD
                     16 	DO
001A E8FF            17 	OD
                     18 	DO
001C E801            19 	  EXIT
001E E8FE            20 	OD
                     21 	DO
0020 E8FF            22 	  REPEAT
0022 E8FE            23 	OD
0024                 24 END tproc
                     25 END t

   0 errors
Assembly complete
