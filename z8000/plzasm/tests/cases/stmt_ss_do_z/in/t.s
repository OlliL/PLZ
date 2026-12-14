t MODULE
$SEGMENTED
GLOBAL
tproc PROCEDURE
ENTRY
	outer: DO
	  inner: DO
	    IF z THEN EXIT FROM outer FI
	    IF c THEN REPEAT FROM outer FI
	    IF nc THEN EXIT FI
	    IF ov THEN REPEAT FI
	    EXIT FROM inner
	    REPEAT FROM inner
	  OD
	  EXIT
	OD
	DO
	OD
	DO
	  EXIT
	OD
	DO
	  REPEAT
	OD
END tproc
END t
