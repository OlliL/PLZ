t MODULE
CONSTANT
K := 7
EXTERNAL
ext WORD
GLOBAL
tproc PROCEDURE
ENTRY
	$ABS
	nop
	$ABS %100
	nop
	$REL
	nop
	$REL %20
	nop
	$ABS K
	nop
	$REL
END tproc
END t
