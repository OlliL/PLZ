t MODULE
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
GLOBAL
tproc PROCEDURE
ENTRY
back:
  ld r5,-0
  ld r5,-1
  ld r5,-5
  ld r5,--5
  ld r5,-%7F
  ld r5,-%FF
  ld r5,-%7FFF
  ld r5,-%FFFF
  ld r5,-%8000
  ld r5,-%12345678
  ld r5,-%FFFFFFFF
  ld r5,-'A'
  ld r5,-'AB'
  ld r5,-K
  ld r5,-KN
  ld r5,-SIZEOF REC
  ld r5,-back
  ld r5,-fwd
  ld r5,-xdat
  ld r5,-other
  ld r5,-33
  ld r5,-16
  ld r5,-32
  ld r5,+0
  ld r5,+1
  ld r5,+5
  ld r5,+-5
  ld r5,+%7F
  ld r5,+%FF
  ld r5,+%7FFF
  ld r5,+%FFFF
  ld r5,+%8000
  ld r5,+%12345678
  ld r5,+%FFFFFFFF
  ld r5,+'A'
  ld r5,+'AB'
  ld r5,+K
  ld r5,+KN
  ld r5,+SIZEOF REC
  ld r5,+back
  ld r5,+fwd
  ld r5,+xdat
  ld r5,+other
  ld r5,+33
  ld r5,+16
  ld r5,+32
  ld r5,LNOT 0
  ld r5,LNOT 1
  ld r5,LNOT 5
  ld r5,LNOT -5
  ld r5,LNOT %7F
  ld r5,LNOT %FF
  ld r5,LNOT %7FFF
  ld r5,LNOT %FFFF
  ld r5,LNOT %8000
  ld r5,LNOT %12345678
  ld r5,LNOT %FFFFFFFF
  ld r5,LNOT 'A'
  ld r5,LNOT 'AB'
  ld r5,LNOT K
  ld r5,LNOT KN
  ld r5,LNOT SIZEOF REC
  ld r5,LNOT back
  ld r5,LNOT fwd
  ld r5,LNOT xdat
  ld r5,LNOT other
  ld r5,LNOT 33
  ld r5,LNOT 16
  ld r5,LNOT 32
  ld r5,- -0
  ld r5,- -1
  ld r5,- -5
  ld r5,- --5
  ld r5,- -%7F
  ld r5,- -%FF
  ld r5,- -%7FFF
  ld r5,- -%FFFF
  ld r5,- -%8000
  ld r5,- -%12345678
  ld r5,- -%FFFFFFFF
  ld r5,- -'A'
  ld r5,- -'AB'
  ld r5,- -K
  ld r5,- -KN
  ld r5,- -SIZEOF REC
  ld r5,- -back
  ld r5,- -fwd
  ld r5,- -xdat
  ld r5,- -other
  ld r5,- -33
  ld r5,- -16
  ld r5,- -32
  ld r5,LNOT LNOT 0
  ld r5,LNOT LNOT 1
  ld r5,LNOT LNOT 5
  ld r5,LNOT LNOT -5
  ld r5,LNOT LNOT %7F
  ld r5,LNOT LNOT %FF
  ld r5,LNOT LNOT %7FFF
  ld r5,LNOT LNOT %FFFF
  ld r5,LNOT LNOT %8000
  ld r5,LNOT LNOT %12345678
  ld r5,LNOT LNOT %FFFFFFFF
  ld r5,LNOT LNOT 'A'
  ld r5,LNOT LNOT 'AB'
  ld r5,LNOT LNOT K
  ld r5,LNOT LNOT KN
  ld r5,LNOT LNOT SIZEOF REC
  ld r5,LNOT LNOT back
  ld r5,LNOT LNOT fwd
  ld r5,LNOT LNOT xdat
  ld r5,LNOT LNOT other
  ld r5,LNOT LNOT 33
  ld r5,LNOT LNOT 16
  ld r5,LNOT LNOT 32
  ld r5,-(0)
  ld r5,-(1)
  ld r5,-(5)
  ld r5,-(-5)
  ld r5,-(%7F)
  ld r5,-(%FF)
  ld r5,-(%7FFF)
  ld r5,-(%FFFF)
  ld r5,-(%8000)
  ld r5,-(%12345678)
  ld r5,-(%FFFFFFFF)
  ld r5,-('A')
  ld r5,-('AB')
  ld r5,-(K)
  ld r5,-(KN)
  ld r5,-(SIZEOF REC)
  ld r5,-(back)
  ld r5,-(fwd)
  ld r5,-(xdat)
  ld r5,-(other)
  ld r5,-(33)
  ld r5,-(16)
  ld r5,-(32)
fwd:
  ret
END tproc
END t
