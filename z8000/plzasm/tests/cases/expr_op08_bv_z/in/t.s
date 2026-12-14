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
  wval 0 LOR 0
  wval 0 LOR 1
  wval 0 LOR 5
  wval 0 LOR -5
  wval 0 LOR %7F
  wval 0 LOR %FF
  wval 0 LOR %7FFF
  wval 0 LOR %FFFF
  wval 0 LOR %8000
  wval 0 LOR %12345678
  wval 0 LOR %FFFFFFFF
  wval 0 LOR 'A'
  wval 0 LOR 'AB'
  wval 0 LOR K
  wval 0 LOR KN
  wval 0 LOR SIZEOF REC
  wval 0 LOR back
  wval 0 LOR fwd
  wval 0 LOR xdat
  wval 0 LOR other
  wval 0 LOR 33
  wval 0 LOR 16
  wval 0 LOR 32
  wval 1 LOR 0
  wval 1 LOR 1
  wval 1 LOR 5
  wval 1 LOR -5
  wval 1 LOR %7F
  wval 1 LOR %FF
  wval 1 LOR %7FFF
  wval 1 LOR %FFFF
  wval 1 LOR %8000
  wval 1 LOR %12345678
  wval 1 LOR %FFFFFFFF
  wval 1 LOR 'A'
  wval 1 LOR 'AB'
  wval 1 LOR K
  wval 1 LOR KN
  wval 1 LOR SIZEOF REC
  wval 1 LOR back
  wval 1 LOR fwd
  wval 1 LOR xdat
  wval 1 LOR other
  wval 1 LOR 33
  wval 1 LOR 16
  wval 1 LOR 32
  wval 5 LOR 0
  wval 5 LOR 1
  wval 5 LOR 5
  wval 5 LOR -5
  wval 5 LOR %7F
  wval 5 LOR %FF
  wval 5 LOR %7FFF
  wval 5 LOR %FFFF
  wval 5 LOR %8000
  wval 5 LOR %12345678
  wval 5 LOR %FFFFFFFF
  wval 5 LOR 'A'
  wval 5 LOR 'AB'
  wval 5 LOR K
  wval 5 LOR KN
  wval 5 LOR SIZEOF REC
  wval 5 LOR back
  wval 5 LOR fwd
  wval 5 LOR xdat
  wval 5 LOR other
  wval 5 LOR 33
  wval 5 LOR 16
  wval 5 LOR 32
  wval -5 LOR 0
  wval -5 LOR 1
  wval -5 LOR 5
  wval -5 LOR -5
  wval -5 LOR %7F
  wval -5 LOR %FF
  wval -5 LOR %7FFF
  wval -5 LOR %FFFF
  wval -5 LOR %8000
  wval -5 LOR %12345678
  wval -5 LOR %FFFFFFFF
  wval -5 LOR 'A'
  wval -5 LOR 'AB'
  wval -5 LOR K
  wval -5 LOR KN
  wval -5 LOR SIZEOF REC
  wval -5 LOR back
  wval -5 LOR fwd
  wval -5 LOR xdat
  wval -5 LOR other
  wval -5 LOR 33
  wval -5 LOR 16
  wval -5 LOR 32
  wval %7F LOR 0
  wval %7F LOR 1
  wval %7F LOR 5
  wval %7F LOR -5
  wval %7F LOR %7F
  wval %7F LOR %FF
  wval %7F LOR %7FFF
  wval %7F LOR %FFFF
  wval %7F LOR %8000
  wval %7F LOR %12345678
  wval %7F LOR %FFFFFFFF
  wval %7F LOR 'A'
  wval %7F LOR 'AB'
  wval %7F LOR K
  wval %7F LOR KN
  wval %7F LOR SIZEOF REC
  wval %7F LOR back
  wval %7F LOR fwd
  wval %7F LOR xdat
  wval %7F LOR other
  wval %7F LOR 33
  wval %7F LOR 16
  wval %7F LOR 32
  wval %FF LOR 0
  wval %FF LOR 1
  wval %FF LOR 5
  wval %FF LOR -5
  wval %FF LOR %7F
  wval %FF LOR %FF
  wval %FF LOR %7FFF
  wval %FF LOR %FFFF
  wval %FF LOR %8000
  wval %FF LOR %12345678
  wval %FF LOR %FFFFFFFF
  wval %FF LOR 'A'
  wval %FF LOR 'AB'
  wval %FF LOR K
  wval %FF LOR KN
  wval %FF LOR SIZEOF REC
  wval %FF LOR back
  wval %FF LOR fwd
  wval %FF LOR xdat
  wval %FF LOR other
  wval %FF LOR 33
  wval %FF LOR 16
  wval %FF LOR 32
  wval %7FFF LOR 0
  wval %7FFF LOR 1
  wval %7FFF LOR 5
  wval %7FFF LOR -5
  wval %7FFF LOR %7F
  wval %7FFF LOR %FF
  wval %7FFF LOR %7FFF
  wval %7FFF LOR %FFFF
  wval %7FFF LOR %8000
  wval %7FFF LOR %12345678
  wval %7FFF LOR %FFFFFFFF
  wval %7FFF LOR 'A'
  wval %7FFF LOR 'AB'
  wval %7FFF LOR K
  wval %7FFF LOR KN
  wval %7FFF LOR SIZEOF REC
  wval %7FFF LOR back
  wval %7FFF LOR fwd
  wval %7FFF LOR xdat
  wval %7FFF LOR other
  wval %7FFF LOR 33
  wval %7FFF LOR 16
  wval %7FFF LOR 32
  wval %FFFF LOR 0
  wval %FFFF LOR 1
  wval %FFFF LOR 5
  wval %FFFF LOR -5
  wval %FFFF LOR %7F
  wval %FFFF LOR %FF
  wval %FFFF LOR %7FFF
  wval %FFFF LOR %FFFF
  wval %FFFF LOR %8000
  wval %FFFF LOR %12345678
  wval %FFFF LOR %FFFFFFFF
  wval %FFFF LOR 'A'
  wval %FFFF LOR 'AB'
  wval %FFFF LOR K
  wval %FFFF LOR KN
  wval %FFFF LOR SIZEOF REC
  wval %FFFF LOR back
  wval %FFFF LOR fwd
  wval %FFFF LOR xdat
  wval %FFFF LOR other
  wval %FFFF LOR 33
  wval %FFFF LOR 16
  wval %FFFF LOR 32
  wval %8000 LOR 0
  wval %8000 LOR 1
  wval %8000 LOR 5
  wval %8000 LOR -5
  wval %8000 LOR %7F
  wval %8000 LOR %FF
  wval %8000 LOR %7FFF
  wval %8000 LOR %FFFF
  wval %8000 LOR %8000
  wval %8000 LOR %12345678
  wval %8000 LOR %FFFFFFFF
  wval %8000 LOR 'A'
  wval %8000 LOR 'AB'
  wval %8000 LOR K
  wval %8000 LOR KN
  wval %8000 LOR SIZEOF REC
  wval %8000 LOR back
  wval %8000 LOR fwd
  wval %8000 LOR xdat
  wval %8000 LOR other
  wval %8000 LOR 33
  wval %8000 LOR 16
  wval %8000 LOR 32
  wval %12345678 LOR 0
  wval %12345678 LOR 1
  wval %12345678 LOR 5
  wval %12345678 LOR -5
  wval %12345678 LOR %7F
  wval %12345678 LOR %FF
  wval %12345678 LOR %7FFF
  wval %12345678 LOR %FFFF
  wval %12345678 LOR %8000
  wval %12345678 LOR %12345678
  wval %12345678 LOR %FFFFFFFF
  wval %12345678 LOR 'A'
  wval %12345678 LOR 'AB'
  wval %12345678 LOR K
  wval %12345678 LOR KN
  wval %12345678 LOR SIZEOF REC
  wval %12345678 LOR back
  wval %12345678 LOR fwd
  wval %12345678 LOR xdat
  wval %12345678 LOR other
  wval %12345678 LOR 33
  wval %12345678 LOR 16
  wval %12345678 LOR 32
  wval %FFFFFFFF LOR 0
  wval %FFFFFFFF LOR 1
  wval %FFFFFFFF LOR 5
  wval %FFFFFFFF LOR -5
  wval %FFFFFFFF LOR %7F
  wval %FFFFFFFF LOR %FF
  wval %FFFFFFFF LOR %7FFF
  wval %FFFFFFFF LOR %FFFF
  wval %FFFFFFFF LOR %8000
  wval %FFFFFFFF LOR %12345678
  wval %FFFFFFFF LOR %FFFFFFFF
  wval %FFFFFFFF LOR 'A'
  wval %FFFFFFFF LOR 'AB'
  wval %FFFFFFFF LOR K
  wval %FFFFFFFF LOR KN
  wval %FFFFFFFF LOR SIZEOF REC
  wval %FFFFFFFF LOR back
  wval %FFFFFFFF LOR fwd
  wval %FFFFFFFF LOR xdat
  wval %FFFFFFFF LOR other
  wval %FFFFFFFF LOR 33
  wval %FFFFFFFF LOR 16
  wval %FFFFFFFF LOR 32
  wval 'A' LOR 0
  wval 'A' LOR 1
  wval 'A' LOR 5
  wval 'A' LOR -5
  wval 'A' LOR %7F
  wval 'A' LOR %FF
  wval 'A' LOR %7FFF
  wval 'A' LOR %FFFF
  wval 'A' LOR %8000
  wval 'A' LOR %12345678
  wval 'A' LOR %FFFFFFFF
  wval 'A' LOR 'A'
  wval 'A' LOR 'AB'
  wval 'A' LOR K
  wval 'A' LOR KN
  wval 'A' LOR SIZEOF REC
  wval 'A' LOR back
  wval 'A' LOR fwd
  wval 'A' LOR xdat
  wval 'A' LOR other
  wval 'A' LOR 33
  wval 'A' LOR 16
  wval 'A' LOR 32
  wval 'AB' LOR 0
  wval 'AB' LOR 1
  wval 'AB' LOR 5
  wval 'AB' LOR -5
  wval 'AB' LOR %7F
  wval 'AB' LOR %FF
  wval 'AB' LOR %7FFF
  wval 'AB' LOR %FFFF
  wval 'AB' LOR %8000
  wval 'AB' LOR %12345678
  wval 'AB' LOR %FFFFFFFF
  wval 'AB' LOR 'A'
  wval 'AB' LOR 'AB'
  wval 'AB' LOR K
  wval 'AB' LOR KN
  wval 'AB' LOR SIZEOF REC
  wval 'AB' LOR back
  wval 'AB' LOR fwd
  wval 'AB' LOR xdat
  wval 'AB' LOR other
  wval 'AB' LOR 33
  wval 'AB' LOR 16
  wval 'AB' LOR 32
  wval K LOR 0
  wval K LOR 1
  wval K LOR 5
  wval K LOR -5
  wval K LOR %7F
  wval K LOR %FF
  wval K LOR %7FFF
  wval K LOR %FFFF
  wval K LOR %8000
  wval K LOR %12345678
  wval K LOR %FFFFFFFF
  wval K LOR 'A'
  wval K LOR 'AB'
  wval K LOR K
  wval K LOR KN
  wval K LOR SIZEOF REC
  wval K LOR back
  wval K LOR fwd
  wval K LOR xdat
  wval K LOR other
  wval K LOR 33
  wval K LOR 16
  wval K LOR 32
  wval KN LOR 0
  wval KN LOR 1
  wval KN LOR 5
  wval KN LOR -5
  wval KN LOR %7F
  wval KN LOR %FF
  wval KN LOR %7FFF
  wval KN LOR %FFFF
  wval KN LOR %8000
  wval KN LOR %12345678
  wval KN LOR %FFFFFFFF
  wval KN LOR 'A'
  wval KN LOR 'AB'
  wval KN LOR K
  wval KN LOR KN
  wval KN LOR SIZEOF REC
  wval KN LOR back
  wval KN LOR fwd
  wval KN LOR xdat
  wval KN LOR other
  wval KN LOR 33
  wval KN LOR 16
  wval KN LOR 32
  wval SIZEOF REC LOR 0
  wval SIZEOF REC LOR 1
  wval SIZEOF REC LOR 5
  wval SIZEOF REC LOR -5
  wval SIZEOF REC LOR %7F
  wval SIZEOF REC LOR %FF
  wval SIZEOF REC LOR %7FFF
  wval SIZEOF REC LOR %FFFF
  wval SIZEOF REC LOR %8000
  wval SIZEOF REC LOR %12345678
  wval SIZEOF REC LOR %FFFFFFFF
  wval SIZEOF REC LOR 'A'
  wval SIZEOF REC LOR 'AB'
  wval SIZEOF REC LOR K
  wval SIZEOF REC LOR KN
  wval SIZEOF REC LOR SIZEOF REC
  wval SIZEOF REC LOR back
  wval SIZEOF REC LOR fwd
  wval SIZEOF REC LOR xdat
  wval SIZEOF REC LOR other
  wval SIZEOF REC LOR 33
  wval SIZEOF REC LOR 16
  wval SIZEOF REC LOR 32
  wval back LOR 0
  wval back LOR 1
  wval back LOR 5
  wval back LOR -5
  wval back LOR %7F
  wval back LOR %FF
  wval back LOR %7FFF
  wval back LOR %FFFF
  wval back LOR %8000
  wval back LOR %12345678
  wval back LOR %FFFFFFFF
  wval back LOR 'A'
  wval back LOR 'AB'
  wval back LOR K
  wval back LOR KN
  wval back LOR SIZEOF REC
  wval back LOR back
  wval back LOR fwd
  wval back LOR xdat
  wval back LOR other
  wval back LOR 33
  wval back LOR 16
  wval back LOR 32
  wval fwd LOR 0
  wval fwd LOR 1
  wval fwd LOR 5
  wval fwd LOR -5
  wval fwd LOR %7F
  wval fwd LOR %FF
  wval fwd LOR %7FFF
  wval fwd LOR %FFFF
  wval fwd LOR %8000
  wval fwd LOR %12345678
  wval fwd LOR %FFFFFFFF
  wval fwd LOR 'A'
  wval fwd LOR 'AB'
  wval fwd LOR K
  wval fwd LOR KN
  wval fwd LOR SIZEOF REC
  wval fwd LOR back
  wval fwd LOR fwd
  wval fwd LOR xdat
  wval fwd LOR other
  wval fwd LOR 33
  wval fwd LOR 16
  wval fwd LOR 32
  wval xdat LOR 0
  wval xdat LOR 1
  wval xdat LOR 5
  wval xdat LOR -5
  wval xdat LOR %7F
  wval xdat LOR %FF
  wval xdat LOR %7FFF
  wval xdat LOR %FFFF
  wval xdat LOR %8000
  wval xdat LOR %12345678
  wval xdat LOR %FFFFFFFF
  wval xdat LOR 'A'
  wval xdat LOR 'AB'
  wval xdat LOR K
  wval xdat LOR KN
  wval xdat LOR SIZEOF REC
  wval xdat LOR back
  wval xdat LOR fwd
  wval xdat LOR xdat
  wval xdat LOR other
  wval xdat LOR 33
  wval xdat LOR 16
  wval xdat LOR 32
  wval other LOR 0
  wval other LOR 1
  wval other LOR 5
  wval other LOR -5
  wval other LOR %7F
  wval other LOR %FF
  wval other LOR %7FFF
  wval other LOR %FFFF
  wval other LOR %8000
  wval other LOR %12345678
  wval other LOR %FFFFFFFF
  wval other LOR 'A'
  wval other LOR 'AB'
  wval other LOR K
  wval other LOR KN
  wval other LOR SIZEOF REC
  wval other LOR back
  wval other LOR fwd
  wval other LOR xdat
  wval other LOR other
  wval other LOR 33
  wval other LOR 16
  wval other LOR 32
  wval 33 LOR 0
  wval 33 LOR 1
  wval 33 LOR 5
  wval 33 LOR -5
  wval 33 LOR %7F
  wval 33 LOR %FF
  wval 33 LOR %7FFF
  wval 33 LOR %FFFF
  wval 33 LOR %8000
  wval 33 LOR %12345678
  wval 33 LOR %FFFFFFFF
  wval 33 LOR 'A'
  wval 33 LOR 'AB'
  wval 33 LOR K
  wval 33 LOR KN
  wval 33 LOR SIZEOF REC
  wval 33 LOR back
  wval 33 LOR fwd
  wval 33 LOR xdat
  wval 33 LOR other
  wval 33 LOR 33
  wval 33 LOR 16
  wval 33 LOR 32
  wval 16 LOR 0
  wval 16 LOR 1
  wval 16 LOR 5
  wval 16 LOR -5
  wval 16 LOR %7F
  wval 16 LOR %FF
  wval 16 LOR %7FFF
  wval 16 LOR %FFFF
  wval 16 LOR %8000
  wval 16 LOR %12345678
  wval 16 LOR %FFFFFFFF
  wval 16 LOR 'A'
  wval 16 LOR 'AB'
  wval 16 LOR K
  wval 16 LOR KN
  wval 16 LOR SIZEOF REC
  wval 16 LOR back
  wval 16 LOR fwd
  wval 16 LOR xdat
  wval 16 LOR other
  wval 16 LOR 33
  wval 16 LOR 16
  wval 16 LOR 32
  wval 32 LOR 0
  wval 32 LOR 1
  wval 32 LOR 5
  wval 32 LOR -5
  wval 32 LOR %7F
  wval 32 LOR %FF
  wval 32 LOR %7FFF
  wval 32 LOR %FFFF
  wval 32 LOR %8000
  wval 32 LOR %12345678
  wval 32 LOR %FFFFFFFF
  wval 32 LOR 'A'
  wval 32 LOR 'AB'
  wval 32 LOR K
  wval 32 LOR KN
  wval 32 LOR SIZEOF REC
  wval 32 LOR back
  wval 32 LOR fwd
  wval 32 LOR xdat
  wval 32 LOR other
  wval 32 LOR 33
  wval 32 LOR 16
  wval 32 LOR 32
fwd:
  ret
END tproc
END t
