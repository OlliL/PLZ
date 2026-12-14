t MODULE
$SEGMENTED
GLOBAL
tproc PROCEDURE
ENTRY
	IF f THEN
	  inc r3
	FI
	IF f THEN
	  inc r3
	ELSE
	  dec r3
	FI
	IF t THEN
	  inc r3
	FI
	IF t THEN
	  inc r3
	ELSE
	  dec r3
	FI
END tproc
END t
