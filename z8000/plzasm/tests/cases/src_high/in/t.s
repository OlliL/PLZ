t MODULE
EXTERNAL
ext PROCEDURE
GLOBAL
  dat WORD := 5
GLOBAL
tproc PROCEDURE
ENTRY
	ld r5,#1 ! הצü !
	call ext
	ld r5,dat
	ret
END tproc
END t
