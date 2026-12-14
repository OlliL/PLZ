t MODULE
CONSTANT
K := 7
EXTERNAL
ext WORD
GLOBAL
tproc PROCEDURE
ENTRY
	bval 1
	$EVEN
	nop
	bval 1
	bval 2
	$EVEN
	nop
END tproc
END t
