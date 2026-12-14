t MODULE
GLOBAL
tproc PROCEDURE
ENTRY
	fadd f0,f1
	fld f2,@r3
	fldctl fflags,r4
	fcp f0,f1
	fsqr f1,f2
	ret
END tproc
END t
