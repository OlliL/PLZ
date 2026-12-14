

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
                      6 	IF r1
0000 4B01             7 	CASE 0 THEN
             **** ERROR   92
0002 EE4F  
                      8 	IF r2
0004 4B02             9 	CASE 1 THEN
             **** ERROR   92
0006 EE4D  
                     10 	IF r3
0008 4B03            11 	CASE 2 THEN
             **** ERROR   92
000A EE4B  
                     12 	IF r4
000C 4B04            13 	CASE 3 THEN
             **** ERROR   92
000E EE49  
                     14 	IF r5
0010 4B05            15 	CASE 4 THEN
             **** ERROR   92
0012 EE47  
                     16 	IF r6
0014 4B06            17 	CASE 5 THEN
             **** ERROR   92
0016 EE45  
                     18 	IF r7
0018 4B07            19 	CASE 6 THEN
             **** ERROR   92
001A EE43  
                     20 	IF r8
001C 4B08            21 	CASE 7 THEN
             **** ERROR   92
001E EE41  
                     22 	IF r9
0020 4B09            23 	CASE 8 THEN
             **** ERROR   92
0022 EE3F  
                     24 	IF r10
0024 4B0A            25 	CASE 9 THEN
             **** ERROR   92
0026 EE3D  
                     26 	IF r11
0028 4B0B            27 	CASE 10 THEN
             **** ERROR   92
002A EE3B  
                     28 	IF r12
002C 4B0C            29 	CASE 11 THEN
             **** ERROR   92
002E EE39  
                     30 	IF r13
0030 4B0D            31 	CASE 12 THEN
             **** ERROR   92
0032 EE37  
                     32 	IF r14
0034 4B0E            33 	CASE 13 THEN
             **** ERROR   92
0036 EE35  
                     34 	IF r1
0038 4B01            35 	CASE 14 THEN
             **** ERROR   92
003A EE33  
                     36 	IF r2
003C 4B02            37 	CASE 15 THEN
             **** ERROR   92
003E EE31  
                     38 	IF r3
0040 4B03            39 	CASE 16 THEN
             **** ERROR   92
0042 EE2F  
                     40 	IF r4
0044 4B04            41 	CASE 17 THEN
             **** ERROR   92
0046 EE2D  
                     42 	IF r5
0048 4B05            43 	CASE 18 THEN
             **** ERROR   92
004A EE2B  
                     44 	IF r6
004C 4B06            45 	CASE 19 THEN
             **** ERROR   92
004E EE29  
0050 8D07            46 	nop
                     47 	FI
                     48 	FI
                     49 	FI
                     50 	FI
                     51 	FI
                     52 	FI
                     53 	FI
                     54 	FI
                     55 	FI
                     56 	FI
                     57 	FI
                     58 	FI
                     59 	FI
                     60 	FI
                     61 	FI
                     62 	FI
                     63 	FI
                     64 	FI
                     65 	FI
                     66 	FI
00A2                 67 END tproc
                     68 END t

  20 errors
Assembly complete
