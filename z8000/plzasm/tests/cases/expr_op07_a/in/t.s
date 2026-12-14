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
  ld r5,0 LAND 0
  ld r5,0 LAND 1
  ld r5,0 LAND 5
  ld r5,0 LAND -5
  ld r5,0 LAND %7F
  ld r5,0 LAND %FF
  ld r5,0 LAND %7FFF
  ld r5,0 LAND %FFFF
  ld r5,0 LAND %8000
  ld r5,0 LAND %12345678
  ld r5,0 LAND %FFFFFFFF
  ld r5,0 LAND 'A'
  ld r5,0 LAND 'AB'
  ld r5,0 LAND K
  ld r5,0 LAND KN
  ld r5,0 LAND SIZEOF REC
  ld r5,0 LAND back
  ld r5,0 LAND fwd
  ld r5,0 LAND xdat
  ld r5,0 LAND other
  ld r5,0 LAND 33
  ld r5,0 LAND 16
  ld r5,0 LAND 32
  ld r5,1 LAND 0
  ld r5,1 LAND 1
  ld r5,1 LAND 5
  ld r5,1 LAND -5
  ld r5,1 LAND %7F
  ld r5,1 LAND %FF
  ld r5,1 LAND %7FFF
  ld r5,1 LAND %FFFF
  ld r5,1 LAND %8000
  ld r5,1 LAND %12345678
  ld r5,1 LAND %FFFFFFFF
  ld r5,1 LAND 'A'
  ld r5,1 LAND 'AB'
  ld r5,1 LAND K
  ld r5,1 LAND KN
  ld r5,1 LAND SIZEOF REC
  ld r5,1 LAND back
  ld r5,1 LAND fwd
  ld r5,1 LAND xdat
  ld r5,1 LAND other
  ld r5,1 LAND 33
  ld r5,1 LAND 16
  ld r5,1 LAND 32
  ld r5,5 LAND 0
  ld r5,5 LAND 1
  ld r5,5 LAND 5
  ld r5,5 LAND -5
  ld r5,5 LAND %7F
  ld r5,5 LAND %FF
  ld r5,5 LAND %7FFF
  ld r5,5 LAND %FFFF
  ld r5,5 LAND %8000
  ld r5,5 LAND %12345678
  ld r5,5 LAND %FFFFFFFF
  ld r5,5 LAND 'A'
  ld r5,5 LAND 'AB'
  ld r5,5 LAND K
  ld r5,5 LAND KN
  ld r5,5 LAND SIZEOF REC
  ld r5,5 LAND back
  ld r5,5 LAND fwd
  ld r5,5 LAND xdat
  ld r5,5 LAND other
  ld r5,5 LAND 33
  ld r5,5 LAND 16
  ld r5,5 LAND 32
  ld r5,-5 LAND 0
  ld r5,-5 LAND 1
  ld r5,-5 LAND 5
  ld r5,-5 LAND -5
  ld r5,-5 LAND %7F
  ld r5,-5 LAND %FF
  ld r5,-5 LAND %7FFF
  ld r5,-5 LAND %FFFF
  ld r5,-5 LAND %8000
  ld r5,-5 LAND %12345678
  ld r5,-5 LAND %FFFFFFFF
  ld r5,-5 LAND 'A'
  ld r5,-5 LAND 'AB'
  ld r5,-5 LAND K
  ld r5,-5 LAND KN
  ld r5,-5 LAND SIZEOF REC
  ld r5,-5 LAND back
  ld r5,-5 LAND fwd
  ld r5,-5 LAND xdat
  ld r5,-5 LAND other
  ld r5,-5 LAND 33
  ld r5,-5 LAND 16
  ld r5,-5 LAND 32
  ld r5,%7F LAND 0
  ld r5,%7F LAND 1
  ld r5,%7F LAND 5
  ld r5,%7F LAND -5
  ld r5,%7F LAND %7F
  ld r5,%7F LAND %FF
  ld r5,%7F LAND %7FFF
  ld r5,%7F LAND %FFFF
  ld r5,%7F LAND %8000
  ld r5,%7F LAND %12345678
  ld r5,%7F LAND %FFFFFFFF
  ld r5,%7F LAND 'A'
  ld r5,%7F LAND 'AB'
  ld r5,%7F LAND K
  ld r5,%7F LAND KN
  ld r5,%7F LAND SIZEOF REC
  ld r5,%7F LAND back
  ld r5,%7F LAND fwd
  ld r5,%7F LAND xdat
  ld r5,%7F LAND other
  ld r5,%7F LAND 33
  ld r5,%7F LAND 16
  ld r5,%7F LAND 32
  ld r5,%FF LAND 0
  ld r5,%FF LAND 1
  ld r5,%FF LAND 5
  ld r5,%FF LAND -5
  ld r5,%FF LAND %7F
  ld r5,%FF LAND %FF
  ld r5,%FF LAND %7FFF
  ld r5,%FF LAND %FFFF
  ld r5,%FF LAND %8000
  ld r5,%FF LAND %12345678
  ld r5,%FF LAND %FFFFFFFF
  ld r5,%FF LAND 'A'
  ld r5,%FF LAND 'AB'
  ld r5,%FF LAND K
  ld r5,%FF LAND KN
  ld r5,%FF LAND SIZEOF REC
  ld r5,%FF LAND back
  ld r5,%FF LAND fwd
  ld r5,%FF LAND xdat
  ld r5,%FF LAND other
  ld r5,%FF LAND 33
  ld r5,%FF LAND 16
  ld r5,%FF LAND 32
  ld r5,%7FFF LAND 0
  ld r5,%7FFF LAND 1
  ld r5,%7FFF LAND 5
  ld r5,%7FFF LAND -5
  ld r5,%7FFF LAND %7F
  ld r5,%7FFF LAND %FF
  ld r5,%7FFF LAND %7FFF
  ld r5,%7FFF LAND %FFFF
  ld r5,%7FFF LAND %8000
  ld r5,%7FFF LAND %12345678
  ld r5,%7FFF LAND %FFFFFFFF
  ld r5,%7FFF LAND 'A'
  ld r5,%7FFF LAND 'AB'
  ld r5,%7FFF LAND K
  ld r5,%7FFF LAND KN
  ld r5,%7FFF LAND SIZEOF REC
  ld r5,%7FFF LAND back
  ld r5,%7FFF LAND fwd
  ld r5,%7FFF LAND xdat
  ld r5,%7FFF LAND other
  ld r5,%7FFF LAND 33
  ld r5,%7FFF LAND 16
  ld r5,%7FFF LAND 32
  ld r5,%FFFF LAND 0
  ld r5,%FFFF LAND 1
  ld r5,%FFFF LAND 5
  ld r5,%FFFF LAND -5
  ld r5,%FFFF LAND %7F
  ld r5,%FFFF LAND %FF
  ld r5,%FFFF LAND %7FFF
  ld r5,%FFFF LAND %FFFF
  ld r5,%FFFF LAND %8000
  ld r5,%FFFF LAND %12345678
  ld r5,%FFFF LAND %FFFFFFFF
  ld r5,%FFFF LAND 'A'
  ld r5,%FFFF LAND 'AB'
  ld r5,%FFFF LAND K
  ld r5,%FFFF LAND KN
  ld r5,%FFFF LAND SIZEOF REC
  ld r5,%FFFF LAND back
  ld r5,%FFFF LAND fwd
  ld r5,%FFFF LAND xdat
  ld r5,%FFFF LAND other
  ld r5,%FFFF LAND 33
  ld r5,%FFFF LAND 16
  ld r5,%FFFF LAND 32
  ld r5,%8000 LAND 0
  ld r5,%8000 LAND 1
  ld r5,%8000 LAND 5
  ld r5,%8000 LAND -5
  ld r5,%8000 LAND %7F
  ld r5,%8000 LAND %FF
  ld r5,%8000 LAND %7FFF
  ld r5,%8000 LAND %FFFF
  ld r5,%8000 LAND %8000
  ld r5,%8000 LAND %12345678
  ld r5,%8000 LAND %FFFFFFFF
  ld r5,%8000 LAND 'A'
  ld r5,%8000 LAND 'AB'
  ld r5,%8000 LAND K
  ld r5,%8000 LAND KN
  ld r5,%8000 LAND SIZEOF REC
  ld r5,%8000 LAND back
  ld r5,%8000 LAND fwd
  ld r5,%8000 LAND xdat
  ld r5,%8000 LAND other
  ld r5,%8000 LAND 33
  ld r5,%8000 LAND 16
  ld r5,%8000 LAND 32
  ld r5,%12345678 LAND 0
  ld r5,%12345678 LAND 1
  ld r5,%12345678 LAND 5
  ld r5,%12345678 LAND -5
  ld r5,%12345678 LAND %7F
  ld r5,%12345678 LAND %FF
  ld r5,%12345678 LAND %7FFF
  ld r5,%12345678 LAND %FFFF
  ld r5,%12345678 LAND %8000
  ld r5,%12345678 LAND %12345678
  ld r5,%12345678 LAND %FFFFFFFF
  ld r5,%12345678 LAND 'A'
  ld r5,%12345678 LAND 'AB'
  ld r5,%12345678 LAND K
  ld r5,%12345678 LAND KN
  ld r5,%12345678 LAND SIZEOF REC
  ld r5,%12345678 LAND back
  ld r5,%12345678 LAND fwd
  ld r5,%12345678 LAND xdat
  ld r5,%12345678 LAND other
  ld r5,%12345678 LAND 33
  ld r5,%12345678 LAND 16
  ld r5,%12345678 LAND 32
  ld r5,%FFFFFFFF LAND 0
  ld r5,%FFFFFFFF LAND 1
  ld r5,%FFFFFFFF LAND 5
  ld r5,%FFFFFFFF LAND -5
  ld r5,%FFFFFFFF LAND %7F
  ld r5,%FFFFFFFF LAND %FF
  ld r5,%FFFFFFFF LAND %7FFF
  ld r5,%FFFFFFFF LAND %FFFF
  ld r5,%FFFFFFFF LAND %8000
  ld r5,%FFFFFFFF LAND %12345678
  ld r5,%FFFFFFFF LAND %FFFFFFFF
  ld r5,%FFFFFFFF LAND 'A'
  ld r5,%FFFFFFFF LAND 'AB'
  ld r5,%FFFFFFFF LAND K
  ld r5,%FFFFFFFF LAND KN
  ld r5,%FFFFFFFF LAND SIZEOF REC
  ld r5,%FFFFFFFF LAND back
  ld r5,%FFFFFFFF LAND fwd
  ld r5,%FFFFFFFF LAND xdat
  ld r5,%FFFFFFFF LAND other
  ld r5,%FFFFFFFF LAND 33
  ld r5,%FFFFFFFF LAND 16
  ld r5,%FFFFFFFF LAND 32
  ld r5,'A' LAND 0
  ld r5,'A' LAND 1
  ld r5,'A' LAND 5
  ld r5,'A' LAND -5
  ld r5,'A' LAND %7F
  ld r5,'A' LAND %FF
  ld r5,'A' LAND %7FFF
  ld r5,'A' LAND %FFFF
  ld r5,'A' LAND %8000
  ld r5,'A' LAND %12345678
  ld r5,'A' LAND %FFFFFFFF
  ld r5,'A' LAND 'A'
  ld r5,'A' LAND 'AB'
  ld r5,'A' LAND K
  ld r5,'A' LAND KN
  ld r5,'A' LAND SIZEOF REC
  ld r5,'A' LAND back
  ld r5,'A' LAND fwd
  ld r5,'A' LAND xdat
  ld r5,'A' LAND other
  ld r5,'A' LAND 33
  ld r5,'A' LAND 16
  ld r5,'A' LAND 32
  ld r5,'AB' LAND 0
  ld r5,'AB' LAND 1
  ld r5,'AB' LAND 5
  ld r5,'AB' LAND -5
  ld r5,'AB' LAND %7F
  ld r5,'AB' LAND %FF
  ld r5,'AB' LAND %7FFF
  ld r5,'AB' LAND %FFFF
  ld r5,'AB' LAND %8000
  ld r5,'AB' LAND %12345678
  ld r5,'AB' LAND %FFFFFFFF
  ld r5,'AB' LAND 'A'
  ld r5,'AB' LAND 'AB'
  ld r5,'AB' LAND K
  ld r5,'AB' LAND KN
  ld r5,'AB' LAND SIZEOF REC
  ld r5,'AB' LAND back
  ld r5,'AB' LAND fwd
  ld r5,'AB' LAND xdat
  ld r5,'AB' LAND other
  ld r5,'AB' LAND 33
  ld r5,'AB' LAND 16
  ld r5,'AB' LAND 32
  ld r5,K LAND 0
  ld r5,K LAND 1
  ld r5,K LAND 5
  ld r5,K LAND -5
  ld r5,K LAND %7F
  ld r5,K LAND %FF
  ld r5,K LAND %7FFF
  ld r5,K LAND %FFFF
  ld r5,K LAND %8000
  ld r5,K LAND %12345678
  ld r5,K LAND %FFFFFFFF
  ld r5,K LAND 'A'
  ld r5,K LAND 'AB'
  ld r5,K LAND K
  ld r5,K LAND KN
  ld r5,K LAND SIZEOF REC
  ld r5,K LAND back
  ld r5,K LAND fwd
  ld r5,K LAND xdat
  ld r5,K LAND other
  ld r5,K LAND 33
  ld r5,K LAND 16
  ld r5,K LAND 32
  ld r5,KN LAND 0
  ld r5,KN LAND 1
  ld r5,KN LAND 5
  ld r5,KN LAND -5
  ld r5,KN LAND %7F
  ld r5,KN LAND %FF
  ld r5,KN LAND %7FFF
  ld r5,KN LAND %FFFF
  ld r5,KN LAND %8000
  ld r5,KN LAND %12345678
  ld r5,KN LAND %FFFFFFFF
  ld r5,KN LAND 'A'
  ld r5,KN LAND 'AB'
  ld r5,KN LAND K
  ld r5,KN LAND KN
  ld r5,KN LAND SIZEOF REC
  ld r5,KN LAND back
  ld r5,KN LAND fwd
  ld r5,KN LAND xdat
  ld r5,KN LAND other
  ld r5,KN LAND 33
  ld r5,KN LAND 16
  ld r5,KN LAND 32
  ld r5,SIZEOF REC LAND 0
  ld r5,SIZEOF REC LAND 1
  ld r5,SIZEOF REC LAND 5
  ld r5,SIZEOF REC LAND -5
  ld r5,SIZEOF REC LAND %7F
  ld r5,SIZEOF REC LAND %FF
  ld r5,SIZEOF REC LAND %7FFF
  ld r5,SIZEOF REC LAND %FFFF
  ld r5,SIZEOF REC LAND %8000
  ld r5,SIZEOF REC LAND %12345678
  ld r5,SIZEOF REC LAND %FFFFFFFF
  ld r5,SIZEOF REC LAND 'A'
  ld r5,SIZEOF REC LAND 'AB'
  ld r5,SIZEOF REC LAND K
  ld r5,SIZEOF REC LAND KN
  ld r5,SIZEOF REC LAND SIZEOF REC
  ld r5,SIZEOF REC LAND back
  ld r5,SIZEOF REC LAND fwd
  ld r5,SIZEOF REC LAND xdat
  ld r5,SIZEOF REC LAND other
  ld r5,SIZEOF REC LAND 33
  ld r5,SIZEOF REC LAND 16
  ld r5,SIZEOF REC LAND 32
  ld r5,back LAND 0
  ld r5,back LAND 1
  ld r5,back LAND 5
  ld r5,back LAND -5
  ld r5,back LAND %7F
  ld r5,back LAND %FF
  ld r5,back LAND %7FFF
  ld r5,back LAND %FFFF
  ld r5,back LAND %8000
  ld r5,back LAND %12345678
  ld r5,back LAND %FFFFFFFF
  ld r5,back LAND 'A'
  ld r5,back LAND 'AB'
  ld r5,back LAND K
  ld r5,back LAND KN
  ld r5,back LAND SIZEOF REC
  ld r5,back LAND back
  ld r5,back LAND fwd
  ld r5,back LAND xdat
  ld r5,back LAND other
  ld r5,back LAND 33
  ld r5,back LAND 16
  ld r5,back LAND 32
  ld r5,fwd LAND 0
  ld r5,fwd LAND 1
  ld r5,fwd LAND 5
  ld r5,fwd LAND -5
  ld r5,fwd LAND %7F
  ld r5,fwd LAND %FF
  ld r5,fwd LAND %7FFF
  ld r5,fwd LAND %FFFF
  ld r5,fwd LAND %8000
  ld r5,fwd LAND %12345678
  ld r5,fwd LAND %FFFFFFFF
  ld r5,fwd LAND 'A'
  ld r5,fwd LAND 'AB'
  ld r5,fwd LAND K
  ld r5,fwd LAND KN
  ld r5,fwd LAND SIZEOF REC
  ld r5,fwd LAND back
  ld r5,fwd LAND fwd
  ld r5,fwd LAND xdat
  ld r5,fwd LAND other
  ld r5,fwd LAND 33
  ld r5,fwd LAND 16
  ld r5,fwd LAND 32
  ld r5,xdat LAND 0
  ld r5,xdat LAND 1
  ld r5,xdat LAND 5
  ld r5,xdat LAND -5
  ld r5,xdat LAND %7F
  ld r5,xdat LAND %FF
  ld r5,xdat LAND %7FFF
  ld r5,xdat LAND %FFFF
  ld r5,xdat LAND %8000
  ld r5,xdat LAND %12345678
  ld r5,xdat LAND %FFFFFFFF
  ld r5,xdat LAND 'A'
  ld r5,xdat LAND 'AB'
  ld r5,xdat LAND K
  ld r5,xdat LAND KN
  ld r5,xdat LAND SIZEOF REC
  ld r5,xdat LAND back
  ld r5,xdat LAND fwd
  ld r5,xdat LAND xdat
  ld r5,xdat LAND other
  ld r5,xdat LAND 33
  ld r5,xdat LAND 16
  ld r5,xdat LAND 32
  ld r5,other LAND 0
  ld r5,other LAND 1
  ld r5,other LAND 5
  ld r5,other LAND -5
  ld r5,other LAND %7F
  ld r5,other LAND %FF
  ld r5,other LAND %7FFF
  ld r5,other LAND %FFFF
  ld r5,other LAND %8000
  ld r5,other LAND %12345678
  ld r5,other LAND %FFFFFFFF
  ld r5,other LAND 'A'
  ld r5,other LAND 'AB'
  ld r5,other LAND K
  ld r5,other LAND KN
  ld r5,other LAND SIZEOF REC
  ld r5,other LAND back
  ld r5,other LAND fwd
  ld r5,other LAND xdat
  ld r5,other LAND other
  ld r5,other LAND 33
  ld r5,other LAND 16
  ld r5,other LAND 32
  ld r5,33 LAND 0
  ld r5,33 LAND 1
  ld r5,33 LAND 5
  ld r5,33 LAND -5
  ld r5,33 LAND %7F
  ld r5,33 LAND %FF
  ld r5,33 LAND %7FFF
  ld r5,33 LAND %FFFF
  ld r5,33 LAND %8000
  ld r5,33 LAND %12345678
  ld r5,33 LAND %FFFFFFFF
  ld r5,33 LAND 'A'
  ld r5,33 LAND 'AB'
  ld r5,33 LAND K
  ld r5,33 LAND KN
  ld r5,33 LAND SIZEOF REC
  ld r5,33 LAND back
  ld r5,33 LAND fwd
  ld r5,33 LAND xdat
  ld r5,33 LAND other
  ld r5,33 LAND 33
  ld r5,33 LAND 16
  ld r5,33 LAND 32
  ld r5,16 LAND 0
  ld r5,16 LAND 1
  ld r5,16 LAND 5
  ld r5,16 LAND -5
  ld r5,16 LAND %7F
  ld r5,16 LAND %FF
  ld r5,16 LAND %7FFF
  ld r5,16 LAND %FFFF
  ld r5,16 LAND %8000
  ld r5,16 LAND %12345678
  ld r5,16 LAND %FFFFFFFF
  ld r5,16 LAND 'A'
  ld r5,16 LAND 'AB'
  ld r5,16 LAND K
  ld r5,16 LAND KN
  ld r5,16 LAND SIZEOF REC
  ld r5,16 LAND back
  ld r5,16 LAND fwd
  ld r5,16 LAND xdat
  ld r5,16 LAND other
  ld r5,16 LAND 33
  ld r5,16 LAND 16
  ld r5,16 LAND 32
  ld r5,32 LAND 0
  ld r5,32 LAND 1
  ld r5,32 LAND 5
  ld r5,32 LAND -5
  ld r5,32 LAND %7F
  ld r5,32 LAND %FF
  ld r5,32 LAND %7FFF
  ld r5,32 LAND %FFFF
  ld r5,32 LAND %8000
  ld r5,32 LAND %12345678
  ld r5,32 LAND %FFFFFFFF
  ld r5,32 LAND 'A'
  ld r5,32 LAND 'AB'
  ld r5,32 LAND K
  ld r5,32 LAND KN
  ld r5,32 LAND SIZEOF REC
  ld r5,32 LAND back
  ld r5,32 LAND fwd
  ld r5,32 LAND xdat
  ld r5,32 LAND other
  ld r5,32 LAND 33
  ld r5,32 LAND 16
  ld r5,32 LAND 32
fwd:
  ret
END tproc
END t
