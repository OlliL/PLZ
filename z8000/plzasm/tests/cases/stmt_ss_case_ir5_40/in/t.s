t MODULE
$SEGMENTED
CONSTANT
K := 7
GLOBAL
tproc PROCEDURE
ENTRY
	IF @r5
	CASE 0 THEN
	  inc r3,#1
	CASE 1 THEN
	  inc r3,#2
	CASE 2 THEN
	  inc r3,#3
	CASE 3 THEN
	  inc r3,#4
	CASE 4 THEN
	  inc r3,#5
	CASE 5 THEN
	  inc r3,#6
	CASE 6 THEN
	  inc r3,#7
	CASE 7 THEN
	  inc r3,#8
	CASE 8 THEN
	  inc r3,#9
	CASE 9 THEN
	  inc r3,#10
	CASE 10 THEN
	  inc r3,#11
	CASE 11 THEN
	  inc r3,#12
	CASE 12 THEN
	  inc r3,#13
	CASE 13 THEN
	  inc r3,#14
	CASE 14 THEN
	  inc r3,#15
	CASE 15 THEN
	  inc r3,#16
	CASE 16 THEN
	  inc r3,#1
	CASE 17 THEN
	  inc r3,#2
	CASE 18 THEN
	  inc r3,#3
	CASE 19 THEN
	  inc r3,#4
	CASE 20 THEN
	  inc r3,#5
	CASE 21 THEN
	  inc r3,#6
	CASE 22 THEN
	  inc r3,#7
	CASE 23 THEN
	  inc r3,#8
	CASE 24 THEN
	  inc r3,#9
	CASE 25 THEN
	  inc r3,#10
	CASE 26 THEN
	  inc r3,#11
	CASE 27 THEN
	  inc r3,#12
	CASE 28 THEN
	  inc r3,#13
	CASE 29 THEN
	  inc r3,#14
	CASE 30 THEN
	  inc r3,#15
	CASE 31 THEN
	  inc r3,#16
	CASE 32 THEN
	  inc r3,#1
	CASE 33 THEN
	  inc r3,#2
	CASE 34 THEN
	  inc r3,#3
	CASE 35 THEN
	  inc r3,#4
	CASE 36 THEN
	  inc r3,#5
	CASE 37 THEN
	  inc r3,#6
	CASE 38 THEN
	  inc r3,#7
	CASE 39 THEN
	  inc r3,#8
	CASE 1000 2000 %FFFF THEN
	  nop
	CASE K K+1 THEN
	  nop
	ELSE
	  dec r3
	FI
END tproc
END t
