t MODULE
GLOBAL
  dat WORD := 5
GLOBAL
tproc PROCEDURE
ENTRY
	ld r5,#1
	call undef
	ld r99,dat
	ret
END tproc
END t
