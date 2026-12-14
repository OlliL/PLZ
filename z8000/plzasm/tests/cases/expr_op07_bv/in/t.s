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
  wval 0 LAND 0
  wval 0 LAND 1
  wval 0 LAND 5
  wval 0 LAND -5
  wval 0 LAND %7F
  wval 0 LAND %FF
  wval 0 LAND %7FFF
  wval 0 LAND %FFFF
  wval 0 LAND %8000
  wval 0 LAND %12345678
  wval 0 LAND %FFFFFFFF
  wval 0 LAND 'A'
  wval 0 LAND 'AB'
  wval 0 LAND K
  wval 0 LAND KN
  wval 0 LAND SIZEOF REC
  wval 0 LAND back
  wval 0 LAND fwd
  wval 0 LAND xdat
  wval 0 LAND other
  wval 0 LAND 33
  wval 0 LAND 16
  wval 0 LAND 32
  wval 1 LAND 0
  wval 1 LAND 1
  wval 1 LAND 5
  wval 1 LAND -5
  wval 1 LAND %7F
  wval 1 LAND %FF
  wval 1 LAND %7FFF
  wval 1 LAND %FFFF
  wval 1 LAND %8000
  wval 1 LAND %12345678
  wval 1 LAND %FFFFFFFF
  wval 1 LAND 'A'
  wval 1 LAND 'AB'
  wval 1 LAND K
  wval 1 LAND KN
  wval 1 LAND SIZEOF REC
  wval 1 LAND back
  wval 1 LAND fwd
  wval 1 LAND xdat
  wval 1 LAND other
  wval 1 LAND 33
  wval 1 LAND 16
  wval 1 LAND 32
  wval 5 LAND 0
  wval 5 LAND 1
  wval 5 LAND 5
  wval 5 LAND -5
  wval 5 LAND %7F
  wval 5 LAND %FF
  wval 5 LAND %7FFF
  wval 5 LAND %FFFF
  wval 5 LAND %8000
  wval 5 LAND %12345678
  wval 5 LAND %FFFFFFFF
  wval 5 LAND 'A'
  wval 5 LAND 'AB'
  wval 5 LAND K
  wval 5 LAND KN
  wval 5 LAND SIZEOF REC
  wval 5 LAND back
  wval 5 LAND fwd
  wval 5 LAND xdat
  wval 5 LAND other
  wval 5 LAND 33
  wval 5 LAND 16
  wval 5 LAND 32
  wval -5 LAND 0
  wval -5 LAND 1
  wval -5 LAND 5
  wval -5 LAND -5
  wval -5 LAND %7F
  wval -5 LAND %FF
  wval -5 LAND %7FFF
  wval -5 LAND %FFFF
  wval -5 LAND %8000
  wval -5 LAND %12345678
  wval -5 LAND %FFFFFFFF
  wval -5 LAND 'A'
  wval -5 LAND 'AB'
  wval -5 LAND K
  wval -5 LAND KN
  wval -5 LAND SIZEOF REC
  wval -5 LAND back
  wval -5 LAND fwd
  wval -5 LAND xdat
  wval -5 LAND other
  wval -5 LAND 33
  wval -5 LAND 16
  wval -5 LAND 32
  wval %7F LAND 0
  wval %7F LAND 1
  wval %7F LAND 5
  wval %7F LAND -5
  wval %7F LAND %7F
  wval %7F LAND %FF
  wval %7F LAND %7FFF
  wval %7F LAND %FFFF
  wval %7F LAND %8000
  wval %7F LAND %12345678
  wval %7F LAND %FFFFFFFF
  wval %7F LAND 'A'
  wval %7F LAND 'AB'
  wval %7F LAND K
  wval %7F LAND KN
  wval %7F LAND SIZEOF REC
  wval %7F LAND back
  wval %7F LAND fwd
  wval %7F LAND xdat
  wval %7F LAND other
  wval %7F LAND 33
  wval %7F LAND 16
  wval %7F LAND 32
  wval %FF LAND 0
  wval %FF LAND 1
  wval %FF LAND 5
  wval %FF LAND -5
  wval %FF LAND %7F
  wval %FF LAND %FF
  wval %FF LAND %7FFF
  wval %FF LAND %FFFF
  wval %FF LAND %8000
  wval %FF LAND %12345678
  wval %FF LAND %FFFFFFFF
  wval %FF LAND 'A'
  wval %FF LAND 'AB'
  wval %FF LAND K
  wval %FF LAND KN
  wval %FF LAND SIZEOF REC
  wval %FF LAND back
  wval %FF LAND fwd
  wval %FF LAND xdat
  wval %FF LAND other
  wval %FF LAND 33
  wval %FF LAND 16
  wval %FF LAND 32
  wval %7FFF LAND 0
  wval %7FFF LAND 1
  wval %7FFF LAND 5
  wval %7FFF LAND -5
  wval %7FFF LAND %7F
  wval %7FFF LAND %FF
  wval %7FFF LAND %7FFF
  wval %7FFF LAND %FFFF
  wval %7FFF LAND %8000
  wval %7FFF LAND %12345678
  wval %7FFF LAND %FFFFFFFF
  wval %7FFF LAND 'A'
  wval %7FFF LAND 'AB'
  wval %7FFF LAND K
  wval %7FFF LAND KN
  wval %7FFF LAND SIZEOF REC
  wval %7FFF LAND back
  wval %7FFF LAND fwd
  wval %7FFF LAND xdat
  wval %7FFF LAND other
  wval %7FFF LAND 33
  wval %7FFF LAND 16
  wval %7FFF LAND 32
  wval %FFFF LAND 0
  wval %FFFF LAND 1
  wval %FFFF LAND 5
  wval %FFFF LAND -5
  wval %FFFF LAND %7F
  wval %FFFF LAND %FF
  wval %FFFF LAND %7FFF
  wval %FFFF LAND %FFFF
  wval %FFFF LAND %8000
  wval %FFFF LAND %12345678
  wval %FFFF LAND %FFFFFFFF
  wval %FFFF LAND 'A'
  wval %FFFF LAND 'AB'
  wval %FFFF LAND K
  wval %FFFF LAND KN
  wval %FFFF LAND SIZEOF REC
  wval %FFFF LAND back
  wval %FFFF LAND fwd
  wval %FFFF LAND xdat
  wval %FFFF LAND other
  wval %FFFF LAND 33
  wval %FFFF LAND 16
  wval %FFFF LAND 32
  wval %8000 LAND 0
  wval %8000 LAND 1
  wval %8000 LAND 5
  wval %8000 LAND -5
  wval %8000 LAND %7F
  wval %8000 LAND %FF
  wval %8000 LAND %7FFF
  wval %8000 LAND %FFFF
  wval %8000 LAND %8000
  wval %8000 LAND %12345678
  wval %8000 LAND %FFFFFFFF
  wval %8000 LAND 'A'
  wval %8000 LAND 'AB'
  wval %8000 LAND K
  wval %8000 LAND KN
  wval %8000 LAND SIZEOF REC
  wval %8000 LAND back
  wval %8000 LAND fwd
  wval %8000 LAND xdat
  wval %8000 LAND other
  wval %8000 LAND 33
  wval %8000 LAND 16
  wval %8000 LAND 32
  wval %12345678 LAND 0
  wval %12345678 LAND 1
  wval %12345678 LAND 5
  wval %12345678 LAND -5
  wval %12345678 LAND %7F
  wval %12345678 LAND %FF
  wval %12345678 LAND %7FFF
  wval %12345678 LAND %FFFF
  wval %12345678 LAND %8000
  wval %12345678 LAND %12345678
  wval %12345678 LAND %FFFFFFFF
  wval %12345678 LAND 'A'
  wval %12345678 LAND 'AB'
  wval %12345678 LAND K
  wval %12345678 LAND KN
  wval %12345678 LAND SIZEOF REC
  wval %12345678 LAND back
  wval %12345678 LAND fwd
  wval %12345678 LAND xdat
  wval %12345678 LAND other
  wval %12345678 LAND 33
  wval %12345678 LAND 16
  wval %12345678 LAND 32
  wval %FFFFFFFF LAND 0
  wval %FFFFFFFF LAND 1
  wval %FFFFFFFF LAND 5
  wval %FFFFFFFF LAND -5
  wval %FFFFFFFF LAND %7F
  wval %FFFFFFFF LAND %FF
  wval %FFFFFFFF LAND %7FFF
  wval %FFFFFFFF LAND %FFFF
  wval %FFFFFFFF LAND %8000
  wval %FFFFFFFF LAND %12345678
  wval %FFFFFFFF LAND %FFFFFFFF
  wval %FFFFFFFF LAND 'A'
  wval %FFFFFFFF LAND 'AB'
  wval %FFFFFFFF LAND K
  wval %FFFFFFFF LAND KN
  wval %FFFFFFFF LAND SIZEOF REC
  wval %FFFFFFFF LAND back
  wval %FFFFFFFF LAND fwd
  wval %FFFFFFFF LAND xdat
  wval %FFFFFFFF LAND other
  wval %FFFFFFFF LAND 33
  wval %FFFFFFFF LAND 16
  wval %FFFFFFFF LAND 32
  wval 'A' LAND 0
  wval 'A' LAND 1
  wval 'A' LAND 5
  wval 'A' LAND -5
  wval 'A' LAND %7F
  wval 'A' LAND %FF
  wval 'A' LAND %7FFF
  wval 'A' LAND %FFFF
  wval 'A' LAND %8000
  wval 'A' LAND %12345678
  wval 'A' LAND %FFFFFFFF
  wval 'A' LAND 'A'
  wval 'A' LAND 'AB'
  wval 'A' LAND K
  wval 'A' LAND KN
  wval 'A' LAND SIZEOF REC
  wval 'A' LAND back
  wval 'A' LAND fwd
  wval 'A' LAND xdat
  wval 'A' LAND other
  wval 'A' LAND 33
  wval 'A' LAND 16
  wval 'A' LAND 32
  wval 'AB' LAND 0
  wval 'AB' LAND 1
  wval 'AB' LAND 5
  wval 'AB' LAND -5
  wval 'AB' LAND %7F
  wval 'AB' LAND %FF
  wval 'AB' LAND %7FFF
  wval 'AB' LAND %FFFF
  wval 'AB' LAND %8000
  wval 'AB' LAND %12345678
  wval 'AB' LAND %FFFFFFFF
  wval 'AB' LAND 'A'
  wval 'AB' LAND 'AB'
  wval 'AB' LAND K
  wval 'AB' LAND KN
  wval 'AB' LAND SIZEOF REC
  wval 'AB' LAND back
  wval 'AB' LAND fwd
  wval 'AB' LAND xdat
  wval 'AB' LAND other
  wval 'AB' LAND 33
  wval 'AB' LAND 16
  wval 'AB' LAND 32
  wval K LAND 0
  wval K LAND 1
  wval K LAND 5
  wval K LAND -5
  wval K LAND %7F
  wval K LAND %FF
  wval K LAND %7FFF
  wval K LAND %FFFF
  wval K LAND %8000
  wval K LAND %12345678
  wval K LAND %FFFFFFFF
  wval K LAND 'A'
  wval K LAND 'AB'
  wval K LAND K
  wval K LAND KN
  wval K LAND SIZEOF REC
  wval K LAND back
  wval K LAND fwd
  wval K LAND xdat
  wval K LAND other
  wval K LAND 33
  wval K LAND 16
  wval K LAND 32
  wval KN LAND 0
  wval KN LAND 1
  wval KN LAND 5
  wval KN LAND -5
  wval KN LAND %7F
  wval KN LAND %FF
  wval KN LAND %7FFF
  wval KN LAND %FFFF
  wval KN LAND %8000
  wval KN LAND %12345678
  wval KN LAND %FFFFFFFF
  wval KN LAND 'A'
  wval KN LAND 'AB'
  wval KN LAND K
  wval KN LAND KN
  wval KN LAND SIZEOF REC
  wval KN LAND back
  wval KN LAND fwd
  wval KN LAND xdat
  wval KN LAND other
  wval KN LAND 33
  wval KN LAND 16
  wval KN LAND 32
  wval SIZEOF REC LAND 0
  wval SIZEOF REC LAND 1
  wval SIZEOF REC LAND 5
  wval SIZEOF REC LAND -5
  wval SIZEOF REC LAND %7F
  wval SIZEOF REC LAND %FF
  wval SIZEOF REC LAND %7FFF
  wval SIZEOF REC LAND %FFFF
  wval SIZEOF REC LAND %8000
  wval SIZEOF REC LAND %12345678
  wval SIZEOF REC LAND %FFFFFFFF
  wval SIZEOF REC LAND 'A'
  wval SIZEOF REC LAND 'AB'
  wval SIZEOF REC LAND K
  wval SIZEOF REC LAND KN
  wval SIZEOF REC LAND SIZEOF REC
  wval SIZEOF REC LAND back
  wval SIZEOF REC LAND fwd
  wval SIZEOF REC LAND xdat
  wval SIZEOF REC LAND other
  wval SIZEOF REC LAND 33
  wval SIZEOF REC LAND 16
  wval SIZEOF REC LAND 32
  wval back LAND 0
  wval back LAND 1
  wval back LAND 5
  wval back LAND -5
  wval back LAND %7F
  wval back LAND %FF
  wval back LAND %7FFF
  wval back LAND %FFFF
  wval back LAND %8000
  wval back LAND %12345678
  wval back LAND %FFFFFFFF
  wval back LAND 'A'
  wval back LAND 'AB'
  wval back LAND K
  wval back LAND KN
  wval back LAND SIZEOF REC
  wval back LAND back
  wval back LAND fwd
  wval back LAND xdat
  wval back LAND other
  wval back LAND 33
  wval back LAND 16
  wval back LAND 32
  wval fwd LAND 0
  wval fwd LAND 1
  wval fwd LAND 5
  wval fwd LAND -5
  wval fwd LAND %7F
  wval fwd LAND %FF
  wval fwd LAND %7FFF
  wval fwd LAND %FFFF
  wval fwd LAND %8000
  wval fwd LAND %12345678
  wval fwd LAND %FFFFFFFF
  wval fwd LAND 'A'
  wval fwd LAND 'AB'
  wval fwd LAND K
  wval fwd LAND KN
  wval fwd LAND SIZEOF REC
  wval fwd LAND back
  wval fwd LAND fwd
  wval fwd LAND xdat
  wval fwd LAND other
  wval fwd LAND 33
  wval fwd LAND 16
  wval fwd LAND 32
  wval xdat LAND 0
  wval xdat LAND 1
  wval xdat LAND 5
  wval xdat LAND -5
  wval xdat LAND %7F
  wval xdat LAND %FF
  wval xdat LAND %7FFF
  wval xdat LAND %FFFF
  wval xdat LAND %8000
  wval xdat LAND %12345678
  wval xdat LAND %FFFFFFFF
  wval xdat LAND 'A'
  wval xdat LAND 'AB'
  wval xdat LAND K
  wval xdat LAND KN
  wval xdat LAND SIZEOF REC
  wval xdat LAND back
  wval xdat LAND fwd
  wval xdat LAND xdat
  wval xdat LAND other
  wval xdat LAND 33
  wval xdat LAND 16
  wval xdat LAND 32
  wval other LAND 0
  wval other LAND 1
  wval other LAND 5
  wval other LAND -5
  wval other LAND %7F
  wval other LAND %FF
  wval other LAND %7FFF
  wval other LAND %FFFF
  wval other LAND %8000
  wval other LAND %12345678
  wval other LAND %FFFFFFFF
  wval other LAND 'A'
  wval other LAND 'AB'
  wval other LAND K
  wval other LAND KN
  wval other LAND SIZEOF REC
  wval other LAND back
  wval other LAND fwd
  wval other LAND xdat
  wval other LAND other
  wval other LAND 33
  wval other LAND 16
  wval other LAND 32
  wval 33 LAND 0
  wval 33 LAND 1
  wval 33 LAND 5
  wval 33 LAND -5
  wval 33 LAND %7F
  wval 33 LAND %FF
  wval 33 LAND %7FFF
  wval 33 LAND %FFFF
  wval 33 LAND %8000
  wval 33 LAND %12345678
  wval 33 LAND %FFFFFFFF
  wval 33 LAND 'A'
  wval 33 LAND 'AB'
  wval 33 LAND K
  wval 33 LAND KN
  wval 33 LAND SIZEOF REC
  wval 33 LAND back
  wval 33 LAND fwd
  wval 33 LAND xdat
  wval 33 LAND other
  wval 33 LAND 33
  wval 33 LAND 16
  wval 33 LAND 32
  wval 16 LAND 0
  wval 16 LAND 1
  wval 16 LAND 5
  wval 16 LAND -5
  wval 16 LAND %7F
  wval 16 LAND %FF
  wval 16 LAND %7FFF
  wval 16 LAND %FFFF
  wval 16 LAND %8000
  wval 16 LAND %12345678
  wval 16 LAND %FFFFFFFF
  wval 16 LAND 'A'
  wval 16 LAND 'AB'
  wval 16 LAND K
  wval 16 LAND KN
  wval 16 LAND SIZEOF REC
  wval 16 LAND back
  wval 16 LAND fwd
  wval 16 LAND xdat
  wval 16 LAND other
  wval 16 LAND 33
  wval 16 LAND 16
  wval 16 LAND 32
  wval 32 LAND 0
  wval 32 LAND 1
  wval 32 LAND 5
  wval 32 LAND -5
  wval 32 LAND %7F
  wval 32 LAND %FF
  wval 32 LAND %7FFF
  wval 32 LAND %FFFF
  wval 32 LAND %8000
  wval 32 LAND %12345678
  wval 32 LAND %FFFFFFFF
  wval 32 LAND 'A'
  wval 32 LAND 'AB'
  wval 32 LAND K
  wval 32 LAND KN
  wval 32 LAND SIZEOF REC
  wval 32 LAND back
  wval 32 LAND fwd
  wval 32 LAND xdat
  wval 32 LAND other
  wval 32 LAND 33
  wval 32 LAND 16
  wval 32 LAND 32
fwd:
  ret
END tproc
END t
