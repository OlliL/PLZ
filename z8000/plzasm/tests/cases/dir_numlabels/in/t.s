t MODULE
CONSTANT
K := 7
EXTERNAL
ext WORD
GLOBAL
tproc PROCEDURE
ENTRY
	$1:
	jr $2
	$2:
	jr $1
	DO
	$3: nop
	OD
END tproc
END t
