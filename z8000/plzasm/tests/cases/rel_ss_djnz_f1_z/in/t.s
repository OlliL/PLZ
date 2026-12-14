t MODULE
$SEGMENTED
GLOBAL
tproc PROCEDURE
ENTRY
	djnz r3,lab
	nop
	lab:
	ret
END tproc
END t
