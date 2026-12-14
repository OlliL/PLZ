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
  wval 0 <> 0
  wval 0 <> 1
  wval 0 <> 5
  wval 0 <> -5
  wval 0 <> %7F
  wval 0 <> %FF
  wval 0 <> %7FFF
  wval 0 <> %FFFF
  wval 0 <> %8000
  wval 0 <> %12345678
  wval 0 <> %FFFFFFFF
  wval 0 <> 'A'
  wval 0 <> 'AB'
  wval 0 <> K
  wval 0 <> KN
  wval 0 <> SIZEOF REC
  wval 0 <> back
  wval 0 <> fwd
  wval 0 <> xdat
  wval 0 <> other
  wval 0 <> 33
  wval 0 <> 16
  wval 0 <> 32
  wval 1 <> 0
  wval 1 <> 1
  wval 1 <> 5
  wval 1 <> -5
  wval 1 <> %7F
  wval 1 <> %FF
  wval 1 <> %7FFF
  wval 1 <> %FFFF
  wval 1 <> %8000
  wval 1 <> %12345678
  wval 1 <> %FFFFFFFF
  wval 1 <> 'A'
  wval 1 <> 'AB'
  wval 1 <> K
  wval 1 <> KN
  wval 1 <> SIZEOF REC
  wval 1 <> back
  wval 1 <> fwd
  wval 1 <> xdat
  wval 1 <> other
  wval 1 <> 33
  wval 1 <> 16
  wval 1 <> 32
  wval 5 <> 0
  wval 5 <> 1
  wval 5 <> 5
  wval 5 <> -5
  wval 5 <> %7F
  wval 5 <> %FF
  wval 5 <> %7FFF
  wval 5 <> %FFFF
  wval 5 <> %8000
  wval 5 <> %12345678
  wval 5 <> %FFFFFFFF
  wval 5 <> 'A'
  wval 5 <> 'AB'
  wval 5 <> K
  wval 5 <> KN
  wval 5 <> SIZEOF REC
  wval 5 <> back
  wval 5 <> fwd
  wval 5 <> xdat
  wval 5 <> other
  wval 5 <> 33
  wval 5 <> 16
  wval 5 <> 32
  wval -5 <> 0
  wval -5 <> 1
  wval -5 <> 5
  wval -5 <> -5
  wval -5 <> %7F
  wval -5 <> %FF
  wval -5 <> %7FFF
  wval -5 <> %FFFF
  wval -5 <> %8000
  wval -5 <> %12345678
  wval -5 <> %FFFFFFFF
  wval -5 <> 'A'
  wval -5 <> 'AB'
  wval -5 <> K
  wval -5 <> KN
  wval -5 <> SIZEOF REC
  wval -5 <> back
  wval -5 <> fwd
  wval -5 <> xdat
  wval -5 <> other
  wval -5 <> 33
  wval -5 <> 16
  wval -5 <> 32
  wval %7F <> 0
  wval %7F <> 1
  wval %7F <> 5
  wval %7F <> -5
  wval %7F <> %7F
  wval %7F <> %FF
  wval %7F <> %7FFF
  wval %7F <> %FFFF
  wval %7F <> %8000
  wval %7F <> %12345678
  wval %7F <> %FFFFFFFF
  wval %7F <> 'A'
  wval %7F <> 'AB'
  wval %7F <> K
  wval %7F <> KN
  wval %7F <> SIZEOF REC
  wval %7F <> back
  wval %7F <> fwd
  wval %7F <> xdat
  wval %7F <> other
  wval %7F <> 33
  wval %7F <> 16
  wval %7F <> 32
  wval %FF <> 0
  wval %FF <> 1
  wval %FF <> 5
  wval %FF <> -5
  wval %FF <> %7F
  wval %FF <> %FF
  wval %FF <> %7FFF
  wval %FF <> %FFFF
  wval %FF <> %8000
  wval %FF <> %12345678
  wval %FF <> %FFFFFFFF
  wval %FF <> 'A'
  wval %FF <> 'AB'
  wval %FF <> K
  wval %FF <> KN
  wval %FF <> SIZEOF REC
  wval %FF <> back
  wval %FF <> fwd
  wval %FF <> xdat
  wval %FF <> other
  wval %FF <> 33
  wval %FF <> 16
  wval %FF <> 32
  wval %7FFF <> 0
  wval %7FFF <> 1
  wval %7FFF <> 5
  wval %7FFF <> -5
  wval %7FFF <> %7F
  wval %7FFF <> %FF
  wval %7FFF <> %7FFF
  wval %7FFF <> %FFFF
  wval %7FFF <> %8000
  wval %7FFF <> %12345678
  wval %7FFF <> %FFFFFFFF
  wval %7FFF <> 'A'
  wval %7FFF <> 'AB'
  wval %7FFF <> K
  wval %7FFF <> KN
  wval %7FFF <> SIZEOF REC
  wval %7FFF <> back
  wval %7FFF <> fwd
  wval %7FFF <> xdat
  wval %7FFF <> other
  wval %7FFF <> 33
  wval %7FFF <> 16
  wval %7FFF <> 32
  wval %FFFF <> 0
  wval %FFFF <> 1
  wval %FFFF <> 5
  wval %FFFF <> -5
  wval %FFFF <> %7F
  wval %FFFF <> %FF
  wval %FFFF <> %7FFF
  wval %FFFF <> %FFFF
  wval %FFFF <> %8000
  wval %FFFF <> %12345678
  wval %FFFF <> %FFFFFFFF
  wval %FFFF <> 'A'
  wval %FFFF <> 'AB'
  wval %FFFF <> K
  wval %FFFF <> KN
  wval %FFFF <> SIZEOF REC
  wval %FFFF <> back
  wval %FFFF <> fwd
  wval %FFFF <> xdat
  wval %FFFF <> other
  wval %FFFF <> 33
  wval %FFFF <> 16
  wval %FFFF <> 32
  wval %8000 <> 0
  wval %8000 <> 1
  wval %8000 <> 5
  wval %8000 <> -5
  wval %8000 <> %7F
  wval %8000 <> %FF
  wval %8000 <> %7FFF
  wval %8000 <> %FFFF
  wval %8000 <> %8000
  wval %8000 <> %12345678
  wval %8000 <> %FFFFFFFF
  wval %8000 <> 'A'
  wval %8000 <> 'AB'
  wval %8000 <> K
  wval %8000 <> KN
  wval %8000 <> SIZEOF REC
  wval %8000 <> back
  wval %8000 <> fwd
  wval %8000 <> xdat
  wval %8000 <> other
  wval %8000 <> 33
  wval %8000 <> 16
  wval %8000 <> 32
  wval %12345678 <> 0
  wval %12345678 <> 1
  wval %12345678 <> 5
  wval %12345678 <> -5
  wval %12345678 <> %7F
  wval %12345678 <> %FF
  wval %12345678 <> %7FFF
  wval %12345678 <> %FFFF
  wval %12345678 <> %8000
  wval %12345678 <> %12345678
  wval %12345678 <> %FFFFFFFF
  wval %12345678 <> 'A'
  wval %12345678 <> 'AB'
  wval %12345678 <> K
  wval %12345678 <> KN
  wval %12345678 <> SIZEOF REC
  wval %12345678 <> back
  wval %12345678 <> fwd
  wval %12345678 <> xdat
  wval %12345678 <> other
  wval %12345678 <> 33
  wval %12345678 <> 16
  wval %12345678 <> 32
  wval %FFFFFFFF <> 0
  wval %FFFFFFFF <> 1
  wval %FFFFFFFF <> 5
  wval %FFFFFFFF <> -5
  wval %FFFFFFFF <> %7F
  wval %FFFFFFFF <> %FF
  wval %FFFFFFFF <> %7FFF
  wval %FFFFFFFF <> %FFFF
  wval %FFFFFFFF <> %8000
  wval %FFFFFFFF <> %12345678
  wval %FFFFFFFF <> %FFFFFFFF
  wval %FFFFFFFF <> 'A'
  wval %FFFFFFFF <> 'AB'
  wval %FFFFFFFF <> K
  wval %FFFFFFFF <> KN
  wval %FFFFFFFF <> SIZEOF REC
  wval %FFFFFFFF <> back
  wval %FFFFFFFF <> fwd
  wval %FFFFFFFF <> xdat
  wval %FFFFFFFF <> other
  wval %FFFFFFFF <> 33
  wval %FFFFFFFF <> 16
  wval %FFFFFFFF <> 32
  wval 'A' <> 0
  wval 'A' <> 1
  wval 'A' <> 5
  wval 'A' <> -5
  wval 'A' <> %7F
  wval 'A' <> %FF
  wval 'A' <> %7FFF
  wval 'A' <> %FFFF
  wval 'A' <> %8000
  wval 'A' <> %12345678
  wval 'A' <> %FFFFFFFF
  wval 'A' <> 'A'
  wval 'A' <> 'AB'
  wval 'A' <> K
  wval 'A' <> KN
  wval 'A' <> SIZEOF REC
  wval 'A' <> back
  wval 'A' <> fwd
  wval 'A' <> xdat
  wval 'A' <> other
  wval 'A' <> 33
  wval 'A' <> 16
  wval 'A' <> 32
  wval 'AB' <> 0
  wval 'AB' <> 1
  wval 'AB' <> 5
  wval 'AB' <> -5
  wval 'AB' <> %7F
  wval 'AB' <> %FF
  wval 'AB' <> %7FFF
  wval 'AB' <> %FFFF
  wval 'AB' <> %8000
  wval 'AB' <> %12345678
  wval 'AB' <> %FFFFFFFF
  wval 'AB' <> 'A'
  wval 'AB' <> 'AB'
  wval 'AB' <> K
  wval 'AB' <> KN
  wval 'AB' <> SIZEOF REC
  wval 'AB' <> back
  wval 'AB' <> fwd
  wval 'AB' <> xdat
  wval 'AB' <> other
  wval 'AB' <> 33
  wval 'AB' <> 16
  wval 'AB' <> 32
  wval K <> 0
  wval K <> 1
  wval K <> 5
  wval K <> -5
  wval K <> %7F
  wval K <> %FF
  wval K <> %7FFF
  wval K <> %FFFF
  wval K <> %8000
  wval K <> %12345678
  wval K <> %FFFFFFFF
  wval K <> 'A'
  wval K <> 'AB'
  wval K <> K
  wval K <> KN
  wval K <> SIZEOF REC
  wval K <> back
  wval K <> fwd
  wval K <> xdat
  wval K <> other
  wval K <> 33
  wval K <> 16
  wval K <> 32
  wval KN <> 0
  wval KN <> 1
  wval KN <> 5
  wval KN <> -5
  wval KN <> %7F
  wval KN <> %FF
  wval KN <> %7FFF
  wval KN <> %FFFF
  wval KN <> %8000
  wval KN <> %12345678
  wval KN <> %FFFFFFFF
  wval KN <> 'A'
  wval KN <> 'AB'
  wval KN <> K
  wval KN <> KN
  wval KN <> SIZEOF REC
  wval KN <> back
  wval KN <> fwd
  wval KN <> xdat
  wval KN <> other
  wval KN <> 33
  wval KN <> 16
  wval KN <> 32
  wval SIZEOF REC <> 0
  wval SIZEOF REC <> 1
  wval SIZEOF REC <> 5
  wval SIZEOF REC <> -5
  wval SIZEOF REC <> %7F
  wval SIZEOF REC <> %FF
  wval SIZEOF REC <> %7FFF
  wval SIZEOF REC <> %FFFF
  wval SIZEOF REC <> %8000
  wval SIZEOF REC <> %12345678
  wval SIZEOF REC <> %FFFFFFFF
  wval SIZEOF REC <> 'A'
  wval SIZEOF REC <> 'AB'
  wval SIZEOF REC <> K
  wval SIZEOF REC <> KN
  wval SIZEOF REC <> SIZEOF REC
  wval SIZEOF REC <> back
  wval SIZEOF REC <> fwd
  wval SIZEOF REC <> xdat
  wval SIZEOF REC <> other
  wval SIZEOF REC <> 33
  wval SIZEOF REC <> 16
  wval SIZEOF REC <> 32
  wval back <> 0
  wval back <> 1
  wval back <> 5
  wval back <> -5
  wval back <> %7F
  wval back <> %FF
  wval back <> %7FFF
  wval back <> %FFFF
  wval back <> %8000
  wval back <> %12345678
  wval back <> %FFFFFFFF
  wval back <> 'A'
  wval back <> 'AB'
  wval back <> K
  wval back <> KN
  wval back <> SIZEOF REC
  wval back <> back
  wval back <> fwd
  wval back <> xdat
  wval back <> other
  wval back <> 33
  wval back <> 16
  wval back <> 32
  wval fwd <> 0
  wval fwd <> 1
  wval fwd <> 5
  wval fwd <> -5
  wval fwd <> %7F
  wval fwd <> %FF
  wval fwd <> %7FFF
  wval fwd <> %FFFF
  wval fwd <> %8000
  wval fwd <> %12345678
  wval fwd <> %FFFFFFFF
  wval fwd <> 'A'
  wval fwd <> 'AB'
  wval fwd <> K
  wval fwd <> KN
  wval fwd <> SIZEOF REC
  wval fwd <> back
  wval fwd <> fwd
  wval fwd <> xdat
  wval fwd <> other
  wval fwd <> 33
  wval fwd <> 16
  wval fwd <> 32
  wval xdat <> 0
  wval xdat <> 1
  wval xdat <> 5
  wval xdat <> -5
  wval xdat <> %7F
  wval xdat <> %FF
  wval xdat <> %7FFF
  wval xdat <> %FFFF
  wval xdat <> %8000
  wval xdat <> %12345678
  wval xdat <> %FFFFFFFF
  wval xdat <> 'A'
  wval xdat <> 'AB'
  wval xdat <> K
  wval xdat <> KN
  wval xdat <> SIZEOF REC
  wval xdat <> back
  wval xdat <> fwd
  wval xdat <> xdat
  wval xdat <> other
  wval xdat <> 33
  wval xdat <> 16
  wval xdat <> 32
  wval other <> 0
  wval other <> 1
  wval other <> 5
  wval other <> -5
  wval other <> %7F
  wval other <> %FF
  wval other <> %7FFF
  wval other <> %FFFF
  wval other <> %8000
  wval other <> %12345678
  wval other <> %FFFFFFFF
  wval other <> 'A'
  wval other <> 'AB'
  wval other <> K
  wval other <> KN
  wval other <> SIZEOF REC
  wval other <> back
  wval other <> fwd
  wval other <> xdat
  wval other <> other
  wval other <> 33
  wval other <> 16
  wval other <> 32
  wval 33 <> 0
  wval 33 <> 1
  wval 33 <> 5
  wval 33 <> -5
  wval 33 <> %7F
  wval 33 <> %FF
  wval 33 <> %7FFF
  wval 33 <> %FFFF
  wval 33 <> %8000
  wval 33 <> %12345678
  wval 33 <> %FFFFFFFF
  wval 33 <> 'A'
  wval 33 <> 'AB'
  wval 33 <> K
  wval 33 <> KN
  wval 33 <> SIZEOF REC
  wval 33 <> back
  wval 33 <> fwd
  wval 33 <> xdat
  wval 33 <> other
  wval 33 <> 33
  wval 33 <> 16
  wval 33 <> 32
  wval 16 <> 0
  wval 16 <> 1
  wval 16 <> 5
  wval 16 <> -5
  wval 16 <> %7F
  wval 16 <> %FF
  wval 16 <> %7FFF
  wval 16 <> %FFFF
  wval 16 <> %8000
  wval 16 <> %12345678
  wval 16 <> %FFFFFFFF
  wval 16 <> 'A'
  wval 16 <> 'AB'
  wval 16 <> K
  wval 16 <> KN
  wval 16 <> SIZEOF REC
  wval 16 <> back
  wval 16 <> fwd
  wval 16 <> xdat
  wval 16 <> other
  wval 16 <> 33
  wval 16 <> 16
  wval 16 <> 32
  wval 32 <> 0
  wval 32 <> 1
  wval 32 <> 5
  wval 32 <> -5
  wval 32 <> %7F
  wval 32 <> %FF
  wval 32 <> %7FFF
  wval 32 <> %FFFF
  wval 32 <> %8000
  wval 32 <> %12345678
  wval 32 <> %FFFFFFFF
  wval 32 <> 'A'
  wval 32 <> 'AB'
  wval 32 <> K
  wval 32 <> KN
  wval 32 <> SIZEOF REC
  wval 32 <> back
  wval 32 <> fwd
  wval 32 <> xdat
  wval 32 <> other
  wval 32 <> 33
  wval 32 <> 16
  wval 32 <> 32
fwd:
  ret
END tproc
END t
