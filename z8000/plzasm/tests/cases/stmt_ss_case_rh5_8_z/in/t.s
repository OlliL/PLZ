t MODULE
$SEGMENTED
CONSTANT
K := 7
GLOBAL
tproc PROCEDURE
ENTRY
	IF rh5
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
	CASE 1000 2000 %FFFF THEN
	  nop
	CASE K K+1 THEN
	  nop
	ELSE
	  dec r3
	FI
END tproc
END t
