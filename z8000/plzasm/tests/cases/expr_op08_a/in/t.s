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
  ld r5,0 LOR 0
  ld r5,0 LOR 1
  ld r5,0 LOR 5
  ld r5,0 LOR -5
  ld r5,0 LOR %7F
  ld r5,0 LOR %FF
  ld r5,0 LOR %7FFF
  ld r5,0 LOR %FFFF
  ld r5,0 LOR %8000
  ld r5,0 LOR %12345678
  ld r5,0 LOR %FFFFFFFF
  ld r5,0 LOR 'A'
  ld r5,0 LOR 'AB'
  ld r5,0 LOR K
  ld r5,0 LOR KN
  ld r5,0 LOR SIZEOF REC
  ld r5,0 LOR back
  ld r5,0 LOR fwd
  ld r5,0 LOR xdat
  ld r5,0 LOR other
  ld r5,0 LOR 33
  ld r5,0 LOR 16
  ld r5,0 LOR 32
  ld r5,1 LOR 0
  ld r5,1 LOR 1
  ld r5,1 LOR 5
  ld r5,1 LOR -5
  ld r5,1 LOR %7F
  ld r5,1 LOR %FF
  ld r5,1 LOR %7FFF
  ld r5,1 LOR %FFFF
  ld r5,1 LOR %8000
  ld r5,1 LOR %12345678
  ld r5,1 LOR %FFFFFFFF
  ld r5,1 LOR 'A'
  ld r5,1 LOR 'AB'
  ld r5,1 LOR K
  ld r5,1 LOR KN
  ld r5,1 LOR SIZEOF REC
  ld r5,1 LOR back
  ld r5,1 LOR fwd
  ld r5,1 LOR xdat
  ld r5,1 LOR other
  ld r5,1 LOR 33
  ld r5,1 LOR 16
  ld r5,1 LOR 32
  ld r5,5 LOR 0
  ld r5,5 LOR 1
  ld r5,5 LOR 5
  ld r5,5 LOR -5
  ld r5,5 LOR %7F
  ld r5,5 LOR %FF
  ld r5,5 LOR %7FFF
  ld r5,5 LOR %FFFF
  ld r5,5 LOR %8000
  ld r5,5 LOR %12345678
  ld r5,5 LOR %FFFFFFFF
  ld r5,5 LOR 'A'
  ld r5,5 LOR 'AB'
  ld r5,5 LOR K
  ld r5,5 LOR KN
  ld r5,5 LOR SIZEOF REC
  ld r5,5 LOR back
  ld r5,5 LOR fwd
  ld r5,5 LOR xdat
  ld r5,5 LOR other
  ld r5,5 LOR 33
  ld r5,5 LOR 16
  ld r5,5 LOR 32
  ld r5,-5 LOR 0
  ld r5,-5 LOR 1
  ld r5,-5 LOR 5
  ld r5,-5 LOR -5
  ld r5,-5 LOR %7F
  ld r5,-5 LOR %FF
  ld r5,-5 LOR %7FFF
  ld r5,-5 LOR %FFFF
  ld r5,-5 LOR %8000
  ld r5,-5 LOR %12345678
  ld r5,-5 LOR %FFFFFFFF
  ld r5,-5 LOR 'A'
  ld r5,-5 LOR 'AB'
  ld r5,-5 LOR K
  ld r5,-5 LOR KN
  ld r5,-5 LOR SIZEOF REC
  ld r5,-5 LOR back
  ld r5,-5 LOR fwd
  ld r5,-5 LOR xdat
  ld r5,-5 LOR other
  ld r5,-5 LOR 33
  ld r5,-5 LOR 16
  ld r5,-5 LOR 32
  ld r5,%7F LOR 0
  ld r5,%7F LOR 1
  ld r5,%7F LOR 5
  ld r5,%7F LOR -5
  ld r5,%7F LOR %7F
  ld r5,%7F LOR %FF
  ld r5,%7F LOR %7FFF
  ld r5,%7F LOR %FFFF
  ld r5,%7F LOR %8000
  ld r5,%7F LOR %12345678
  ld r5,%7F LOR %FFFFFFFF
  ld r5,%7F LOR 'A'
  ld r5,%7F LOR 'AB'
  ld r5,%7F LOR K
  ld r5,%7F LOR KN
  ld r5,%7F LOR SIZEOF REC
  ld r5,%7F LOR back
  ld r5,%7F LOR fwd
  ld r5,%7F LOR xdat
  ld r5,%7F LOR other
  ld r5,%7F LOR 33
  ld r5,%7F LOR 16
  ld r5,%7F LOR 32
  ld r5,%FF LOR 0
  ld r5,%FF LOR 1
  ld r5,%FF LOR 5
  ld r5,%FF LOR -5
  ld r5,%FF LOR %7F
  ld r5,%FF LOR %FF
  ld r5,%FF LOR %7FFF
  ld r5,%FF LOR %FFFF
  ld r5,%FF LOR %8000
  ld r5,%FF LOR %12345678
  ld r5,%FF LOR %FFFFFFFF
  ld r5,%FF LOR 'A'
  ld r5,%FF LOR 'AB'
  ld r5,%FF LOR K
  ld r5,%FF LOR KN
  ld r5,%FF LOR SIZEOF REC
  ld r5,%FF LOR back
  ld r5,%FF LOR fwd
  ld r5,%FF LOR xdat
  ld r5,%FF LOR other
  ld r5,%FF LOR 33
  ld r5,%FF LOR 16
  ld r5,%FF LOR 32
  ld r5,%7FFF LOR 0
  ld r5,%7FFF LOR 1
  ld r5,%7FFF LOR 5
  ld r5,%7FFF LOR -5
  ld r5,%7FFF LOR %7F
  ld r5,%7FFF LOR %FF
  ld r5,%7FFF LOR %7FFF
  ld r5,%7FFF LOR %FFFF
  ld r5,%7FFF LOR %8000
  ld r5,%7FFF LOR %12345678
  ld r5,%7FFF LOR %FFFFFFFF
  ld r5,%7FFF LOR 'A'
  ld r5,%7FFF LOR 'AB'
  ld r5,%7FFF LOR K
  ld r5,%7FFF LOR KN
  ld r5,%7FFF LOR SIZEOF REC
  ld r5,%7FFF LOR back
  ld r5,%7FFF LOR fwd
  ld r5,%7FFF LOR xdat
  ld r5,%7FFF LOR other
  ld r5,%7FFF LOR 33
  ld r5,%7FFF LOR 16
  ld r5,%7FFF LOR 32
  ld r5,%FFFF LOR 0
  ld r5,%FFFF LOR 1
  ld r5,%FFFF LOR 5
  ld r5,%FFFF LOR -5
  ld r5,%FFFF LOR %7F
  ld r5,%FFFF LOR %FF
  ld r5,%FFFF LOR %7FFF
  ld r5,%FFFF LOR %FFFF
  ld r5,%FFFF LOR %8000
  ld r5,%FFFF LOR %12345678
  ld r5,%FFFF LOR %FFFFFFFF
  ld r5,%FFFF LOR 'A'
  ld r5,%FFFF LOR 'AB'
  ld r5,%FFFF LOR K
  ld r5,%FFFF LOR KN
  ld r5,%FFFF LOR SIZEOF REC
  ld r5,%FFFF LOR back
  ld r5,%FFFF LOR fwd
  ld r5,%FFFF LOR xdat
  ld r5,%FFFF LOR other
  ld r5,%FFFF LOR 33
  ld r5,%FFFF LOR 16
  ld r5,%FFFF LOR 32
  ld r5,%8000 LOR 0
  ld r5,%8000 LOR 1
  ld r5,%8000 LOR 5
  ld r5,%8000 LOR -5
  ld r5,%8000 LOR %7F
  ld r5,%8000 LOR %FF
  ld r5,%8000 LOR %7FFF
  ld r5,%8000 LOR %FFFF
  ld r5,%8000 LOR %8000
  ld r5,%8000 LOR %12345678
  ld r5,%8000 LOR %FFFFFFFF
  ld r5,%8000 LOR 'A'
  ld r5,%8000 LOR 'AB'
  ld r5,%8000 LOR K
  ld r5,%8000 LOR KN
  ld r5,%8000 LOR SIZEOF REC
  ld r5,%8000 LOR back
  ld r5,%8000 LOR fwd
  ld r5,%8000 LOR xdat
  ld r5,%8000 LOR other
  ld r5,%8000 LOR 33
  ld r5,%8000 LOR 16
  ld r5,%8000 LOR 32
  ld r5,%12345678 LOR 0
  ld r5,%12345678 LOR 1
  ld r5,%12345678 LOR 5
  ld r5,%12345678 LOR -5
  ld r5,%12345678 LOR %7F
  ld r5,%12345678 LOR %FF
  ld r5,%12345678 LOR %7FFF
  ld r5,%12345678 LOR %FFFF
  ld r5,%12345678 LOR %8000
  ld r5,%12345678 LOR %12345678
  ld r5,%12345678 LOR %FFFFFFFF
  ld r5,%12345678 LOR 'A'
  ld r5,%12345678 LOR 'AB'
  ld r5,%12345678 LOR K
  ld r5,%12345678 LOR KN
  ld r5,%12345678 LOR SIZEOF REC
  ld r5,%12345678 LOR back
  ld r5,%12345678 LOR fwd
  ld r5,%12345678 LOR xdat
  ld r5,%12345678 LOR other
  ld r5,%12345678 LOR 33
  ld r5,%12345678 LOR 16
  ld r5,%12345678 LOR 32
  ld r5,%FFFFFFFF LOR 0
  ld r5,%FFFFFFFF LOR 1
  ld r5,%FFFFFFFF LOR 5
  ld r5,%FFFFFFFF LOR -5
  ld r5,%FFFFFFFF LOR %7F
  ld r5,%FFFFFFFF LOR %FF
  ld r5,%FFFFFFFF LOR %7FFF
  ld r5,%FFFFFFFF LOR %FFFF
  ld r5,%FFFFFFFF LOR %8000
  ld r5,%FFFFFFFF LOR %12345678
  ld r5,%FFFFFFFF LOR %FFFFFFFF
  ld r5,%FFFFFFFF LOR 'A'
  ld r5,%FFFFFFFF LOR 'AB'
  ld r5,%FFFFFFFF LOR K
  ld r5,%FFFFFFFF LOR KN
  ld r5,%FFFFFFFF LOR SIZEOF REC
  ld r5,%FFFFFFFF LOR back
  ld r5,%FFFFFFFF LOR fwd
  ld r5,%FFFFFFFF LOR xdat
  ld r5,%FFFFFFFF LOR other
  ld r5,%FFFFFFFF LOR 33
  ld r5,%FFFFFFFF LOR 16
  ld r5,%FFFFFFFF LOR 32
  ld r5,'A' LOR 0
  ld r5,'A' LOR 1
  ld r5,'A' LOR 5
  ld r5,'A' LOR -5
  ld r5,'A' LOR %7F
  ld r5,'A' LOR %FF
  ld r5,'A' LOR %7FFF
  ld r5,'A' LOR %FFFF
  ld r5,'A' LOR %8000
  ld r5,'A' LOR %12345678
  ld r5,'A' LOR %FFFFFFFF
  ld r5,'A' LOR 'A'
  ld r5,'A' LOR 'AB'
  ld r5,'A' LOR K
  ld r5,'A' LOR KN
  ld r5,'A' LOR SIZEOF REC
  ld r5,'A' LOR back
  ld r5,'A' LOR fwd
  ld r5,'A' LOR xdat
  ld r5,'A' LOR other
  ld r5,'A' LOR 33
  ld r5,'A' LOR 16
  ld r5,'A' LOR 32
  ld r5,'AB' LOR 0
  ld r5,'AB' LOR 1
  ld r5,'AB' LOR 5
  ld r5,'AB' LOR -5
  ld r5,'AB' LOR %7F
  ld r5,'AB' LOR %FF
  ld r5,'AB' LOR %7FFF
  ld r5,'AB' LOR %FFFF
  ld r5,'AB' LOR %8000
  ld r5,'AB' LOR %12345678
  ld r5,'AB' LOR %FFFFFFFF
  ld r5,'AB' LOR 'A'
  ld r5,'AB' LOR 'AB'
  ld r5,'AB' LOR K
  ld r5,'AB' LOR KN
  ld r5,'AB' LOR SIZEOF REC
  ld r5,'AB' LOR back
  ld r5,'AB' LOR fwd
  ld r5,'AB' LOR xdat
  ld r5,'AB' LOR other
  ld r5,'AB' LOR 33
  ld r5,'AB' LOR 16
  ld r5,'AB' LOR 32
  ld r5,K LOR 0
  ld r5,K LOR 1
  ld r5,K LOR 5
  ld r5,K LOR -5
  ld r5,K LOR %7F
  ld r5,K LOR %FF
  ld r5,K LOR %7FFF
  ld r5,K LOR %FFFF
  ld r5,K LOR %8000
  ld r5,K LOR %12345678
  ld r5,K LOR %FFFFFFFF
  ld r5,K LOR 'A'
  ld r5,K LOR 'AB'
  ld r5,K LOR K
  ld r5,K LOR KN
  ld r5,K LOR SIZEOF REC
  ld r5,K LOR back
  ld r5,K LOR fwd
  ld r5,K LOR xdat
  ld r5,K LOR other
  ld r5,K LOR 33
  ld r5,K LOR 16
  ld r5,K LOR 32
  ld r5,KN LOR 0
  ld r5,KN LOR 1
  ld r5,KN LOR 5
  ld r5,KN LOR -5
  ld r5,KN LOR %7F
  ld r5,KN LOR %FF
  ld r5,KN LOR %7FFF
  ld r5,KN LOR %FFFF
  ld r5,KN LOR %8000
  ld r5,KN LOR %12345678
  ld r5,KN LOR %FFFFFFFF
  ld r5,KN LOR 'A'
  ld r5,KN LOR 'AB'
  ld r5,KN LOR K
  ld r5,KN LOR KN
  ld r5,KN LOR SIZEOF REC
  ld r5,KN LOR back
  ld r5,KN LOR fwd
  ld r5,KN LOR xdat
  ld r5,KN LOR other
  ld r5,KN LOR 33
  ld r5,KN LOR 16
  ld r5,KN LOR 32
  ld r5,SIZEOF REC LOR 0
  ld r5,SIZEOF REC LOR 1
  ld r5,SIZEOF REC LOR 5
  ld r5,SIZEOF REC LOR -5
  ld r5,SIZEOF REC LOR %7F
  ld r5,SIZEOF REC LOR %FF
  ld r5,SIZEOF REC LOR %7FFF
  ld r5,SIZEOF REC LOR %FFFF
  ld r5,SIZEOF REC LOR %8000
  ld r5,SIZEOF REC LOR %12345678
  ld r5,SIZEOF REC LOR %FFFFFFFF
  ld r5,SIZEOF REC LOR 'A'
  ld r5,SIZEOF REC LOR 'AB'
  ld r5,SIZEOF REC LOR K
  ld r5,SIZEOF REC LOR KN
  ld r5,SIZEOF REC LOR SIZEOF REC
  ld r5,SIZEOF REC LOR back
  ld r5,SIZEOF REC LOR fwd
  ld r5,SIZEOF REC LOR xdat
  ld r5,SIZEOF REC LOR other
  ld r5,SIZEOF REC LOR 33
  ld r5,SIZEOF REC LOR 16
  ld r5,SIZEOF REC LOR 32
  ld r5,back LOR 0
  ld r5,back LOR 1
  ld r5,back LOR 5
  ld r5,back LOR -5
  ld r5,back LOR %7F
  ld r5,back LOR %FF
  ld r5,back LOR %7FFF
  ld r5,back LOR %FFFF
  ld r5,back LOR %8000
  ld r5,back LOR %12345678
  ld r5,back LOR %FFFFFFFF
  ld r5,back LOR 'A'
  ld r5,back LOR 'AB'
  ld r5,back LOR K
  ld r5,back LOR KN
  ld r5,back LOR SIZEOF REC
  ld r5,back LOR back
  ld r5,back LOR fwd
  ld r5,back LOR xdat
  ld r5,back LOR other
  ld r5,back LOR 33
  ld r5,back LOR 16
  ld r5,back LOR 32
  ld r5,fwd LOR 0
  ld r5,fwd LOR 1
  ld r5,fwd LOR 5
  ld r5,fwd LOR -5
  ld r5,fwd LOR %7F
  ld r5,fwd LOR %FF
  ld r5,fwd LOR %7FFF
  ld r5,fwd LOR %FFFF
  ld r5,fwd LOR %8000
  ld r5,fwd LOR %12345678
  ld r5,fwd LOR %FFFFFFFF
  ld r5,fwd LOR 'A'
  ld r5,fwd LOR 'AB'
  ld r5,fwd LOR K
  ld r5,fwd LOR KN
  ld r5,fwd LOR SIZEOF REC
  ld r5,fwd LOR back
  ld r5,fwd LOR fwd
  ld r5,fwd LOR xdat
  ld r5,fwd LOR other
  ld r5,fwd LOR 33
  ld r5,fwd LOR 16
  ld r5,fwd LOR 32
  ld r5,xdat LOR 0
  ld r5,xdat LOR 1
  ld r5,xdat LOR 5
  ld r5,xdat LOR -5
  ld r5,xdat LOR %7F
  ld r5,xdat LOR %FF
  ld r5,xdat LOR %7FFF
  ld r5,xdat LOR %FFFF
  ld r5,xdat LOR %8000
  ld r5,xdat LOR %12345678
  ld r5,xdat LOR %FFFFFFFF
  ld r5,xdat LOR 'A'
  ld r5,xdat LOR 'AB'
  ld r5,xdat LOR K
  ld r5,xdat LOR KN
  ld r5,xdat LOR SIZEOF REC
  ld r5,xdat LOR back
  ld r5,xdat LOR fwd
  ld r5,xdat LOR xdat
  ld r5,xdat LOR other
  ld r5,xdat LOR 33
  ld r5,xdat LOR 16
  ld r5,xdat LOR 32
  ld r5,other LOR 0
  ld r5,other LOR 1
  ld r5,other LOR 5
  ld r5,other LOR -5
  ld r5,other LOR %7F
  ld r5,other LOR %FF
  ld r5,other LOR %7FFF
  ld r5,other LOR %FFFF
  ld r5,other LOR %8000
  ld r5,other LOR %12345678
  ld r5,other LOR %FFFFFFFF
  ld r5,other LOR 'A'
  ld r5,other LOR 'AB'
  ld r5,other LOR K
  ld r5,other LOR KN
  ld r5,other LOR SIZEOF REC
  ld r5,other LOR back
  ld r5,other LOR fwd
  ld r5,other LOR xdat
  ld r5,other LOR other
  ld r5,other LOR 33
  ld r5,other LOR 16
  ld r5,other LOR 32
  ld r5,33 LOR 0
  ld r5,33 LOR 1
  ld r5,33 LOR 5
  ld r5,33 LOR -5
  ld r5,33 LOR %7F
  ld r5,33 LOR %FF
  ld r5,33 LOR %7FFF
  ld r5,33 LOR %FFFF
  ld r5,33 LOR %8000
  ld r5,33 LOR %12345678
  ld r5,33 LOR %FFFFFFFF
  ld r5,33 LOR 'A'
  ld r5,33 LOR 'AB'
  ld r5,33 LOR K
  ld r5,33 LOR KN
  ld r5,33 LOR SIZEOF REC
  ld r5,33 LOR back
  ld r5,33 LOR fwd
  ld r5,33 LOR xdat
  ld r5,33 LOR other
  ld r5,33 LOR 33
  ld r5,33 LOR 16
  ld r5,33 LOR 32
  ld r5,16 LOR 0
  ld r5,16 LOR 1
  ld r5,16 LOR 5
  ld r5,16 LOR -5
  ld r5,16 LOR %7F
  ld r5,16 LOR %FF
  ld r5,16 LOR %7FFF
  ld r5,16 LOR %FFFF
  ld r5,16 LOR %8000
  ld r5,16 LOR %12345678
  ld r5,16 LOR %FFFFFFFF
  ld r5,16 LOR 'A'
  ld r5,16 LOR 'AB'
  ld r5,16 LOR K
  ld r5,16 LOR KN
  ld r5,16 LOR SIZEOF REC
  ld r5,16 LOR back
  ld r5,16 LOR fwd
  ld r5,16 LOR xdat
  ld r5,16 LOR other
  ld r5,16 LOR 33
  ld r5,16 LOR 16
  ld r5,16 LOR 32
  ld r5,32 LOR 0
  ld r5,32 LOR 1
  ld r5,32 LOR 5
  ld r5,32 LOR -5
  ld r5,32 LOR %7F
  ld r5,32 LOR %FF
  ld r5,32 LOR %7FFF
  ld r5,32 LOR %FFFF
  ld r5,32 LOR %8000
  ld r5,32 LOR %12345678
  ld r5,32 LOR %FFFFFFFF
  ld r5,32 LOR 'A'
  ld r5,32 LOR 'AB'
  ld r5,32 LOR K
  ld r5,32 LOR KN
  ld r5,32 LOR SIZEOF REC
  ld r5,32 LOR back
  ld r5,32 LOR fwd
  ld r5,32 LOR xdat
  ld r5,32 LOR other
  ld r5,32 LOR 33
  ld r5,32 LOR 16
  ld r5,32 LOR 32
fwd:
  ret
END tproc
END t
