t MODULE
CONSTANT
K := 7
EXTERNAL
ext WORD
GLOBAL
tproc PROCEDURE
ENTRY
	$LISTOFF
	nop
	nop
	$LISTON
	nop
	$PAGE
	nop
	$TTY
	nop
	$BEX
	nop
END tproc
END t
