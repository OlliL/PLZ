

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
                      6 	outer: DO
                      7 	  inner: DO
0000 EE01             8 	    IF z THEN EXIT FROM outer FI
0002 E80B  
0004 EF01             9 	    IF c THEN REPEAT FROM outer FI
0006 E8FC  
0008 E701            10 	    IF nc THEN EXIT FI
000A E805  
000C EC01            11 	    IF ov THEN REPEAT FI
000E E8F8  
0010 E802            12 	    EXIT FROM inner
0012 E8F6            13 	    REPEAT FROM inner
0014 E8F5            14 	  OD
0016 E801            15 	  EXIT
0018 E8F3            16 	OD
                     17 	DO
001A E8FF            18 	OD
                     19 	DO
001C E801            20 	  EXIT
001E E8FE            21 	OD
                     22 	DO
0020 E8FF            23 	  REPEAT
0022 E8FE            24 	OD
0024                 25 END tproc
                     26 END t

   0 errors
Assembly complete
