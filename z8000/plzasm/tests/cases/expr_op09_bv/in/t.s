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
  wval 0 LXOR 0
  wval 0 LXOR 1
  wval 0 LXOR 5
  wval 0 LXOR -5
  wval 0 LXOR %7F
  wval 0 LXOR %FF
  wval 0 LXOR %7FFF
  wval 0 LXOR %FFFF
  wval 0 LXOR %8000
  wval 0 LXOR %12345678
  wval 0 LXOR %FFFFFFFF
  wval 0 LXOR 'A'
  wval 0 LXOR 'AB'
  wval 0 LXOR K
  wval 0 LXOR KN
  wval 0 LXOR SIZEOF REC
  wval 0 LXOR back
  wval 0 LXOR fwd
  wval 0 LXOR xdat
  wval 0 LXOR other
  wval 0 LXOR 33
  wval 0 LXOR 16
  wval 0 LXOR 32
  wval 1 LXOR 0
  wval 1 LXOR 1
  wval 1 LXOR 5
  wval 1 LXOR -5
  wval 1 LXOR %7F
  wval 1 LXOR %FF
  wval 1 LXOR %7FFF
  wval 1 LXOR %FFFF
  wval 1 LXOR %8000
  wval 1 LXOR %12345678
  wval 1 LXOR %FFFFFFFF
  wval 1 LXOR 'A'
  wval 1 LXOR 'AB'
  wval 1 LXOR K
  wval 1 LXOR KN
  wval 1 LXOR SIZEOF REC
  wval 1 LXOR back
  wval 1 LXOR fwd
  wval 1 LXOR xdat
  wval 1 LXOR other
  wval 1 LXOR 33
  wval 1 LXOR 16
  wval 1 LXOR 32
  wval 5 LXOR 0
  wval 5 LXOR 1
  wval 5 LXOR 5
  wval 5 LXOR -5
  wval 5 LXOR %7F
  wval 5 LXOR %FF
  wval 5 LXOR %7FFF
  wval 5 LXOR %FFFF
  wval 5 LXOR %8000
  wval 5 LXOR %12345678
  wval 5 LXOR %FFFFFFFF
  wval 5 LXOR 'A'
  wval 5 LXOR 'AB'
  wval 5 LXOR K
  wval 5 LXOR KN
  wval 5 LXOR SIZEOF REC
  wval 5 LXOR back
  wval 5 LXOR fwd
  wval 5 LXOR xdat
  wval 5 LXOR other
  wval 5 LXOR 33
  wval 5 LXOR 16
  wval 5 LXOR 32
  wval -5 LXOR 0
  wval -5 LXOR 1
  wval -5 LXOR 5
  wval -5 LXOR -5
  wval -5 LXOR %7F
  wval -5 LXOR %FF
  wval -5 LXOR %7FFF
  wval -5 LXOR %FFFF
  wval -5 LXOR %8000
  wval -5 LXOR %12345678
  wval -5 LXOR %FFFFFFFF
  wval -5 LXOR 'A'
  wval -5 LXOR 'AB'
  wval -5 LXOR K
  wval -5 LXOR KN
  wval -5 LXOR SIZEOF REC
  wval -5 LXOR back
  wval -5 LXOR fwd
  wval -5 LXOR xdat
  wval -5 LXOR other
  wval -5 LXOR 33
  wval -5 LXOR 16
  wval -5 LXOR 32
  wval %7F LXOR 0
  wval %7F LXOR 1
  wval %7F LXOR 5
  wval %7F LXOR -5
  wval %7F LXOR %7F
  wval %7F LXOR %FF
  wval %7F LXOR %7FFF
  wval %7F LXOR %FFFF
  wval %7F LXOR %8000
  wval %7F LXOR %12345678
  wval %7F LXOR %FFFFFFFF
  wval %7F LXOR 'A'
  wval %7F LXOR 'AB'
  wval %7F LXOR K
  wval %7F LXOR KN
  wval %7F LXOR SIZEOF REC
  wval %7F LXOR back
  wval %7F LXOR fwd
  wval %7F LXOR xdat
  wval %7F LXOR other
  wval %7F LXOR 33
  wval %7F LXOR 16
  wval %7F LXOR 32
  wval %FF LXOR 0
  wval %FF LXOR 1
  wval %FF LXOR 5
  wval %FF LXOR -5
  wval %FF LXOR %7F
  wval %FF LXOR %FF
  wval %FF LXOR %7FFF
  wval %FF LXOR %FFFF
  wval %FF LXOR %8000
  wval %FF LXOR %12345678
  wval %FF LXOR %FFFFFFFF
  wval %FF LXOR 'A'
  wval %FF LXOR 'AB'
  wval %FF LXOR K
  wval %FF LXOR KN
  wval %FF LXOR SIZEOF REC
  wval %FF LXOR back
  wval %FF LXOR fwd
  wval %FF LXOR xdat
  wval %FF LXOR other
  wval %FF LXOR 33
  wval %FF LXOR 16
  wval %FF LXOR 32
  wval %7FFF LXOR 0
  wval %7FFF LXOR 1
  wval %7FFF LXOR 5
  wval %7FFF LXOR -5
  wval %7FFF LXOR %7F
  wval %7FFF LXOR %FF
  wval %7FFF LXOR %7FFF
  wval %7FFF LXOR %FFFF
  wval %7FFF LXOR %8000
  wval %7FFF LXOR %12345678
  wval %7FFF LXOR %FFFFFFFF
  wval %7FFF LXOR 'A'
  wval %7FFF LXOR 'AB'
  wval %7FFF LXOR K
  wval %7FFF LXOR KN
  wval %7FFF LXOR SIZEOF REC
  wval %7FFF LXOR back
  wval %7FFF LXOR fwd
  wval %7FFF LXOR xdat
  wval %7FFF LXOR other
  wval %7FFF LXOR 33
  wval %7FFF LXOR 16
  wval %7FFF LXOR 32
  wval %FFFF LXOR 0
  wval %FFFF LXOR 1
  wval %FFFF LXOR 5
  wval %FFFF LXOR -5
  wval %FFFF LXOR %7F
  wval %FFFF LXOR %FF
  wval %FFFF LXOR %7FFF
  wval %FFFF LXOR %FFFF
  wval %FFFF LXOR %8000
  wval %FFFF LXOR %12345678
  wval %FFFF LXOR %FFFFFFFF
  wval %FFFF LXOR 'A'
  wval %FFFF LXOR 'AB'
  wval %FFFF LXOR K
  wval %FFFF LXOR KN
  wval %FFFF LXOR SIZEOF REC
  wval %FFFF LXOR back
  wval %FFFF LXOR fwd
  wval %FFFF LXOR xdat
  wval %FFFF LXOR other
  wval %FFFF LXOR 33
  wval %FFFF LXOR 16
  wval %FFFF LXOR 32
  wval %8000 LXOR 0
  wval %8000 LXOR 1
  wval %8000 LXOR 5
  wval %8000 LXOR -5
  wval %8000 LXOR %7F
  wval %8000 LXOR %FF
  wval %8000 LXOR %7FFF
  wval %8000 LXOR %FFFF
  wval %8000 LXOR %8000
  wval %8000 LXOR %12345678
  wval %8000 LXOR %FFFFFFFF
  wval %8000 LXOR 'A'
  wval %8000 LXOR 'AB'
  wval %8000 LXOR K
  wval %8000 LXOR KN
  wval %8000 LXOR SIZEOF REC
  wval %8000 LXOR back
  wval %8000 LXOR fwd
  wval %8000 LXOR xdat
  wval %8000 LXOR other
  wval %8000 LXOR 33
  wval %8000 LXOR 16
  wval %8000 LXOR 32
  wval %12345678 LXOR 0
  wval %12345678 LXOR 1
  wval %12345678 LXOR 5
  wval %12345678 LXOR -5
  wval %12345678 LXOR %7F
  wval %12345678 LXOR %FF
  wval %12345678 LXOR %7FFF
  wval %12345678 LXOR %FFFF
  wval %12345678 LXOR %8000
  wval %12345678 LXOR %12345678
  wval %12345678 LXOR %FFFFFFFF
  wval %12345678 LXOR 'A'
  wval %12345678 LXOR 'AB'
  wval %12345678 LXOR K
  wval %12345678 LXOR KN
  wval %12345678 LXOR SIZEOF REC
  wval %12345678 LXOR back
  wval %12345678 LXOR fwd
  wval %12345678 LXOR xdat
  wval %12345678 LXOR other
  wval %12345678 LXOR 33
  wval %12345678 LXOR 16
  wval %12345678 LXOR 32
  wval %FFFFFFFF LXOR 0
  wval %FFFFFFFF LXOR 1
  wval %FFFFFFFF LXOR 5
  wval %FFFFFFFF LXOR -5
  wval %FFFFFFFF LXOR %7F
  wval %FFFFFFFF LXOR %FF
  wval %FFFFFFFF LXOR %7FFF
  wval %FFFFFFFF LXOR %FFFF
  wval %FFFFFFFF LXOR %8000
  wval %FFFFFFFF LXOR %12345678
  wval %FFFFFFFF LXOR %FFFFFFFF
  wval %FFFFFFFF LXOR 'A'
  wval %FFFFFFFF LXOR 'AB'
  wval %FFFFFFFF LXOR K
  wval %FFFFFFFF LXOR KN
  wval %FFFFFFFF LXOR SIZEOF REC
  wval %FFFFFFFF LXOR back
  wval %FFFFFFFF LXOR fwd
  wval %FFFFFFFF LXOR xdat
  wval %FFFFFFFF LXOR other
  wval %FFFFFFFF LXOR 33
  wval %FFFFFFFF LXOR 16
  wval %FFFFFFFF LXOR 32
  wval 'A' LXOR 0
  wval 'A' LXOR 1
  wval 'A' LXOR 5
  wval 'A' LXOR -5
  wval 'A' LXOR %7F
  wval 'A' LXOR %FF
  wval 'A' LXOR %7FFF
  wval 'A' LXOR %FFFF
  wval 'A' LXOR %8000
  wval 'A' LXOR %12345678
  wval 'A' LXOR %FFFFFFFF
  wval 'A' LXOR 'A'
  wval 'A' LXOR 'AB'
  wval 'A' LXOR K
  wval 'A' LXOR KN
  wval 'A' LXOR SIZEOF REC
  wval 'A' LXOR back
  wval 'A' LXOR fwd
  wval 'A' LXOR xdat
  wval 'A' LXOR other
  wval 'A' LXOR 33
  wval 'A' LXOR 16
  wval 'A' LXOR 32
  wval 'AB' LXOR 0
  wval 'AB' LXOR 1
  wval 'AB' LXOR 5
  wval 'AB' LXOR -5
  wval 'AB' LXOR %7F
  wval 'AB' LXOR %FF
  wval 'AB' LXOR %7FFF
  wval 'AB' LXOR %FFFF
  wval 'AB' LXOR %8000
  wval 'AB' LXOR %12345678
  wval 'AB' LXOR %FFFFFFFF
  wval 'AB' LXOR 'A'
  wval 'AB' LXOR 'AB'
  wval 'AB' LXOR K
  wval 'AB' LXOR KN
  wval 'AB' LXOR SIZEOF REC
  wval 'AB' LXOR back
  wval 'AB' LXOR fwd
  wval 'AB' LXOR xdat
  wval 'AB' LXOR other
  wval 'AB' LXOR 33
  wval 'AB' LXOR 16
  wval 'AB' LXOR 32
  wval K LXOR 0
  wval K LXOR 1
  wval K LXOR 5
  wval K LXOR -5
  wval K LXOR %7F
  wval K LXOR %FF
  wval K LXOR %7FFF
  wval K LXOR %FFFF
  wval K LXOR %8000
  wval K LXOR %12345678
  wval K LXOR %FFFFFFFF
  wval K LXOR 'A'
  wval K LXOR 'AB'
  wval K LXOR K
  wval K LXOR KN
  wval K LXOR SIZEOF REC
  wval K LXOR back
  wval K LXOR fwd
  wval K LXOR xdat
  wval K LXOR other
  wval K LXOR 33
  wval K LXOR 16
  wval K LXOR 32
  wval KN LXOR 0
  wval KN LXOR 1
  wval KN LXOR 5
  wval KN LXOR -5
  wval KN LXOR %7F
  wval KN LXOR %FF
  wval KN LXOR %7FFF
  wval KN LXOR %FFFF
  wval KN LXOR %8000
  wval KN LXOR %12345678
  wval KN LXOR %FFFFFFFF
  wval KN LXOR 'A'
  wval KN LXOR 'AB'
  wval KN LXOR K
  wval KN LXOR KN
  wval KN LXOR SIZEOF REC
  wval KN LXOR back
  wval KN LXOR fwd
  wval KN LXOR xdat
  wval KN LXOR other
  wval KN LXOR 33
  wval KN LXOR 16
  wval KN LXOR 32
  wval SIZEOF REC LXOR 0
  wval SIZEOF REC LXOR 1
  wval SIZEOF REC LXOR 5
  wval SIZEOF REC LXOR -5
  wval SIZEOF REC LXOR %7F
  wval SIZEOF REC LXOR %FF
  wval SIZEOF REC LXOR %7FFF
  wval SIZEOF REC LXOR %FFFF
  wval SIZEOF REC LXOR %8000
  wval SIZEOF REC LXOR %12345678
  wval SIZEOF REC LXOR %FFFFFFFF
  wval SIZEOF REC LXOR 'A'
  wval SIZEOF REC LXOR 'AB'
  wval SIZEOF REC LXOR K
  wval SIZEOF REC LXOR KN
  wval SIZEOF REC LXOR SIZEOF REC
  wval SIZEOF REC LXOR back
  wval SIZEOF REC LXOR fwd
  wval SIZEOF REC LXOR xdat
  wval SIZEOF REC LXOR other
  wval SIZEOF REC LXOR 33
  wval SIZEOF REC LXOR 16
  wval SIZEOF REC LXOR 32
  wval back LXOR 0
  wval back LXOR 1
  wval back LXOR 5
  wval back LXOR -5
  wval back LXOR %7F
  wval back LXOR %FF
  wval back LXOR %7FFF
  wval back LXOR %FFFF
  wval back LXOR %8000
  wval back LXOR %12345678
  wval back LXOR %FFFFFFFF
  wval back LXOR 'A'
  wval back LXOR 'AB'
  wval back LXOR K
  wval back LXOR KN
  wval back LXOR SIZEOF REC
  wval back LXOR back
  wval back LXOR fwd
  wval back LXOR xdat
  wval back LXOR other
  wval back LXOR 33
  wval back LXOR 16
  wval back LXOR 32
  wval fwd LXOR 0
  wval fwd LXOR 1
  wval fwd LXOR 5
  wval fwd LXOR -5
  wval fwd LXOR %7F
  wval fwd LXOR %FF
  wval fwd LXOR %7FFF
  wval fwd LXOR %FFFF
  wval fwd LXOR %8000
  wval fwd LXOR %12345678
  wval fwd LXOR %FFFFFFFF
  wval fwd LXOR 'A'
  wval fwd LXOR 'AB'
  wval fwd LXOR K
  wval fwd LXOR KN
  wval fwd LXOR SIZEOF REC
  wval fwd LXOR back
  wval fwd LXOR fwd
  wval fwd LXOR xdat
  wval fwd LXOR other
  wval fwd LXOR 33
  wval fwd LXOR 16
  wval fwd LXOR 32
  wval xdat LXOR 0
  wval xdat LXOR 1
  wval xdat LXOR 5
  wval xdat LXOR -5
  wval xdat LXOR %7F
  wval xdat LXOR %FF
  wval xdat LXOR %7FFF
  wval xdat LXOR %FFFF
  wval xdat LXOR %8000
  wval xdat LXOR %12345678
  wval xdat LXOR %FFFFFFFF
  wval xdat LXOR 'A'
  wval xdat LXOR 'AB'
  wval xdat LXOR K
  wval xdat LXOR KN
  wval xdat LXOR SIZEOF REC
  wval xdat LXOR back
  wval xdat LXOR fwd
  wval xdat LXOR xdat
  wval xdat LXOR other
  wval xdat LXOR 33
  wval xdat LXOR 16
  wval xdat LXOR 32
  wval other LXOR 0
  wval other LXOR 1
  wval other LXOR 5
  wval other LXOR -5
  wval other LXOR %7F
  wval other LXOR %FF
  wval other LXOR %7FFF
  wval other LXOR %FFFF
  wval other LXOR %8000
  wval other LXOR %12345678
  wval other LXOR %FFFFFFFF
  wval other LXOR 'A'
  wval other LXOR 'AB'
  wval other LXOR K
  wval other LXOR KN
  wval other LXOR SIZEOF REC
  wval other LXOR back
  wval other LXOR fwd
  wval other LXOR xdat
  wval other LXOR other
  wval other LXOR 33
  wval other LXOR 16
  wval other LXOR 32
  wval 33 LXOR 0
  wval 33 LXOR 1
  wval 33 LXOR 5
  wval 33 LXOR -5
  wval 33 LXOR %7F
  wval 33 LXOR %FF
  wval 33 LXOR %7FFF
  wval 33 LXOR %FFFF
  wval 33 LXOR %8000
  wval 33 LXOR %12345678
  wval 33 LXOR %FFFFFFFF
  wval 33 LXOR 'A'
  wval 33 LXOR 'AB'
  wval 33 LXOR K
  wval 33 LXOR KN
  wval 33 LXOR SIZEOF REC
  wval 33 LXOR back
  wval 33 LXOR fwd
  wval 33 LXOR xdat
  wval 33 LXOR other
  wval 33 LXOR 33
  wval 33 LXOR 16
  wval 33 LXOR 32
  wval 16 LXOR 0
  wval 16 LXOR 1
  wval 16 LXOR 5
  wval 16 LXOR -5
  wval 16 LXOR %7F
  wval 16 LXOR %FF
  wval 16 LXOR %7FFF
  wval 16 LXOR %FFFF
  wval 16 LXOR %8000
  wval 16 LXOR %12345678
  wval 16 LXOR %FFFFFFFF
  wval 16 LXOR 'A'
  wval 16 LXOR 'AB'
  wval 16 LXOR K
  wval 16 LXOR KN
  wval 16 LXOR SIZEOF REC
  wval 16 LXOR back
  wval 16 LXOR fwd
  wval 16 LXOR xdat
  wval 16 LXOR other
  wval 16 LXOR 33
  wval 16 LXOR 16
  wval 16 LXOR 32
  wval 32 LXOR 0
  wval 32 LXOR 1
  wval 32 LXOR 5
  wval 32 LXOR -5
  wval 32 LXOR %7F
  wval 32 LXOR %FF
  wval 32 LXOR %7FFF
  wval 32 LXOR %FFFF
  wval 32 LXOR %8000
  wval 32 LXOR %12345678
  wval 32 LXOR %FFFFFFFF
  wval 32 LXOR 'A'
  wval 32 LXOR 'AB'
  wval 32 LXOR K
  wval 32 LXOR KN
  wval 32 LXOR SIZEOF REC
  wval 32 LXOR back
  wval 32 LXOR fwd
  wval 32 LXOR xdat
  wval 32 LXOR other
  wval 32 LXOR 33
  wval 32 LXOR 16
  wval 32 LXOR 32
fwd:
  ret
END tproc
END t
